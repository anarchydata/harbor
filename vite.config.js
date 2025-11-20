import { defineConfig } from 'vite';
import { resolve } from 'path';

export default defineConfig({
  esbuild: {
    target: 'node16'
  },
  build: {
    lib: {
      entry: resolve(__dirname, 'src/extension.ts'),
      formats: ['cjs'],
      fileName: 'extension'
    },
    outDir: 'out',
    rollupOptions: {
      external: ['vscode'],
      output: {
        entryFileNames: 'extension.js',
        format: 'cjs'
      }
    },
    sourcemap: true,
    minify: false
  },
  resolve: {
    alias: {
      '@': resolve(__dirname, 'src')
    }
  },
  plugins: [
    {
      name: 'typescript',
      buildStart() {
        // This ensures TypeScript files are handled
      }
    }
  ]
});
