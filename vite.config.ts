import tailwindcss from '@tailwindcss/vite';
import react from '@vitejs/plugin-react';
import path from 'path';
import {defineConfig} from 'vite';

export default defineConfig(() => {
  return {
    base: './',
    plugins: [react(), tailwindcss()],
    resolve: {
      alias: {
        '@': path.resolve(__dirname, '.'),
      },
    },
    build: {
      outDir: 'dist',
      emptyOutDir: true,
      rollupOptions: {
        output: {
          inlineDynamicImports: true,
          entryFileNames: 'assets/app.js',
          assetFileNames: 'assets/app.[ext]'
        }
      }
    },
    server: {
      port: 3000,
      host: true,
      strictPort: true,
      hmr: process.env.DISABLE_HMR !== 'true',
      watch: process.env.DISABLE_HMR === 'true' ? null : {
        ignored: [
          '**/database/**',
          '**/backend/**',
          '**/.venv/**',
          '**/*.db',
          '**/*.db-wal',
          '**/*.db-shm',
          '**/*.log',
          '**/.pytest_cache/**',
          '**/brain/**'
        ]
      },

      proxy: {
        '/api': {
          target: 'http://127.0.0.1:5000',
          changeOrigin: true,
        },
        '/device': {
          target: 'http://127.0.0.1:5000',
          changeOrigin: true,
        },
        '/devices': {
          target: 'http://127.0.0.1:5000',
          changeOrigin: true,
        },
        '/debug': {
          target: 'http://127.0.0.1:5000',
          changeOrigin: true,
        },
      },
    },
  };
});
