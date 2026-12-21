;;; -*- Gerbil -*-
;;; The npm package: start the runtime and hand its evaluator to javascript. It evaluates
;;; scheme until gerbil-scheme/src/expander.js loads the expander
package: gerbil/js
(export main)
(import "init"
        (only-in :gerbil/runtime/loader load-module load-path add-load-path!)
        (only-in :gerbil/runtime/readtable __*readtable*))

;; internal to the runtime; see runtime/loader.ss
(extern namespace: #f set-fetch-library-module!)

;; load a compiled module
(def (load-compiled path)
  (load path)
  (void))

;; run a compiled module and return the values of global variables, from their names
(def (import-values modpath names)
  (load-module modpath)
  (vector-map
   (lambda (name)
     (let (value (##global-var-ref (##make-global-var (string->symbol name))))
       (if (##unbound? value) (void) value)))
   names))

;; the rest is for gerbil-scheme/src/compile.js, which loads the expander and the compiler
(extern namespace: #f
  gx#import-module gx#current-compilation-target gx#current-expander-compiling?
  gx#expander-context-id gx#module-context? gx#module-context-path
  gx#module-context-import gx#module-context-export
  gx#module-import? gx#module-import-source
  gx#module-export? gx#module-export-context gx#module-export-name gx#module-export-phi
  gx#import-set? gx#import-set-source
  gx#core-resolve-module-export gx#runtime-binding? gx#binding-id
  gx#import-binding? gx#import-binding-e)

;; compile a file to scheme. root is #f or the directory of its gerbil.pkg
(def (compile-file path root outdir optimize?)
  (when (and root (not (member root (load-path))))
    (add-load-path! root))
  (load-module "gerbil/compiler/driver")
  ((eval 'gxc#compile-module) path
   [target: 'js output-dir: outdir keep-scm: #t
    optimize: optimize? generate-ssxi: optimize?])
  (void))

;; expand a file again, as the expander remembers the modules
(def (reload-source path)
  (parameterize ((gx#current-compilation-target 'js)
                 (gx#current-expander-compiling? #t))
    (gx#import-module path #t))
  (void))

;; the files that a module imports, but not those of the library
(def (module-imports ctx path)
  (def (import-context in)
    (cond
     ((gx#module-context? in) in)
     ((gx#module-import? in) (import-context (gx#module-import-source in)))
     ((gx#module-export? in) (import-context (gx#module-export-context in)))
     ((gx#import-set? in) (import-context (gx#import-set-source in)))
     (else #f)))
  (let lp ((rest (gx#module-context-import ctx)) (paths []))
    (match rest
      ([in . rest]
       (let* ((ctx (import-context in))
              (from (and ctx (gx#module-context-path ctx)))
              (from (if (pair? from) (last from) from))) ; a module in a module
         (if (and (string? from)
                  (not (equal? from path))
                  (not (string-prefix? "/gerbil/lib/" from))
                  (not (member from paths)))
           (lp rest (cons from paths))
           (lp rest paths))))
      (else (reverse paths)))))

;; what a module exports at runtime, as (name global-variable) ...
(def (module-exports ctx)
  (def (resolve bind)                   ; it can export what it imports
    (if (gx#import-binding? bind)
      (resolve (gx#import-binding-e bind))
      bind))
  (let lp ((rest (gx#module-context-export ctx)) (result []))
    (match rest
      ([out . rest]
       (let (bind (and (gx#module-export? out)
                       (eqv? (gx#module-export-phi out) 0)
                       (resolve (gx#core-resolve-module-export out))))
         (if (and bind (gx#runtime-binding? bind))
           (lp rest (cons [(symbol->string (gx#module-export-name out))
                           (symbol->string (gx#binding-id bind))]
                          result))
           (lp rest result))))
      (else result))))

;; the exports of a file that is compiled, and for it and all the files that it needs
;; (path id import-path ...)
(def (module-info path)
  (def seen (make-hash-table))
  (def (visit path)
    (unless (hash-get seen path)
      (let* ((ctx (gx#import-module path))
             (imports (module-imports ctx path)))
        (hash-put! seen path
                   (cons* path (symbol->string (gx#expander-context-id ctx)) imports))
        (for-each visit imports))))
  (visit path)
  [(module-exports (gx#import-module path)) (map cdr (hash->list seen))])

;; evaluate all the forms in a string and return the value of the last one
(def (eval-string str)
  (let (port (open-input-string str))
    (input-port-readtable-set! port __*readtable*)
    (let loop ((result (void)))
      (let (form (read port))
        (if (eof-object? form)
          result
          (loop (eval form)))))))

(def (error->string exn)
  (call-with-output-string (cut display-exception exn <>)))

;; There is no console to debug an error in a thread with, so print it and end the thread;
;; thread-join! raises it again. The default starts a repl, which fails to read, forever.
(def (thread-exception-handler exn continue)
  (let (port (current-error-port))
    (display-exception exn port)
    (force-output port))
  (continue exn))

(def (main)
  (with-catch
    (lambda (exn)
      (##inline-host-statement "_failed(@scm2host@(@1@));" (error->string exn)))
    (lambda ()
      (init-runtime!)
      (##primordial-exception-handler-hook-set! thread-exception-handler)
      ;; these become javascript functions that return a promise; see loader.js
      (##inline-host-statement "embed({ evaluate: @1@, load: @2@, importValues: @3@,
                                  compileFile: @4@, reloadSource: @5@, moduleInfo: @6@,
                                  setFetchLibrary: @7@ });"
                               eval-string load-compiled import-values
                               compile-file reload-source module-info
                               set-fetch-library-module!)))
  ;; gambit exits when this returns, so wait forever
  (let (forever (make-mutex))
    (mutex-lock! forever)
    (mutex-lock! forever)))
