// SPDX-License-Identifier: Apache-2.0
'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawn } = require('node:child_process');
const http = require('node:http');
const path = require('node:path');
const fs = require('node:fs');

const executable = path.resolve(__dirname, '../zig-out/bin/zibra-web');
const fixture = path.resolve(__dirname, 'fixtures/parity.c');
const fixtureLines = fs.readFileSync(fixture, 'utf8').replace(/\n$/, '').split('\n').length;
const port = 18409;

// A tiny client that opens a fresh connection per request with `Connection:
// close`, so undici-style connection pooling never hands the server a stale
// socket while it is still draining the previous keep-alive response.
function request(target, body, method = 'GET', contentType = 'application/json') {
    return new Promise((resolve, reject) => {
        const payload = body === undefined || body === null
            ? null
            : (typeof body === 'string' ? body : JSON.stringify(body));
        const req = http.request({
            host: '127.0.0.1',
            port,
            path: target,
            method,
            headers: {
                connection: 'close',
                ...(payload === null ? {} : {
                    'content-length': Buffer.byteLength(payload),
                    'content-type': contentType,
                }),
            },
        }, res => {
            let data = '';
            res.on('data', chunk => data += chunk);
            res.on('end', () => resolve({ status: res.statusCode, body: data, headers: res.headers }));
        });
        req.on('error', reject);
        if (payload !== null) req.write(payload);
        req.end();
    });
}

async function json(target, body, method = 'GET') {
    const res = await request(target, body, method);
    let parsed = null;
    try {
        parsed = JSON.parse(res.body);
    } catch {
        parsed = null;
    }
    return { ...res, json: parsed };
}

async function waitUp(child, log) {
    const deadline = Date.now() + 15000;
    while (Date.now() < deadline) {
        if (child.exitCode !== null) throw new Error('server exited early: ' + log());
        try {
            const res = await request('/api/status');
            if (res.status === 200 && /"ok":true/.test(res.body)) return;
        } catch {}
        await new Promise(resolve => setTimeout(resolve, 100));
    }
    throw new Error('server did not start: ' + log());
}

