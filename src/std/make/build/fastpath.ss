;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Dependency Build Ordering, Stat-Validated `.make-fastpath.db`, Source Include
;;; & `.ssi` Dep Extraction, and Package-Level WitnessTree NO-OP Snapshot
;;; (`:std/make/build/fastpath`).

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 list-compiled-object-files
                 has-higher-compiled-object?
                 delete-all-compiled-objects!
                 module-commit-lock-path
                 with-module-commit-lock!)
        :gerbil/expander
        :std/sync/nursery
        :std/list/list
        :std/string/path
        :std/algorithm/witness
        :std/make/build/settings)
(export
  dependency-build-order
  dependency-build-order+hints
  latest-compiled-object
  gxc-native-outputs-ready?
  fastpath-extract-ssi-import-ids
  fastpath-read-ssi-deps
  port-read-lang-module
  fastpath-collect-source-includes
  spec-outputs-complete?
  +make-fastpath-db-version+
  +make-fastpath-db-file+
  make-fastpath-db make-fastpath-db?
  make-fastpath-db-now
  make-fastpath-db-disk-inc
  make-fastpath-db-disk-ssi
  make-fastpath-db-disk-exe
  make-fastpath-db-disk-wit
  make-fastpath-db-new-wit
  make-fastpath-db-mx
  make-fastpath-db-dirty? make-fastpath-db-dirty?-set!
  fastpath-file-stat
  fastpath-stat-stable?
  fastpath-stat-match?
  load-make-fastpath-db
  save-make-fastpath-db!
  fastpath-eval-pkg-witness-root
  fastpath-exe-key
  fastpath-get-exe-deps/db
  fastpath-put-exe-deps/db!
  fastpath-read-ssi-deps/db
  fastpath-collect-source-includes/db
  fastpath-seed-includes/db!
  fastpath-seed-ssi/db!)

