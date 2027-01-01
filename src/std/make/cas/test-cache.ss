;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Content-Addressed Test Receipt & Module-Expansion Cache (`:std/make/cas/test-cache`):
;;;   - Unified `:std/make/cas` Store, OS PID Leases, L2 Toolchain Epoch Isolation
;;;   - Memoized Transitive Dependency-Closure Merkle DAG (`.ssi`/`.ssxi`/`.ssib`/`.ssxi.ssb`/`~N.o1`)
;;;   - Layer 1: Pass-Only Test Receipt CAS with Pre-Snapshot Torn-Commit Gate & Output Replay
;;;   - Layer 2: Test-Module Expansion CAS with `.ssi`/`.ssxi` Semantic Early Cutoff
;;;   - External Native `.dylib`/`.so` & `GERBIL_CAS_ENV_KEYS` / `GERBIL_CAS_EXTRA_INPUTS` Digestion

(import :gerbil/expander
        :std/error
        :std/misc/ports
        :std/string/misc
        :std/string/path
        :std/sync/atomic
        :std/sync/mutex-guard
        ./toolchain
        ./store
        ./stat-index)
(extern namespace: #f __find-library-module __modules)
(export
  GxtestCasContext GxtestCasContext?
  GxtestCasContext-store
  make-gxtest-cas-context
  cas-gxtest-fresh-memo-context
  cas-gxtest-pass-key
  cas-gxtest-expand-key
  cas-gxtest-lookup-pass
  cas-gxtest-publish-pass!
  cas-gxtest-lookup-expand
  cas-gxtest-publish-expand!
  cas-gxtest-rewrite-expanded-form
  cas-gxtest-stats
  cas-gxtest-format-receipt)

(def +gxtest-pass-hits+     (make-padded-atomic-fxbox 0))
(def +gxtest-pass-misses+   (make-padded-atomic-fxbox 0))
(def +gxtest-expand-hits+   (make-padded-atomic-fxbox 0))
(def +gxtest-expand-misses+ (make-padded-atomic-fxbox 0))

(def (cas-gxtest-stats)
  => List
  [pass-hits:     (atomic-fxbox-ref +gxtest-pass-hits+ 'relaxed)
   pass-misses:   (atomic-fxbox-ref +gxtest-pass-misses+ 'relaxed)
   expand-hits:   (atomic-fxbox-ref +gxtest-expand-hits+ 'relaxed)
   expand-misses: (atomic-fxbox-ref +gxtest-expand-misses+ 'relaxed)])

(def (cas-gxtest-format-receipt)
  => :string
  (let* ((st (cas-gxtest-stats))
         (ph (cadr (memq pass-hits: st)))
         (pm (cadr (memq pass-misses: st)))
         (eh (cadr (memq expand-hits: st)))
         (em (cadr (memq expand-misses: st))))
    (string-append "[cas-test mode=" (symbol->string (cas-mode))
                   "] pass=" (number->string ph) "h/" (number->string pm) "m"
                   " expand=" (number->string eh) "h/" (number->string em) "m")))

(defstruct GxtestCasContext
  ((store          :- CasStore)
   (tc             :- CasToolchain)
   (tc-epoch       :- :fixnum)
   (stdlib-prefix  :- :string)     ; normalized installed stdlib prefix (immutable under tc.abi-key)
   (search-dirs    :- List)
   (ext-lib-digs   :- List)
   (extra-in-digs  :- List)
   (mx             :- :mutex)
   (iface-memo     :- HashTable)   ; norm-path -> hex digest (interface + syntax phases)
   (runtime-memo   :- HashTable)   ; norm-path -> hex digest (full runtime closure)
   (deps-memo      :- HashTable))  ; norm-path -> (cons imports includes)
  final: #t)

(def (system-lib-dir? (dir : :string))
  => :boolean
  (:- (or (string=? dir "/usr/lib")
          (string=? dir "/lib")
          (string=? dir "/usr/local/lib")
          (string-prefix? "/System/" dir)
          (string-prefix? "/usr/lib/" dir))
      :boolean))

(def (native-shared-lib-name? (name : :string))
  => :boolean
  (:- (or (string-suffix? ".dylib" name)
          (string-suffix? ".so" name)
          (and (string-contains name ".so.") #t))
      :boolean))

;; Digest external native `.dylib`/`.so` libraries visible on runtime library paths
;; (e.g. project actuator libraries in `DYLD_FALLBACK_LIBRARY_PATH` / `LD_LIBRARY_PATH`)
;; so rebuilding an external C/Metal/CUDA library invalidates cached test receipts.
(def (digest-runtime-native-libs (store : CasStore))
  => List
  (let* ((vars (cond-expand
                 (darwin '("DYLD_LIBRARY_PATH" "DYLD_FALLBACK_LIBRARY_PATH"))
                 (else   '("LD_LIBRARY_PATH"))))
         (dirs (apply append
                      (map (lambda (v)
                             (let (raw (getenv v #f))
                               (if (and raw (not (string-empty? raw)))
                                 (filter (lambda (s) (not (string-empty? s)))
                                         (string-split raw #\:))
                                 '())))
                           vars)))
         (seen (make-hash-table))
         (acc  '()))
    (for-each
      (lambda (d)
        (let (nd (with-catch (lambda (_) d) (lambda () (path-normalize d))))
          (when (and (not (system-lib-dir? nd))
                     (file-exists? nd)
                     (with-catch (lambda (_) #f)
                       (lambda () (eq? (file-info-type (file-info nd #t)) 'directory))))
            (for-each
              (lambda (name)
                (when (and (native-shared-lib-name? name)
                           ;; First-match linker precedence: `dyld`/`ld.so` resolves
                           ;; each soname from the earliest directory on the search path.
                           (not (hash-key? seen name)))
                  (let (full (path-expand name nd))
                    (when (file-exists? full)
                      (let (dig (cas-file-sha256-memo full store))
                        (when dig
                          (hash-put! seen name #t)
                          (set! acc (cons (cons name dig) acc))))))))
              (list-sort string<? (directory-files [path: nd ignore-hidden: 'dot-and-dot-dot]))))))
      dirs)
    (list-sort (lambda (a b) (string<? (: (car a) :string) (: (car b) :string))) acc)))

(def (digest-extra-env-inputs (store : CasStore))
  => List
  (let (raw (getenv "GERBIL_CAS_EXTRA_INPUTS" #f))
    (if (or (not raw) (string-empty? raw))
      '()
      (let ((parts   (filter (lambda (s) (not (string-empty? s))) (string-split raw #\:)))
            (visited (make-hash-table))
            (acc     '()))
        (def (add-path! (p : :string))
          (if (not (file-exists? p))
            (set! acc (cons (cons p "missing") acc))
            (let (t (with-catch (lambda (_) #f) (lambda () (file-info-type (file-info p #t)))))
              (cond
               ((eq? t 'regular)
                (let (dig (cas-file-sha256-memo p store))
                  (set! acc (cons (cons p (or dig "unreadable")) acc))))
               ((eq? t 'directory)
                (let (nd (with-catch (lambda (_) p) (lambda () (path-normalize p))))
                  (unless (hash-key? visited nd)
                    (hash-put! visited nd #t)
                    (let (entries (list-sort string<? (directory-files [path: p ignore-hidden: 'dot-and-dot-dot])))
                      (set! acc (cons (cons (string-append "dir:" p) (number->string (length entries))) acc))
                      (for-each
                        (lambda (name) (add-path! (path-expand name p)))
                        entries)))))
               (else
                (set! acc (cons (cons p "non-regular") acc)))))))
        (for-each add-path! parts)
        (list-sort (lambda (a b) (string<? (: (car a) :string) (: (car b) :string))) acc)))))

(def (collect-gxtest-search-dirs (tc : CasToolchain))
  => List
  (let* ((raw (append (load-path)
                      (list (path-expand "lib" (gerbil-path))
                            tc.gambit-libdir
                            (path-expand "lib" (gerbil-home)))))
         (seen (make-hash-table))
         (acc  '()))
    (for-each
      (lambda (d)
        (when (and (string? d) (not (string-empty? d)) (file-exists? d))
          (let (nd (with-catch (lambda (_) d) (lambda () (path-normalize d))))
            (unless (hash-key? seen nd)
              (hash-put! seen nd #t)
              (set! acc (cons nd acc))))))
      raw)
    (reverse acc)))

(def (make-gxtest-cas-context (store : CasStore := (open-cas-store)))
  => GxtestCasContext
  (using (tc (cas-current-toolchain) :- CasToolchain)
    (let* ((raw-lib (with-catch (lambda (_) tc.gambit-libdir)
                      (lambda () (path-normalize tc.gambit-libdir))))
           (clean-lib (path-strip-trailing-directory-separator raw-lib))
           (stdlib-pfx (string-append clean-lib "/")))
      (GxtestCasContext
       store
       tc
       (cas-toolchain-epoch (cas-store-root store) tc.abi-key)
       stdlib-pfx
       (collect-gxtest-search-dirs tc)
       (digest-runtime-native-libs store)
       (digest-extra-env-inputs store)
       (make-mutex 'cas-gxtest-ctx)
       (make-hash-table)
       (make-hash-table)
       (make-hash-table)))))

(def (cas-gxtest-fresh-memo-context (ctx : GxtestCasContext))
  => GxtestCasContext
  (GxtestCasContext
   ctx.store
   ctx.tc
   (cas-toolchain-epoch (cas-store-root ctx.store) ctx.tc.abi-key)
   ctx.stdlib-prefix
   ctx.search-dirs
   (digest-runtime-native-libs ctx.store)
   (digest-extra-env-inputs ctx.store)
   (make-mutex 'cas-gxtest-ctx)
   (make-hash-table)
   (make-hash-table)
   (make-hash-table)))

;;;----------------------------------------------------------------------------
;;; Pure-Scheme Static Import / Include Extractor for `.ss` and `.ssi`

(def (collect-import-specs! form imports-box (phi : :fixnum := 0))
  (cond
   ((symbol? form)
    (let (s (symbol->string form))
      (when (or (string-prefix? ":" s)
                (string-prefix? "./" s)
                (string-prefix? "../" s))
        (set-box! imports-box (cons (cons (fx> phi 0) form) (unbox imports-box))))))
   ((string? form)
    (set-box! imports-box (cons (cons (fx> phi 0) form) (unbox imports-box))))
   ((pair? form)
    (let (head (car form))
      (cond
       ((memq head '(only-in except-in rename-in prefix-in))
        (when (pair? (cdr form))
          (collect-import-specs! (cadr form) imports-box phi)))
       ((eq? head 'for-syntax)
        (for-each (cut collect-import-specs! <> imports-box (fx1+ phi)) (cdr form)))
       ((eq? head 'for-template)
        (for-each (cut collect-import-specs! <> imports-box (fx1- phi)) (cdr form)))
       ((eq? head 'phi:)
        (when (and (pair? (cdr form)) (pair? (cddr form)))
          (let (delta (cadr form))
            (if (fixnum? delta)
              (for-each (cut collect-import-specs! <> imports-box (fx+ phi delta)) (cddr form))
              (for-each (cut collect-import-specs! <> imports-box phi) (cdr form))))))
       ((eq? head 'in:)
        ;; Submodule import: `(in: :mod submod ...)` or `(in: #f LocalSub)`
        (when (pair? (cdr form))
          (collect-import-specs! (cadr form) imports-box phi)))
       ((eq? head 'spec:)
        ;; Compiled `.ssi` filtered import: `(spec: (:mod) (target-phi local src-phi exp) ...)`
        (when (pair? (cdr form))
          (let* ((target (cadr form))
                 (max-delta
                  (let lp ((cs (cddr form)) (acc 0 :- :fixnum))
                    (if (not (pair? cs))
                      acc
                      (let (c (car cs))
                        (lp (cdr cs)
                            (if (and (pair? c) (fixnum? (car c))
                                     (pair? (cdr c))
                                     (pair? (cddr c)) (fixnum? (caddr c)))
                              (let (d (fx- (: (car c) :fixnum) (: (caddr c) :fixnum)))
                                (if (fx> d acc) d acc))
                              acc))))))
                 (emit! (lambda (p)
                          (if (pair? target)
                            (for-each (cut collect-import-specs! <> imports-box p) target)
                            (collect-import-specs! target imports-box p)))))
            (emit! phi)
            (when (and (fx> max-delta 0) (fx<= phi 0) (fx> (fx+ phi max-delta) 0))
              (emit! (fx+ phi max-delta))))))
       ((eq? head 'group-in)
        (when (and (pair? (cdr form)) (symbol? (cadr form)))
          (let (pfx (symbol->string (cadr form)))
            (for-each
              (lambda (sub)
                (when (symbol? sub)
                  (let (full (string->symbol (string-append pfx "/" (symbol->string sub))))
                    (collect-import-specs! full imports-box phi))))
              (cddr form)))))
       ((memq head '(import: runtime:))
        (for-each (cut collect-import-specs! <> imports-box phi) (cdr form)))
       (else (void)))))))

(def (walk-top-form-deps! form imports-box cond-imports-box includes-box
                          (in-cond? : :boolean := #f)
                          (phi      : :fixnum := 0))
  (when (pair? form)
    (let (head (car form))
      (cond
       ((memq head '(import %#import))
        (let (target-box (if in-cond? cond-imports-box imports-box))
          (for-each (cut collect-import-specs! <> target-box phi) (cdr form))))
       ((memq head '(include ##include))
        (when (and (pair? (cdr form)) (string? (cadr form)))
          (set-box! includes-box (cons (cadr form) (unbox includes-box)))))
       ((memq head '(begin-syntax begin-for-syntax %#begin-syntax))
        (for-each (cut walk-top-form-deps! <> imports-box cond-imports-box includes-box in-cond? (fx1+ phi))
                  (cdr form)))
       ((memq head '(begin %#begin module))
        (for-each (cut walk-top-form-deps! <> imports-box cond-imports-box includes-box in-cond? phi)
                  (cdr form)))
       ((eq? head '%#module)
        (when (pair? (cdr form))
          (for-each (cut walk-top-form-deps! <> imports-box cond-imports-box includes-box in-cond? phi)
                    (cddr form))))
       ((eq? head 'cond-expand)
        (for-each
          (lambda (clause)
            (when (pair? clause)
              (for-each (cut walk-top-form-deps! <> imports-box cond-imports-box includes-box #t phi)
                        (cdr clause))))
          (cdr form)))
       (else (void))))))

(def (read-file-static-deps (ctx : GxtestCasContext) (norm-path : :string))
  (let (cached (with-deferred-mutex ctx.mx (hash-get ctx.deps-memo norm-path)))
    (if cached
      (values (vector-ref cached 0) (vector-ref cached 1) (vector-ref cached 2))
      (let ((imports-box      (box '()))
            (cond-imports-box (box '()))
            (includes-box     (box '())))
        (let (ok?
              (with-catch
               (lambda (_) #f)
               (lambda ()
                 (call-with-input-file norm-path
                   (lambda (port)
                     (let lp ()
                       (let (form (read port))
                         (unless (eof-object? form)
                           (cond
                            ((eq? form prelude:)
                             (let (p (read port))
                               (unless (eof-object? p)
                                 (collect-import-specs! p imports-box))))
                            ((memq form '(package: namespace:))
                             (read port))
                            (else
                             (walk-top-form-deps! form imports-box cond-imports-box includes-box #f)))
                           (lp))))))
                 #t)))
          (let ((res (if ok?
                       (vector (reverse (unbox imports-box))
                               (reverse (unbox cond-imports-box))
                               (reverse (unbox includes-box)))
                       (vector #f #f #f))))
            (with-deferred-mutex ctx.mx
              (hash-put! ctx.deps-memo norm-path res))
            (values (vector-ref res 0) (vector-ref res 1) (vector-ref res 2))))))))

(def (virtual-builtin-import-spec? spec)
  => :boolean
  (:- (and (symbol? spec)
           (let (s (symbol->string spec))
             (or (string-prefix? ":<" s)
                 (string-prefix? ":gerbil/" s))))
      :boolean))

;; Resolve a `:pkg/mod` import against local ancestor `gerbil.pkg` files so
;; uncompiled local package helpers are included in the gxtest Merkle DAG.
(def (resolve-via-local-gerbil-pkg (rel : :string) (cur-dir : :string))
  => (Maybe :string)
  (let lp ((dir (path-strip-trailing-directory-separator
                 (with-catch (lambda (_) cur-dir) (lambda () (path-normalize cur-dir))))))
    (let* ((pkg-file (path-expand "gerbil.pkg" dir))
           (hit
            (and (file-exists? pkg-file)
                 (with-catch (lambda (_) #f)
                   (lambda ()
                     (let* ((plist (call-with-input-file pkg-file read))
                            (pkg   (and (list? plist)
                                        (let (p (memq 'package: plist))
                                          (and (pair? p) (pair? (cdr p)) (cadr p)))))
                            (pfx   (and (symbol? pkg) (string-append (symbol->string pkg) "/"))))
                       (and pfx
                            (string-prefix? pfx rel)
                            (let* ((sub (substring rel (string-length pfx) (string-length rel)))
                                   (ss  (path-expand (string-append sub ".ss") dir))
                                   (sld (path-expand (string-append sub ".sld") dir))
                                   (scm (path-expand (string-append sub ".scm") dir)))
                              (cond
                               ((file-exists? ss)  (path-normalize ss))
                               ((file-exists? sld) (path-normalize sld))
                               ((file-exists? scm) (path-normalize scm))
                               (else #f))))))))))
      (if hit
        hit
        (let (parent (path-strip-trailing-directory-separator (path-directory dir)))
          (if (or (string-empty? parent) (string=? parent dir))
            #f
            (lp parent)))))))

(def (resolve-import-path (ctx : GxtestCasContext) spec (cur-dir : :string))
  => (Maybe :string)
  (def (try-mod-in-dirs (rel : :string) (dirs : List))
    (let lp ((ds dirs))
      (if (null? ds)
        #f
        (let* ((d   (: (car ds) :string))
               (ssi (path-expand (string-append rel ".ssi") d))
               (ss  (path-expand (string-append rel ".ss") d))
               (sld (path-expand (string-append rel ".sld") d))
               (scm (path-expand (string-append rel ".scm") d)))
          (cond
           ((file-exists? ssi) (path-normalize ssi))
           ((file-exists? ss)  (path-normalize ss))
           ((file-exists? sld) (path-normalize sld))
           ((file-exists? scm) (path-normalize scm))
           (else (lp (cdr ds))))))))
  (:- (cond
       ((string? spec)
        (let* ((raw (path-expand spec cur-dir))
               (cand (cond
                      ((file-exists? raw) raw)
                      ((file-exists? (string-append raw ".ss")) (string-append raw ".ss"))
                      ((file-exists? (string-append raw ".ssi")) (string-append raw ".ssi"))
                      ((file-exists? (string-append raw ".sld")) (string-append raw ".sld"))
                      ((file-exists? (string-append raw ".scm")) (string-append raw ".scm"))
                      (else #f))))
          (and cand (path-normalize cand))))
       ((symbol? spec)
        (let (s (symbol->string spec))
          (cond
           ((string-prefix? ":" s)
            (let (rel (substring s 1 (string-length s)))
              (or (try-mod-in-dirs rel ctx.search-dirs)
                  (resolve-via-local-gerbil-pkg rel cur-dir))))
           ((or (string-prefix? "./" s) (string-prefix? "../" s))
            (let* ((base (path-expand s cur-dir))
                   (ssi  (string-append base ".ssi"))
                   (ss   (string-append base ".ss"))
                   (sld  (string-append base ".sld"))
                   (scm  (string-append base ".scm")))
              (cond
               ((file-exists? ssi) (path-normalize ssi))
               ((file-exists? ss)  (path-normalize ss))
               ((file-exists? sld) (path-normalize sld))
               ((file-exists? scm) (path-normalize scm))
               ((file-exists? base) (path-normalize base))
               (else #f))))
           (else #f))))
       (else #f))
      (Maybe :string)))

(def (compiled-obj-ext? (entry : :string))
  => :boolean
  (let ((dot-o (string-rindex entry #\.))
        (len   (string-length entry)))
    (:- (and dot-o
             (fx> len (fx+ dot-o 2))
             (char=? (string-ref entry (fx+ dot-o 1)) #\o)
             (let lp ((i (fx+ dot-o 2) :- :fixnum))
               (or (fx= i len)
                   (let (ch (string-ref entry i))
                     (and (char>=? ch #\0) (char<=? ch #\9)
                          (lp (fx1+ i)))))))
        :boolean)))

(def (is-syntax-phase-sibling? (entry : :string) (stem : :string))
  => :boolean
  (let (pfx (string-append stem "~"))
    (:- (and (string-prefix? pfx entry)
             (not (string-prefix? (string-append pfx "0.") entry))
             (not (string-prefix? (string-append pfx "0~") entry))
             (or (string-suffix? ".scm" entry)
                 (compiled-obj-ext? entry)))
        :boolean)))

(def (is-any-compiled-sibling? (entry : :string) (stem : :string))
  => :boolean
  (let ((pfx     (string-append stem "~"))
        (dot-pfx (string-append stem ".o")))
    (:- (or (string=? entry (string-append stem ".ssi"))
            (string=? entry (string-append stem ".ssib"))
            (string=? entry (string-append stem ".ssxi"))
            (string=? entry (string-append stem ".ssxi.ss"))
            (string=? entry (string-append stem ".ssxi.ssb"))
            (string=? entry (string-append stem ".scm"))
            (and (string-prefix? dot-pfx entry)
                 (compiled-obj-ext? entry))
            (and (string-prefix? pfx entry)
                 (or (string-suffix? ".scm" entry)
                     (compiled-obj-ext? entry))))
        :boolean)))

(def (digest-ssi-siblings (store : CasStore) (ssi-path : :string) (runtime? : :boolean))
  => List
  (let* ((dir  (path-directory ssi-path))
         (stem (path-strip-extension (path-strip-directory ssi-path))))
    (if (not runtime?)
      ;; Semantic Early Cutoff (Layer 2 expansion key):
      ;;   - Canonical semantic digest for `.ssi` (strips no-op `(%#begin)` & gensyms)
      ;;   - Alpha-canonical digest for syntax-phase `~N.scm` (preferring `.scm` over
      ;;     non-deterministic Mach-O `~N.o1` UUIDs when `.scm` is present)
      ;;   - Excludes `.ssxi` optimizer hints (never read by interpreter expander)
      (let* ((acc '())
             (ssi-dig (cas-semantic-interface-digest ssi-path store)))
        (when ssi-dig
          (set! acc (cons (cons (path-strip-directory ssi-path) ssi-dig) acc)))
        (let (ssib (path-expand (string-append stem ".ssib") dir))
          (when (file-exists? ssib)
            (let (d (cas-file-sha256-memo ssib store))
              (when d (set! acc (cons (cons (path-strip-directory ssib) d) acc))))))
        (when (and (file-exists? dir) (eq? (file-info-type (file-info dir #f)) 'directory))
          (let* ((entries (list-sort string<?
                            (filter (lambda (name) (is-syntax-phase-sibling? name stem))
                                    (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))))
                 (scm-set (make-hash-table)))
            (for-each
              (lambda (name)
                (when (string-suffix? ".scm" name)
                  (hash-put! scm-set (path-strip-extension name) #t)))
              entries)
            (for-each
              (lambda (name)
                (let ((full (path-expand name dir)))
                  (cond
                   ((string-suffix? ".scm" name)
                    (let (d (cas-alpha-canonical-scm-digest full store))
                      (when d (set! acc (cons (cons name d) acc)))))
                   ((and (compiled-obj-ext? name)
                         (not (hash-key? scm-set (path-strip-extension name))))
                    (let (d (cas-file-sha256-memo full store))
                      (when d (set! acc (cons (cons name d) acc))))))))
              entries)))
        (list-sort (lambda (a b) (string<? (: (car a) :string) (: (car b) :string))) acc))
      (let* ((files
              (if (and (file-exists? dir) (eq? (file-info-type (file-info dir #f)) 'directory))
                (filter-map
                  (lambda (name)
                    (and (is-any-compiled-sibling? name stem)
                         (path-expand name dir)))
                  (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))
                [ssi-path]))
             (sorted (list-sort string<? files))
             (acc    '()))
        (for-each
          (lambda (f)
            (let (d (cas-file-sha256-memo f store))
              (when d
                (set! acc (cons (cons (path-strip-directory f) d) acc)))))
          sorted)
        (reverse acc)))))

;; Memoized recursive Merkle digest over a module's static import/include DAG.
;; When `runtime? = #f`: digests only interface + syntax-phase artifacts (Semantic Early Cutoff).
;; When `runtime? = #t`: digests full compiled runtime artifacts (`~0.o1`, `.scm`, `.ssib`, `.ssxi.ssb`).
(def (compute-module-closure-digest (ctx      : GxtestCasContext)
                                    (path     : :string)
                                    (runtime? : :boolean)
                                    (stack    : List := '()))
  => (Maybe :string)
  (:- (let* ((norm (with-catch (lambda (_) path) (lambda () (path-normalize path))))
             (memo (if runtime? ctx.runtime-memo ctx.iface-memo)))
        (cond
         ;; Only the Gerbil kernel (`gerbil/*.ssi`) under `tc.gambit-libdir` is bound
         ;; by `tc.abi-key` (`gerbil/core.ssi` + `gerbil/builtin.ssxi`); all `:std/*`
         ;; and user library modules receive live StatIndex-memoized Merkle hashing so
         ;; in-place stdlib rebuilds immediately invalidate cached test receipts.
         ((and (string-prefix? ctx.stdlib-prefix norm)
               (string-suffix? ".ssi" norm)
               (string-prefix? "gerbil/"
                               (substring norm (string-length ctx.stdlib-prefix) (string-length norm))))
          (string-append "kernel:"
                         (substring norm (string-length ctx.stdlib-prefix) (string-length norm))))
         ((member norm stack)
          ;; Cycle breaker: reference path identity cleanly without infinite recursion.
          (cas-sha256-hex-string (string-append "cycle:" (path-strip-directory norm))))
         ((with-deferred-mutex ctx.mx (hash-get memo norm))
          => (lambda (d) (: d :string)))
         ((not (file-exists? norm))
          #f)
         (else
          (let* ((ssi? (string-suffix? ".ssi" norm))
                 (self-digs
                  (if ssi?
                    (digest-ssi-siblings ctx.store norm runtime?)
                    (let (d (cas-file-sha256-memo norm ctx.store))
                      (and d (list (cons (path-strip-directory norm) d)))))))
            (if (not (pair? self-digs))
              #f
              (let-values (((imports cond-imports includes) (read-file-static-deps ctx norm)))
                (if (not imports)
                  #f
                  (let* ((cur-dir   (path-directory norm))
                         (new-stack (cons norm stack))
                         (dep-digs  '())
                         (ok?       #t))
                    (for-each
                      (lambda (inc)
                        (when ok?
                          (let (inc-path (path-expand (: inc :string) cur-dir))
                            (if (file-exists? inc-path)
                              (let (d (compute-module-closure-digest ctx inc-path runtime? new-stack))
                                (if d
                                  (set! dep-digs (cons (cons (string-append "inc:" (: inc :string)) d) dep-digs))
                                  (set! ok? #f)))
                              (set! ok? #f)))))
                      includes)
                    (for-each
                      (lambda (imp-entry)
                        (when ok?
                          (let* ((phi-pos? (: (car imp-entry) :boolean))
                                 (imp      (cdr imp-entry))
                                 (dep-rt?  (or runtime? phi-pos?))
                                 (resolved (resolve-import-path ctx imp cur-dir)))
                            (cond
                             (resolved
                              (let (d (compute-module-closure-digest ctx resolved dep-rt? new-stack))
                                (if d
                                  (set! dep-digs (cons (cons (string-append (if phi-pos? "fs:" "") (object->string imp)) d) dep-digs))
                                  (set! ok? #f))))
                             ((virtual-builtin-import-spec? imp)
                              (set! dep-digs (cons (cons (object->string imp) "virtual-builtin") dep-digs)))
                             (else
                              ;; Unresolved unconditional import: fail closed so an untracked
                              ;; dependency can never produce a stale pass/expand cache hit.
                              (set! ok? #f))))))
                      imports)
                    (for-each
                      (lambda (imp-entry)
                        (when ok?
                          (let* ((phi-pos? (: (car imp-entry) :boolean))
                                 (imp      (cdr imp-entry))
                                 (dep-rt?  (or runtime? phi-pos?))
                                 (resolved (resolve-import-path ctx imp cur-dir)))
                            (if resolved
                              (let (d (compute-module-closure-digest ctx resolved dep-rt? new-stack))
                                (if d
                                  (set! dep-digs (cons (cons (string-append (if phi-pos? "cond-fs:" "cond:") (object->string imp)) d) dep-digs))
                                  (set! ok? #f)))
                              (set! dep-digs (cons (cons (string-append "cond-absent:" (object->string imp)) "absent") dep-digs))))))
                      cond-imports)
                    (and ok?
                         (let* ((sorted-deps (list-sort (lambda (a b) (string<? (: (car a) :string) (: (car b) :string)))
                                                        dep-digs))
                                (digest
                                 (cas-sha256-hex-string
                                  (call-with-output-string
                                   (lambda (p)
                                     (write (list (if runtime? 'gxtest-rt-dag 'gxtest-iface-dag)
                                                  self-digs
                                                  sorted-deps)
                                            p))))))
                           (with-deferred-mutex ctx.mx
                             (hash-put! memo norm digest))
                           digest))))))))))
      (Maybe :string)))

;;;----------------------------------------------------------------------------
;;; Layer 1 (Pass-Only Test Receipt CAS) & Layer 2 (Test-Module Expansion CAS)

;; Relocatable module-namespace identity for `file`:
;;   - Inside a `gerbil.pkg` ancestor: `(pkg <pkg-sym> <rel-path-from-pkg-root>)`
;;     so cross-worktree sharing works while `sub1/t.ss` vs `sub2/t.ss` never
;;     collide on expanded binding symbols (`pkg/sub1/t#...` vs `pkg/sub2/t#...`).
;;   - Outside any `gerbil.pkg`: `(standalone <basename>)`.
(def (gxtest-module-identity (file : :string))
  => List
  (let* ((norm (with-catch (lambda (_) (path-expand file))
                 (lambda () (path-normalize (path-expand file)))))
         (base (path-strip-directory norm)))
    (let lp ((dir (path-strip-trailing-directory-separator (path-directory norm))))
      (let* ((pkg-file (path-expand "gerbil.pkg" dir))
             (pkg-sym
              (and (file-exists? pkg-file)
                   (with-catch (lambda (_) #f)
                     (lambda ()
                       (let* ((plist (call-with-input-file pkg-file read))
                              (p     (and (list? plist) (memq 'package: plist))))
                         (and (pair? p) (pair? (cdr p)) (symbol? (cadr p)) (cadr p))))))))
        (if pkg-sym
          (let* ((pfx (if (string-suffix? "/" dir) dir (string-append dir "/")))
                 (rel (if (string-prefix? pfx norm)
                        (substring norm (string-length pfx) (string-length norm))
                        base)))
            (list 'pkg pkg-sym rel))
          (let (parent (path-strip-trailing-directory-separator (path-directory dir)))
            (if (or (string-empty? parent) (string=? parent dir))
              (list 'standalone base)
              (lp parent))))))))

(def (cas-gxtest-expand-key (ctx      : GxtestCasContext)
                            (file     : :string)
                            (features : List := '()))
  => (Maybe :string)
  (:- (and (file-exists? file)
           (begin
             (cas-check-source-no-conflict! file ctx.store)
             (let-values (((src-dig nh?) (cas-source-file-info file ctx.store)))
               (and (string? src-dig)
                    (not nh?)
                    (let (iface-dig (compute-module-closure-digest ctx file #f))
                      (and iface-dig
                           (cas-sha256-hex-string
                            (call-with-output-string
                             (lambda (p)
                               (write (list 'gerbil-gxtest-expand
                                            ctx.tc.abi-key
                                            ctx.tc-epoch
                                            (gxtest-module-identity file)
                                            iface-dig
                                            (list-sort string<? (map symbol->string features)))
                                      p))))))))))
      (Maybe :string)))

(def (cas-gxtest-pass-key (ctx       : GxtestCasContext)
                          (file      : :string)
                          (filter    :? :string := #f)
                          (features  : List := '())
                          (verbosity : :fixnum := 3)
                          (global?   : :boolean := #f)
                          (mode      : :symbol := 'serial))
  => (Maybe :string)
  (:- (and (file-exists? file)
           (begin
             (cas-check-source-no-conflict! file ctx.store)
             (let (rt-dig (compute-module-closure-digest ctx file #t))
               (and rt-dig
                    (cas-sha256-hex-string
                     (call-with-output-string
                      (lambda (p)
                        (write (list 'gerbil-gxtest-pass
                                     mode
                                     ctx.tc.abi-key
                                     ctx.tc-epoch
                                     ;; Isolated mode prefixes every output line with `[<file>] `;
                                     ;; bind `file` verbatim so distinct dirs never alias output.
                                     (if (eq? mode 'isolated) file (path-strip-directory file))
                                     rt-dig
                                     filter
                                     (list-sort string<? (map symbol->string features))
                                     verbosity
                                     global?
                                     ctx.ext-lib-digs
                                     ctx.extra-in-digs
                                     (cas-env-fingerprint))
                               p))))))))
      (Maybe :string)))

(def (cas-gxtest-lookup-pass (ctx      : GxtestCasContext)
                             (pass-key :? :string)
                             (lease    :? CasLease := #f))
  => (Maybe :u8vector)
  (if (or (not pass-key) (cas-refresh-mode?))
    (begin
      (atomic-fxbox-fetch-add! +gxtest-pass-misses+ 1 'relaxed)
      #f)
    (let (found (cas-lookup-manifest ctx.store pass-key lease: lease))
      (if (not (CasManifest? found))
        (begin
          (atomic-fxbox-fetch-add! +gxtest-pass-misses+ 1 'relaxed)
          #f)
        (using (m found :- CasManifest)
          (:- (with-catch
               (lambda (e)
                 (when (or (CasDigestMismatchError? e) (CasMissingBlobError? e))
                   (cas-evict-manifest! ctx.store m.action-key))
                 (atomic-fxbox-fetch-add! +gxtest-pass-misses+ 1 'relaxed)
                 #f)
               (lambda ()
                 (if (and (fx= (length m.outputs) 2)
                          (string=? (: (vector-ref (car m.outputs) 0) :string) "verdict.pass")
                          (string=? (: (vector-ref (cadr m.outputs) 0) :string) "output.bin"))
                   (let ((_v  (cas-entry-bytes ctx.store (car m.outputs) verify?: #t))
                         (out (cas-entry-bytes ctx.store (cadr m.outputs) verify?: #t)))
                     (atomic-fxbox-fetch-add! +gxtest-pass-hits+ 1 'relaxed)
                     out)
                   (begin
                     (cas-evict-manifest! ctx.store m.action-key)
                     (atomic-fxbox-fetch-add! +gxtest-pass-misses+ 1 'relaxed)
                     #f))))
              (Maybe :u8vector)))))))

(def (cas-gxtest-publish-pass! (ctx       : GxtestCasContext)
                               (pre-key   :? :string)
                               (post-key  :? :string)
                               (file      : :string)
                               (output-bv : :u8vector)
                               (lease     :? CasLease := #f))
  => :boolean
  (if (and pre-key post-key (string=? pre-key post-key))
    (:- (with-catch
         (lambda (_) #f)
         (lambda ()
           (let (verdict-bv (string->utf8
                             (call-with-output-string
                              (lambda (p)
                                (write (list 'gerbil-gxtest-verdict 'pass (path-strip-directory file)) p)
                                (newline p)))))
             (cas-publish-manifest! ctx.store pre-key
                                    [(cons "verdict.pass" verdict-bv)
                                     (cons "output.bin" output-bv)]
                                    meta: [kind: 'gxtest-pass file: (path-strip-directory file)]
                                    lease: lease
                                    detect-drift?: (cas-refresh-mode?))
             #t)))
        :boolean)
    #f))

(def (cas-gxtest-lookup-expand (ctx        : GxtestCasContext)
                               (expand-key :? :string)
                               (lease      :? CasLease := #f))
  => (Maybe :vector)
  (if (or (not expand-key) (cas-refresh-mode?))
    (begin
      (atomic-fxbox-fetch-add! +gxtest-expand-misses+ 1 'relaxed)
      #f)
    (let (found (cas-lookup-manifest ctx.store expand-key lease: lease))
      (if (not (CasManifest? found))
        (begin
          (atomic-fxbox-fetch-add! +gxtest-expand-misses+ 1 'relaxed)
          #f)
        (using (m found :- CasManifest)
          (:- (with-catch
               (lambda (e)
                 (when (or (CasDigestMismatchError? e) (CasMissingBlobError? e))
                   (cas-evict-manifest! ctx.store m.action-key))
                 (atomic-fxbox-fetch-add! +gxtest-expand-misses+ 1 'relaxed)
                 #f)
               (lambda ()
                 (if (and (fx= (length m.outputs) 1)
                          (string=? (: (vector-ref (car m.outputs) 0) :string) "expand.sexp"))
                   (let* ((bv (cas-entry-bytes ctx.store (car m.outputs) verify?: #t))
                          (d  (call-with-input-string (utf8->string bv) read)))
                     (match d
                       (['gerbil-gxtest-expand-body body init-sym finish-sym (? list? suites)]
                        (atomic-fxbox-fetch-add! +gxtest-expand-hits+ 1 'relaxed)
                        (vector body init-sym finish-sym suites))
                       (else
                        (cas-evict-manifest! ctx.store m.action-key)
                        (atomic-fxbox-fetch-add! +gxtest-expand-misses+ 1 'relaxed)
                        #f)))
                   (begin
                     (cas-evict-manifest! ctx.store m.action-key)
                     (atomic-fxbox-fetch-add! +gxtest-expand-misses+ 1 'relaxed)
                     #f))))
              (Maybe :vector)))))))

;; Strip Gambit source wrappers and rewrite runtime `(__eval-import '(#<import-set ...>))`
;; into pure serializable `(begin (load-module "<id>") ...)` calls so cached
;; test-module expansions execute live runtime `.o1` loads WITHOUT loading the Gerbil expander
;; (Zero-Expander Semantic Early Cutoff).
(def (cas-gxtest-form-serializable? x)
  => :boolean
  (:- (cond
       ((or (null? x) (boolean? x) (number? x) (char? x) (string? x)
            (symbol? x) (keyword? x) (u8vector? x) (eq? x #!void))
        #t)
       ((pair? x)
        (and (cas-gxtest-form-serializable? (car x))
             (cas-gxtest-form-serializable? (cdr x))))
       ((vector? x)
        (let (n (vector-length x))
          (let lp ((i 0 :- :fixnum))
            (or (fx= i n)
                (and (cas-gxtest-form-serializable? (vector-ref x i))
                     (lp (fx1+ i)))))))
       (else #f))
      :boolean))

(def (cas-gxtest-rewrite-expanded-form form)
  (let ((ok-box     (box #t))
        (seen-ctx   (make-hash-table-eq))
        (gensym-map (make-hash-table-eq))
        (gensym-seq (box 0)))
    (def (unwrap x)
      (if (##source? x) (unwrap (##source-code x)) x))
    (def (normalize-symbol (sym : :symbol))
      => :symbol
      (if (uninterned-symbol? sym)
        (let (hit (hash-get gensym-map sym))
          (if (symbol? hit)
            hit
            (let* ((idx (unbox gensym-seq))
                   (nm  (string->symbol
                         (string-append "__gxtest_g" (number->string idx) "_" (symbol->string sym)))))
              (set-box! gensym-seq (fx1+ idx))
              (hash-put! gensym-map sym nm)
              nm)))
        sym))
    (def (collect-runtime-loads! in phi calls-box)
      (when (unbox ok-box)
        (cond
         ((module-import? in)
          (let (iphi (fx+ phi (module-import-phi in)))
            (when (fxzero? iphi)
              (collect-ctx-load! (module-export-context (module-import-source in)) calls-box))))
         ((module-context? in)
          (when (fxzero? phi)
            (collect-ctx-load! in calls-box)))
         ((import-set? in)
          (let (iphi (fx+ phi (import-set-phi in)))
            (cond
             ((fxzero? iphi)
              (collect-ctx-load! (import-set-source in) calls-box))
             ((fxpositive? iphi)
              (let (src (import-set-source in))
                (when (module-context? src)
                  (for-each (lambda (sub) (collect-runtime-loads! sub iphi calls-box))
                            (module-context-import src))))))))
         (else
          (set-box! ok-box #f)))))
    (def (collect-ctx-load! ctx calls-box)
      (when (and (unbox ok-box) (module-context? ctx) (not (hash-key? seen-ctx ctx)))
        (hash-put! seen-ctx ctx #t)
        (let* ((mid     (expander-context-id ctx))
               (mod-str (and (symbol? mid) (symbol->string mid)))
               (rt-0    (and mod-str (string-append mod-str "~0")))
               (cpath   (module-context-path ctx)))
          (cond
           ((not mod-str)
            (set-box! ok-box #f))
           ((string-prefix? "<" mod-str)
            (void))
           ((or (hash-get __modules mod-str) (__find-library-module mod-str))
            (set-box! calls-box (cons (list 'load-module mod-str) (unbox calls-box))))
           ((or (hash-get __modules rt-0) (__find-library-module rt-0))
            (set-box! calls-box (cons (list 'load-module rt-0) (unbox calls-box))))
           ((and (string? cpath) (string-suffix? ".ssi" cpath))
            ;; Syntax-only compiled library module (e.g. `:std/sugar`): no runtime `.o1`,
            ;; but recurse into its phi-0 imports in case it re-exports runtime modules.
            (for-each (lambda (sub) (collect-runtime-loads! sub 0 calls-box))
                      (module-context-import ctx)))
           (else
            ;; Uncompiled source-only `.ss` helper module: require live expander evaluation.
            (set-box! ok-box #f))))))
    (def (rewrite x)
      (if (not (unbox ok-box))
        #f
        (let (u (unwrap x))
          (cond
           ((pair? u)
            (let ((h (unwrap (car u)))
                  (t (unwrap (cdr u))))
              (cond
               ((and (eq? h '__eval-import)
                     (pair? t)
                     (null? (unwrap (cdr t))))
                (let (arg (unwrap (car t)))
                  (if (and (pair? arg) (eq? (unwrap (car arg)) 'quote)
                           (pair? (unwrap (cdr arg))))
                    (let ((imps      (unwrap (car (unwrap (cdr arg)))))
                          (calls-box (box '())))
                      (if (list? imps)
                        (begin
                          (for-each (lambda (in) (collect-runtime-loads! in 0 calls-box)) imps)
                          (let (calls (reverse (unbox calls-box)))
                            (if (null? calls)
                              '(begin)
                              (cons 'begin calls))))
                        (begin (set-box! ok-box #f) #f)))
                    (begin (set-box! ok-box #f) #f))))
               (else
                (cons (rewrite (car u)) (rewrite (cdr u)))))))
           ((vector? u)
            (let* ((n (vector-length u))
                   (v (make-vector n)))
              (let lp ((i 0 :- :fixnum))
                (when (and (fx< i n) (unbox ok-box))
                  (vector-set! v i (rewrite (vector-ref u i)))
                  (lp (fx1+ i))))
              v))
           ((symbol? u)
            (normalize-symbol u))
           ((or (null? u) (boolean? u) (number? u) (char? u) (string? u)
                (keyword? u) (u8vector? u) (eq? u #!void))
            u)
           (else
            (set-box! ok-box #f)
            #f)))))
    (let* ((body (if (and (pair? form) (eq? (car form) __noexpand:)) (cdr form) form))
           (rew  (rewrite body)))
      (and (unbox ok-box)
           (cas-gxtest-form-serializable? rew)
           rew))))

(def (cas-gxtest-publish-expand! (ctx        : GxtestCasContext)
                                 (pre-key    :? :string)
                                 (post-key   :? :string)
                                 (file       : :string)
                                 body
                                 init-sym
                                 finish-sym
                                 (suite-alist : List)
                                 (lease       :? CasLease := #f))
  => :boolean
  (if (and pre-key post-key (string=? pre-key post-key))
    (:- (with-catch
         (lambda (_) #f)
         (lambda ()
           (let* ((datum (list 'gerbil-gxtest-expand-body body init-sym finish-sym suite-alist))
                  (text  (call-with-output-string
                          (lambda (p) (write datum p) (newline p))))
                  ;; Verify round-trip readability before publishing to shared CAS!
                  (_rt   (call-with-input-string text read))
                  (bv    (string->utf8 text)))
             (cas-publish-manifest! ctx.store pre-key
                                    [(cons "expand.sexp" bv)]
                                    meta: [kind: 'gxtest-expand file: (path-strip-directory file)]
                                    lease: lease
                                    detect-drift?: (cas-refresh-mode?))
             #t)))
        :boolean)
    #f))
