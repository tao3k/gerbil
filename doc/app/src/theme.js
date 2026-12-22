// The colour scheme: the preference is 'system', 'light' or 'dark', in localStorage, and
// 'system' when unset; the effective theme is 'light' or 'dark'.
//
// Tailwind's dark: variant is :host([data-theme=dark]) & (tailwind.css), so each component
// host carries the effective theme in data-theme (BaseElement), as a class on <html> is
// invisible in a shadow root. <html data-theme> drives the page itself (index.html).
// A change fires gerbil-doc-theme on window.
const key = 'gerbil-doc-theme'
const media = matchMedia('(prefers-color-scheme: dark)')

export function themePreference() {
  const pref = localStorage.getItem(key)
  return pref === 'light' || pref === 'dark' ? pref : 'system'
}

export function effectiveTheme(pref = themePreference()) {
  if (pref === 'system') return media.matches ? 'dark' : 'light'
  return pref
}

export function applyTheme() {
  const theme = effectiveTheme()
  document.documentElement.dataset.theme = theme
  window.dispatchEvent(new CustomEvent('gerbil-doc-theme', { detail: { theme, preference: themePreference() } }))
}

export function setThemePreference(pref) {
  if (pref === 'system') localStorage.removeItem(key)
  else localStorage.setItem(key, pref)
  applyTheme()
}

// system → light → dark → system
export function cycleThemePreference() {
  const next = { system: 'light', light: 'dark', dark: 'system' }[themePreference()]
  setThemePreference(next)
  return next
}

media.addEventListener('change', () => { if (themePreference() === 'system') applyTheme() })
// another tab changed it
window.addEventListener('storage', (event) => { if (event.key === key) applyTheme() })
document.documentElement.dataset.theme = effectiveTheme()
