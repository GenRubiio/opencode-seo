# OpenCode SEO Installer for Windows
# PowerShell installation script

# Use Continue so stderr from external tools doesn't throw
$ErrorActionPreference = "Continue"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   OpenCode SEO - Installer                " -ForegroundColor Cyan
Write-Host "   Universal SEO Skill for OpenCode        " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

function Find-Python {
    foreach ($name in @('python', 'py')) {
        $cmd = Get-Command -Name $name -ErrorAction SilentlyContinue
        if ($cmd) { return $name }
    }
    return $null
}

function Run-Command {
    param([string]$Exe, [string[]]$Arguments)
    $proc = Start-Process -FilePath $Exe -ArgumentList $Arguments `
        -Wait -PassThru -NoNewWindow `
        -RedirectStandardOutput "$env:TEMP\opencode-seo-stdout.txt" `
        -RedirectStandardError  "$env:TEMP\opencode-seo-stderr.txt"
    return $proc.ExitCode
}

# Check Python
$pythonExe = Find-Python
if (-not $pythonExe) {
    Write-Host "x Python is required but was not found." -ForegroundColor Red
    exit 1
}
$pyVer = & $pythonExe --version 2>&1
Write-Host "v $pyVer detected" -ForegroundColor Green

# Check Git
$gitCmd = Get-Command -Name git -ErrorAction SilentlyContinue
if (-not $gitCmd) {
    Write-Host "x Git is required but not installed." -ForegroundColor Red
    exit 1
}
Write-Host "v Git detected" -ForegroundColor Green

# Paths
$OpenCodeConfig = "$env:USERPROFILE\.config\opencode"
$SkillDir   = "$OpenCodeConfig\skills\seo"
$SkillsDir  = "$OpenCodeConfig\skills"
$AgentDir   = "$OpenCodeConfig\agents"
$CommandDir = "$OpenCodeConfig\commands"
$RepoUrl    = "https://github.com/GenRubio/opencode-seo"

# Create directories
foreach ($dir in @($SkillDir, $AgentDir, $CommandDir)) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
}

# Clone to temp
$TempDir = Join-Path $env:TEMP "opencode-seo-install"
if (Test-Path $TempDir) { Remove-Item -Recurse -Force $TempDir }

Write-Host "Downloading OpenCode SEO..." -ForegroundColor Yellow
$exitCode = Run-Command -Exe 'git' -Arguments @('clone', '--depth', '1', $RepoUrl, $TempDir)
if ($exitCode -ne 0) {
    $errMsg = Get-Content "$env:TEMP\opencode-seo-stderr.txt" -Raw -ErrorAction SilentlyContinue
    Write-Host "x git clone failed: $errMsg" -ForegroundColor Red
    exit 1
}

# Copy skill files
Write-Host "Installing skill files..." -ForegroundColor Yellow
$skillSource = Join-Path $TempDir 'seo'
if (-not (Test-Path $skillSource)) {
    Write-Host "x Could not find seo/ folder in repo." -ForegroundColor Red
    exit 1
}
Copy-Item -Recurse -Force (Join-Path $skillSource '*') $SkillDir

# Copy sub-skills
$SubSkillsPath = Join-Path $TempDir 'skills'
if (Test-Path $SubSkillsPath) {
    Get-ChildItem -Directory $SubSkillsPath | ForEach-Object {
        $target = Join-Path $SkillsDir $_.Name
        New-Item -ItemType Directory -Force -Path $target | Out-Null
        Copy-Item -Recurse -Force "$($_.FullName)\*" $target
    }
}

# Copy schema templates
$SchemaPath = Join-Path $TempDir 'schema'
if (Test-Path $SchemaPath) {
    $SkillSchema = Join-Path $SkillDir 'schema'
    New-Item -ItemType Directory -Force -Path $SkillSchema | Out-Null
    Copy-Item -Recurse -Force "$SchemaPath\*" $SkillSchema
}

# Copy agents
Write-Host "Installing agents..." -ForegroundColor Yellow
$AgentsPath = Join-Path $TempDir 'agents'
if (Test-Path $AgentsPath) {
    Get-ChildItem -Path $AgentsPath -Filter '*.md' | ForEach-Object {
        Copy-Item -Force $_.FullName $AgentDir
    }
}

# Copy commands
Write-Host "Installing commands..." -ForegroundColor Yellow
$CommandsPath = Join-Path $TempDir 'commands'
if (Test-Path $CommandsPath) {
    Get-ChildItem -Path $CommandsPath -Filter '*.md' | ForEach-Object {
        Copy-Item -Force $_.FullName $CommandDir
    }
}

# Copy scripts
$ScriptsPath = Join-Path $TempDir 'scripts'
if (Test-Path $ScriptsPath) {
    $SkillScripts = Join-Path $SkillDir 'scripts'
    New-Item -ItemType Directory -Force -Path $SkillScripts | Out-Null
    Copy-Item -Recurse -Force "$ScriptsPath\*" $SkillScripts
}

# Copy requirements.txt
$reqFile = Join-Path $TempDir 'requirements.txt'
$installedReqFile = Join-Path $SkillDir 'requirements.txt'
if (Test-Path $reqFile) { Copy-Item -Force $reqFile $installedReqFile }

# Install Python dependencies (venv preferred, global fallback)
Write-Host "Installing Python dependencies..." -ForegroundColor Yellow
$VenvDir = Join-Path $SkillDir '.venv'
$exitCode = Run-Command -Exe $pythonExe -Arguments @('-m', 'venv', $VenvDir)
if ($exitCode -eq 0) {
    $venvPip = Join-Path $VenvDir 'Scripts\pip.exe'
    $exitCode2 = Run-Command -Exe $venvPip -Arguments @('install', '-q', '-r', $reqFile)
    if ($exitCode2 -eq 0) {
        Write-Host "  Python packages installed in venv at $VenvDir" -ForegroundColor Green
    } else {
        Write-Host "  Warning: venv pip install failed. Run manually: $venvPip install -r `"$installedReqFile`"" -ForegroundColor Yellow
    }
} elseif (Test-Path $reqFile) {
    $exitCode = Run-Command -Exe $pythonExe -Arguments @('-m', 'pip', 'install', '-q', '-r', $reqFile)
    if ($exitCode -eq 0) {
        Write-Host "  Python packages installed globally." -ForegroundColor Green
    } else {
        Write-Host "  Warning: Could not auto-install packages." -ForegroundColor Yellow
        Write-Host "  Run manually: $pythonExe -m pip install -r `"$installedReqFile`"" -ForegroundColor Yellow
    }
}

# Install Playwright browsers (optional)
Write-Host "Installing Playwright browsers (optional, for visual analysis)..." -ForegroundColor Yellow
$venvPython = Join-Path $VenvDir 'Scripts\python.exe'
$playwrightExe = if (Test-Path $venvPython) { $venvPython } else { $pythonExe }
$exitCode = Run-Command -Exe $playwrightExe -Arguments @('-m', 'playwright', 'install', 'chromium')
if ($exitCode -eq 0) {
    Write-Host "  Playwright chromium installed." -ForegroundColor Green
} else {
    Write-Host "  Warning: Playwright not installed. Visual analysis will use WebFetch fallback." -ForegroundColor Yellow
}

# Cleanup
Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "OpenCode SEO installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Usage:" -ForegroundColor Cyan
Write-Host "  1. Start OpenCode:        opencode"
Write-Host "  2. Load the SEO skill:    /seo"
Write-Host "  3. Full audit:            /seo-audit https://example.com"
Write-Host "  4. Use an agent:          @seo-technical audit this site"
Write-Host ""
Write-Host "Commands: /seo-audit /seo-page /seo-technical /seo-content /seo-schema" -ForegroundColor Gray
Write-Host "          /seo-images /seo-sitemap /seo-geo /seo-plan /seo-programmatic" -ForegroundColor Gray
Write-Host "          /seo-competitor-pages /seo-hreflang" -ForegroundColor Gray
