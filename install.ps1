# OpenCode SEO Installer for Windows
# PowerShell installation script

$ErrorActionPreference = "Stop"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   OpenCode SEO - Installer                " -ForegroundColor Cyan
Write-Host "   Universal SEO Skill for OpenCode        " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

function Resolve-Python {
    $pythonCmd = Get-Command -Name python -ErrorAction SilentlyContinue
    if ($null -ne $pythonCmd) {
        return @{ Exe = 'python'; Args = @() }
    }

    $pyCmd = Get-Command -Name py -ErrorAction SilentlyContinue
    if ($null -ne $pyCmd) {
        return @{ Exe = 'py'; Args = @('-3') }
    }

    return $null
}

function Invoke-External {
    param(
        [Parameter(Mandatory = $true)][string]$Exe,
        [Parameter(Mandatory = $true)][string[]]$Args,
        [switch]$Quiet
    )

    $output = & $Exe @Args 2>&1
    $exitCode = $LASTEXITCODE

    if (-not $Quiet -and $null -ne $output -and $output.Count -gt 0) {
        $output | ForEach-Object { Write-Host $_ }
    }

    return @{ ExitCode = $exitCode; Output = $output }
}

# Check prerequisites
$python = Resolve-Python
if ($null -eq $python) {
    Write-Host "x Python is required but was not found (tried 'python' and 'py')." -ForegroundColor Red
    exit 1
}

try {
    $pythonVersion = & $python.Exe @($python.Args + @('--version')) 2>&1
    Write-Host "v $pythonVersion detected" -ForegroundColor Green
} catch {
    Write-Host "x Python is installed but could not be executed." -ForegroundColor Red
    exit 1
}

try {
    git --version | Out-Null
    Write-Host "v Git detected" -ForegroundColor Green
} catch {
    Write-Host "x Git is required but not installed." -ForegroundColor Red
    exit 1
}

# Set OpenCode config paths
$OpenCodeConfig = "$env:USERPROFILE\.config\opencode"
$SkillDir   = "$OpenCodeConfig\skills\seo"
$SkillsDir  = "$OpenCodeConfig\skills"
$AgentDir   = "$OpenCodeConfig\agents"
$CommandDir = "$OpenCodeConfig\commands"
$RepoUrl    = "https://github.com/GenRubio/opencode-seo"

# Create directories
New-Item -ItemType Directory -Force -Path $SkillDir  | Out-Null
New-Item -ItemType Directory -Force -Path $AgentDir  | Out-Null
New-Item -ItemType Directory -Force -Path $CommandDir | Out-Null

# Clone to temp directory
$TempDir = Join-Path $env:TEMP "opencode-seo-install"
if (Test-Path $TempDir) {
    Remove-Item -Recurse -Force $TempDir
}

$keepTemp = ($env:OPENCODE_SEO_KEEP_TEMP -eq '1')

try {
    Write-Host "Downloading OpenCode SEO..." -ForegroundColor Yellow
    $clone = Invoke-External -Exe 'git' -Args @('clone','--depth','1',$RepoUrl,$TempDir) -Quiet
    if ($clone.ExitCode -ne 0) {
        throw "git clone failed. Output:`n$($clone.Output -join "`n")"
    }

    # Copy main skill files (seo/SKILL.md + references)
    Write-Host "Installing skill files..." -ForegroundColor Yellow
    $skillSource = Join-Path $TempDir 'seo'
    if (-not (Test-Path $skillSource)) {
        throw "Could not find seo/ folder in repo clone."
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

    # Copy schema templates into skill dir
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
        Copy-Item -Force (Join-Path $AgentsPath '*.md') $AgentDir -ErrorAction SilentlyContinue
    }

    # Copy commands
    Write-Host "Installing commands..." -ForegroundColor Yellow
    $CommandsPath = Join-Path $TempDir 'commands'
    if (Test-Path $CommandsPath) {
        Copy-Item -Force (Join-Path $CommandsPath '*.md') $CommandDir -ErrorAction SilentlyContinue
    }

    # Copy shared scripts
    $ScriptsPath = Join-Path $TempDir 'scripts'
    if (Test-Path $ScriptsPath) {
        $SkillScripts = Join-Path $SkillDir 'scripts'
        New-Item -ItemType Directory -Force -Path $SkillScripts | Out-Null
        Copy-Item -Recurse -Force "$ScriptsPath\*" $SkillScripts
    }

    # Copy requirements.txt to skill dir for retry
    $reqFile = Join-Path $TempDir 'requirements.txt'
    $installedReqFile = Join-Path $SkillDir 'requirements.txt'
    if (Test-Path $reqFile) {
        Copy-Item -Force $reqFile $installedReqFile
    }

    # Install Python dependencies
    Write-Host "Installing Python dependencies..." -ForegroundColor Yellow
    if (Test-Path $reqFile) {
        try {
            $pip = Invoke-External -Exe $python.Exe -Args @($python.Args + @('-m','pip','install','-q','-r',$reqFile)) -Quiet
            if ($pip.ExitCode -ne 0) {
                throw ($pip.Output -join "`n")
            }
            Write-Host "  Python packages installed." -ForegroundColor Green
        } catch {
            Write-Host "  Warning: Could not auto-install Python packages." -ForegroundColor Yellow
            Write-Host "  Try: $($python.Exe) $($python.Args -join ' ') -m pip install -r `"$installedReqFile`"" -ForegroundColor Yellow
        }
    } else {
        Write-Host "  Warning: No requirements.txt found; skipping Python dependency install." -ForegroundColor Yellow
    }

    # Optional: Install Playwright browsers
    Write-Host "Installing Playwright browsers (optional, for visual analysis)..." -ForegroundColor Yellow
    try {
        $pw = Invoke-External -Exe $python.Exe -Args @($python.Args + @('-m','playwright','install','chromium')) -Quiet
        if ($pw.ExitCode -ne 0) {
            throw ($pw.Output -join "`n")
        }
        Write-Host "  Playwright chromium installed." -ForegroundColor Green
    } catch {
        Write-Host "  Warning: Playwright install failed. Visual analysis will use WebFetch fallback." -ForegroundColor Yellow
    }

} catch {
    Write-Host ""
    Write-Host "x Installation failed: $($_.Exception.Message)" -ForegroundColor Red
    if ($keepTemp -and (Test-Path $TempDir)) {
        Write-Host "Temp dir kept at: $TempDir" -ForegroundColor Yellow
    }
    throw
} finally {
    if (-not $keepTemp -and (Test-Path $TempDir)) {
        Remove-Item -Recurse -Force $TempDir
    }
}

Write-Host ""
Write-Host "OpenCode SEO installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Usage:" -ForegroundColor Cyan
Write-Host "  1. Start OpenCode in your project:  opencode"
Write-Host "  2. Load the SEO skill:              /seo"
Write-Host "  3. Run a full audit:                /seo-audit https://example.com"
Write-Host "  4. Or delegate to an agent:         @seo-technical audit this site"
Write-Host ""
Write-Host "Available commands: /seo-audit /seo-page /seo-technical /seo-content" -ForegroundColor Gray
Write-Host "                    /seo-schema /seo-images /seo-sitemap /seo-geo" -ForegroundColor Gray
Write-Host "                    /seo-plan /seo-programmatic /seo-competitor-pages /seo-hreflang" -ForegroundColor Gray
Write-Host ""
Write-Host "Python deps location: $installedReqFile" -ForegroundColor Gray
