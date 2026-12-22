// What the Gerbil components need from vite: the stylesheets of their shadow roots, their
// assets, and the theme, in globalThis.gerbilDoc (base.ss, element.ss, app.ss).
import tailwind from './tailwind.css?inline'
import highlight from '../../highlight.css?inline'
import app from './app.css?inline'
import { themePreference, effectiveTheme, cycleThemePreference } from './theme.js'
import gerbil from './assets/gerbil.svg'
import favicon from '../../favicon.svg'

const sheet = (css) => { const sheet = new CSSStyleSheet(); sheet.replaceSync(css); return sheet }

globalThis.gerbilDoc = {
  sheets: [tailwind, highlight, app].map(sheet),
  assets: { 'gerbil.svg': gerbil, 'favicon.svg': favicon },
  themePreference, effectiveTheme, cycleThemePreference,
}
