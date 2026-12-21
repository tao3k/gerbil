;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; #lang :javascript, the prelude for modules in JavaScript
(import (except-in :gerbil/core Promise)  ; which is a type
        ./javascript/object
        ./javascript/operator
        ./javascript/runtime
        ./javascript/cache
        ./javascript/promise
        ./javascript/builtins
        (only-in ./javascript/builtins/regexp new-regexp)
        (only-in ./javascript/builtins/binary js-bytes)
        (phi: +1
              :gerbil/core
              :gerbil/expander
              ./javascript/reader))

(export %%app %%ref %%begin-module
        (phi: +1 read-module-body)
        ;; the names in the code from compiler.ss
        (rename: and js%and) (rename: append js%append) (rename: apply js%apply)
        (rename: new-regexp js%new-regexp) (rename: begin js%begin) (rename: def js%def) (rename: export js%export)
        (rename: if js%if) (rename: import js%import) (rename: lambda js%lambda)
        (rename: let js%let) (rename: let* js%let*) (rename: letrec* js%letrec*)
        (rename: list js%list) (rename: not js%not) (rename: only-in js%only-in) (rename: prefix-in js%prefix-in) (rename: namespace js%namespace) (rename: own-global js%own-global) (rename: typeof-variable js%typeof-variable)
        (rename: or js%or) (rename: quote js%quote) (rename: rename-in js%rename-in)
        (rename: set! js%set!) (rename: vector js%vector) (rename: void js%void)
        (prefix-out (import: ./javascript/object) js%)
        (prefix-out (import: ./javascript/operator) js%)
        (prefix-out (import: ./javascript/runtime) js%)
        (prefix-out (import: ./javascript/cache) js%)
        (prefix-out (import: ./javascript/promise) js%)
        ;; for code in Gerbil that uses a module in JavaScript
        js-get js-put! js-call js-new js-await js-bytes
        ;; what the .ssi of a compiled module calls
        load-module
        ;; 19 The Global Object
        (import: ./javascript/builtins))

(begin-syntax
  ;; not with `apply`, as :gerbil/core has too many names for that
  (def (append-map f lst) (foldr (lambda (x rest) (append (f x) rest)) [] lst))
  (def (flatten-imports in)
    (cond
     ((pair? in) (append-map flatten-imports in))
     ((import-set? in) (flatten-imports (import-set-imports in)))
     (else [in])))
  ;; Whether an export is a variable. The binding is the one of the module that defines it, as a
  ;; module can export what it imported. :gerbil/core declares some names that the runtime doesn't
  ;; have, such as `time`, which is a macro of Gambit.
  (def (variable-export? export)
    (let loop ((binding (core-resolve-module-export export)) (context (module-export-context export)))
      (cond
       ((import-binding? binding) (loop (import-binding-e binding) (import-binding-context binding)))
       ((and (extern-binding? binding) (string-prefix? "gerbil/core" (symbol->string (expander-context-id context))))
        (not (##unbound? (##global-var-ref (##make-global-var (binding-id binding))))))
       (else (runtime-binding? binding)))))
  ;; a call can't have thousands of arguments
  (def (parts lst (part []) (n 0))
    (cond
     ((null? lst) [(reverse part)])
     ((fx= n 50) (cons (reverse part) (parts lst)))
     (else (parts (cdr lst) (cons (car lst) part) (fx1+ n))))))

;; (namespace module prefix): the object for `import * as`. The names are imported with the prefix.
(defsyntax (namespace stx)
  (syntax-case stx ()
    ((_ from prefix)
     (let (names (filter-map
                  (lambda (in)
                    (and (module-import? in) (eqv? (module-import-phi in) 0)
                         (variable-export? (module-import-source in))
                         (module-import-name in)))
                  (flatten-imports (core-expand-import-source #'from))))
       (with-syntax ((((arg ...) ...)
                      (map (lambda (part)
                             (append-map (lambda (name) [['quote name] (stx-identifier #'prefix #'prefix name)]) part))
                           (parts names))))
         #'(make-namespace (list arg ...) ...))))))

;; 13.5.3: “If IsUnresolvableReference(val) is true, return "undefined"”
(defsyntax (typeof-variable stx)
  (syntax-case stx ()
    ((_ name) (and (identifier? #'name) (not (resolve-identifier #'name))) #'(quote "undefined"))
    ((_ code) #'(typeof code))))

;; (own-global name): a variable of the module with the value of the builtin `name`, for a module that
;; assigns it. Nothing if `name` isn't a builtin, or has been declared.
(defsyntax (own-global stx)
  (syntax-case stx ()
    ((_ name)
     (with-syntax ((builtin (stx-identifier #'own-global #'name)))
       (let ((used (resolve-identifier #'name)) (ours (resolve-identifier #'builtin)))
         (if (and used (eq? used ours))
           #'(def name (:- builtin :t))
           #'(begin)))))))

;; The names of properties are a symbol, a string, or an integer
(def (js-get obj key) (get obj (to-key key)))
(def (js-put! obj key value) (put! obj (to-key key) value))
(def (js-call obj key . args) (property-value (apply-property obj (to-key key) args)))
(def js-await await-now)
