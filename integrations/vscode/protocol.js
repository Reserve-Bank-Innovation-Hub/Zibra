// SPDX-License-Identifier: Apache-2.0
'use strict';
const { EventEmitter } = require('node:events');
const limit = 8 * 1024 * 1024;

class Framer {
    constructor(deliver) {
        this.deliver = deliver;
        this.buffer = Buffer.alloc(limit + 8192);
        this.length = 0;
        this.body_length = null;
    }
    push(chunk) {
        for (let offset = 0; offset < chunk.length;) {
            const count = Math.min(chunk.length - offset, this.buffer.length - this.length);
            if (count === 0) throw new Error('Language server frame exceeds capacity');
            chunk.copy(this.buffer, this.length, offset, offset + count);
            this.length += count;
            offset += count;
            this.parse();
        }
    }
    parse() {
        // Every iteration consumes a header or a complete, nonempty body.
        for (let remaining = this.length + 1; remaining > 0; remaining--) {
            if (this.body_length === null) {
                const end = this.buffer.subarray(0, this.length).indexOf('\r\n\r\n');
                if (end < 0) {
                    if (this.length > 8192) throw new Error('Oversized LSP header');
                    return;
                }
                if (end > 8192) throw new Error('Oversized LSP header');
                const headers = this.buffer.toString('ascii', 0, end).split('\r\n');
                const values = headers.filter(line => /^content-length:/i.test(line));
                if (values.length !== 1) throw new Error('Missing or duplicate Content-Length');
                const value = values[0].slice(values[0].indexOf(':') + 1).trim();
                if (!/^\d+$/.test(value)) throw new Error('Invalid Content-Length');
                this.body_length = Number(value);
                if (this.body_length < 1 || this.body_length > limit) {
                    throw new Error('Invalid Content-Length');
                }
                this.consume(end + 4);
            }
            if (this.length < this.body_length) return;
            const body = this.buffer.toString('utf8', 0, this.body_length);
            this.consume(this.body_length);
            this.body_length = null;
            this.deliver(JSON.parse(body));
            if (this.length === 0) return;
        }
        throw new Error('LSP framing made no progress');
    }
    consume(count) {
        this.buffer.copyWithin(0, count, this.length);
        this.length -= count;
    }
}

class Connection extends EventEmitter {
    constructor(child) {
        super();
        this.child = child;
        this.pending = new Map();
        this.next_id = 1;
        this.closed = false;
        const parser = new Framer(message => this.receive(message));
        child.stdout.on('data', chunk => {
            try { parser.push(chunk); } catch (error) { this.fail(error); }
        });
        child.stderr.on('data', chunk => this.emit('log', chunk.toString()));
        child.stdin.on('error', error => this.fail(error));
        child.on('error', error => this.fail(error));
        child.on('exit', (code, signal) => {
            this.fail(new Error(`Zibra server exited (${signal || code})`));
        });
    }
    write(message) {
        if (this.closed) throw new Error('Zibra server is unavailable');
        const body = Buffer.from(JSON.stringify({ jsonrpc: '2.0', ...message }));
        if (body.length > limit || this.child.stdin.writableLength + body.length > limit) {
            throw new Error('Zibra input queue exceeds 8 MiB; retry after analysis completes');
        }
        this.child.stdin.write(`Content-Length: ${body.length}\r\n\r\n`);
        this.child.stdin.write(body);
    }
    notify(method, params) { this.write({ method, params }); }
    request(method, params) {
        if (this.pending.size >= 256) return Promise.reject(new Error('Too many LSP requests'));
        const id = this.next_id++;
        return new Promise((resolve, reject) => {
            const timer = setTimeout(() => {
                this.pending.delete(id);
                reject(new Error(`Zibra request timed out: ${method}`));
            }, 15000);
            this.pending.set(id, { resolve, reject, timer });
            try { this.write({ id, method, params }); } catch (error) {
                clearTimeout(timer);
                this.pending.delete(id);
                reject(error);
            }
        });
    }
    receive(message) {
        if (message.method) {
            if (message.id !== undefined) {
                this.write({ id: message.id, error: { code: -32601, message: 'Unsupported request' } });
            } else this.emit('notification', message.method, message.params);
            return;
        }
        const pending = this.pending.get(message.id);
        if (!pending) return;
        clearTimeout(pending.timer);
        this.pending.delete(message.id);
        if (message.error) pending.reject(new Error(message.error.message));
        else pending.resolve(message.result);
    }
    fail(error) {
        if (this.closed) return;
        this.closed = true;
        for (const pending of this.pending.values()) {
            clearTimeout(pending.timer);
            pending.reject(error);
        }
        this.pending.clear();
        this.child.kill();
        this.emit('failure', error);
    }
    async stop() {
        if (this.closed) return;
        try {
            await this.request('shutdown', null);
            this.notify('exit');
            this.child.stdin.end();
        } finally {
            const timer = setTimeout(() => this.child.kill(), 1000);
            timer.unref();
        }
    }
}
module.exports = { Connection, Framer, limit };
