# Installs the three starter design skills from this list into the current project:
#   1. taste-skill   (Leonxlnx/taste-skill)   - art direction before building
#   2. emil's skills (emilkowalski/skills)    - motion: easing and duration
#   3. impeccable    (pbakaus/impeccable)     - critique and polish existing pages
#
# Usage (from your project root, Windows PowerShell):
#   .\install.ps1                    # Claude Code, current project
#   .\install.ps1 -Agent codex       # another agent: codex, cursor, opencode, github-copilot
#   .\install.ps1 -Global            # install for every project instead of this one
#
# Needs Node.js 18 or later.
param(
    [string]$Agent = "claude-code",
    [switch]$Global
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
    Write-Error "npx not found. Install Node.js 18 or later first: https://nodejs.org"
    exit 1
}

$skillsScope = @()
$impeccableScope = "--project"
if ($Global) {
    $skillsScope = @("--global")
    $impeccableScope = "--global"
}

function Invoke-Step {
    param([string]$Label, [string[]]$Arguments)
    Write-Host "==> $Label"
    & npx @Arguments
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Step failed: $Label"
        exit $LASTEXITCODE
    }
}

Invoke-Step "[1/3] taste-skill (agent: $Agent)" (@("-y", "skills@latest", "add", "Leonxlnx/taste-skill", "--skill", "design-taste-frontend", "--agent", $Agent, "--yes") + $skillsScope)
Invoke-Step "[2/3] emilkowalski/skills (agent: $Agent)" (@("-y", "skills@latest", "add", "emilkowalski/skills", "--agent", $Agent, "--yes") + $skillsScope)
Invoke-Step "[3/3] impeccable" @("-y", "impeccable", "install", "--yes", $impeccableScope)

Write-Host ""
Write-Host "Done. Reload your coding agent, then:"
Write-Host "  1. Run /impeccable init once in this project."
Write-Host "  2. Ask for a page and tell the agent to use the taste skill."
Write-Host "  3. Run /impeccable critique on the result."
Write-Host ""
Write-Host "These skills run with your agent's full permissions. Read them before you rely on them."
