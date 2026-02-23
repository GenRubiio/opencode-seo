# OpenCode SEO Uninstaller for Windows
# PowerShell uninstallation script

$ErrorActionPreference = "Continue"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   OpenCode SEO - Uninstaller              " -ForegroundColor Cyan
Write-Host "   Universal SEO Skill for OpenCode        " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

$OpenCodeConfig = "$env:USERPROFILE\.config\opencode"
$SkillDir  = "$OpenCodeConfig\skills\seo"
$SkillsDir = "$OpenCodeConfig\skills"
$AgentDir  = "$OpenCodeConfig\agents"
$CommandDir = "$OpenCodeConfig\commands"

# Remove main skill
if (Test-Path $SkillDir) {
    Remove-Item -Recurse -Force $SkillDir
    Write-Host "v Removed skill: $SkillDir" -ForegroundColor Green
}

# Remove sub-skills
$subSkills = @('seo-audit','seo-page','seo-technical','seo-content','seo-schema','seo-images',
               'seo-sitemap','seo-geo','seo-plan','seo-programmatic','seo-competitor-pages','seo-hreflang')
foreach ($skill in $subSkills) {
    $target = Join-Path $SkillsDir $skill
    if (Test-Path $target) {
        Remove-Item -Recurse -Force $target
        Write-Host "v Removed sub-skill: $target" -ForegroundColor Green
    }
}

# Remove agents
$agents = @('seo-technical','seo-content','seo-schema','seo-sitemap','seo-performance','seo-visual')
foreach ($agent in $agents) {
    $file = Join-Path $AgentDir "$agent.md"
    if (Test-Path $file) {
        Remove-Item -Force $file
        Write-Host "v Removed agent: $file" -ForegroundColor Green
    }
}

# Remove commands
$commands = @('seo-audit','seo-page','seo-technical','seo-content','seo-schema','seo-images',
              'seo-sitemap','seo-geo','seo-plan','seo-programmatic','seo-competitor-pages','seo-hreflang')
foreach ($cmd in $commands) {
    $file = Join-Path $CommandDir "$cmd.md"
    if (Test-Path $file) {
        Remove-Item -Force $file
        Write-Host "v Removed command: $file" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "OpenCode SEO uninstalled successfully." -ForegroundColor Green
Write-Host ""
Write-Host "Reports (if any) were kept at: $env:USERPROFILE\.config\opencode\seo-reports\" -ForegroundColor Gray
Write-Host "Remove them manually if no longer needed:" -ForegroundColor Gray
Write-Host "  Remove-Item -Recurse -Force `"$env:USERPROFILE\.config\opencode\seo-reports`"" -ForegroundColor Gray
