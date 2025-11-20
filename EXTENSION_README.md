# Harbor Extension for VSCodium

This is a VSCode extension built with Vite for hot reload development, designed to work with VSCodium.

## Setup

### 1. Build VSCodium (if not already built)

First, you need to build VSCodium:

```powershell
.\setup\check-dependencies.ps1
.\setup\build.ps1
```

Or manually:
```powershell
cd codium
powershell -ExecutionPolicy ByPass -File .\dev\build.ps1
```

The built VSCodium will be in `codium\VSCode-win32-x64\Code.exe`

### 2. Install Extension Dependencies

```powershell
npm install
```

### 3. Build the Extension

```powershell
npm run compile
```

## Development

### Watch Mode (Hot Reload)

Start Vite in watch mode to automatically rebuild on changes:

```powershell
npm run dev
```

This will watch for changes and rebuild automatically. Keep this running in a terminal.

### Run the Extension

#### Option 1: Using VS Code/VSCodium Debugger

1. Open this folder in VSCodium (or VS Code)
2. Press `F5` or go to Run > Start Debugging
3. Select "Run Extension in VSCodium" (if VSCodium is built locally)
   - OR "Run Extension (System VSCodium)" (if VSCodium is installed system-wide)

This will open a new VSCodium window with your extension loaded.

#### Option 2: Manual Installation

1. Build the extension: `npm run compile`
2. Package it: `vsce package` (requires `vsce` tool: `npm install -g @vscode/vsce`)
3. Install in VSCodium: `codium --install-extension harbor-1.0.0.vsix`

## Project Structure

```
.
├── src/
│   └── extension.ts      # Main extension entry point
├── out/                  # Compiled output (generated)
├── package.json          # Extension manifest
├── vite.config.js        # Vite configuration
└── tsconfig.json         # TypeScript configuration
```

## Hot Reload Workflow

1. **Start watch mode**: `npm run dev` (keeps running)
2. **Make changes** to `src/extension.ts` or other source files
3. **Vite automatically rebuilds** the extension
4. **Reload the extension** in the Extension Development Host:
   - Press `Ctrl+R` in the Extension Development Host window
   - Or use Command Palette: "Developer: Reload Window"

## Building for Production

```powershell
npm run compile
```

This creates the production build in `out/extension.js`.

## Testing

The extension includes a sample command "Hello World". To test:

1. Run the extension (F5)
2. Open Command Palette (Ctrl+Shift+P)
3. Type "Hello World" and run the command
4. You should see a notification: "Hello World from Harbor!"

## Customization

Edit `src/extension.ts` to add your functionality. The extension is set up with:
- TypeScript support
- Vite for fast builds
- Hot reload capability
- VSCodium integration

## Notes

- The extension is configured to work with VSCode API version 1.80.0+
- Vite watch mode provides fast rebuilds during development
- The launch configuration supports both local and system VSCodium installations


