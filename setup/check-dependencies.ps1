# VSCodium Dependency Checker for Windows
# This script checks if all required dependencies are installed

Write-Host "Checking VSCodium dependencies..." -ForegroundColor Cyan
Write-Host ""

$allDependenciesMet = $true

# Function to check if a command exists
function Test-Command {
    param($command, $name, $required = $true)
    
    try {
        $null = Get-Command $command -ErrorAction Stop
        Write-Host "✓ $name is installed" -ForegroundColor Green
        return $true
    }
    catch {
        if ($required) {
            Write-Host "✗ $name is NOT installed (REQUIRED)" -ForegroundColor Red
            return $false
        } else {
            Write-Host "○ $name is NOT installed (optional)" -ForegroundColor Yellow
            return $true
        }
    }
}

# Function to check version
function Test-Version {
    param($command, $name, $versionCheck, $required = $true)
    
    try {
        $version = & $command --version 2>&1 | Select-Object -First 1
        if ($version -match $versionCheck) {
            Write-Host "✓ $name version OK: $version" -ForegroundColor Green
            return $true
        } else {
            if ($required) {
                Write-Host "✗ $name version may be incorrect: $version" -ForegroundColor Red
                Write-Host "  Expected: $versionCheck" -ForegroundColor Yellow
                return $false
            } else {
                Write-Host "○ $name version: $version (check if compatible)" -ForegroundColor Yellow
                return $true
            }
        }
    }
    catch {
        if ($required) {
            Write-Host "✗ $name version check failed (REQUIRED)" -ForegroundColor Red
            return $false
        } else {
            Write-Host "○ $name version check failed (optional)" -ForegroundColor Yellow
            return $true
        }
    }
}

# Check Node.js (20.18)
Write-Host "Checking Node.js..." -ForegroundColor Cyan
if (Test-Command "node" "Node.js" $true) {
    $nodeVersion = node --version
    if ($nodeVersion -match "v20\.18") {
        Write-Host "  Version: $nodeVersion" -ForegroundColor Green
    } else {
        Write-Host "  Version: $nodeVersion (Expected: v20.18.x)" -ForegroundColor Yellow
        Write-Host "  Warning: VSCodium requires Node.js 20.18" -ForegroundColor Yellow
        $allDependenciesMet = $false
    }
} else {
    $allDependenciesMet = $false
}
Write-Host ""

# Check npm
Write-Host "Checking npm..." -ForegroundColor Cyan
if (-not (Test-Command "npm" "npm" $true)) {
    $allDependenciesMet = $false
}
Write-Host ""

# Check Git
Write-Host "Checking Git..." -ForegroundColor Cyan
if (Test-Command "git" "Git" $true) {
    $gitVersion = git --version
    Write-Host "  Version: $gitVersion" -ForegroundColor Green
    
    # Check for Git Bash
    $gitBashPath = "C:\Program Files\Git\bin\bash.exe"
    if (Test-Path $gitBashPath) {
        Write-Host "  ✓ Git Bash found at: $gitBashPath" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Git Bash not found at expected location" -ForegroundColor Red
        Write-Host "    Expected: $gitBashPath" -ForegroundColor Yellow
        $allDependenciesMet = $false
    }
} else {
    $allDependenciesMet = $false
}
Write-Host ""

# Check Python
Write-Host "Checking Python..." -ForegroundColor Cyan
if (Test-Command "python" "Python" $true) {
    $pythonVersion = python --version 2>&1
    if ($pythonVersion -match "Python 3\.(1[1-9]|[2-9][0-9])") {
        Write-Host "  Version: $pythonVersion" -ForegroundColor Green
    } else {
        Write-Host "  Version: $pythonVersion (Expected: Python 3.11+)" -ForegroundColor Yellow
        Write-Host "  Warning: VSCodium recommends Python 3.11" -ForegroundColor Yellow
    }
} else {
    $allDependenciesMet = $false
}
Write-Host ""

# Check jq
Write-Host "Checking jq..." -ForegroundColor Cyan
if (-not (Test-Command "jq" "jq" $true)) {
    Write-Host "  Install with: choco install jq" -ForegroundColor Yellow
    Write-Host "  Or download from: https://stedolan.github.io/jq/download/" -ForegroundColor Yellow
    $allDependenciesMet = $false
}
Write-Host ""

# Check Rust
Write-Host "Checking Rust..." -ForegroundColor Cyan
if (Test-Command "rustc" "Rust" $true) {
    $rustVersion = rustc --version
    Write-Host "  Version: $rustVersion" -ForegroundColor Green
} else {
    Write-Host "  Install from: https://rustup.rs/" -ForegroundColor Yellow
    $allDependenciesMet = $false
}
Write-Host ""

# Check rustup
Write-Host "Checking rustup..." -ForegroundColor Cyan
if (-not (Test-Command "rustup" "rustup" $true)) {
    $allDependenciesMet = $false
}
Write-Host ""

# Check PowerShell
Write-Host "Checking PowerShell..." -ForegroundColor Cyan
$psVersion = $PSVersionTable.PSVersion
Write-Host "  Version: $psVersion" -ForegroundColor Green
Write-Host ""

# Check 7-Zip
Write-Host "Checking 7-Zip..." -ForegroundColor Cyan
if (Test-Command "7z" "7-Zip" $true) {
    $sevenZipVersion = 7z 2>&1 | Select-Object -First 1
    Write-Host "  $sevenZipVersion" -ForegroundColor Green
} else {
    Write-Host "  Install from: https://www.7-zip.org/" -ForegroundColor Yellow
    $allDependenciesMet = $false
}
Write-Host ""

# Check sed (optional, usually comes with Git)
Write-Host "Checking sed..." -ForegroundColor Cyan
if (Test-Command "sed" "sed" $false) {
    # Check if it's GNU sed (preferred)
    $sedVersion = sed --version 2>&1 | Select-Object -First 1
    Write-Host "  Version: $sedVersion" -ForegroundColor Green
} else {
    Write-Host "  Install with: choco install gnu-sed" -ForegroundColor Yellow
    Write-Host "  Note: sed usually comes with Git for Windows" -ForegroundColor Yellow
}
Write-Host ""

# Check WiX Toolset (optional)
Write-Host "Checking WiX Toolset (optional, for MSI packaging)..." -ForegroundColor Cyan
$wixPath = "C:\Program Files (x86)\WiX Toolset v3.11\bin"
if (Test-Path $wixPath) {
    Write-Host "  ✓ WiX Toolset found" -ForegroundColor Green
} else {
    Write-Host "  ○ WiX Toolset not found (optional)" -ForegroundColor Yellow
    Write-Host "    Install from: http://wixtoolset.org/releases/" -ForegroundColor Yellow
}
Write-Host ""

# Summary
Write-Host "========================================" -ForegroundColor Cyan
if ($allDependenciesMet) {
    Write-Host "✓ All required dependencies are installed!" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now build VSCodium with:" -ForegroundColor Cyan
    Write-Host "  cd codium" -ForegroundColor White
    Write-Host "  powershell -ExecutionPolicy ByPass -File .\dev\build.ps1" -ForegroundColor White
} else {
    Write-Host "✗ Some required dependencies are missing!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install the missing dependencies and run this script again." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Quick install with Chocolatey:" -ForegroundColor Cyan
    Write-Host "  choco install nodejs-lts python311 git jq 7zip gnu-sed -y" -ForegroundColor White
    Write-Host "  # Then install Rust from: https://rustup.rs/" -ForegroundColor White
}
Write-Host "========================================" -ForegroundColor Cyan

exit $(if ($allDependenciesMet) { 0 } else { 1 })

