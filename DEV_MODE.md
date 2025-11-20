# Harbor Development Mode

This guide shows you how to develop Harbor by editing the VS Code backend directly, **without doing a full build**. This avoids VPN issues and lets you iterate quickly.

## Quick Start

### Step 1: Get VS Code Source

You have a few options to get the VS Code source code:

#### Option A: Use the Manual Script (Recommended if you have VPN issues)

```powershell
cd codium
bash ./dev/get-source-manual.sh
```

This will try to fetch from GitHub. If it fails due to VPN, it will give you alternatives.

#### Option B: Manual Download

1. Check `codium/upstream/stable.json` for the commit hash, or visit https://github.com/microsoft/vscode/releases
2. Download the source:
   - Go to: `https://github.com/microsoft/vscode/archive/<commit-hash>.zip`
   - Or clone: `git clone --depth 1 https://github.com/microsoft/vscode.git vscode`
3. Extract/copy to `codium/vscode/`

#### Option C: Use Existing Source

If you already have VS Code source somewhere, just copy it to `codium/vscode/`

### Step 2: Setup Development Mode

```powershell
cd codium
bash ./dev/dev-mode.sh
```

Or on Windows:
```powershell
cd codium
powershell -ExecutionPolicy ByPass -File .\dev\dev-mode.ps1
```

This will:
- Apply VSCodium patches
- Customize product.json for Harbor
- Install dependencies (if needed)

### Step 3: Start Development

Open **two terminals**:

**Terminal 1** - Watch mode (compiles TypeScript on changes):
```bash
cd codium/vscode
yarn watch
```

**Terminal 2** - Launch VS Code in dev mode:
```bash
cd codium/vscode
yarn electron
```

Or run both together:
```bash
cd codium/vscode
yarn watch & yarn electron
```

## Development Workflow

1. **Edit files** in `codium/vscode/` - any TypeScript files
2. **Watch mode** automatically recompiles
3. **Reload** the dev window (Ctrl+R or Cmd+R) to see changes
4. **No full build needed!**

## Customizing for Harbor

The dev-mode script automatically:
- Sets `APP_NAME="Harbor"`
- Sets `BINARY_NAME="harbor"`
- Applies branding patches
- Customizes product.json

You can edit these in `codium/dev/dev-mode.sh` if needed.

## What Gets Patched

The dev-mode script applies VSCodium patches which:
- Replace "VS Code" with "Harbor" in UI strings
- Change binary names
- Update product identifiers
- Disable telemetry
- And more...

## Troubleshooting

**"VS Code source not found"**
- Make sure you've completed Step 1 above
- Check that `codium/vscode/` directory exists

**"yarn: command not found"**
- Install Node.js and Yarn
- VS Code requires Node.js 20.18

**VPN/Network errors**
- Use Option B (manual download) from Step 1
- Or use a GitHub mirror if available

**Patches fail to apply**
- Make sure you're using the correct VS Code commit
- Check `codium/upstream/stable.json` for the expected version

## Building for Production

When you're ready to build the full application:

```powershell
cd codium
bash ./dev/build.sh
```

But for development, you don't need this!

