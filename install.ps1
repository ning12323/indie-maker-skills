# indie-maker-skills installer for Windows (Cursor)
# Usage: .\install.ps1
#        .\install.ps1 -Target claude  # Claude Code only
#        .\install.ps1 -Target agents  # Codex / ~/.agents/skills
#        .\install.ps1 -Target all     # all of the above

param(
    [ValidateSet("cursor", "claude", "agents", "all")]
    [string]$Target = "cursor"
)

$ErrorActionPreference = "Stop"
$RepoRoot = $PSScriptRoot
$SkillsSource = Join-Path $RepoRoot "skills"

function Install-ToDir {
    param([string]$DestDir)

    if (-not (Test-Path $DestDir)) {
        New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    }

    Get-ChildItem -Path $DestDir -Directory -Filter "skills-*" -ErrorAction SilentlyContinue | ForEach-Object {
        Write-Host "  [cleanup] removing legacy $($_.Name)" -ForegroundColor DarkYellow
        Remove-Item -Recurse -Force $_.FullName
    }

    $count = 0
    Get-ChildItem -Path $SkillsSource -Recurse -Filter "SKILL.md" | ForEach-Object {
        $skillDir = $_.Directory.FullName
        $skillName = $_.Directory.Name
        $category = Split-Path $skillDir -Parent | Split-Path -Leaf
        $targetName = "$category-$skillName"
        $targetPath = Join-Path $DestDir $targetName

        if (Test-Path $targetPath) {
            Remove-Item -Recurse -Force $targetPath
        }
        Copy-Item -Path $skillDir -Destination $targetPath -Recurse -Force
        Write-Host "  [ok] $category/$skillName -> $targetName"
        $count++
    }
    return $count
}

Write-Host ""
Write-Host "indie-maker-skills installer" -ForegroundColor Cyan
Write-Host "============================" -ForegroundColor Cyan
Write-Host ""

$userHome = $env:USERPROFILE
$targets = @()

switch ($Target) {
    "cursor" { $targets += @{ Name = "Cursor"; Path = Join-Path $userHome ".cursor\skills" } }
    "claude" { $targets += @{ Name = "Claude Code"; Path = Join-Path $userHome ".claude\skills" } }
    "agents" { $targets += @{ Name = "Codex / cross-agent"; Path = Join-Path $userHome ".agents\skills" } }
    "all" {
        $targets += @{ Name = "Cursor"; Path = Join-Path $userHome ".cursor\skills" }
        $targets += @{ Name = "Claude Code"; Path = Join-Path $userHome ".claude\skills" }
        $targets += @{ Name = "Codex / cross-agent"; Path = Join-Path $userHome ".agents\skills" }
    }
}

foreach ($t in $targets) {
    Write-Host "Installing to $($t.Name): $($t.Path)" -ForegroundColor Yellow
    $n = Install-ToDir -DestDir $t.Path
    Write-Host "  -> $n skills installed" -ForegroundColor Green
    Write-Host ""
}

Write-Host "Done!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Restart Cursor (or reload window)"
Write-Host "  2. Run /setup-indie-skills in Cursor (or `$setup-indie-skills in Codex)"
Write-Host "  3. Start with /product-grill for new projects"
Write-Host ""
