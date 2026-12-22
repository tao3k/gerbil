// The documentation app. `make doc` writes the pages into build/doc and then builds
// this into the same directory; `pnpm dev` serves the pages from there.
import { defineConfig } from 'vite'
import tailwindcss from '@tailwindcss/vite'
import gerbil from 'gerbil-loader/vite'
import { cssShadowDOM } from './packages/@spinal/shadow-css/index.ts'

const site = new URL('../../build/doc', import.meta.url).pathname

export default defineConfig(({ command }) => ({
  base: './',
  publicDir: command === 'serve' ? site : false,
  build: { outDir: site, emptyOutDir: false, assetsDir: 'app' },
  server: { port: 5190 },
  plugins: [tailwindcss(), cssShadowDOM({ command }), gerbil()],
}))
