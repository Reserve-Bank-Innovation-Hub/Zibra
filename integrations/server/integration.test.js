// SPDX-License-Identifier: Apache-2.0
'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawn, execFile } = require('node:child_process');
const { promisify } = require('node:util');
const path = require('node:path');
const fs = require('node:fs');
const os = require('node:os');
const { Connection } = require('../vscode/protocol');
const executable = path.resolve(__dirname, '../../zig-out/bin/zibra-lsp');

async function session(t, mode = 'human', args = []) {
    const child = spawn(executable, ['--stdio', ...args]);
    const client = new Connection(child);
    const notifications = [];
    const diagnostics = new Map();
    client.on('notification', (method, params) => {
        notifications.push({ method, params });
        if (method === 'textDocument/publishDiagnostics') diagnostics.set(params.uri, params);
    });
    client.on('failure', () => {});
    t.after(() => client.stop());
    const initialized = await client.request('initialize', {
        capabilities: {}, initializationOptions: { mode },
    });
    assert.equal(initialized.capabilities.positionEncoding, 'utf-16');
    client.notify('initialized', {});
    const status = () => client.request('zibra/status', {});
    return { client, diagnostics, notifications, status };
}
const uri = 'file:///unsaved/review.zig';
function source(start, end) {
    return Array.from({ length: end - start }, (_, i) =>
        `const value_${i + start} = allocator.alloc(u8, ${i + start + 1});`).join('\n');
}
function open(client, text, file = uri, languageId = 'zig') {
    client.notify('textDocument/didOpen', {
        textDocument: { uri: file, text, version: 1, languageId },
    });
}
function change(client, text, version) {
    client.notify('textDocument/didChange', {
        textDocument: { uri, version }, contentChanges: [{ text }],
    });
}

test('real LSP keeps a shrinking batch, advances only when cleared, and exposes all', async t => {
    const { client, diagnostics, status } = await session(t);
    open(client, source(0, 25));
    assert.deepEqual(await status(), { mode: 'human', total: 25, visible: 10, complete: true });
    assert.equal(diagnostics.get(uri).diagnostics.length, 10);
    change(client, source(1, 25), 2);
    assert.equal((await status()).visible, 9);
    assert.equal(diagnostics.get(uri).diagnostics.length, 9);
    change(client, source(10, 25), 3);
    assert.equal((await status()).visible, 10);
    assert.equal(diagnostics.get(uri).diagnostics[0].range.start.line, 0);
    await client.request('zibra/setMode', { mode: 'agentic' });
    assert.equal((await status()).visible, 15);
    assert.equal(diagnostics.get(uri).diagnostics.length, 15);
    change(client, '', 2); // Stale changes cannot erase the current version's findings.
    assert.equal((await status()).total, 15);
    await assert.rejects(client.request('zibra/setMode', { mode: 'typo' }), /InvalidMode/);
    await assert.rejects(client.request('noSuchMethod', {}), /Method not found/);
});

test('C and C++ review use the engine and order memory before other categories', async t => {
    const { client, diagnostics, status } = await session(t, 'agentic');
    const text = 'int recurse(int n) { return recurse(n); }\n' +
        'void allocate(void) { malloc(8); free(0); }\n' +
        'void forever(void) { while (1) {} }\n';
    for (const language of ['c', 'cpp']) {
        const file = `file:///unsaved/example.${language}`;
        open(client, text, file, language);
        assert.equal((await status()).complete, true);
        const items = diagnostics.get(file).diagnostics;
        const codes = new Set(items.map(item => item.code));
        for (const code of ['allocation', 'assertions', 'loop_bound', 'explicit_integer', 'recursion']) {
            assert.ok(codes.has(code), `${language}: missing ${code}`);
        }
        assert.equal(items[0].data.category, 'memory');
        const priorities = items.map(item => item.data.priority);
        assert.deepEqual(priorities, priorities.toSorted((a, b) => a - b));
    }
});

test('analysis failure reports incomplete, keeps old versions, and recovers', async t => {
    const { client, diagnostics, status, notifications } = await session(t);
    open(client, source(0, 25));
    await status();
    change(client, '// ' + 'x'.repeat(1024 * 1024), 2);
    assert.equal((await status()).complete, false);
    assert.ok(notifications.some(n => n.params.message === 'SourceTooLarge'));
    assert.equal(diagnostics.get(uri).version, 1);
    change(client, source(1, 25), 3);
    assert.equal((await status()).complete, true);
    assert.equal(diagnostics.get(uri).version, 3);
    assert.equal(diagnostics.get(uri).diagnostics.length, 9);
});

