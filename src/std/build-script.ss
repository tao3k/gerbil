;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; package build script template

;; Avoid eager expand-time imports of `:std/make` and `:std/source`:
;; `build.ss` scripts only need `defbuild-script` at macro-expansion time and
;; load `std/make` lazily at runtime when executing `compile` or `clean`.
(export defbuild-script)

(def (build-main args build-spec keys that-file)
  (def (parse-options opts)
    (let lp ((rest opts) (options []))
      (match rest
        ([] options)
        (["--release" . rest]
         (lp rest (cons* build-release: #t options)))
        (["--optimized" . rest]
         (lp rest (cons* build-optimized: #t options)))
        (["--debug" . rest]
         (lp rest (cons* debug: #t options)))
        (["--fast" . rest]
         (lp rest (cons* build-fast: #t options)))
        (else
         (error "Unexpected " rest)))))
  (def srcdir
    (path-normalize (path-directory that-file)))
  (def (resolve-make-proc sym)
    (load-module "std/make")
    (##global-var-ref (##make-global-var sym)))
  (def (build options)
    (apply (resolve-make-proc 'std/make#make) build-spec srcdir: srcdir (append options keys)))
  (def (clean)
    (apply (resolve-make-proc 'std/make#make-clean) build-spec srcdir: srcdir keys))

  (match args
    (["meta"] (write '("spec" "compile" "clean")) (newline))
    (["spec"] (pretty-print build-spec))
    (["compile" . options] (build (parse-options options)))
    (["clean"] (clean))
    ([] (build []))))

(defsyntax (defbuild-script stx)
  (syntax-case stx ()
    ((macro build-spec keys ...)
     (let* ((loc  (AST-locat #'macro))
            (file (and loc (vector-ref loc 0))))
       (with-syntax ((@main (stx-identifier #'macro 'main))
                     (file  file))
         #'(def (@main . args)
             (build-main args build-spec [keys ...] 'file)))))))
