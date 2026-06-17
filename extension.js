const vscode = require('vscode');
const path = require('path');
const fs = require('fs');

function activate(context) {
    const disposable = vscode.commands.registerCommand('claudeGlm.open', async () => {
        // Get the current workspace folder
        const workspaceFolder = vscode.workspace.workspaceFolders?.[0]?.uri?.fsPath;
        if (!workspaceFolder) {
            vscode.window.showErrorMessage('No workspace folder found');
            return;
        }

        // Path to the claude-glm.ps1 script
        const scriptPath = path.join(__dirname, 'claude-glm.ps1');

        if (!fs.existsSync(scriptPath)) {
            vscode.window.showErrorMessage(`claude-glm.ps1 not found at ${scriptPath}`);
            return;
        }

        // Create a new terminal in the second view column (if available)
        const terminal = vscode.window.createTerminal({
            name: 'Claude GLM',
            cwd: workspaceFolder,
            iconPath: vscode.Uri.joinPath(context.extensionUri, 'resources', 'green-icon.svg'),
            isTransient: false
        });

        // Show the terminal
        terminal.show();

        // Wait for PowerShell to be ready, then execute the script
        setTimeout(() => {
            // Execute the claude-glm.ps1 script
            terminal.sendText(`& "${scriptPath.replace(/\\/g, '\\\\')}"`);
        }, 500);
    });

    context.subscriptions.push(disposable);
}

function deactivate() {}

module.exports = {
    activate,
    deactivate
};
