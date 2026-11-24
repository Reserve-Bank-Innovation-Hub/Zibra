// SPDX-License-Identifier: Apache-2.0
'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawn } = require('node:child_process');
const http = require('node:http');
const path = require('node:path');

const executable = path.resolve(__dirname, '../zig-out/bin/zibra-web');

// A tiny client that opens a fresh connection per request with `Connection:
// close`, so undici-style connection pooling never hands the server a stale
// socket while it is still draining the previous keep-alive response.
function request(port, target, body, method = 'GET') {
    return new Promise((resolve, reject) => {
        const payload = body === undefined ? null : JSON.stringify(body);
        const req = http.request({
            host: '127.0.0.1',
            port,
            path: target,
            method,
            headers: {
                connection: 'close',
                ...(payload === null ? {} : { 'content-length': Buffer.byteLength(payload), 'content-type': 'application/json' }),
            },
        }, res => {
            let data = '';
            res.on('data', chunk => data += chunk);
            res.on('end', () => resolve({ status: res.statusCode, body: data }));
        });
        req.on('error', reject);
        if (payload !== null) req.write(payload);
        req.end();
    });
}

test('web UI serves the frontend and runs engine reviews over HTTP', async t => {
    const port = 18109;
    const child = spawn(executable, ['--host', '127.0.0.1', '--port', String(port)]);
    t.after(() => child.kill());
    let serverErr = '';
    child.stderr.on('data', d => { serverErr += d; });
    child.on('exit', code => { if (code !== null) serverErr += `\nexit=${code}`; });

    // Wait until the server answers the status endpoint.
    await new Promise(r => setTimeout(r, 800));
    const statusProbe = await request(port, '/api/status');
    assert.ok(statusProbe.status === 200, `status probe failed: ${statusProbe.status}: ${serverErr}`);

    // The index page and static assets are served.
    const indexRes = await request(port, '/');
    assert.equal(indexRes.status, 200);
    assert.match(indexRes.body, /Zibra Review/);
    const css = await request(port, '/static/style.css');
    assert.equal(css.status, 200);

    // Engine review returns the expected priority-ordered findings.
    const review = JSON.parse((await request(port, '/api/review', {
        language: 'c', mode: 'agentic', source: 'int bad(void){char *p=malloc(10);return 0;}', path: null,
    }, 'POST')).body);
    const ruleNames = new Set(review.findings.map(f => f.rule));
    for (const rule of ['allocation', 'assertions', 'explicit_integer']) {
        assert.ok(ruleNames.has(rule), `missing ${rule}`);
    }
    assert.equal(review.findings[0].category, 'memory');

    // Human mode always keeps a bounded batch (at most ten findings).
    const human = JSON.parse((await request(port, '/api/review', {
        language: 'zig', mode: 'human', source: 'pub fn f(){var a=1;}', path: null,
    }, 'POST')).body);
    assert.ok(human.findings.length >= 1 && human.findings.length <= 10);

    // Missing source is an error, not a silent empty review.
    const bad = await request(port, '/api/review', { language: 'c', mode: 'agentic', path: null }, 'POST');
    assert.ok(bad.status >= 400, `expected error status, got ${bad.status}: ${serverErr}`);
    assert.match(bad.body, /\{\s*"error"/);
});

function waitUp(child, port) {
    return new Promise((resolve, reject) => {
        const deadline = Date.now() + 15000;
        const attempt = async () => {
            if (child.exitCode !== null) return reject(new Error(`server exited early: ${childErr(child)}`));
            try {
                const res = await request(port, '/api/status');
                if (res.status === 200 && /"ok":true/.test(res.body)) return resolve();
            } catch {}
            if (Date.now() > deadline) return reject(new Error('server did not start'));
            await new Promise(r => setTimeout(r, 200));
            await attempt();
        };
        attempt();
    });
}

function childErr(child) { return child.exitCode !== null ? `exit=${child.exitCode}` : ''; }