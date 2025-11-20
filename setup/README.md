# Setup Scripts

This directory contains helper scripts for setting up and building VSCodium.

## Scripts

### `check-dependencies.ps1`

Checks if all required dependencies are installed for building VSCodium.

**Usage:**
```powershell
.\setup\check-dependencies.ps1
```

This script will:
- Check for Node.js 20.18
- Check for Git and Git Bash
- Check for Python 3.11+
- Check for jq, Rust, 7-Zip, and other dependencies
- Provide installation instructions for missing dependencies

### `build.ps1`

A convenient wrapper script for building VSCodium on Windows.

**Usage:**
```powershell
# Basic build
.\setup\build.ps1

# Build Insiders version
.\setup\build.ps1 -Insider

# Build with latest VS Code version
.\setup\build.ps1 -Latest

# Generate packages/installers
.\setup\build.ps1 -Packages

# Skip source retrieval (use existing)
.\setup\build.ps1 -SkipSource

# Combine flags
.\setup\build.ps1 -Insider -Latest
```

**Options:**
- `-Insider`: Build the Insiders version
- `-Latest`: Build with latest version of Visual Studio Code
- `-SkipBuild`: Skip the build step (only prepare)
- `-Packages`: Generate packages/assets/installers
- `-SkipSource`: Do not retrieve source code (use existing build)

## Quick Start

1. **Check dependencies:**
   ```powershell
   .\setup\check-dependencies.ps1
   ```

2. **Build VSCodium:**
   ```powershell
   .\setup\build.ps1
   ```

3. **Run the built application:**
   ```
   codium\VSCode-win32-x64\Code.exe
   ```

## Alternative: Direct Build

You can also build directly using the VSCodium scripts:

```powershell
cd codium
powershell -ExecutionPolicy ByPass -File .\dev\build.ps1
```

Or with Git Bash:
```bash
cd codium
./dev/build.sh
```


