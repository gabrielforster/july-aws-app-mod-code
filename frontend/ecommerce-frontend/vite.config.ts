import { resolve } from 'path';
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  root: resolve(__dirname, 'src/pages'),
  publicDir: resolve(__dirname, 'public'),
  plugins: [react()],
  server: {
    port: 8080,
  },
  build: {
    outDir: resolve(__dirname, './lib'),
    rollupOptions: {
      input: {
        home: resolve(__dirname, './src/pages/home/index.html'),
        customers: resolve(__dirname, './src/pages/customers/index.html'),
        orders: resolve(__dirname, './src/pages/orders/index.html'),
        payments: resolve(__dirname, './src/pages/payments/index.html'),
        shipments: resolve(__dirname, './src/pages/shipments/index.html'),
      },
    },
  },
});
