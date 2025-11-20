# Hot Reload Setup for Harbor Development

## Quick Setup

**Terminal 1** - Start watch mode (auto-compiles TypeScript):
```powershell
cd c:\Projects\harbor\codium\vscode
yarn watch
```

**Terminal 2** - Launch Harbor in dev mode:
```powershell
cd c:\Projects\harbor\codium\vscode
yarn electron
```

## How Hot Reload Works

### TypeScript Code Changes (HOT)
1. Edit files in `codium/vscode/src/`
2. `yarn watch` automatically compiles them
3. Press **Ctrl+R** in Harbor window to reload
4. Changes appear!

### product.json Changes (NOT HOT)
- `product.json` is read at startup
- Changes require **full restart** (close and reopen Harbor)
- Not just a reload - must quit and restart

## Current Status

- ✅ Code changes: Hot (with watch mode + reload)
- ❌ product.json changes: Not hot (needs restart)

## Why product.json Isn't Hot

`product.json` is loaded once when Harbor starts. It's not watched for changes. To see `product.json` changes:
1. Stop Harbor completely
2. Restart it
3. Changes will be picked up

## Making product.json Changes Hot (Advanced)

If you want `product.json` to be hot-reloadable, you'd need to:
1. Add a file watcher in the code
2. Reload product.json on changes
3. This is more complex and usually not needed

For now, just restart Harbor when you change `product.json`.

