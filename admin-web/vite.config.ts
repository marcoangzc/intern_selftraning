import tailwindcss from '@tailwindcss/vite'
import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

export default defineConfig({
  plugins: [react(), tailwindcss()],
  server: {
    port: 5173,
    // Dev proxy: the browser calls /api/... on :5173, Vite forwards it to Spring Boot on :8080.
    proxy: { '/api': 'http://localhost:8080' },
  },
})
