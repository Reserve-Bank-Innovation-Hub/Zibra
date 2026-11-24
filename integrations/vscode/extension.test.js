// SPDX-License-Identifier: Apache-2.0
'use strict';
// Exercises the adapter against the real server with an in-memory VS Code host API.
// This does not replace an extension-host or desktop UI test.
const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');
const path = require('node:path');
const { setTimeout: delay } = require('node:timers/promises');

test('VS Code adapter publishes diagnostics, switches modes and sends unsaved edits', async t => {
    const handlers = new Map();
    const commands = new Map();
    const diagnostics = new Map();
    const errors = [];
    const disposable = { dispose() {} };
    const configuration = {
        mode: 'human', serverPath: path.resolve(__dirname, '../../zig-out/bin/zibra-lsp'),
    };
    const uri = 'file:///editor/fixture.zig';
    const make_source = start => Array.from({ length: 25 - start }, (_, index) =>
        `const v_${index + start} = allocator.alloc(u8, ${index + start + 1});`).join('\n');
    let source = make_source(0);
    const document = {
        uri: { scheme: 'file', toString: () => uri }, languageId: 'zig',
        version: 1, getText: () => source,
    };
    const subscribe = name => callback => { handlers.set(name, callback); return disposable; };
    const vscode = {
        ConfigurationTarget: { Global: 1 }, StatusBarAlignment: { Left: 1 },
        DiagnosticSeverity: { Warning: 1 }, Uri: { parse: value => value },
        Range: class { constructor(...value) { this.value = value; } },
        Diagnostic: class { constructor(range, message) { Object.assign(this, { range, message }); } },
        commands: { registerCommand(name, callback) { commands.set(name, callback); return disposable; } },
        languages: { createDiagnosticCollection: () => ({ ...disposable,
            set: (key, value) => diagnostics.set(key, value), clear: () => diagnostics.clear(),
        }) },
        window: {
            createOutputChannel: () => ({ ...disposable, append() {}, appendLine() {} }),
            createStatusBarItem: () => ({ ...disposable, show() {} }),
            showErrorMessage: message => errors.push(message),
        },
        workspace: {
            isTrusted: true, textDocuments: [document],
            getConfiguration: () => ({
                get: name => configuration[name],
                update: async (name, value) => {
                    configuration[name] = value;
                    await handlers.get('configuration')({ affectsConfiguration: () => true });
                },
            }),
            onDidOpenTextDocument: subscribe('open'),
            onDidChangeTextDocument: subscribe('change'),
            onDidSaveTextDocument: subscribe('save'),
            onDidCloseTextDocument: subscribe('close'),
            onDidChangeConfiguration: subscribe('configuration'),
        },
    };
    const original_load = Module._load;
    Module._load = function(name, ...args) {
        return name === 'vscode' ? vscode : original_load.call(this, name, ...args);
    };
    let extension;
    try { extension = require('./extension'); } finally { Module._load = original_load; }
    t.after(() => extension.deactivate());
    await extension.activate({ subscriptions: [], asAbsolutePath: value => path.join(__dirname, value) });
    const count = async expected => {
        for (let attempt = 0; attempt < 500; attempt++) {
            if (diagnostics.get(uri)?.length === expected) return;
            if (errors.length) assert.fail(errors.join('\n'));
            await delay(20);
        }
        assert.equal(diagnostics.get(uri)?.length, expected);
    };
    await count(10);
    await commands.get('zibra.agentic')();
    await count(25);
    await commands.get('zibra.human')();
    await count(10);
    source = make_source(1);
    document.version = 2;
    await handlers.get('change')({ document });
    await count(9);
    await commands.get('zibra.restart')();
    await count(10);
    assert.deepEqual(errors, []);
});
