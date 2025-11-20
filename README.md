# Harbor IDE

Browser-based development environment using Eclipse Theia IDE compiled for ARM64.

## Building with GitHub Actions

This project uses GitHub Actions to compile Theia IDE for ARM64 architecture, following the approach described in [this guide](https://silenwang.github.io/en/2025/06/16/%E4%BD%BF%E7%94%A8github-action%E7%BC%96%E8%AF%91arm%E7%89%88%E7%9A%84theia-ide/).

### How it works

1. **GitHub Actions Workflow** (`.github/workflows/build-theia-arm.yml`):
   - Checks out the official Theia repository
   - Builds the browser edition for ARM64
   - Packages the compiled files into a tarball
   - Creates a GitHub release with the compiled binaries

2. **Trigger the build**:
   - Push to `main` or `master` branch (automatic)
   - Or manually trigger from the Actions tab (workflow_dispatch)

3. **Using the compiled version**:
   - Download the release from GitHub Releases
   - Extract the archive: `tar -xzf theia-browser-arm64.tar.gz`
   - Navigate to the extracted directory
   - Install dependencies: `yarn install` (if needed)
   - Run Theia: `yarn browser start`
   - Open http://localhost:3000 in your browser

## Local Development

If you want to work with Theia source code locally:

```bash
npm install
yarn install
yarn browser build
yarn browser start
```

## Notes

- The GitHub Actions workflow compiles Theia for ARM64 architecture
- The browser edition doesn't require native modules, avoiding compilation issues
- Pre-compiled releases are available in the GitHub Releases section
- The workflow uses Node.js with ARM64 architecture for cross-compilation
