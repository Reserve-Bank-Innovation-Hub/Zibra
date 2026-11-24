// SPDX-License-Identifier: Apache-2.0
'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { Framer } = require('./protocol');
function frame(value) {
    const body = Buffer.from(JSON.stringify(value));
    return Buffer.concat([Buffer.from(`Content-Length: ${body.length}\r\n\r\n`), body]);
}
test('framing supports every byte boundary, Unicode, and coalesced messages', () => {
    const values = [{ jsonrpc: '2.0', method: 'hello', params: '😀' }, { id: 2, result: null }];
    const bytes = Buffer.concat(values.map(frame));
    const received = [];
    const parser = new Framer(value => received.push(value));
    for (const byte of bytes) parser.push(Buffer.from([byte]));
    assert.deepEqual(received, values);
    const together = [];
    new Framer(value => together.push(value)).push(bytes);
    assert.deepEqual(together, values);
});
test('framing rejects duplicate, invalid, and oversized lengths', () => {
    for (const header of [
        'Content-Length: 1\r\nContent-Length: 1',
        'Content-Length: -1', 'Content-Length: 8388609', 'Other: 1',
    ]) {
        assert.throws(() => new Framer(() => {}).push(Buffer.from(`${header}\r\n\r\n`)));
    }
    assert.throws(() => new Framer(() => {}).push(Buffer.alloc(9000, 'x')));
});
module.exports = { frame };
