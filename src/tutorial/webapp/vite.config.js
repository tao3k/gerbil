// © Gerbil contributors
// The .ss files are compiled to JavaScript modules by gerbil-loader, as vite builds.
import { defineConfig } from 'vite'
import gerbil from 'gerbil-loader/vite'

export default defineConfig({
  base: './',
  server: { host: true, port: 5191 },
  plugins: [gerbil()],
})
