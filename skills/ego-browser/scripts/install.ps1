# ego-lite Windows PowerShell Installer
# Usage: powershell -ExecutionPolicy Bypass -File skills/ego-browser/scripts/install.ps1

$ErrorActionPreference = "Stop"

$AppName = "ego lite"
$HelperName = "ego-browser"

$DownloadUrlX64 = "https://cdn.ego.app/channel/egobrowser_npx_referral/setup/windows/x64/egolite-setup.exe"
$FallbackWebsite = "https://lite.ego.app/"

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "     ego-lite Windows Installer Setup    " -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Common Windows install locations
$PossibleAppPaths = @(
    "$env:LOCALAPPDATA\Programs\ego-lite\ego lite.exe",
    "$env:LOCALAPPDATA\Programs\ego lite\ego lite.exe",
    "$env:ProgramFiles\ego lite\ego lite.exe",
    "${env:ProgramFiles(x86)}\ego lite\ego lite.exe",
    "$env:USERPROFILE\.local\bin\ego-browser.exe"
)

function Find-EgoLiteApp {
    foreach ($path in $PossibleAppPaths) {
        if (Test-Path $path) {
            return $path
        }
    }
    return $null
}

$installedPath = Find-EgoLiteApp

if (-not $installedPath) {
    Write-Host "[1/4] Downloading ego-lite for Windows..." -ForegroundColor Yellow
    $tempDir = Join-Path ([System.IO.Path]::GetTempPath()) "ego-lite-install"
    New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
    $installerPath = Join-Path $tempDir "egolite-setup.exe"

    try {
        Invoke-WebRequest -Uri $DownloadUrlX64 -OutFile $installerPath -UseBasicParsing
        Write-Host "Download completed successfully." -ForegroundColor Green
    } catch {
        Write-Host "Automatic download failed. Please download the installer directly from $FallbackWebsite" -ForegroundColor Red
        exit 1
    }

    Write-Host "[2/4] Running ego-lite setup..." -ForegroundColor Yellow
    Start-Process -FilePath $installerPath -Wait

    $installedPath = Find-EgoLiteApp
    if (-not $installedPath) {
        Write-Host "Installer finished. Checking installation status..." -ForegroundColor Yellow
    }
} else {
    Write-Host "[1/4] Found existing ego-lite installation at: $installedPath" -ForegroundColor Green
}

# Add ~/.local/bin to PATH for current session if present
$userLocalBin = "$env:USERPROFILE\.local\bin"
if (Test-Path $userLocalBin) {
    if ($env:PATH -notlike "*$userLocalBin*") {
        $env:PATH = "$userLocalBin;$env:PATH"
        Write-Host "Added $userLocalBin to session PATH." -ForegroundColor Yellow
    }
}

Write-Host "[3/4] Launching $AppName..." -ForegroundColor Yellow
if ($installedPath -and (Test-Path $installedPath)) {
    Start-Process -FilePath $installedPath
} else {
    Write-Host "Opening $AppName website to complete setup..." -ForegroundColor Yellow
    Start-Process $FallbackWebsite
}

Write-Host "[4/4] Verifying ego-browser command..." -ForegroundColor Yellow
$egoBrowserCmd = Get-Command "ego-browser" -ErrorAction SilentlyContinue

if ($egoBrowserCmd) {
    Write-Host "SUCCESS: ego-browser command is ready on PATH!" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can test ego-browser in PowerShell with:" -ForegroundColor Cyan
    Write-Host "@'" -ForegroundColor White
    Write-Host "console.log('ego-browser ready')" -ForegroundColor White
    Write-Host "'@ | ego-browser nodejs" -ForegroundColor White
} else {
    Write-Host "NOTE: Please complete onboarding in the ego-lite app." -ForegroundColor Yellow
    Write-Host "Onboarding registers 'ego-browser' on your PATH ($userLocalBin)." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Setup script completed." -ForegroundColor Cyan
