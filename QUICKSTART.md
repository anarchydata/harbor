# Quick Start Guide

Get VSCodium up and running in 3 steps:

## Step 1: Check Dependencies

Run the dependency checker:

```powershell
.\setup\check-dependencies.ps1
```

If any dependencies are missing, install them. The script will provide instructions.

**Quick install with Chocolatey:**
```powershell
choco install nodejs-lts python311 git jq 7zip gnu-sed -y
# Then install Rust from: https://rustup.rs/
```

## Step 2: Build VSCodium

Run the build script:

```powershell
.\setup\build.ps1
```

This will:
- Clone the VS Code repository
- Apply VSCodium patches
- Build the application
- Take 10-30 minutes depending on your system

## Step 3: Run Your Build

After building, run the application:

```powershell
.\codium\VSCode-win32-x64\Code.exe
```

Or navigate to `codium\VSCode-win32-x64\` and double-click `Code.exe`.

## Building Your App

Now you can customize VSCodium for your app:

1. **Modify branding**: Edit `codium\product.json`
2. **Add custom patches**: Place them in `codium\patches\user\`
3. **Modify source**: Edit files in `codium\vscode\` after building
4. **Rebuild**: Run `.\setup\build.ps1` again

## Troubleshooting

**Build fails?**
- Make sure all dependencies are installed (run `.\setup\check-dependencies.ps1`)
- Check that Node.js is version 20.18
- Ensure you have enough disk space (build requires ~5GB)

**Git Bash not found?**
- Install Git for Windows: https://git-scm.com/download/win
- Make sure it's installed to: `C:\Program Files\Git\`

**Python not found?**
- Install Python 3.11 from: https://www.python.org/downloads/
- Make sure to check "Add Python to PATH" during installation

For more details, see [README.md](README.md).


