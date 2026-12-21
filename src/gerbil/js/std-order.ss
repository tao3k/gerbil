;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The modules of the standard library in the order to compile them, for build.sh: those of
;;; std/build-spec.ss, each after the modules it imports. Run it in src, with the gerbil
;;; being built:
;;;   gxi gerbil/js/std-order.ss > <file>
;;; std.ss compiles them. This is a process of its own, as it loads modules of std (the
;;; build spec needs them), and the process that compiles std for js must not have the C
;;; ones of the same modules.
(import :gerbil/expander
        :std/build-config
        :std/make
        (only-in :std/list/list append-map))

(include "../../std/build-spec.ss")

;; The names of the modules of the spec, such as "text/json", in its order.
(def (spec-modules)
  (let loop ((spec (build-spec)) (names []))
    (match spec
      ([] (reverse names))
      ([(? string? name) . rest] (loop rest (cons name names)))
      ([[(? keyword?) (? string? name) . _] . rest] (loop rest (cons name names)))
      ([_ . rest] (loop rest names)))))

(def (module-file name) (string-append "std/" name ".ss"))

;; A path without . and .., as path-expand leaves them: "/std/a/./b/../c" is "/std/a/c".
(def (clean-path path)
  (let loop ((parts (string-split path #\/)) (out []))
    (match parts
      ([] (string-join (reverse out) "/"))
      (["." . rest] (loop rest out))
      ([".." . rest] (loop rest (if (pair? out) (cdr out) out)))
      ([part . rest] (loop rest (cons part out))))))

;; The modules of std that a module imports: the imports at its top level, also in
;; begin and cond-expand. The reader reads them, so comments and strings don't count.
;; A module in another language, "#lang :std/x" on its first line, imports that one.
(def (module-imports name)
  (def dir (path-directory (string-append "/std/" name)))
  (def (std-name spec)
    (cond
     ((symbol? spec)
      (let (s (symbol->string spec))
        (cond
         ((string-prefix? ":std/" s) (substring s 5 (string-length s)))
         ((string-prefix? "." s) (std-name s))  ; ./x and ../x are relative, as "x" is
         (else #f))))
     ((string? spec)
      (let (path (clean-path (path-expand spec dir)))
        (and (string-prefix? "/std/" path)
             (path-strip-extension (substring path 5 (string-length path))))))
     (else #f)))
  (def (specs form)
    (match form
      (['import . specs] (flatten specs))
      (['begin . body] (append-map specs body))
      (['cond-expand . clauses]
       (append-map (lambda (clause) (if (pair? clause) (append-map specs (cdr clause)) []))
                   clauses))
      (else [])))
  (def (flatten spec)
    (if (pair? spec) (append-map flatten spec) [spec]))
  (let (first-line (call-with-input-file (module-file name) read-line))
    (if (and (string? first-line) (string-prefix? "#lang " first-line))
      (filter-map std-name [(read (open-input-string (substring first-line 6 (string-length first-line))))])
      (filter-map std-name
                  (append-map (lambda (stx) (specs (syntax->datum stx)))
                              (read-syntax-from-file (module-file name)))))))

;; The modules in an order where each comes after those it imports, otherwise as in the
;; spec. A cycle is an error.
(def (import-order names)
  (def known (make-hash-table))
  (def state (make-hash-table))
  (def order [])
  (for-each (cut hash-put! known <> #t) names)
  (def (visit name path)
    (case (hash-get state name)
      ((done) (void))
      ((active) (error "import cycle" (reverse (cons name path))))
      (else
       (hash-put! state name 'active)
       (for-each (lambda (dep) (when (hash-get known dep) (visit dep (cons name path))))
                 (module-imports name))
       (hash-put! state name 'done)
       (set! order (cons name order)))))
  (for-each (cut visit <> []) names)
  (reverse order))

(def (main)
  (for-each displayln (import-order (spec-modules))))
