;;; Compile the maintained declarations with the bootstrap compiler. The
;;; installed sidecar needs only their optimizer facts and Scheme inline rules.
(import :gerbil/compiler/optimize :gerbil/compiler/optimize-base :gerbil/expander)

(def (builtin-records)
  (def info (make-optimizer-info))
  (def (name<? a b)
    (string<? (symbol->string (car a)) (symbol->string (car b))))
  (def (named-entries table)
    (list-sort name<?
      (filter (lambda (entry) (symbol? (car entry)))
        (hash->list table))))
  (parameterize ((current-compile-optimizer-info info))
    (import-module "gerbil/builtin.ssxi.ss" #t #t)
    (import-module "gerbil/builtin-inline-rules.ssxi.ss" #t #t)
    (let ((classes (named-entries (optimizer-info-classes info)))
          (types (named-entries (optimizer-info-type info))))
      ['begin
       (map (lambda (entry)
              ['declare-builtin-class (car entry) {typedecl (cdr entry)}])
         classes) ...
       (map (lambda (entry)
              ['declare-type (car entry) {typedecl (cdr entry)}])
         types) ...
       (map (lambda (rule) (cons* 'declare-inference-rule (car rule) (cadr rule) (caddr rule)))
         (list-sort name<?
           (foldl append [] (hash-values (optimizer-info-inference-rules info))))) ...
       (filter-map (lambda (entry)
                     (let (proc (cdr entry))
                       (and (!lambda? proc)
                            (alet (code (!lambda-inline-typedecl proc))
                              ['declare-inline-rule! (car entry) code]))))
         types) ...])))

(call-with-output-file (getenv "GERBIL_BUILTIN_SSXI")
  (lambda (port)
    (write-ssxi 'gerbil/builtin (builtin-records) port)))
