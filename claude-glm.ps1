# Claude GLM - Routes Claude Code to Z.ai's GLM endpoint
# Usage: .\claude-glm.ps1 [args to pass to claude]

$key = $env:ZAI_API_KEY
if (-not $key) {
    $key = [Environment]::GetEnvironmentVariable('ZAI_API_KEY','User')
}

if (-not $key) {
    Write-Host "ZAI_API_KEY is not set. Set it once with:" -ForegroundColor Red
    Write-Host "  [Environment]::SetEnvironmentVariable('ZAI_API_KEY','<your-key>','User')" -ForegroundColor Yellow
    exit 1
}

# Snapshot any existing values so we can restore them afterward
$old = @{
    Base = $env:ANTHROPIC_BASE_URL
    Tok  = $env:ANTHROPIC_AUTH_TOKEN
    Key  = $env:ANTHROPIC_API_KEY
}

$env:ANTHROPIC_BASE_URL   = 'https://api.z.ai/api/anthropic'
$env:ANTHROPIC_AUTH_TOKEN = $key
Remove-Item Env:\ANTHROPIC_API_KEY -ErrorAction SilentlyContinue

try {
    claude @args
} finally {
    if ($old.Base) {
        $env:ANTHROPIC_BASE_URL = $old.Base
    } else {
        Remove-Item Env:\ANTHROPIC_BASE_URL -ErrorAction SilentlyContinue
    }

    if ($old.Tok) {
        $env:ANTHROPIC_AUTH_TOKEN = $old.Tok
    } else {
        Remove-Item Env:\ANTHROPIC_AUTH_TOKEN -ErrorAction SilentlyContinue
    }

    if ($old.Key) {
        $env:ANTHROPIC_API_KEY = $old.Key
    }
}