// Each fixture line ending in `expect: rule ...` lists the rules reported for that
// line; every other line reports none. Line width is checked separately. A
// `known-gap: rule ...` line records findings the engine's token map currently
// misses; the test requires them to stay absent so a change is noticed.
const fixtureLanguages = {
    c: 'c', cpp: 'cpp', m: 'objective-c', zig: 'zig', adb: 'ada', odin: 'odin', rs: 'rust',
    go: 'go', d: 'd', java: 'java', cs: 'csharp', kt: 'kotlin', swift: 'swift',
    js: 'javascript', ts: 'typescript', py: 'python',
};
test('every language is reviewed by the engine with its expected findings', async t => {
    const { client, diagnostics, status } = await session(t, 'agentic');
    const directory = path.join(__dirname, 'fixtures');
    const names = fs.readdirSync(directory).sort();
    assert.deepEqual(names.map(name => fixtureLanguages[path.extname(name).slice(1)]).sort(),
        Object.values(fixtureLanguages).sort());
    for (const name of names) {
        const text = fs.readFileSync(path.join(directory, name), 'utf8');
        const expected = [];
        const gaps = [];
        text.split('\n').forEach((line, index) => {
            const match = /(expect|known-gap): ([a-z_ ]+)$/.exec(line);
            if (!match || line.includes('Each `expect:`')) return;
            for (const rule of match[2].split(' '))
                (match[1] === 'expect' ? expected : gaps).push(`${index}:${rule}`);
        });
        const file = `file:///fixtures/${name}`;
        open(client, text, file, fixtureLanguages[path.extname(name).slice(1)]);
        assert.equal((await status()).complete, true, name);
        const actual = diagnostics.get(file).diagnostics
            .filter(item => item.code !== 'line_width')
            .map(item => `${item.range.start.line}:${item.code}`);
        assert.deepEqual([...new Set(actual)].sort(), expected.sort(), name);
        for (const gap of gaps) assert.ok(!actual.includes(gap), `${name}: ${gap} now reported`);
    }
});

test('garbage-collected languages and Rust are exempt from static-allocation review', async t => {
    const { client, diagnostics, status } = await session(t, 'agentic');
    const text = 'void f(void) { char *p = malloc(8); free(p); }\n';
    const cases = { c: true, zig: false, rust: false, go: false, java: false, python: false };
    for (const [language, reported] of Object.entries(cases)) {
        const file = `file:///exempt/${language}`;
        open(client, language === 'zig' ? 'const p = a.alloc(u8, 1);\n' : text, file, language);
        assert.equal((await status()).complete, true);
        const codes = diagnostics.get(file).diagnostics.map(item => item.code);
        assert.equal(codes.includes('allocation'), reported || language === 'zig', language);
    }
});

test('diagnostics use UTF-16 and one batch across documents; closing is not fixing', async t => {
    const { client, diagnostics, status } = await session(t);
    open(client, source(0, 12));
    const other = 'file:///unsaved/other.zig';
    open(client, '// ' + '😀'.repeat(101), other);
    assert.equal((await status()).visible, 10);
    client.notify('textDocument/didClose', { textDocument: { uri } });
    assert.equal((await status()).visible, 10);
    await client.request('zibra/setMode', { mode: 'agentic' });
    assert.equal((await status()).total, 13);
    assert.equal(diagnostics.get(other).diagnostics[0].range.end.character, 205);
});

test('CLI handles encoded paths without changing source and agentic returns every finding', async () => {
    const directory = fs.mkdtempSync(path.join(os.tmpdir(), 'zibra-cli-test-'));
    try {
        const file = path.join(directory, 'space ; % é.zig');
        const text = source(0, 25);
        fs.writeFileSync(file, text);
        const result = await promisify(execFile)(executable, ['--review', file, '--mode', 'agentic']);
        const review = JSON.parse(result.stdout);
        assert.equal(review.findings.length, 25);
        assert.ok(review.findings[0].uri.includes('space%20%3B%20%25%20%C3%A9.zig'));
        assert.equal(fs.readFileSync(file, 'utf8'), text);
    } finally { fs.rmSync(directory, { recursive: true }); }
});

test('source and finding capacity failures are explicit, not truncated agentic success', async t => {
    const { client, status, notifications } = await session(t, 'agentic');
    open(client, source(0, 2));
    await status();
    change(client, '// ' + 'x'.repeat(1024 * 1024), 2);
    assert.equal((await status()).complete, false);
    assert.ok(notifications.some(n => n.params.message === 'SourceTooLarge'));
    change(client, source(0, 16385), 3);
    assert.equal((await status()).complete, false);
    assert.ok(notifications.some(n => n.params.message === 'FindingCapacityExceeded'));
    change(client, '', 4);
    assert.deepEqual(await status(), { mode: 'agentic', total: 0, visible: 0, complete: true });
});

test('missing backend reports an analysis error, not a clean C review', async t => {
    const { client, status, notifications } = await session(t, 'agentic', [
        '--engine', '/zibra-test-does-not-exist/engine',
    ]);
    open(client, 'void bad(void) { malloc(8); }', 'file:///failure.c', 'c');
    assert.equal((await status()).complete, false);
    assert.ok(notifications.some(n => n.method === 'window/logMessage' && n.params.type === 1));
});
