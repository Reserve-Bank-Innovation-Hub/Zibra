// SPDX-License-Identifier: Apache-2.0
'use strict';
// Language ids reviewed by zibra-lsp; package.json activates on the same ids.
const languages = [
    'c', 'cpp', 'cuda-cpp', 'objective-c', 'objective-cpp', 'zig',
    'ada', 'odin', 'rust', 'go', 'd', 'java',
    'csharp', 'kotlin', 'swift', 'javascript', 'javascriptreact', 'typescript',
    'typescriptreact', 'python',
];
const vscode = require('vscode');
const fs = require('node:fs');
const path = require('node:path');
const { spawn } = require('node:child_process');
const { Connection } = require('./protocol');
let active;

class Review {
    constructor(context) {
        this.context = context;
        this.connection = null;
        this.ready = false;
        this.open = new Set();
        this.timers = new Map();
        this.diagnostics = vscode.languages.createDiagnosticCollection('zibra');
        this.output = vscode.window.createOutputChannel('Zibra');
        this.status = vscode.window.createStatusBarItem(vscode.StatusBarAlignment.Left, 10);
        this.status.command = 'zibra.review';
        context.subscriptions.push(this.diagnostics, this.output, this.status);
    }
    async start() {
        if (!vscode.workspace.isTrusted) return;
        const configured = vscode.workspace.getConfiguration('zibra').get('serverPath');
        const executable = process.platform === 'win32' ? 'zibra-lsp.exe' : 'zibra-lsp';
        const bundled = this.context.asAbsolutePath(path.join('bin', executable));
        if (configured && !path.isAbsolute(configured)) throw new Error('serverPath must be absolute');
        const command = configured || (fs.existsSync(bundled) ? bundled : executable);
        const connection = new Connection(spawn(command, ['--stdio'], {
            stdio: ['pipe', 'pipe', 'pipe'], windowsHide: true,
        }));
        this.connection = connection;
        connection.on('log', line => this.output.append(line));
        connection.on('failure', error => {
            if (this.connection !== connection) return;
            this.ready = false;
            this.diagnostics.clear();
            this.problem(error);
        });
        connection.on('notification', (method, params) => this.notification(method, params));
        await connection.request('initialize', {
            processId: process.pid, rootUri: null,
            capabilities: { general: { positionEncodings: ['utf-16'] } },
            initializationOptions: { mode: this.mode() },
        });
        connection.notify('initialized', {});
        this.ready = true;
        this.status.text = `Zibra: ${this.mode()}`;
        this.status.show();
        for (const document of vscode.workspace.textDocuments) this.open_document(document);
    }
    mode() { return vscode.workspace.getConfiguration('zibra').get('mode', 'human'); }
    supported(document) {
        return languages.includes(document.languageId) &&
            ['file', 'untitled'].includes(document.uri.scheme);
    }
    open_document(document) {
        if (!this.ready || !this.supported(document)) return;
        const uri = document.uri.toString();
        if (this.open.has(uri)) return;
        this.connection.notify('textDocument/didOpen', { textDocument: {
            uri, languageId: document.languageId, version: document.version, text: document.getText(),
        } });
        this.open.add(uri);
    }
    changed(document) {
        if (!this.ready || !this.supported(document)) return;
        const uri = document.uri.toString();
        clearTimeout(this.timers.get(uri));
        this.timers.set(uri, setTimeout(() => {
            this.timers.delete(uri);
            try { this.flush(document); } catch (error) { this.problem(error); }
        }, 200));
    }
    flush(document) {
        const uri = document.uri.toString();
        clearTimeout(this.timers.get(uri));
        this.timers.delete(uri);
        if (!this.ready || !this.supported(document)) return;
        if (!this.open.has(uri)) return this.open_document(document);
        this.connection.notify('textDocument/didChange', {
            textDocument: { uri, version: document.version },
            contentChanges: [{ text: document.getText() }],
        });
    }
    close_document(document) {
        this.flush(document);
        const uri = document.uri.toString();
        if (!this.open.delete(uri) || !this.ready) return;
        this.connection.notify('textDocument/didClose', { textDocument: { uri } });
    }
    notification(method, params) {
        if (method === 'textDocument/publishDiagnostics') {
            const document = vscode.workspace.textDocuments.find(d => d.uri.toString() === params.uri);
            if (document && params.version !== undefined && params.version !== document.version) return;
            const items = params.diagnostics.map(item => {
                const { start, end } = item.range;
                const range = new vscode.Range(start.line, start.character, end.line, end.character);
                const diagnostic = new vscode.Diagnostic(range, item.message,
                    vscode.DiagnosticSeverity.Warning);
                diagnostic.code = item.code;
                diagnostic.source = 'zibra';
                return diagnostic;
            });
            this.diagnostics.set(vscode.Uri.parse(params.uri), items);
        } else if (method === 'zibra/status') {
            this.status.text = `Zibra ${params.mode}: ${params.visible}/${params.total}`;
            this.status.tooltip = params.complete ? 'Review current documents' : 'Analysis incomplete';
        } else if (method === 'window/logMessage' || method === 'window/showMessage') {
            this.output.appendLine(params.message);
            if (params.type === 1) this.problem(new Error(params.message));
        }
    }
    async set_mode(mode) {
        await vscode.workspace.getConfiguration('zibra').update('mode', mode,
            vscode.ConfigurationTarget.Global);
    }
    async review() {
        if (!this.ready) throw new Error('Zibra is not running; use Zibra: Restart Review Server');
        for (const document of vscode.workspace.textDocuments) this.flush(document);
        await this.connection.request('workspace/executeCommand', { command: 'zibra.review' });
    }
    problem(error) {
        this.output.appendLine(error.message);
        this.status.text = 'Zibra: review error';
        this.status.tooltip = error.message;
        this.status.show();
        vscode.window.showErrorMessage(`Zibra: ${error.message}`);
    }
    async stop() {
        this.ready = false;
        for (const timer of this.timers.values()) clearTimeout(timer);
        this.timers.clear();
        this.open.clear();
        const connection = this.connection;
        this.connection = null;
        if (connection) await connection.stop();
    }
}

async function activate(context) {
    active = new Review(context);
    const run = action => (...args) => Promise.resolve().then(() => action(...args))
        .catch(error => active.problem(error));
    for (const mode of ['human', 'agentic']) {
        context.subscriptions.push(vscode.commands.registerCommand(`zibra.${mode}`,
            run(() => active.set_mode(mode))));
    }
    context.subscriptions.push(
        vscode.commands.registerCommand('zibra.review', run(() => active.review())),
        vscode.commands.registerCommand('zibra.restart', run(async () => {
            await active.stop();
            active.diagnostics.clear();
            await active.start();
        })),
        vscode.workspace.onDidOpenTextDocument(run(d => active.open_document(d))),
        vscode.workspace.onDidChangeTextDocument(run(e => active.changed(e.document))),
        vscode.workspace.onDidSaveTextDocument(run(d => active.flush(d))),
        vscode.workspace.onDidCloseTextDocument(run(d => active.close_document(d))),
        vscode.workspace.onDidChangeConfiguration(run(e => {
            if (e.affectsConfiguration('zibra.mode') && active.ready) {
                active.connection.notify('workspace/didChangeConfiguration', {
                    settings: { zibra: { mode: active.mode() } },
                });
            }
        })),
    );
    await run(() => active.start())();
}
async function deactivate() { if (active) await active.stop(); }
module.exports = { activate, deactivate };
