;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; What the components of the app share: element.ss, the assets, and the theme. Each
;;; host carries the effective theme in data-theme, for Tailwind's dark: (theme.js), from
;;; globalThis.gerbilDoc (shell.js).
(import :std/js "element")
(export (import: "element") asset watch-theme! unwatch-theme!)

;; The URL of an asset of the app that shell.js imports, by its name.
(def (asset name)
  (js-get (js-global 'gerbilDoc) 'assets name))

(def (watch-theme! self)
  (js! "const host = @1@;
        host.theme = () => { host.dataset.theme = gerbilDoc.effectiveTheme(); };
        host.theme();
        addEventListener('gerbil-doc-theme', host.theme);"
       self))

(def (unwatch-theme! self)
  (js! "removeEventListener('gerbil-doc-theme', @1@.theme);" self))
