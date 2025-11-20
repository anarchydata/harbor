# Common Build Issues & Workarounds

## VPN/Network Issues

The build process can fail due to:
1. **Downloading VS Code source** - Already have it! Use `-s` flag to skip
2. **npm/yarn install** - Downloads packages from npm registry
3. **Electron download** - Downloads Electron binaries
4. **Native module compilation** - Needs Visual Studio build tools

## Workarounds

### Option 1: Skip Source Download (Already Have It)
```powershell
cd codium
bash ./dev/build.sh -s
```
This skips downloading VS Code source since we already have it.

### Option 2: Use Dev Mode Instead (No Full Build)
Just edit the code directly - no build needed for development:
```powershell
cd codium\vscode
code .
```
Edit files, and when ready to test, compile just what's needed.

### Option 3: Partial Build (Just Compile)
If dependencies are installed, you can just compile:
```powershell
cd codium\vscode
npm run compile
```
Then run in dev mode:
```powershell
npm run electron
```

## If Build Fails

Common issues:
- **VPN errors**: Check network/VPN settings
- **Missing dependencies**: Run `npm install` in `codium\vscode`
- **Build tools missing**: Install Visual Studio with C++ tools
- **Node version wrong**: Need Node.js 20.18

## Quick Test Without Full Build

To test the default folder change without building:
1. Edit code in `codium\vscode\src\`
2. Compile: `npm run compile` (if dependencies installed)
3. Run: `npm run electron`
4. Test the default folder behavior

