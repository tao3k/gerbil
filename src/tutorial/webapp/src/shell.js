// © Gerbil contributors
// What the elements need from JavaScript: the stylesheet of their shadow roots
// (element.ss adopts globalThis.gerbilDoc.sheets).
const css = `
  :host { display: block; margin: 1rem 0; font-family: system-ui, sans-serif; }
  button { cursor: pointer; }
  li { margin: 0.25rem 0; }
  .tip { color: #92400e; }
`
const sheet = new CSSStyleSheet()
sheet.replaceSync(css)
globalThis.gerbilDoc = { sheets: [sheet] }