test('web UI reaches parity with the Cobra Tk GUI', async t => {
    assert.ok(fs.existsSync(fixture), 'fixture is missing: ' + fixture);
    const child = spawn(executable, ['--host', '127.0.0.1', '--port', String(port)]);
    let log = '';
    child.stdout.on('data', data => { log += data; });
    child.stderr.on('data', data => { log += data; });
    child.on('exit', code => { log += `\nexit=${code}`; });
    t.after(() => child.kill());
    await waitUp(child, () => log);

    // ------------------------------------------------------------- frontend
    await t.test('serves the embedded front end and docs links', async () => {
        const index = await request('/');
        assert.equal(index.status, 200);
        assert.match(index.body, /Zibra Review/);
        assert.match(index.body, /Feature map/);
        assert.match(index.body, /api\/export\/results/);
        assert.match(index.body, /advisory-banner/);
        const css = await request('/static/style.css');
        assert.equal(css.status, 200);
        assert.match(css.headers['content-type'], /text\/css/);
        const js = await request('/static/app.js');
        assert.equal(js.status, 200);
        assert.match(js.headers['content-type'], /javascript/);
        const docs = await json('/api/docs');
        assert.equal(docs.status, 200);
        assert.equal(docs.json.manual, 'https://spinroot.com/cobra/manual.html');
        assert.match(docs.json.tutorial, /Tutorial_July_2019\.pdf$/);
        assert.equal(docs.json.icobra, 'https://spinroot.com/cobra/icobra.html');
        const status = await json('/api/status');
        assert.equal(status.status, 200);
        assert.equal(status.json.ok, true);
        assert.deepEqual(status.json.advisories, []);
    });

    // ---------------------------------------------------------------- files
    await t.test('opens, lists, pastes and uploads source files', async () => {
        const opened = await json('/api/files/open', { path: fixture }, 'POST');
        assert.equal(opened.status, 200);
        assert.equal(opened.json.name, 'parity.c');
        assert.equal(opened.json.language, 'c');
        assert.equal(opened.json.origin, 'opened');
        assert.equal(opened.json.lines, fixtureLines);

        const missing = await json('/api/files/open', { path: '/no/such/parity.c' }, 'POST');
        assert.equal(missing.status, 400);
        assert.ok(missing.json.error);

        const list = await json('/api/files');
        assert.equal(list.status, 200);
        const entry = list.json.files.find(file => file.name === 'parity.c');
        assert.ok(entry);
        assert.equal(entry.path, fixture);

        const pasted = await json('/api/files', {
            name: 'pasted.c', source: 'int f(void){return 0;}\n', origin: 'pasted',
        }, 'POST');
        assert.equal(pasted.status, 200);
        assert.equal(pasted.json.origin, 'pasted');
        assert.equal(pasted.json.lines, 1);

        const uploaded = await json('/api/files?name=uploaded.c',
            'int g(void){return 1;}\n', 'POST', 'text/plain');
        assert.equal(uploaded.status, 200);
        assert.equal(uploaded.json.origin, 'uploaded');
        assert.equal(uploaded.json.name, 'uploaded.c');

        const badName = await json('/api/files', { name: '../x.c', source: 'int x;' }, 'POST');
        assert.equal(badName.status, 400);

        // Language labels and detection come from src/lang/registry.zig: a
        // registry language the web never names is labelled from its extension.
        const zig = await json('/api/files', {
            name: 'probe.zig', source: 'const answer: u8 = 42;\n', origin: 'pasted',
        }, 'POST');
        assert.equal(zig.status, 200);
        assert.equal(zig.json.language, 'zig');

        // The fixture is current again for the analysis tests below.
        const reopen = await json('/api/files/open', { path: fixture }, 'POST');
        assert.equal(reopen.status, 200);

        // Status reports the current file's language and its advisories; the
        // C descriptor in src/lang/c.zig carries one.
        const status = await json('/api/status');
        assert.equal(status.json.language, 'c');
        assert.ok(status.json.advisories.some(entry => entry.label === 'manual-memory'));
        const source = await json('/api/source?name=parity.c');
        assert.deepEqual(source.json.advisories, status.json.advisories);
    });

    await t.test('keeps the original /api/load helper and index alias', async () => {
        const loaded = await json('/api/load?path=' + encodeURIComponent(fixture));
        assert.equal(loaded.status, 200);
        assert.equal(loaded.json.language, 'c');
        assert.match(loaded.json.source, /parity_add/);
        const missing = await json('/api/load?path=' + encodeURIComponent('/no/such.c'));
        assert.equal(missing.status, 400);
        const alias = await request('/index.html');
        assert.equal(alias.status, 200);
        assert.match(alias.body, /Zibra Review/);
    });

    // --------------------------------------------------------------- source
    await t.test('serves numbered source with a ?line= jump', async () => {
        const source = await json('/api/source?name=parity.c');
        assert.equal(source.status, 200);
        assert.equal(source.json.name, 'parity.c');
        assert.equal(source.json.language, 'c');
        assert.equal(source.json.lines.length, fixtureLines);
        assert.equal(source.json.lines[14].number, 15);
        assert.match(source.json.lines[14].text, /parity_add/);
        assert.equal(source.json.jump, undefined);

        const jump = await json('/api/source?name=parity.c&line=23');
        assert.equal(jump.status, 200);
        assert.equal(jump.json.jump, 23);
        assert.match(jump.json.lines[22].text, /parity_add\(1, 2\)/);

        const outOfRange = await json('/api/source?name=parity.c&line=999');
        assert.equal(outOfRange.status, 400);
        const unknown = await json('/api/source?name=nope.c');
        assert.equal(unknown.status, 404);
    });

    // --------------------------------------------------------------- checks
    const anchors = {
        function_def: { query: 'parity_add', line: 15 },
        function_calls: { query: 'parity_add', line: 23 },
        typedef: { query: 'parity_word', line: 8 },
        macro_def: { query: 'PARITY_MAX', line: 6 },
        struct_union_def: { query: 'parity_point', line: 10 },
        var_decl: { query: 'value', line: 23 },
    };

    await t.test('lists the six predefined checks of the GUI', async () => {
        const checks = await json('/api/checks');
        assert.equal(checks.status, 200);
        assert.deepEqual(
            checks.json.checks.map(check => check.id),
            Object.keys(anchors),
        );
        for (const check of checks.json.checks) {
            assert.ok(check.label.length > 0);
            assert.ok(check.bare.length > 0);
        }
    });

    await t.test('each predefined check finds its known line', async () => {
        for (const [check, anchor] of Object.entries(anchors)) {
            const target = `/api/analyze?check=${check}&query=${encodeURIComponent(anchor.query)}` +
                '&view=json';
            const res = await json(target);
            assert.equal(res.status, 200, `${check}: ${res.body} ${log}`);
            assert.equal(res.json.kind, 'check');
            assert.equal(res.json.view, 'json');
            assert.ok(res.json.matches.length > 0, `${check} found nothing`);
            const lines = res.json.matches.map(match => match.line);
            assert.ok(
                lines.includes(anchor.line),
                `${check}: expected line ${anchor.line}, got ${lines.join(',')}`,
            );
            assert.match(res.json.text, /"line"/);
            assert.ok(res.json.command.length > 0);
        }
    });

    await t.test('the four views render the same analysis', async () => {
        const base = '/api/analyze?check=function_calls&query=parity_add&view=';
        const tokens = await json(base + 'tokens');
        assert.equal(tokens.status, 200);
        assert.ok(tokens.json.text.includes('23'));
        assert.equal(tokens.json.matches[0].line, 23);

        const context = await json(base + 'context');
        assert.equal(context.status, 200);
        assert.ok(context.json.text.includes('parity_add(1, 2)'));
        assert.equal(context.json.matches[0].line, 23);

        const marked = await json(base + 'marked');
        assert.equal(marked.status, 200);
        assert.ok(marked.json.text.includes('parity_add'));

        const viewJson = await json(base + 'json');
        assert.equal(viewJson.status, 200);
        assert.equal(viewJson.json.matches[0].line, 23);
        assert.equal(viewJson.json.matches[0].kind, 'Patterns');
        // The advisory is reported with the results and changes no match.
        assert.ok(viewJson.json.advisories.some(entry => entry.label === 'manual-memory'));
        assert.equal(viewJson.json.matches[0].line, 23);

        const badView = await json(base + 'nonsense');
        assert.equal(badView.status, 400);
        const badCheck = await json('/api/analyze?check=nonsense');
        assert.equal(badCheck.status, 400);
    });

    await t.test('runs arbitrary patterns from the query box', async () => {
        const pattern = 'parity_add ( .* ) \\;';
        const viaQuery = await json(
            '/api/analyze?pattern=' + encodeURIComponent(pattern) + '&view=json',
        );
        assert.equal(viaQuery.status, 200);
        assert.equal(viaQuery.json.kind, 'pattern');
        assert.equal(viaQuery.json.matches[0].line, 23);

        const viaBody = await json('/api/analyze', {
            file: 'parity.c', view: 'context', pattern: 'int parity_main ( void )',
        }, 'POST');
        assert.equal(viaBody.status, 200);
        assert.ok(viaBody.json.text.includes('parity_main'));

        const bad = await json('/api/analyze?pattern=' + encodeURIComponent('a; rm -rf'));
        assert.equal(bad.status, 400);
    });

    // ------------------------------------------------------------- patterns
    await t.test('defines pattern sets from the pattern editor', async () => {
        const calls = await json('/api/patterns', {
            name: 'calls', pattern: 'parity_add ( .* ) \\;', title: 'parity_add calls',
        }, 'POST');
        assert.equal(calls.status, 200);
        assert.equal(calls.json.pattern.name, 'calls');
        assert.match(calls.json.text, /1 pattern/);

        const defs = await json('/api/patterns', {
            name: 'defs', pattern: 'int parity_main ( void )',
        }, 'POST');
        assert.equal(defs.status, 200);

        const bad = await json('/api/patterns', { name: 'bad', pattern: 'a; b' }, 'POST');
        assert.equal(bad.status, 400);
        const badName = await json('/api/patterns', { name: '1x', pattern: 'a' }, 'POST');
        assert.equal(badName.status, 400);

        const list = await json('/api/patterns');
        assert.equal(list.status, 200);
        assert.deepEqual(list.json.patterns.map(set => set.name), ['calls', 'defs']);
    });

    await t.test('applies + - & set operations like do_setop', async () => {
        const union = await json('/api/patterns/apply', {
            target: 'all', lhs: 'calls', rhs: 'defs', op: 'union',
        }, 'POST');
        assert.equal(union.status, 200);
        assert.match(union.json.text, /2 patterns/);

        const difference = await json('/api/patterns/apply', {
            target: 'only_calls', lhs: 'all', rhs: 'defs', op: '-',
        }, 'POST');
        assert.equal(difference.status, 200);
        assert.match(difference.json.text, /1 pattern/);

        const intersection = await json('/api/patterns/apply', {
            target: 'both', lhs: 'calls', rhs: 'defs', op: '&',
        }, 'POST');
        assert.equal(intersection.status, 200);
        assert.match(intersection.json.text, /0 patterns/);

        const unknown = await json('/api/patterns/apply', {
            target: 'x', lhs: 'calls', rhs: 'nope', op: '+',
        }, 'POST');
        assert.equal(unknown.status, 404);
        const badOp = await json('/api/patterns/apply', {
            target: 'x', lhs: 'calls', rhs: 'defs', op: '*',
        }, 'POST');
        assert.equal(badOp.status, 400);

        const list = await json('/api/patterns');
        const both = list.json.patterns.find(set => set.name === 'both');
        assert.ok(both);
        assert.equal(both.origin, 'operation');
        assert.equal(both.title, 'calls&defs');
    });

    await t.test('queries a stored set in the four views', async () => {
        const context = await json('/api/patterns/query?name=calls&view=context');
        assert.equal(context.status, 200);
        assert.equal(context.json.kind, 'set');
        assert.ok(context.json.text.includes('parity_add'));
        assert.equal(context.json.matches[0].line, 23);

        const viewJson = await json('/api/patterns/query?name=calls&view=json');
        assert.equal(viewJson.status, 200);
        assert.equal(viewJson.json.matches[0].line, 23);

        const unknown = await json('/api/patterns/query?name=nope');
        assert.equal(unknown.status, 404);
    });

    await t.test('saves and re-reads pattern sets from a file', async () => {
        const exported = await request('/api/export/patterns');
        assert.equal(exported.status, 200);
        assert.match(exported.headers['content-type'], /text\/plain/);
        assert.match(exported.headers['content-disposition'], /cobra-patterns\.txt/);
        assert.match(exported.body, /^pe calls: parity_add \( \.\* \) \\;/m);
        assert.match(exported.body, /^ps both = calls & defs$/m);
        assert.match(exported.body, /^ps caption calls parity_add calls$/m);

        const loaded = await json('/api/patterns/load', { text: exported.body }, 'POST');
        assert.equal(loaded.status, 200);
        assert.ok(loaded.json.loaded >= 6);

        const pathFile = path.join(require('node:os').tmpdir(), 'zibra-web-patterns.txt');
        fs.writeFileSync(pathFile, exported.body);
        t.after(() => fs.rmSync(pathFile, { force: true }));
        const fromPath = await json('/api/patterns/load', { path: pathFile }, 'POST');
        assert.equal(fromPath.status, 200);

        const bad = await json('/api/patterns/load', { text: 'q all' }, 'POST');
        assert.equal(bad.status, 400);
        const missing = await json('/api/patterns/load', { path: '/no/such.pats' }, 'POST');
        assert.equal(missing.status, 400);

        const deleted = await json('/api/patterns/delete', { name: 'both' }, 'POST');
        assert.equal(deleted.status, 200);
        const notThere = await json('/api/patterns/delete', { name: 'both' }, 'POST');
        assert.equal(notThere.status, 404);
    });

    // --------------------------------------------------- options and exports
    await t.test('toggles the Options.. settings', async () => {
        const initial = await json('/api/options');
        assert.equal(initial.status, 200);
        assert.equal(initial.json.predefined_checks, true);
        assert.equal(initial.json.line_numbers, true);
        assert.equal(initial.json.theme, 'dark');

        const changed = await json('/api/options', {
            predefined_checks: false, line_numbers: false, theme: 'light',
        }, 'POST');
        assert.equal(changed.status, 200);
        assert.equal(changed.json.predefined_checks, false);
        assert.equal(changed.json.line_numbers, false);
        assert.equal(changed.json.theme, 'light');

        const bad = await json('/api/options', { theme: 'sepia' }, 'POST');
        assert.equal(bad.status, 400);

        const restored = await json('/api/options', {
            predefined_checks: true, line_numbers: true, theme: 'dark',
        }, 'POST');
        assert.deepEqual(restored.json, {
            predefined_checks: true, line_numbers: true, theme: 'dark',
        });
    });

    await t.test('saves results and history', async () => {
        const analyze = await json('/api/analyze?check=function_calls&query=parity_add&view=context');
        assert.equal(analyze.status, 200);

        const results = await request('/api/export/results');
        assert.equal(results.status, 200);
        assert.match(results.headers['content-disposition'], /cobra-results\.txt/);
        assert.match(results.body, /parity_add/);

        const history = await request('/api/export/history');
        assert.equal(history.status, 200);
        assert.match(history.body, /pe parity_add \( \.\* \) \\;/);

        const historyJson = await json('/api/history');
        assert.equal(historyJson.status, 200);
        assert.ok(historyJson.json.history.length > 0);

        const stored = await json('/api/results');
        assert.equal(stored.status, 200);
        assert.match(stored.json.text, /parity_add/);
    });

    // ------------------------------------------------------- legacy review API
    await t.test('keeps the editor review API working', async () => {
        const review = await json('/api/review', {
            language: 'c', mode: 'agentic',
            source: 'int bad(void){char *p=malloc(10);return 0;}', path: null,
        }, 'POST');
        assert.equal(review.status, 200);
        const ruleNames = new Set(review.json.findings.map(finding => finding.rule));
        for (const rule of ['allocation', 'assertions', 'explicit_integer']) {
            assert.ok(ruleNames.has(rule), `missing ${rule}`);
        }
        assert.equal(review.json.findings[0].category, 'memory');

        const human = await json('/api/review', {
            language: 'c', mode: 'human', source: 'int f(void){char *p=malloc(8);}', path: null,
        }, 'POST');
        assert.ok(human.json.findings.length >= 1 && human.json.findings.length <= 10);

        const bad = await json('/api/review', { language: 'c', mode: 'agentic', path: null }, 'POST');
        assert.equal(bad.status, 400);
        assert.ok(bad.json.error);
    });

    await t.test('rejects unknown routes and methods', async () => {
        const missing = await json('/api/nope');
        assert.equal(missing.status, 404);
        const wrong = await request('/api/review');
        assert.equal(wrong.status, 405);
        const noBody = await request('/api/files', undefined, 'POST');
        assert.equal(noBody.status, 400);
    });
});
