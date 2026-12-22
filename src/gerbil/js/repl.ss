;;; -*- Gerbil -*-
;;; Browser repl: load the expander and hand it the repl of gambit's contrib/try
;;; VM, which must already be loaded; see build.sh
package: gerbil/js
(export main)
(import "init"
        (only-in :gerbil/runtime/readtable __*readtable*)
        :gerbil/runtime/system)

;; internal to the runtime; see runtime/loader.ss
(extern namespace: #f set-fetch-library-module!)

;; library.js has the environment variables, as gambit has none in a page. Gambit calls
;; its own procedures for the system directly, so replace those that use them.
(def (page-getenv name . default)
  (or (##inline-host-expression
       "@host2scm@(globalThis.gerbilPage.env.get(@scm2host@(@1@)) ?? false)" name)
      (if (pair? default)
        (car default)
        (error "Unbound OS environment variable" name))))

(def (page-setenv name (value #f))
  (if value
    (##inline-host-statement
     "globalThis.gerbilPage.env.set(@scm2host@(@1@), @scm2host@(@2@));" name value)
    (##inline-host-statement
     "globalThis.gerbilPage.env.delete(@scm2host@(@1@));" name))
  (void))

;; Gambit's procedures are global variables, which set! refuses to assign
(defrules set-global! ()
  ((_ id expr) (##global-var-set! (##make-global-var 'id) expr)))

;; and the modules of :std, which load on first use
(def (connect-page!)
  (set-fetch-library-module!
   (##inline-host-expression
    "@host2scm@((path, forExpander) => globalThis.gerbilPage.library(path, forExpander))"))
  (set-global! getenv page-getenv)
  (set-global! ##getenv page-getenv)
  (set-global! setenv page-setenv))

;; (@doc id) shows the documentation of the binding of id. It resolves id where it is written,
;; as the docs of a name depend on the module that defines it; library.js finds them.
(def (define-doc!)
  (eval '(defsyntax (@doc stx)
           (syntax-case stx ()
             ((macro id)
              (identifier? #'id)
              (let* ((binding (gx#resolve-identifier #'id))
                     (bid (and binding (symbol->string (gx#binding-id binding)))))
                (datum->syntax #'macro
                  (list 'gerbil/js/repl#show-doc bid (symbol->string (stx-e #'id))))))))))

(def (show-doc bid name)
  (display (page-doc bid name)))

(def page-doc
  (##inline-host-expression
   "@host2scm@((bid, name) => globalThis.gerbilPage.doc(bid, name))"))

(def (main)
  (connect-page!)
  (init-gerbil!)
  (define-doc!)
  (input-port-readtable-set! (current-input-port) __*readtable*)
  (output-port-readtable-set! (current-output-port) __*readtable*)
  (displayln (gerbil-greeting))
  ;; start a toplevel repl here, like gxi, instead of letting gambit's main do it,
  ;; as that first looks for an init file on the server
  (##repl-debug #f #f #t))
