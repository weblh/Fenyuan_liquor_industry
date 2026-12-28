import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import path from 'path'
import { fileURLToPath } from 'url'

const __dirname = path.dirname(fileURLToPath(import.meta.url))

export default defineConfig({
  base: '/fyl/',
  plugins: [react()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src'),
    },
  },
  server: {
    host: true, // 允许局域网 IP 访问（如 192.168.x.x:5173）
    port: 5173,
    proxy: {
      // 本地开发代理到本机后端（勿指向线上，线上 502 会导致验证码/登录失败）
      '/fyl/api': {
        target: 'http://localhost:6001',
        changeOrigin: true,
        rewrite: (p) => p.replace(/^\/fyl\/api/i, '/api'),
      },
    },
  },
})
