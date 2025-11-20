# VSCodium Build Wrapper Script for Windows
# This script provides an easy way to build VSCodium on Windows

param(
    [switch]$Insider,
    [switch]$Latest,
    [switch]$SkipBuild,
    [switch]$Packages,
    [switch]$SkipSource
)

Write-Host "VSCodium Build Script" -ForegroundColor Cyan
Write-Host "====================" -ForegroundColor Cyan
Write-Host ""

# Change to codium directory
$codiumDir = Join-Path $PSScriptRoot "..\codium"
if (-not (Test-Path $codiumDir)) {
    Write-Host "Error: codium directory not found at: $codiumDir" -ForegroundColor Red
    exit 1
}

Set-Location $codiumDir

# Build command arguments
$buildArgs = @()

if ($Insider) {
    $buildArgs += "-i"
    Write-Host "Building Insiders version..." -ForegroundColor Yellow
}

if ($Latest) {
    $buildArgs += "-l"
    Write-Host "Building with latest VS Code version..." -ForegroundColor Yellow
}

if ($SkipBuild) {
    $buildArgs += "-o"
    Write-Host "Skipping build step..." -ForegroundColor Yellow
}

if ($Packages) {
    $buildArgs += "-p"
    Write-Host "Generating packages/assets..." -ForegroundColor Yellow
}

if ($SkipSource) {
    $buildArgs += "-s"
    Write-Host "Skipping source retrieval..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Starting build..." -ForegroundColor Cyan
Write-Host ""

# Check if Git Bash is available
$gitBashPath = "C:\Program Files\Git\bin\bash.exe"
if (-not (Test-Path $gitBashPath)) {
    Write-Host "Error: Git Bash not found at: $gitBashPath" -ForegroundColor Red
    Write-Host "Please install Git for Windows" -ForegroundColor Yellow
    exit 1
}

# Build the command
$buildScript = ".\dev\build.sh"
$buildCommand = "$gitBashPath $buildScript"

if ($buildArgs.Count -gt 0) {
    $buildCommand += " " + ($buildArgs -join " ")
}

Write-Host "Running: $buildCommand" -ForegroundColor Gray
Write-Host ""

# Execute the build
& $gitBashPath $buildScript $buildArgs

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ Build completed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "The built application should be in:" -ForegroundColor Cyan
    Write-Host "  VSCode-win32-x64\Code.exe" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "✗ Build failed with exit code: $LASTEXITCODE" -ForegroundColor Red
    exit $LASTEXITCODE
}


