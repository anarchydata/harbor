# Quick Development Guide

## Skip the Full Build - Edit Backend Directly

Instead of building the full VS Code application (which can hit VPN errors), you can develop directly in the source code.

### 1. Get VS Code Source

```powershell
cd codium
bash ./dev/get-source-manual.sh
```

If that fails due to VPN, manually download from:
- https://github.com/microsoft/vscode/releases
- Extract to `codium/vscode/`

### 2. Setup Dev Mode

```powershell
cd codium
bash ./dev/dev-mode.sh
```

### 3. Run in Development

**Terminal 1:**
```bash
cd codium/vscode
yarn watch
```

**Terminal 2:**
```bash
cd codium/vscode
yarn electron
```

Now edit files in `codium/vscode/` and they'll hot-reload!

See [DEV_MODE.md](DEV_MODE.md) for full details.