;; Order specs by declared consumer count AND return the extracted per-module
;; import/export/prelude hint table in a SINGLE parallel `core-read-module` pass
;; (eliminating duplicate full-source re-reads on large clean rebuilds).
(def (dependency-build-order+hints specs module-id source-path (workers 1))
  (def consumers (make-hash-table-eq))
  (def positions (make-hash-table-eq))
  (def sizes (make-hash-table-eq))
  (def source-ids (make-hash-table))
  (def resolved-paths (make-hash-table))
  (def hints-tbl (make-hash-table-eq))
  (for-each (lambda (spec position)
              (let ((id (module-id spec)) (path (source-path spec)))
                (hash-put! consumers id 0)
                (hash-put! positions id position)
                (hash-put! sizes id
                           (if (file-exists? path)
                             (with-catch (lambda (_) 0)
                               (lambda () (file-info-size (file-info path))))
                             0))
                (when (member (path-extension path) '(".ss" ".ssi"))
                  (let (norm (__path-normalize-fast (core-resolve-module-path path)))
                    (hash-put! resolved-paths path norm)
                    (hash-put! source-ids norm id)))))
            specs (iota (length specs)))
  (def (source-hints path)
    (def seen (make-hash-table-eq))
    (def dir (path-directory path))
    (def (add-rel-path! rel-str)
      (let ((resolved
             (or (with-catch false
                   (lambda () (core-resolve-module-path rel-str path)))
                 (let* ((cand (if (string-suffix? ".ss" rel-str)
                                rel-str
                                (string-append rel-str ".ss")))
                        (p (path-expand cand dir)))
                   (and (file-exists? p) p)))))
        (when (and resolved (file-exists? resolved))
          (alet (id (hash-get source-ids (__path-normalize-fast resolved)))
            (hash-put! seen id #t)))))
    (def (hint! datum)
      (cond
       ((symbol? datum)
        (let (text (symbol->string datum))
          (cond
           ((and (> (string-length text) 1)
                 (eqv? (string-ref text 0) #\:))
            (hash-put! seen (module-strip-nesting
                             (string->symbol (substring text 1 (string-length text))))
                       #t))
           ((or (string-prefix? "./" text) (string-prefix? "../" text))
            (add-rel-path! text)))))
       ((string? datum)
        (add-rel-path! datum))
       ((pair? datum) (for-each hint! datum))))
    (def (export-hint! datum)
      (when (pair? datum)
        (if (eq? (car datum) import:)
          (for-each hint! (cdr datum))
          (for-each export-hint! datum))))
    (def (form! syntax)
      (when (stx-pair? syntax)
        (case (stx-e (stx-car syntax))
          ((import) (for-each hint! (syntax->datum (stx-cdr syntax))))
          ((export) (for-each export-hint! (syntax->datum (stx-cdr syntax))))
          ((begin) (for-each form! (syntax->list (stx-cdr syntax))))
          ((module)
           (for-each form! (syntax->list (stx-cdr (stx-cdr syntax)))))
          ((cond-expand)
           (for-each
             (lambda (branch)
               (when (stx-pair? branch)
                 (for-each form! (syntax->list (stx-cdr branch)))))
             (syntax->list (stx-cdr syntax)))))))
    (when (and (hash-key? resolved-paths path)
               (equal? (path-extension path) ".ss")
               (file-exists? path)
               (not (call-with-input-file path
                      (lambda (p) (eqv? (peek-char p) #\#)))))
      (let-values (((pre _id _ns body) (core-read-module path)))
        (when pre
          (hint! (if (AST? pre) (syntax->datum pre) pre)))
        (for-each form! (syntax->list body))))
    (hash-keys seen))
  ;; Parse module headers concurrently across SMP VPs via native :std/sync/nursery.
  (let ((spec-hints
         (if (and (> workers 1) (> (length specs) 16))
           (parallel-map
             (lambda (spec)
               (cons (module-id spec) (source-hints (source-path spec))))
             specs
             workers: (min workers (length specs)))
           (map
             (lambda (spec)
               (cons (module-id spec) (source-hints (source-path spec))))
             specs))))
    (for-each
      (lambda (entry)
        (let ((self (car entry))
              (deps (cdr entry)))
          (hash-put! hints-tbl self deps)
          (for-each
            (lambda (dependency)
              (when (and (not (eq? dependency self)) (hash-key? consumers dependency))
                (hash-update! consumers dependency 1+ 0)))
            deps)))
      spec-hints))
  (values
   (list-sort
     (lambda (left right)
       (let* ((left-id (module-id left)) (right-id (module-id right))
              (a (hash-ref consumers left-id)) (b (hash-ref consumers right-id)))
         (cond
          ((not (= a b)) (> a b))
          (else
           (let ((sa (hash-ref sizes left-id 0))
                 (sb (hash-ref sizes right-id 0)))
             (if (not (= sa sb))
               (> sa sb)
               (< (hash-ref positions left-id) (hash-ref positions right-id))))))))
     specs)
   hints-tbl))

(def (dependency-build-order specs module-id source-path (workers 1))
  (let-values (((ordered _hints) (dependency-build-order+hints specs module-id source-path workers)))
    ordered))

(def (latest-compiled-object base)
  (let lp ((n 1) (obj #f))
    (let (next (string-append base ".o" (number->string n)))
      (if (file-exists? next)
        (lp (fx1+ n) next)
        obj))))

;; Ensure every emitted Scheme phase for a C-target module has an up-to-date
;; compiled .oN image, staged .bundle-obj/.o object, or pure manifest loader
;; so retries after an interrupted gsc build do not succeed with missing native
;; phase products.
(def (gxc-native-outputs-ready? mod settings
                                (pkg-bundle-dir #f)
                                (on-bundle-stale! #f)
                                (gsc-opts '()))
  (if (eq? (settings-target settings) 'C)
    (let* ((ssi (library-path mod ".ssi" settings))
           (dir (path-directory ssi))
           (stem (path-strip-directory (path-strip-extension ssi)))
           (loader-base (path-expand stem dir))
           (loader-scm (string-append loader-base ".scm"))
           (static-scm (static-path mod settings))
           (runtime-base (path-expand (string-append stem "~0") dir))
           (runtime-scm (string-append runtime-base ".scm"))
           (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
           (build-lib (and build-home
                           (path-expand "" (path-normalize (path-expand "lib" build-home)))))
           (norm-dir (and (file-exists? dir) (path-normalize dir)))
           (pkg-bundle (and pkg-bundle-dir
                            (path-expand "libgerbil-bundle.o1" pkg-bundle-dir)))
           (pkg-bundle-exists? (and pkg-bundle (file-exists? pkg-bundle)))
           (std-stage-obj
            (lambda (base-name)
              (and build-lib norm-dir
                   (let (norm-base (path-expand base-name norm-dir))
                     (and (string-prefix? (string-append build-lib "std/") norm-base)
                          (let* ((rel (substring norm-base
                                                 (string-length build-lib)
                                                 (string-length norm-base)))
                                 (static-name (shared-static-std0-name rel))
                                 (obj (if static-name
                                        (path-expand (string-append "static/" static-name ".o")
                                                     build-lib)
                                        (path-expand (string-append rel ".o")
                                                     (path-expand ".bundle-obj" build-home))))
                                 (sscm (and static-name
                                            (path-expand (string-append "static/" static-name ".scm")
                                                         build-lib))))
                            (and (file-exists? obj)
                                 (or (not sscm)
                                     (not (file-exists? sscm))
                                     (not (file-newer? sscm obj)))
                                 obj)))))))
           (pkg-stage-obj
            (lambda (base-name)
              (and pkg-bundle-dir norm-dir
                   (let (norm-base (path-expand base-name norm-dir))
                     (and (string-prefix? pkg-bundle-dir norm-base)
                          (let* ((rel (substring norm-base
                                                 (string-length pkg-bundle-dir)
                                                 (string-length norm-base)))
                                 (obj (path-expand (string-append rel ".o")
                                                   (path-expand ".bundle-obj" pkg-bundle-dir))))
                            (and (file-exists? obj) obj)))))))
           (skip-phi-native?
            (gsc-skip-phi-native?
             #f
             gsc-opts
             (and pkg-bundle-dir #t)
             (settings-target settings)))
           (skip-rt-native?
            (gsc-skip-runtime-native?
             #f
             gsc-opts
             (settings-target settings)
             (settings-fast-runtime settings)))
           (phase-ready?
            (lambda (scm)
              (let* ((base-path (path-strip-extension scm))
                     (base-name (path-strip-directory base-path))
                     (all-objs (list-compiled-object-files base-path))
                     (has-disk? (pair? all-objs))
                     (has-higher? (has-higher-compiled-object? base-path))
                     (disk-obj (and has-disk? (not has-higher?) (cdar all-objs))))
                (cond
                 ;; Bundle mode (L3 Incremental Calibration — `inv_NoShadowAfterCommit`):
                 ;; Never let a stale standalone disk `.o1`/`.o2` mask `libgerbil-bundle.o1`!
                 ;; If `.bundle-obj/*.o` (or pure loader) is fresh against `.scm`, self-heal
                 ;; in-place by purging redundant standalone `.o<digits>` (preserving 0-compile
                 ;; NO-OP); otherwise return `#f` so ONLY this single module rebuilds cleanly.
                 (pkg-bundle-dir
                  (cond
                   ((pkg-stage-obj base-name)
                    => (lambda (obj)
                         (and (not (file-newer? scm obj))
                              (begin
                                (when has-disk?
                                  (with-module-commit-lock! (module-commit-lock-path base-path)
                                    (lambda () (delete-all-compiled-objects! base-path #f))))
                                (when (and on-bundle-stale!
                                           pkg-bundle-exists?
                                           (file-newer? obj pkg-bundle))
                                  (on-bundle-stale!))
                                #t))))
                   ((extract-pure-loader-deps scm)
                    (when has-disk?
                      (with-module-commit-lock! (module-commit-lock-path base-path)
                        (lambda () (delete-all-compiled-objects! base-path #f))))
                    (when (and on-bundle-stale!
                               pkg-bundle-exists?
                               (file-newer? scm pkg-bundle))
                      (on-bundle-stale!))
                    #t)
                   (else #f)))
                 ;; Standalone mode: if ANY `.o2+` exists (including gap-orphaned `.o2`),
                 ;; mark ONLY this module dirty so it reconciles back to canonical `.o1`.
                 (has-higher? #f)
                 (disk-obj
                  (not (file-newer? scm disk-obj)))
                 ((std-stage-obj base-name)
                  => (lambda (obj) (not (file-newer? scm obj))))
                 ((and build-lib norm-dir
                       (string-prefix? (string-append build-lib "std/") norm-dir)
                       (extract-pure-loader-deps scm))
                  #t)
                 (else #f)))))
           (runtime-phase-ready?
            (lambda (scm)
              (if (not skip-rt-native?)
                (phase-ready? scm)
                (let* ((base-path (path-strip-extension scm))
                       (base-name (path-strip-directory base-path))
                       (all-objs (list-compiled-object-files base-path))
                       (stage-obj (or (std-stage-obj base-name)
                                      (pkg-stage-obj base-name))))
                  (cond
                   ((and (pair? all-objs) (not (scm-file-has-foreign-forms? scm)))
                    ;; Zero-C dev-tier L3 calibration: purge stale standalone `.o<digits>`
                    ;; shadowing fresh `~0.scm`!
                    (with-module-commit-lock! (module-commit-lock-path base-path)
                      (lambda () (delete-all-compiled-objects! base-path #f)))
                    #t)
                   ((or (pair? all-objs) stage-obj)
                    (phase-ready? scm))
                   (else
                    (not (scm-file-has-foreign-forms? scm))))))))
           (loader-phase-ready?
            (lambda (scm)
              (if (not skip-rt-native?)
                (phase-ready? scm)
                (let* ((base-path (path-strip-extension scm))
                       (base-name (path-strip-directory base-path))
                       (all-objs (list-compiled-object-files base-path))
                       (stage-obj (or (std-stage-obj base-name)
                                      (pkg-stage-obj base-name))))
                  (when (pair? all-objs)
                    (with-module-commit-lock! (module-commit-lock-path base-path)
                      (lambda () (delete-all-compiled-objects! base-path #f))))
                  (if stage-obj
                    (phase-ready? scm)
                    #t)))))
           (phase-prefix (string-append stem "~")))
      (and (file-exists? dir)
           (if (file-exists? loader-scm)
             (loader-phase-ready? loader-scm)
             (and (or (latest-compiled-object loader-base)
                      (std-stage-obj stem)
                      (pkg-stage-obj stem))
                  #t))
           (or (not (file-exists? static-scm))
               (zero? (file-info-size (file-info static-scm)))
               (if (file-exists? runtime-scm)
                 (runtime-phase-ready? runtime-scm)
                 (and (or (latest-compiled-object runtime-base)
                          (std-stage-obj (string-append stem "~0"))
                          (pkg-stage-obj (string-append stem "~0")))
                      #t)))
           (andmap
            (lambda (name)
              (if (and (string-prefix? phase-prefix name)
                       (string-suffix? ".scm" name))
                (let ((full (path-expand name dir)))
                  (cond
                   ((and skip-phi-native?
                         (not (string-suffix? "~0.scm" name)))
                    (let* ((base-path (path-strip-extension full))
                           (base-name (path-strip-directory base-path)))
                      (and (not (latest-compiled-object base-path))
                           (not (pkg-stage-obj base-name)))))
                   ((string-suffix? "~0.scm" name)
                    (runtime-phase-ready? full))
                   (else
                    (phase-ready? full))))
                #t))
            (directory-files dir))))
    #t))

(def (fastpath-extract-ssi-import-ids spec acc)
  (cond
   ((not acc) #f)
   ((symbol? spec)
    (let (s (symbol->string spec))
      (if (and (> (string-length s) 1) (eqv? (string-ref s 0) #\:))
        (cons (module-strip-nesting (string->symbol (substring s 1 (string-length s)))) acc)
        #f)))
   ((pair? spec)
    (case (car spec)
      ((phi:)
       (if (and (pair? (cdr spec)) (pair? (cddr spec)))
         (foldl (lambda (sub a) (fastpath-extract-ssi-import-ids sub a)) acc (cddr spec))
         #f))
      ((spec:)
       (if (and (pair? (cdr spec)) (pair? (cadr spec)))
         (fastpath-extract-ssi-import-ids (caadr spec) acc)
         #f))
      ((runtime:)
       (if (pair? (cdr spec))
         (fastpath-extract-ssi-import-ids (cadr spec) acc)
         #f))
      ((in:)
       (if (pair? (cdr spec))
         (if (not (cadr spec))
           acc
           (fastpath-extract-ssi-import-ids (cadr spec) acc))
         #f))
      (else #f)))
   (else #f)))

;; Read post-expansion dependency module IDs from a compiled .ssi file
;; without macro-expanding the.ss source. Returns
;; (cons prelude-id import-ids), or #f to trigger conservative full expansion.
(def (fastpath-read-ssi-deps ssi-path)
  (and (file-exists? ssi-path)
       (call-with-input-file ssi-path
         (lambda (port)
           (let ((prelude 'gerbil/core)
                 (deps [])
                 (ok? #t))
             (def (walk form)
               (when (and ok? (pair? form))
                 (case (car form)
                   ((%#import)
                    (let (next (foldl (lambda (sp a) (fastpath-extract-ssi-import-ids sp a))
                                      deps (cdr form)))
                      (if next
                        (set! deps next)
                        (set! ok? #f))))
                   ((%#begin)
                    (for-each walk (cdr form)))
                   ((%#module)
                    (when (pair? (cdr form))
                      (for-each walk (cddr form)))))))
             (let loop ()
               (let (form (read port))
                 (cond
                  ((not ok?) #f)
                  ((eof-object? form)
                   (let ((seen (make-hash-table-eq)))
                     (let dedupe ((rest deps) (out []))
                       (match rest
                         ([d . tail]
                          (if (hash-get seen d)
                            (dedupe tail out)
                            (begin
                              (hash-put! seen d #t)
                              (dedupe tail (cons d out)))))
                         (else
                          (cons (and prelude (not (eq? prelude '<root>)) prelude)
                                (reverse out)))))))
                  ((eq? form prelude:)
                   (let (pre (read port))
                     (cond
                      ((eof-object? pre) (set! ok? #f))
                      ((or (not pre) (eq? pre '<root>)) (set! prelude #f))
                      ((symbol? pre)
                       (let (s (symbol->string pre))
                         (if (and (> (string-length s) 1) (eqv? (string-ref s 0) #\:))
                           (set! prelude (module-strip-nesting
                                          (string->symbol (substring s 1 (string-length s)))))
                           (set! ok? #f))))
                      (else (set! ok? #f)))
                     (loop)))
                  ((or (eq? form package:) (eq? form namespace:))
                   (read port)
                   (loop))
                  (else
                   (walk form)
                   (loop))))))))))

;; Parse a leading `#lang :<module>` header (matching core-read-module/lang).
;; Returns:
;;   (cons 'lang <mod-id>) for `#lang :<lib-module>`
;;   'lang-unknown         for any other `#lang ...` form (triggers full expansion)
;;   #f                    for normal Scheme files
(def (port-read-lang-module port)
  (let skip ()
    (let (c (peek-char port))
      (cond
       ((eof-object? c) #f)
       ((char-whitespace? c)
        (read-char port)
        (skip))
       ((eqv? c #\;)
        (read-line port)
        (skip))
       ((eqv? c #\#)
        (let (head (read-line port))
          (if (and (string? head)
                   (string-prefix? "#lang" head)
                   (or (fx= (string-length head) 5)
                       (char-whitespace? (string-ref head 5))))
            (let* ((rest (substring head 5 (string-length head)))
                   (pre (with-catch (lambda (_) #f)
                          (lambda () (call-with-input-string rest read)))))
              (if (and (symbol? pre)
                       (let (s (symbol->string pre))
                         (and (fx> (string-length s) 1)
                              (eqv? (string-ref s 0) #\:))))
                (let (s (symbol->string pre))
                  (cons 'lang (module-strip-nesting
                               (string->symbol (substring s 1 (string-length s))))))
                'lang-unknown))
            #f)))
       (else #f)))))

;; Recursively collect all static (include ...) / (%#include ...) file paths
;; referenced by a Scheme source file, or identify a `#lang :<reader-mod>`
;; header. Returns `(values includes lang-reader-id)`:
;;   - Normal Scheme file: `(values (list ...) #f)` or `(values #f #f)` on fallback.
;;   - `#lang :<reader>`:  `(values '() reader-id)`.
;;   - Unknown `#lang`:    `(values #f #f)` (conservative fallback to full expansion).
(def (fastpath-collect-source-includes src-path)
  (let (lang-info (call-with-input-file src-path port-read-lang-module))
    (cond
     ((pair? lang-info)
      (values [] (cdr lang-info)))
     ((eq? lang-info 'lang-unknown)
      (values #f #f))
     (else
      (let ((visited (make-hash-table))
            (includes [])
            (ok? #t))
        (def (scan-file! path primary?)
          (when (and ok? (not (hash-get visited path)))
            (hash-put! visited path #t)
            (let (dir (path-directory path))
              (def (walk form)
                (when (and ok? (pair? form))
                  (case (car form)
                    ((include %#include)
                     (if (and (pair? (cdr form)) (null? (cddr form)) (string? (cadr form)))
                       (let (inc (path-expand (cadr form) dir))
                         (if (file-exists? inc)
                           (begin
                             (set! includes (cons inc includes))
                             (scan-file! inc #f))
                           (set! ok? #f)))
                       (set! ok? #f)))
                    ((begin %#begin begin-syntax %#begin-syntax)
                     (for-each walk (cdr form)))
                    ((module %#module)
                     (when (pair? (cdr form))
                       (for-each walk (cddr form))))
                    ((cond-expand %#cond-expand)
                     (for-each
                       (lambda (clause)
                         (when (pair? clause)
                           (for-each walk (cdr clause))))
                       (cdr form))))))
              (if (and (not primary?) (call-with-input-file path port-read-lang-module))
                (set! ok? #f)
                (call-with-input-file path
                  (lambda (port)
                    (let loop ()
                      (let (form (read port))
                        (unless (or (not ok?) (eof-object? form))
                          (walk form)
                          (loop))))))))))
        (scan-file! src-path #t)
        (values (and ok? includes) #f))))))

(def (spec-outputs-complete? spec settings
                             (pkg-bundle-dir #f)
                             (on-bundle-stale! #f))
  (match spec
    ((? string? modf)
     (gxc-native-outputs-ready? modf settings pkg-bundle-dir on-bundle-stale! '()))
    ([gxc: modf . opts]
     (gxc-native-outputs-ready? modf settings pkg-bundle-dir on-bundle-stale!
                                (gsc-compile-opts opts)))
    (else #t)))

;; (`inv_FastpathDbRaceWindowSound`,
;; `inv_ExeFastpathRespectsRaceWindow`, `inv_CleanExeReachesZeroThreadClean`):
;; Stat-validated persistent fastpath dependency cache stored at `<libdir>/.make-fastpath.db`.
;; Avoids re-parsing hundreds of unchanged `.ss`/`.ssi` files and avoids re-expanding
;; clean `exe:` targets while strictly refusing any cache read/write within the 1.0s
;; same-second filesystem mtime race window!
(def +make-fastpath-db-version+ 'make-fastpath-db-v2)
(def +make-fastpath-db-file+ ".make-fastpath.db")

(defstruct make-fastpath-db
  (now disk-inc disk-ssi disk-exe new-inc new-ssi new-exe disk-wit new-wit mx dirty?)
  final: #t)

(def (fastpath-file-stat path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let ((fi (file-info path)))
       (vector (file-info-size fi)
               (time->seconds (file-info-last-modification-time fi)))))))

(def (fastpath-stat-stable? st now)
  (and st
       (let ((mt (vector-ref st 1)))
         (or (>= (- now mt) 1.0)
             ;; Sub-second filesystem mtime (APFS/ext4/tmpfs) with no future clock skew
;; is not subject to 1-second coarse-FS racy-git collisions.
             (and (<= mt (+ now 1.0))
                  (not (= (floor mt) mt)))))))

(def (fastpath-stat-match? st entry)
  (and (= (vector-ref st 0) (vector-ref entry 0))
       (= (vector-ref st 1) (vector-ref entry 1))))

(def (load-make-fastpath-db libdir)
  (let ((now (time->seconds (current-time)))
        (disk-inc (make-hash-table))
        (disk-ssi (make-hash-table))
        (disk-exe (make-hash-table))
        (disk-wit (make-hash-table)))
    (let ((db-path (path-expand +make-fastpath-db-file+ libdir)))
      (when (file-exists? db-path)
        (let ((data (with-catch (lambda (_) #f)
                      (lambda () (call-with-input-file db-path read)))))
          (when (and (pair? data)
                     (eq? (car data) +make-fastpath-db-version+)
                     (pair? (cdr data))
                     (pair? (cddr data))
                     (pair? (cdddr data)))
            (for-each
              (lambda (rec)
                (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                           (fx= (vector-length (cdr rec)) 3))
                  (hash-put! disk-inc (car rec) (cdr rec))))
              (cadr data))
            (for-each
              (lambda (rec)
                (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                           (fx= (vector-length (cdr rec)) 3))
                  (hash-put! disk-ssi (car rec) (cdr rec))))
              (caddr data))
            (for-each
              (lambda (rec)
                (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                           (fx= (vector-length (cdr rec)) 5))
                  (hash-put! disk-exe (car rec) (cdr rec))))
              (cadddr data))
            (when (and (pair? (cddddr data)) (list? (car (cddddr data))))
              (for-each
                (lambda (rec)
                  (when (and (pair? rec) (vector? (cdr rec))
                             (fx= (vector-length (cdr rec)) 3))
                    (hash-put! disk-wit (car rec) (cdr rec))))
                (car (cddddr data))))))))
    (make-make-fastpath-db now disk-inc disk-ssi disk-exe
                           (make-hash-table) (make-hash-table) (make-hash-table)
                           disk-wit (make-hash-table)
                           (make-mutex 'make-fastpath-db) #f)))

(def (save-make-fastpath-db! db libdir)
  (when (and db (make-fastpath-db-dirty? db))
    (with-lock (make-fastpath-db-mx db)
      (lambda ()
        (hash-for-each (lambda (k v) (hash-put! (make-fastpath-db-disk-inc db) k v))
                       (make-fastpath-db-new-inc db))
        (hash-for-each (lambda (k v) (hash-put! (make-fastpath-db-disk-ssi db) k v))
                       (make-fastpath-db-new-ssi db))
        (hash-for-each (lambda (k v) (hash-put! (make-fastpath-db-disk-exe db) k v))
                       (make-fastpath-db-new-exe db))
        (hash-for-each (lambda (k v) (hash-put! (make-fastpath-db-disk-wit db) k v))
                       (make-fastpath-db-new-wit db))
        (set! (make-fastpath-db-dirty? db) #f)))
    (let* ((dst (path-expand +make-fastpath-db-file+ libdir))
           (tmp (string-append dst ".tmp." (number->string (##os-getpid))))
           (moved? #f))
      (unwind-protect
        (begin
          (call-with-output-file tmp
            (lambda (port)
              (write (list +make-fastpath-db-version+
                           (hash->list (make-fastpath-db-disk-inc db))
                           (hash->list (make-fastpath-db-disk-ssi db))
                           (hash->list (make-fastpath-db-disk-exe db))
                           (hash->list (make-fastpath-db-disk-wit db)))
                     port)
              (newline port)))
          (rename-file tmp dst #t)
          (set! moved? #t))
        (when (and (not moved?) (file-exists? tmp))
          (with-catch void (lambda () (delete-file tmp))))))))

;; (`inv_WitnessTreePkgNoopSoundAndExactDirtyCone`):
;; Compute a deterministic leaf digest vector for a package's files and external
;; dependencies, strictly honoring the 1.0s causal stability guard. Returns
;; `(values root-digest #t)` when all tracked files are present and settled, else `#f`.
(def (fastpath-eval-pkg-witness-root leaf-path-lists ext-dep-ids try-dep-ts try-static-ts now workers)
  (def (eval-paths paths)
    (let lp ((ps paths) (acc []))
      (if (null? ps)
        (reverse acc)
        (let ((st (fastpath-file-stat (car ps))))
          (if (fastpath-stat-stable? st now)
            (lp (cdr ps) (cons (cons (car ps) (cons (vector-ref st 0) (vector-ref st 1))) acc))
            #f)))))
  (let* ((eval-list
          (if (and (fx> workers 1) (fx> (length leaf-path-lists) 16))
            (parallel-map eval-paths leaf-path-lists workers: (min workers (length leaf-path-lists)))
            (map eval-paths leaf-path-lists))))
    (and (andmap pair? eval-list)
         (let ext-lp ((ds ext-dep-ids) (eacc []))
           (if (null? ds)
             (let* ((leaves (list->vector (append eval-list (list (reverse eacc)))))
                    (wt (make-witness-tree leaves)))
               (witness-tree-root-digest wt))
             (let* ((entry (car ds))
                    (kind (car entry))
                    (did  (cdr entry))
                    (ts (if (eq? kind 'static) (try-static-ts did) (try-dep-ts did))))
               (and ts
                    (>= (- now ts) 1.0)
                    (ext-lp (cdr ds) (cons (cons entry ts) eacc)))))))))

(def (fastpath-exe-key src-path bin-path)
  (string-append src-path "\n" bin-path))

;; (`inv_ExeFastpathRespectsRaceWindow`, `inv_CleanExeReachesZeroThreadClean`):
;; Lookup stat-validated `(direct-ids . transitive-rdep-ids)` for an `exe:` target;
;; strictly refuses any entry within the 1.0s filesystem mtime race window.
(def (fastpath-get-exe-deps/db db src-path bin-path)
  (let* ((now (and db (make-fastpath-db-now db)))
         (src-st (and db (fastpath-file-stat src-path)))
         (bin-st (and db (fastpath-file-stat bin-path))))
    (and src-st bin-st
         (fastpath-stat-stable? src-st now)
         (fastpath-stat-stable? bin-st now)
         (let ((e (hash-get (make-fastpath-db-disk-exe db)
                            (fastpath-exe-key src-path bin-path))))
           (and e
                (= (vector-ref src-st 0) (vector-ref e 0))
                (= (vector-ref src-st 1) (vector-ref e 1))
                (= (vector-ref bin-st 0) (vector-ref e 2))
                (= (vector-ref bin-st 1) (vector-ref e 3))
                (vector-ref e 4))))))

(def (fastpath-put-exe-deps/db! db src-path bin-path direct-ids rdep-ids)
  (when db
    (let* ((now (make-fastpath-db-now db))
           (src-st (fastpath-file-stat src-path))
           (bin-st (fastpath-file-stat bin-path)))
      (when (and src-st bin-st
                 (fastpath-stat-stable? src-st now)
                 (fastpath-stat-stable? bin-st now))
        (let ((rec (vector (vector-ref src-st 0) (vector-ref src-st 1)
                           (vector-ref bin-st 0) (vector-ref bin-st 1)
                           (cons direct-ids rdep-ids)))
              (key (fastpath-exe-key src-path bin-path)))
          (with-lock (make-fastpath-db-mx db)
            (lambda ()
              (hash-put! (make-fastpath-db-new-exe db) key rec)
              (set! (make-fastpath-db-dirty? db) #t))))))))

(def (fastpath-read-ssi-deps/db db ssi-path)
  (let* ((st (and db (fastpath-file-stat ssi-path)))
         (hit (and st
                   (fastpath-stat-stable? st (make-fastpath-db-now db))
                   (let ((e (hash-get (make-fastpath-db-disk-ssi db) ssi-path)))
                     (and e (fastpath-stat-match? st e) e)))))
    (if hit
      (vector-ref hit 2)
      (let ((deps (fastpath-read-ssi-deps ssi-path)))
        (when (and deps st (fastpath-stat-stable? st (make-fastpath-db-now db)))
          (let ((rec (vector (vector-ref st 0) (vector-ref st 1) deps)))
            (with-lock (make-fastpath-db-mx db)
              (lambda ()
                (hash-put! (make-fastpath-db-new-ssi db) ssi-path rec)
                (set! (make-fastpath-db-dirty? db) #t)))))
        deps))))

(def (fastpath-collect-source-includes/db db src-path)
  (let* ((st (and db (fastpath-file-stat src-path)))
         (hit (and st
                   (fastpath-stat-stable? st (make-fastpath-db-now db))
                   (let ((e (hash-get (make-fastpath-db-disk-inc db) src-path)))
                     (and e (fastpath-stat-match? st e) e)))))
    (if hit
      (let ((pair (vector-ref hit 2)))
        (values (car pair) (cdr pair)))
      (let-values (((includes lang-reader-id) (fastpath-collect-source-includes src-path)))
        ;; Only cache files with no nested includes (or static single-file headers)
        ;; so nested include edits always re-scan cleanly!
        (when (and includes (null? includes) st
                   (fastpath-stat-stable? st (make-fastpath-db-now db)))
          (let ((rec (vector (vector-ref st 0) (vector-ref st 1) (cons includes lang-reader-id))))
            (with-lock (make-fastpath-db-mx db)
              (lambda ()
                (hash-put! (make-fastpath-db-new-inc db) src-path rec)
                (set! (make-fastpath-db-dirty? db) #t)))))
        (values includes lang-reader-id)))))

;; Seed `fp-db` `.ssi` dependency cache from a verified whole-package snapshot
;; hit so an immediate post-CAS NO-OP skips re-parsing `.ssi` files.
(def (fastpath-seed-ssi/db! db libdir ssi-alist)
  (when (and db (pair? ssi-alist))
    (let ((now (make-fastpath-db-now db)))
      (with-lock (make-fastpath-db-mx db)
        (lambda ()
          (for-each
            (lambda (entry)
              (when (and (pair? entry) (string? (car entry)) (pair? (cdr entry)))
                (let* ((ssi-path (path-expand (car entry) libdir))
                       (deps (cdr entry))
                       (st (and (file-exists? ssi-path) (fastpath-file-stat ssi-path))))
                  (when (and st (fastpath-stat-stable? st now))
                    (hash-put! (make-fastpath-db-new-ssi db)
                               ssi-path
                               (vector (vector-ref st 0) (vector-ref st 1) deps))
                    (set! (make-fastpath-db-dirty? db) #t)))))
            ssi-alist))))))
(def (fastpath-seed-includes/db! db inc-alist)
  (when (and db (pair? inc-alist))
    (let ((now (make-fastpath-db-now db)))
      (with-lock (make-fastpath-db-mx db)
        (lambda ()
          (for-each
            (lambda (entry)
              (when (and (pair? entry) (string? (car entry)) (pair? (cdr entry)))
                (let* ((src (car entry))
                       (pair (cdr entry))
                       (incs (car pair))
                       (st (and (list? incs) (null? incs) (fastpath-file-stat src))))
                  (when (and st (fastpath-stat-stable? st now))
                    (hash-put! (make-fastpath-db-new-inc db)
                               src
                               (vector (vector-ref st 0) (vector-ref st 1) pair))
                    (set! (make-fastpath-db-dirty? db) #t)))))
            inc-alist))))))

