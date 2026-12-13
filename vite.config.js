import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';
import { VitePWA } from 'vite-plugin-pwa';

export default defineConfig({
  plugins: [
    react(),
    tailwindcss(),
    VitePWA({
      registerType: 'autoUpdate',
      manifest: {
        name: 'Speaking English',
        short_name: 'Speaking English',
        description: 'Curso completo de ingles do zero a fluencia, com aulas, ditado, pronuncia e tutor IA.',
        lang: 'pt-BR',
        start_url: '/',
        scope: '/',
        display: 'standalone',
        orientation: 'portrait',
        background_color: '#f8fafc',
        theme_color: '#2563eb',
        categories: ['education'],
        icons: [
          { src: '/logo-bandeiras.svg', sizes: 'any', type: 'image/svg+xml', purpose: 'any' },
          { src: '/logo-bandeiras.svg', sizes: 'any', type: 'image/svg+xml', purpose: 'maskable' }
        ]
      },
      workbox: {
        maximumFileSizeToCacheInBytes: 8 * 1024 * 1024,
        globPatterns: ['**/*.{js,css,html,svg,png,json,woff,woff2}'],
        navigateFallback: '/index.html',
        cleanupOutdatedCaches: true,
        runtimeCaching: [
          {
            urlPattern: ({ url }) => url.pathname.includes('/storage/v1/object/public/audios/'),
            handler: 'CacheFirst',
            options: {
              cacheName: 'audios-v1',
              expiration: { maxEntries: 2500, maxAgeSeconds: 60 * 60 * 24 * 60 },
              cacheableResponse: { statuses: [0, 200] }
            }
          },
          {
            urlPattern: ({ url }) => url.pathname.endsWith('/conteudo.json'),
            handler: 'StaleWhileRevalidate',
            options: { cacheName: 'conteudo-v1' }
          }
        ]
      }
    })
  ],
  server: { port: 5173 }
});