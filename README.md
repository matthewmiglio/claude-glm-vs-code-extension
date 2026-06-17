# Claude GLM Button for VS Code

A VS Code extension that adds a green button next to the Claude Code button. When clicked, it opens a terminal and runs `claude-glm`, which routes Claude Code to Z.ai's GLM endpoint.

## Features

- Green button in the editor title bar (next to the orange Claude button)
- Opens a terminal and executes `claude-glm.ps1`
- Keyboard shortcut: `Ctrl+Shift+Alt+C` (Windows/Linux) or `Cmd+Shift+Alt+C` (Mac)

## Installation

1. Copy this entire folder to your VS Code extensions directory:
   ```
   %USERPROFILE%\.vscode\extensions\claude-glm-button
   ```

2. Reload VS Code (`Ctrl+Shift+P` → "Developer: Reload Window")

## Requirements

- `ZAI_API_KEY` environment variable must be set (User or Machine level)
- Claude Code CLI must be installed and available in PATH

## How It Works

The `claude-glm.ps1` script:
1. Reads `ZAI_API_KEY` from environment
2. Temporarily overrides `ANTHROPIC_BASE_URL` to point to `https://api.z.ai/api/anthropic`
3. Sets `ANTHROPIC_AUTH_TOKEN` to your Z.ai key
4. Runs `claude` with all arguments passed through
5. Restores original environment values in a `finally` block

## Files

- `package.json` - Extension manifest
- `extension.js` - Main extension logic
- `claude-glm.ps1` - PowerShell script that routes to GLM endpoint
- `resources/green-icon.svg` - Green icon for the button

## Usage

Click the green button in the editor title bar to launch Claude GLM in a terminal.

## Setting ZAI_API_KEY (one time)

```powershell
[Environment]::SetEnvironmentVariable('ZAI_API_KEY','<your-key>','User')
```

Then restart your terminal/VS Code.
