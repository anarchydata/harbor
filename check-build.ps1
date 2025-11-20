# Check if VSCodium build is complete

Write-Host ""
Write-Host "Checking VSCodium build status..." -ForegroundColor Cyan
Write-Host ""

$buildPath = "codium\VSCode-win32-x64\Code.exe"

if (Test-Path $buildPath) {
    Write-Host "BUILD COMPLETE!" -ForegroundColor Green
    Write-Host ""
    Write-Host "VSCodium is ready at:" -ForegroundColor Cyan
    Write-Host "  $buildPath" -ForegroundColor White
    Write-Host ""
    Write-Host "You can now:" -ForegroundColor Cyan
    Write-Host "  1. Press F5 in VS Code/VSCodium to run your extension" -ForegroundColor White
    Write-Host "  2. Select 'Run Extension in VSCodium'" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host "Build not complete yet" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "The build is still in progress." -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Checking build processes..." -ForegroundColor Cyan
    
    $processes = Get-Process | Where-Object {$_.ProcessName -like "*node*" -or $_.ProcessName -like "*git*" -or $_.ProcessName -like "*bash*"} -ErrorAction SilentlyContinue
    $processCount = ($processes | Measure-Object).Count
    
    if ($processCount -gt 0) {
        Write-Host "  Active build processes: $processCount" -ForegroundColor Yellow
        Write-Host "  Build is still running..." -ForegroundColor Yellow
        Write-Host ""
    } else {
        Write-Host "  No active build processes found" -ForegroundColor Yellow
        Write-Host "  The build may have completed or stopped." -ForegroundColor Yellow
        Write-Host ""
    }
    
    # Check for vscode directory (cloning stage)
    if (Test-Path "codium\vscode") {
        Write-Host "VS Code source cloned" -ForegroundColor Green
    } else {
        Write-Host "Still cloning VS Code source..." -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "Check again later with: .\check-build.ps1" -ForegroundColor Cyan
    Write-Host ""
}
