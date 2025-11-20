import * as vscode from 'vscode';

export function activate(context: vscode.ExtensionContext) {
    console.log('Harbor extension is now active!');

    // Register a command
    const disposable = vscode.commands.registerCommand('harbor.helloWorld', () => {
        vscode.window.showInformationMessage('Hello World from Harbor!');
    });

    context.subscriptions.push(disposable);
}

export function deactivate() {
    console.log('Harbor extension is now deactivated!');
}


