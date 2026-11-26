// SPDX-License-Identifier: Apache-2.0
'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawn, execFile } = require('node:child_process');
const { promisify } = require('node:util');
const path = require('node:path');
const fs = require('node:fs');
const os = require('node:os');
const { Connection } = require('../../integrations/vscode/protocol');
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
// The server reviews the languages `src/lang/registry.zig` describes; `c` is
// the first one and yields exactly one candidate per `source()` line.
const uri = 'file:///unsaved/review.c';
function source(start, end) {
    return Array.from({ length: end - start }, (_, i) => `int value_${i + start};`).join('\n');
}
function open(client, text, file = uri, languageId = 'c') {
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
// One fixture per registry language: every language the registry describes has
// exactly one fixture here, so a descriptor without a fixture fails the test.
const fixtureLanguages = {
    c: 'c', cpp: 'cpp', m: 'objective-c', zig: 'zig', adb: 'ada', odin: 'odin',
    rs: 'rust', go: 'go', d: 'd', java: 'java', cs: 'csharp', kt: 'kotlin',
    swift: 'swift', js: 'javascript', ts: 'typescript', py: 'python',
};
test('every language is reviewed by the engine with its expected findings', async t => {
    const { client, diagnostics, status } = await session(t, 'agentic');
    const directory = path.join(__dirname, 'fixtures');
    const reviewed = fs.readdirSync(directory).sort()
        .filter(name => fixtureLanguages[path.extname(name).slice(1)]);
    assert.deepEqual(reviewed.map(name => fixtureLanguages[path.extname(name).slice(1)]).sort(),
        Object.values(fixtureLanguages).sort());
    for (const name of reviewed) {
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
    // Manual memory management reports the rule; ownership, reference counting
    // and garbage collection do not. Objective-C counts references manually
    // and still calls malloc/free, so it reports.
    const cases = { c: true, 'objective-c': true, zig: true, odin: true,
        rust: false, go: false, d: false, java: false, csharp: false,
        kotlin: false, swift: false, python: false };
    const sources = {
        zig: 'const p = a.alloc(u8, 1);\n',
        odin: 'p := make([]u8, 16)\n',
    };
    for (const [language, reported] of Object.entries(cases)) {
        const file = `file:///exempt/${language}`;
        open(client, sources[language] || text, file, language);
        assert.equal((await status()).complete, true);
        const codes = diagnostics.get(file).diagnostics.map(item => item.code);
        assert.equal(codes.includes('allocation'), reported, language);
    }
});

// The registry is the one language list. The seven languages it now describes
// (Objective-C, Zig, Odin, D, C#, Kotlin, Swift) are reviewed again, with the
// findings their fixtures expect; a languageId no descriptor answers is still
// reported to the client as an error: never guessed, never reviewed as C.
test('the restored languages are reviewed, not ignored', async t => {
    const { client, diagnostics, status, notifications } = await session(t, 'agentic');
    const restored = { 'objc.m': 'objective-c', 'zig.zig': 'zig', 'odin.odin': 'odin',
        'd.d': 'd', 'csharp.cs': 'csharp', 'kotlin.kt': 'kotlin', 'swift.swift': 'swift' };
    for (const [name, languageId] of Object.entries(restored)) {
        notifications.length = 0;
        const file = `file:///fixtures/${name}`;
        const text = fs.readFileSync(path.join(__dirname, 'fixtures', name), 'utf8');
        open(client, text, file, languageId);
        assert.equal((await status()).complete, true, name);
        const found = diagnostics.get(file);
        assert.ok(found, `${name} was reviewed`);
        assert.ok(found.diagnostics.length > 0, `${name} reported findings`);
        assert.ok(!notifications.some(n => n.method === 'window/logMessage' &&
            n.params.message === 'UnsupportedLanguage'), `${name} is supported`);
    }
});

test('a language outside the registry is still reported, not reviewed', async t => {
    const { client, diagnostics, status, notifications } = await session(t, 'agentic');
    for (const languageId of ['cobol', 'fortran', 'plain text']) {
        notifications.length = 0;
        const file = `file:///fixtures/${encodeURIComponent(languageId)}.src`;
        open(client, 'x\n', file, languageId);
        await status(); // A round trip proves the didOpen notification was handled.
        assert.equal(diagnostics.get(file), undefined, languageId);
        assert.ok(notifications.some(n => n.method === 'window/logMessage' &&
            n.params.type === 1 && n.params.message === 'UnsupportedLanguage'), languageId);
    }
    // Still alive and reviewing what the registry does describe.
    open(client, 'int value;\n', 'file:///fixtures/late.c', 'c');
    assert.equal((await status()).complete, true);
});

// Advisories are reported next to results, at the lowest severity, and never
// in place of findings: Java keeps both of its diagnostics and gains one
// `window/showMessage` type 3 (Info).
test('a Java review carries the GC advisory beside its findings', async t => {
    const { client, diagnostics, notifications } = await session(t, 'agentic');
    notifications.length = 0;
    const file = 'file:///advisory/Example.java';
    open(client, 'class Example {\n  void f() { while (1) {} }\n}\n', file, 'java');
    await client.request('zibra/status', {});
    assert.ok(diagnostics.get(file).diagnostics.length >= 1);
    const advisory = notifications.find(n => n.method === 'window/showMessage');
    assert.equal(advisory.params.type, 3);
    assert.match(advisory.params.message, /^zibra advisory \(java\): gc-memory-rules -- /);
    // Once per document per session, not once per publish.
    notifications.length = 0;
    await client.request('workspace/executeCommand', { command: 'zibra.review' });
    assert.ok(!notifications.some(n => n.method === 'window/showMessage'));
});

test('zibra/languages is the registry list, advisories included', async t => {
    const { client } = await session(t);
    const languages = await client.request('zibra/languages', {});
    const names = languages.map(language => language.name);
    // Registry order; the seven restored languages sit beside their families.
    assert.deepEqual(names, ['c', 'c++', 'objective-c', 'ada', 'java', 'python',
        'rust', 'go', 'zig', 'odin', 'd', 'csharp', 'kotlin', 'swift',
        'javascript', 'typescript', 'json', 'plain']);
    const java = languages.find(language => language.name === 'java');
    assert.equal(java.advisories[0].label, 'gc-memory-rules');
    assert.ok(java.extensions.includes('java'));
    assert.ok(languages.find(language => language.name === 'c++').extensions.includes('cpp'));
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
        // `.c`: the C script reports one `explicit_integer` per declared `int`,
    // which is what this test counts; `.zig` is now reviewed as Zig.
    const file = path.join(directory, 'space ; % é.c');
        const text = source(0, 25);
        fs.writeFileSync(file, text);
        const result = await promisify(execFile)(executable, ['--review', file, '--mode', 'agentic']);
        const review = JSON.parse(result.stdout);
        assert.equal(review.findings.length, 25);
        assert.ok(review.findings[0].uri.includes('space%20%3B%20%25%20%C3%A9.c'));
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
