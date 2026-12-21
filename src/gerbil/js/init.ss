;;; -*- Gerbil -*-
;;; Start gerbil in an environment without its installed files: the library is in fs.js
;;; and the code is linked in; see build.sh
package: gerbil/js
(export init-gerbil! init-runtime! init-expander!)
(import :gerbil/runtime/init
        :gerbil/runtime/loader
        (only-in :gerbil/runtime/readtable __*readtable*)
        :gerbil/runtime/system)

;; runtime/init.ss only defines this in js
(extern namespace: #f set-linked-libdir!)
;; expander/init.ss defines this; the expander is linked in or loaded before it is called
(extern namespace: #f gerbil-load-expander!)


;; a package and its modules, for gerbil-runtime-init!
(def (package-modules package names)
  (cons package (map (cut string-append package "/" <>) names)))

(def runtime-modules
  (package-modules "gerbil/runtime"
    '("gambit" "util" "table" "control" "system" "c3" "mop" "mop-system-classes" "error"
      "interface" "hash" "thread" "readtable" "repl" "loader" "init")))
(def expander-modules
  (package-modules "gerbil/expander"
    '("ast" "common" "stx" "index" "core" "top" "module" "compile" "root" "stxcase" "bootstrap" "init")))

;; Evaluate a string of javascript. As this is an async function, it raises
;; javascript errors here and waits for promises. The gambit primitives let the errors
;; escape, which kills the repl.
(def (js-eval code)
  ((##host-function-memoized js-eval-descr) code))

;; this is evaluated on first use, as a page can forbid eval; the rest doesn't need it
(def js-eval-descr
  (box "(async (code) => (1, eval)(code))"))

;; like ##host-function-memoized, but with js-eval
(def (js-function descr)
  (when (string? (unbox descr))
    (set-box! descr (js-eval (unbox descr))))
  (unbox descr))

;; javascript in infix syntax: the reader turns \a+b into (six.infix ast), which
;; gambit's expander turns into a call to a javascript function. The expander works
;; on datums, so name the scheme expressions in the ast and put them back afterwards,
;; to preserve their lexical context. A scheme expression is a datum that isn't a node
;; of six, as \datum reads, or a quasiquote, as `datum reads with the old syntax.
(def (define-six-infix!)
  (eval '(defsyntax (six.infix stx)
           (def exprs '())
           (def (scheme-expr stx)
             (let (name (gensym))
               (set! exprs (cons (cons name stx) exprs))
               name))
           ;; stx-car and stx-cdr, not stx-e, so that the parts keep the marks of the macro
           (def (items stx)
             (if (stx-pair? stx) (cons (stx-car stx) (items (stx-cdr stx))) '()))
           (def (six-head stx)
             (and (stx-pair? stx)
                  (let (head (stx-e (stx-car stx)))
                    (and (symbol? head)
                         (let (str (symbol->string head))
                           (and (>= (string-length str) 4)
                                (string=? (substring str 0 4) "six.")))
                         head))))
           (def (name-node stx)
             (let ((head (six-head stx))
                   (parts (cdr (items stx))))
               (case head
                 ((six.identifier six.literal six.regex) (syntax->datum stx))
                 ;; the type and the parameters, then the body
                 ((six.procedure)
                  (cons head (append (map syntax->datum (list (car parts) (cadr parts)))
                                     (map name-exprs (cddr parts)))))
                 ;; the identifier, the type and dimensions, then the value
                 ((six.define-variable)
                  (cons head (append (list (name-exprs (car parts)))
                                     (map syntax->datum (list (cadr parts) (caddr parts)))
                                     (map name-exprs (cdddr parts)))))
                 (else (cons head (map name-exprs parts))))))
           (def (name-exprs stx)
             (cond
              ((six-head stx) (name-node stx))
              ((and (stx-pair? stx) (eq? (stx-e (stx-car stx)) 'quasiquote) (stx-pair? (stx-cdr stx)))
               (scheme-expr (stx-car (stx-cdr stx))))
              ((or (stx-pair? stx) (symbol? (stx-e stx))) (scheme-expr stx))
              (else (syntax->datum stx))))
           (syntax-case stx ()
             ((macro ast)
              (let* ((ast (name-exprs #'ast))
                     (call (_six/six-expand#six.infix-js-expand
                            (##sourcify (list 'six.infix ast) (##make-source #f #f)))))
                (datum->syntax #'macro
                  (if (pair? (car call)) ; ((##host-function-memoized 'descr) name ...)
                    (cons (cons 'gerbil/js/init#js-function (cdar call))
                          (map (lambda (name) (cdr (assq name exprs))) (cdr call)))
                    call)))))))) ; it raises an error, for import

;; expand to a call of a javascript function, where @1@ in its body is the first
;; argument and so on
(def (js-call-expand before code after args)
  (let* ((indexes (map number->string (iota (length args) 1)))
         (params (map (cut string-append "___arg" <>) indexes))
         (body (##expand-inline-host-code code (map cons indexes params))))
    `((gerbil/js/init#js-function
       ',(box (string-append "(async function (" (string-join params ",") ") {"
                             before body after "\n})")))
      ,@args)))

(def (host-eval-expand code args)
  (js-call-expand "return (" code "\n);" args))
(def (host-exec-expand code args)
  (js-call-expand "" code "" args))
(def (host-decl-expand code args)
  `(gerbil/js/init#js-eval ,(string-append code "\n;void 0")))

;; gambit's forms for strings of javascript; its own macros don't accept the quoted
;; strings that our expander produces
(def (define-host-forms!)
  (for-each
    (lambda (form)
      (let ((name (car form)) (alias (cadr form)) (expand (caddr form)))
        (eval `(defsyntax (,name stx)
                 (syntax-case stx ()
                   ((macro code . args)
                    (and (stx-string? #'code) (stx-list? #'args))
                    (datum->syntax #'macro
                      (,expand (stx-e #'code) (syntax->list #'args)))))))
        (eval `(define-alias ,alias ,name))))
    '((##host-eval host-eval gerbil/js/init#host-eval-expand)
      (##host-exec host-exec gerbil/js/init#host-exec-expand)
      (##host-decl host-decl gerbil/js/init#host-decl-expand))))

;; start the runtime of a program that has other modules of gerbil linked in too
(def (init-runtime! (linked-modules []))
  (gerbil-runtime-init! (append runtime-modules linked-modules))
  ;; this is in memory, see fs.js; there is no environment to set GERBIL_HOME in
  (set-load-path! ["/gerbil/lib"])
  (set-linked-libdir! "/gerbil/lib"))

;; start the expander, which has to be loaded
(def (init-expander!)
  (gerbil-load-expander!)
  ;; gambit wraps ##begin around scripts
  (eval '(define-alias ##begin begin))
  (define-six-infix!)
  (define-host-forms!)
  (##main-readtable-set! __*readtable*))

;; start a program that has the expander linked in
(def (init-gerbil!)
  (init-runtime! expander-modules)
  (init-expander!))
