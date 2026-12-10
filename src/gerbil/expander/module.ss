;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander modules
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx" "core" "top"
        (only-in "../runtime/util"
                 __atomic-slot-load __atomic-slot-exchange!
                 __atomic-fence-release! __memory-order-code))
(declare (not safe))
(extern namespace: #f
  __atomic-struct-ref
  __runtime-mx-lock-into!
  __runtime-mx-unlock-if-held!
  __runtime-mx-call-uninterruptible!
  __runtime-cv-wait!
  __runtime-cv-broadcast!)

;; (`inv_RcuModuleRegistryInvalidationLinearizable`):
;; Lock-free RCU copy-on-write snapshot publication for `__module-registry` and
;; `__module-pkg-cache`. Cached reads acquire-load immutable snapshots with zero
;; mutex contention across SMP cores; mutations & `core-invalidate-module!` hold
;; their mutex, clone via `hash-copy`, and publish with release semantics.
(def __module-registry (make-hash-table))
(def __module-registry-cell (##vector __module-registry))
(def __module-source-fingerprints (make-hash-table))
(def __module-pkg-cache (make-hash-table))
(def __module-pkg-cache-cell (##vector __module-pkg-cache))
(def __module-pkg-dir-cell (##vector (make-hash-table)))
(def __module-registry-mutex (make-mutex 'expander/module-registry))
(def __module-in-flight (make-hash-table))
(def __module-waiting-on (make-hash-table-eq))
(def __module-in-flight-cv (make-condition-variable 'expander/module-in-flight))

;; Leaf lock for __module-registry, __module-pkg-cache, and single-flight
;; tables. Never held across module expansion, eval-module, or I/O so it
;; cannot AB-BA deadlock with per-module delay-atomic promises.
(def (with-module-registry-lock thunk)
  (if (eq? (mutex-state __module-registry-mutex) (current-thread))
    (thunk)
    (with-lock __module-registry-mutex thunk)))

(def __module-pkg-mx (make-mutex 'expander/module-pkg-cache))

(def (__module-registry-snapshot)
  (__atomic-slot-load __module-registry-cell 0 (__memory-order-code acquire)))

;; Caller must hold `__module-registry-mutex`.
(def (__module-registry-publish! mutator!)
  (let* ((cur (__atomic-slot-load __module-registry-cell 0 (__memory-order-code acquire)))
         (next (hash-copy cur)))
    (mutator! next)
    (__atomic-slot-exchange! __module-registry-cell 0 next (__memory-order-code release))
    (set! __module-registry next)
    next))

(def (__module-pkg-cache-snapshot)
  (__atomic-slot-load __module-pkg-cache-cell 0 (__memory-order-code acquire)))

;; Caller must hold `__module-pkg-mx`.
(def (__module-pkg-cache-publish! dir plist)
  (let* ((cur (__atomic-slot-load __module-pkg-cache-cell 0 (__memory-order-code acquire)))
         (next (hash-copy cur)))
    (hash-put! next dir plist)
    (__atomic-slot-exchange! __module-pkg-cache-cell 0 next (__memory-order-code release))
    (set! __module-pkg-cache next)
    plist))

;; Fast pure-Scheme content fingerprint (byte length + dual rolling hashes)
;; for same-process incremental source & include/extra-inputs invalidation.
(def (core-file-content-fingerprint path)
  (if (and (string? path) (file-exists? path) (eq? (file-type path) 'regular))
    (call-with-input-file [path: path]
      (lambda (port)
        (let ((buf (make-u8vector 4096))
              (total 0)
              (h1 216613626)
              (h2 146959810))
          (let lp ()
            (let (n (read-subu8vector buf 0 4096 port))
              (if (fx> n 0)
                (begin
                  (set! total (fx+ total n))
                  (let loop ((i 0) (a h1) (b h2))
                    (if (fx< i n)
                      (let ((byte (u8vector-ref buf i)))
                        (loop (fx1+ i)
                              (fxand (fx+ (fx* a 131) byte 1) #x1fffffff)
                              (fxand (fx* (fxxor b byte) 65599) #x1fffffff)))
                      (begin
                        (set! h1 a)
                        (set! h2 b))))
                  (lp))
                (vector total h1 h2)))))))
    #f))

(def (core-module-cached? path)
  (let (npath (__path-normalize-fast path))
    (and (hash-get (__module-registry-snapshot) npath) #t)))

(def (core-module-record-extra-inputs! path extra-inputs)
  (when (pair? extra-inputs)
    (let* ((npath (__path-normalize-fast path))
           (extras
            (filter-map
             (lambda (ef)
               (and (string? ef)
                    (file-exists? ef)
                    (let (nef (__path-normalize-fast ef))
                      (cons nef (core-file-content-fingerprint nef)))))
             extra-inputs)))
      (when (pair? extras)
        (with-lock __module-registry-mutex
          (lambda ()
            (let (cur (hash-ref __module-source-fingerprints npath []))
              (let lp ((rest extras) (acc cur))
                (match rest
                  ([entry . more]
                   (if (assoc (car entry) acc)
                     (lp more acc)
                     (lp more (cons entry acc))))
                  (else
                   (hash-put! __module-source-fingerprints npath acc)))))))))))

(def (core-module-source-stale? path (extra-inputs []))
  (let* ((npath (__path-normalize-fast path))
         (state
          (with-lock __module-registry-mutex
            (lambda ()
              (if (hash-get __module-registry npath)
                (cons #t (hash-get __module-source-fingerprints npath))
                (cons #f #f))))))
    (if (not (car state))
      #f
      (let (fps (cdr state))
        (if (not (pair? fps))
          #t
          (or (ormap (lambda (entry)
                       (not (equal? (cdr entry)
                                    (core-file-content-fingerprint (car entry)))))
                     fps)
              (ormap (lambda (ef)
                       (and (string? ef)
                            (file-exists? ef)
                            (let* ((nef (__path-normalize-fast ef))
                                   (rec (assoc nef fps)))
                              (or (not rec)
                                  (not (equal? (cdr rec)
                                               (core-file-content-fingerprint nef)))))))
                     extra-inputs)))))))

(def (core-invalidate-module! path)
  (let ((npath (__path-normalize-fast path))
        (removed-ctx #f))
    (with-lock __module-registry-mutex
      (lambda ()
        (hash-remove! __module-source-fingerprints npath)
        (__module-registry-publish!
         (lambda (reg)
           (let (ctx (hash-get reg npath))
             (set! removed-ctx ctx)
             (hash-remove! reg npath)
             (when ctx
               (let (pre (hash-get reg ctx))
                 (for-each
                  (lambda (k)
                    (let (v (hash-get reg k))
                      (when (or (eq? v ctx) (and pre (eq? v pre)))
                        (hash-remove! reg k))))
                  (hash-keys reg)))))))
        (core-expander-bump-invalidation-epoch!)))
    (when removed-ctx
      (let ((cur (__atomic-slot-load __ss-export-index-cell 0 (__memory-order-code acquire))))
        (when (hash-get cur removed-ctx)
          (with-lock __export-index-mutex
            (lambda ()
              (let ((c (__atomic-slot-load __ss-export-index-cell 0 (__memory-order-code acquire))))
                (when (hash-get c removed-ctx)
                  (let ((next (hash-copy c)))
                    (hash-remove! next removed-ctx)
                    (__atomic-slot-exchange! __ss-export-index-cell 0 next (__memory-order-code release))))))))))))


(defstruct module-import (source name phi weak?)
  final: #t print: (name))
(defstruct module-export (context key phi name weak?)
  final: #t print: (name))

(defstruct import-set (source phi _imports)
  final: #t print: (source phi))

(def (import-set-imports in)
  (or (&import-set-_imports in)
      (map (cut core-module-export->import <> #f (&import-set-phi in))
           (&module-context-export (&import-set-source in)))))

(defstruct export-set (source phi exports)
  final: #t print: (source phi))

(defclass (import-expander user-expander) ()
  constructor: :init!)
(defclass (export-expander user-expander) ()
  constructor: :init!)
(defclass (import-export-expander import-expander export-expander) ()
  constructor: :init!)

(def current-import-expander-phi
  (make-parameter #f))
(def current-export-expander-phi
  (make-parameter #f))
(def current-module-reader-path
  (make-parameter #f))
(def current-module-reader-args
  (make-parameter #f))

(def source-file-settings '(char-encoding: UTF-8 eol-encoding: lf))

(def (call-with-input-source-file path fun)
  (call-with-input-file [path: path . source-file-settings] fun))

(defmethod {:init! module-context}
  (lambda (self id super ns path)
    (let* ((source? (core-source-path? path))
           (tab (if source?
                  (make-hash-table-symbolic size: 127)
                  (make-hash-table-symbolic))))
      (struct-instance-init! self id tab super #f #f 0
                             ns path [] [] #f #f
                             (core-extract-raw-symtab tab)
                             source?))))

;; Zero-copy lock-free lazy `prelude-context` initialization:
;; retains export-ordered `module-import` records in `prelude-context-import`
;; (for downstream runtime-prelude-owner introspection) while pre-attaching
;; immutable `'frozen` `prelude-weak` direct phase-table descriptors on all
;; exported phases BEFORE publication via `core-context-init-put!`, eliminating
;; eager `core-bind-weak-import!` hash-table materialization and unnecessary
;; global invalidation epoch bumps.
(defmethod {:init! prelude-context}
  (lambda (self ctx (root #f))
    (let (super (or root (core-context-root) (make-root-context)))
      (if ctx
        (let ((id   (expander-context-id ctx))
              (path (module-context-path ctx))
              (in   (map core-module-export->import
                         (module-context-export ctx)))
              (e    (delay-atomic (eval-module ctx))))
          (struct-instance-init! self id (make-hash-table-symbolic size: 4)
                                 super #f #f 0
                                 path in e)
          (for-each
           (lambda (pair)
             (let* ((phi (car pair))
                    (src-ht (cdr pair))
                    (pctx (core-context-shift self phi)))
               (core-context-init-put! pctx +lazy-imports-key+
                                       (vector 'frozen phi (list (vector 'prelude-weak src-ht))))))
           (core-module-export-index ctx)))
        (struct-instance-init! self #f (make-hash-table-symbolic)
                               super #f #f 0
                               #f [] #f)))))

(def (import-export-expander-init! self e)
  (struct-instance-init! self
                         e (current-expander-context) (fx1- (current-expander-phi))))

(defmethod {:init! import-expander}
  import-export-expander-init!)

(defmethod {:init! export-expander}
  import-export-expander-init!)

(defmethod {:init! import-export-expander}
  import-export-expander-init!)

(defmethod {apply-import-expander import-expander}
  (cut core-apply-user-expander <> <> 'apply-import-expander))
(defmethod {apply-export-expander export-expander}
  (cut core-apply-user-expander <> <> 'apply-export-expander))

(def (module-source-path ctx)
  (let* ((path (module-context-path ctx))
         (path (if (pair? path)
                 (last path)
                 path)))
    (and (string? path) path)))

(def (import-module path (reload? #f) (eval? #f))
  (let (ctx ((current-expander-module-import) path reload?))
    (when (and ctx eval?)
      (eval-module ctx))
    ctx))

(def (eval-module mod)
  ((current-expander-module-eval) mod))

(def (core-eval-module obj)
  (def (force-e getf e)
    (parameterize ((current-expander-context e)
                   (current-expander-phi 0))
      (force (getf e))))

  (let recur ((e obj))
    (cond
     ((module-context? e)
      (cond ((core-context-prelude e) => recur))
      (force-e module-context-e e))
     ((prelude-context? e)
      (force-e prelude-context-e e))
     ((stx-string? e)
      (recur (import-module (core-resolve-module-path e))))
     ((core-library-module-path? e)
      (recur (import-module (core-resolve-library-module-path e))))
     (else
      (error "cannot eval module" obj)))))

(def (core-context-prelude (ctx (current-expander-context)))
  (let lp ((e ctx))
    (cond
     ((or (module-context? e)
          (local-context? e))
      (lp (&phi-context-super e)))
     ((prelude-context? e) e)
     (else #f))))

(def (core-module->prelude-context ctx)
  (or (hash-get (__module-registry-snapshot) ctx)
      (let (pre (make-prelude-context ctx))
        (with-lock __module-registry-mutex
          (lambda ()
            (or (hash-get (__module-registry-snapshot) ctx)
                (begin
                  (__module-registry-publish!
                   (lambda (reg) (hash-put! reg ctx pre)))
                  pre)))))))

(def (core-library-module-id rpath)
  (let* ((spath (symbol->string (stx-e rpath)))
         (spath (substring spath 1 (string-length spath))))
    (and (string-empty? (path-extension spath))
         (string->symbol spath))))

(def (in-flight-cycle? owner self)
  ;; Caller holds __module-registry-mutex.
  (let loop ((cur owner))
    (cond
     ((not cur) #f)
     ((eq? cur self) #t)
     ((hash-get __module-waiting-on cur)
      => (lambda (wpath)
           (loop (hash-get __module-in-flight wpath))))
     (else #f))))

;; Immutable per-module per-phi export index (`((phi . eq-hash-table) ...)`)
;; reduced with the associative `core-bind!` import precedence rule:
;; first strong export wins; weak export is replaced by any later export.
;; Compiled `.ssi` contexts store their pre-built index under `+export-index-key+`
;; in `(&expander-context-table ctx)` BEFORE publication (zero lock on read, zero
;; post-publish mutation); live `.ss` contexts fall back to a read-only RCU side cache.
(def __export-index-mutex (make-mutex 'expander/export-index))
(def __ss-export-index-cell (##vector (make-hash-table-eq)))

(def (core-build-module-export-index ctx)
  (let ((by-phi []))
    (for-each
     (lambda (out)
       (let* ((phi (&module-export-phi out))
              (name (&module-export-name out))
              (pair (assq phi by-phi))
              (ht (if pair
                    (cdr pair)
                    (let ((t (make-hash-table-symbolic)))
                      (set! by-phi (cons (cons phi t) by-phi))
                      t)))
              (prev (expander-table-ref ht name)))
         (when (or (not prev) (&module-export-weak? prev))
           (expander-table-set! ht name out))))
     (&module-context-export ctx))
    by-phi))

(def (core-module-export-index ctx)
  (or (expander-table-ref (&expander-context-table ctx) +export-index-key+)
      (hash-get (__atomic-slot-load __ss-export-index-cell 0 (__memory-order-code acquire)) ctx)
      (with-lock __export-index-mutex
        (lambda ()
          (let ((cur (__atomic-slot-load __ss-export-index-cell 0 (__memory-order-code acquire))))
            (or (hash-get cur ctx)
                (let ((idx (core-build-module-export-index ctx))
                      (next (hash-copy cur)))
                  (hash-put! next ctx idx)
                  (__atomic-slot-exchange! __ss-export-index-cell 0 next (__memory-order-code release))
                  idx)))))))

(def (core-module-export-index-ref/idx idx phi name)
  (let ((pair (assq phi idx)))
    (and pair (expander-table-ref (cdr pair) name))))

;; Wait-free, strictly read-only lazy import resolver for compiled `.ssi`,
;; `prelude-context` (`prelude-weak`), and `top-context` (`top-lazy`) contexts.
;; Descriptor format: `#(tag target-phi entries)` where `tag` is `'frozen` or
;; `'mutable` and every entry holds a pre-resolved direct phase export table
;; (eliminating repeated `core-module-export-index` and `assq` scans).
;; Never mutates any published `phi-context`, `prelude-context`, or `module-context`.
(def (core-context-resolve-lazy _ctx lazy key)
  (let ((target-phi (vector-ref lazy 1)))
    (let lp ((rest (vector-ref lazy 2)) (best-weak #f))
      (if (pair? rest)
        (let ((entry (car rest)))
          (cond
           ((vector? entry)
            (let* ((kind (vector-ref entry 0))
                   (out (expander-table-ref (vector-ref entry 1) key)))
              (cond
               ((not out)
                (lp (cdr rest) best-weak))
               ((eq? kind 'prelude-weak)
                (let ((e (core-resolve-module-export out)))
                  (and e
                       (make-import-binding (&binding-id e) key target-phi
                                            e (&module-export-context out)
                                            #t))))
               ((eq? kind 'top-lazy)
                (let ((e (core-resolve-module-export out)))
                  (and e
                       (make-import-binding (&binding-id e) key target-phi
                                            e (&module-export-context out)
                                            (&module-export-weak? out)))))
               (else
                (lp (cdr rest) best-weak)))))
           (else
            (let ((out (expander-table-ref entry key)))
              (cond
               ((not out)
                (lp (cdr rest) best-weak))
               ((not (&module-export-weak? out))
                (let ((e (core-resolve-module-export out)))
                  (and e
                       (make-import-binding (&binding-id e) key target-phi
                                            e (&module-export-context out)
                                            #f))))
               (else
                (lp (cdr rest) out)))))))
        (and best-weak
             (let ((e (core-resolve-module-export best-weak)))
               (and e
                    (make-import-binding (&binding-id e) key target-phi
                                         e (&module-export-context best-weak)
                                         #t))))))))

(__set-core-context-resolve-lazy! core-context-resolve-lazy)

(def __compiled-ssi-stats-mx (make-mutex 'expander/compiled-ssi-stats))
(def +compiled-ssi-fast-load-count+ 0)
(def +compiled-ssi-fallback-count+ 0)
(def +compiled-ssi-binary-hit-count+ 0)

(def (core-compiled-ssi-fast-load-count)
  (with-lock __compiled-ssi-stats-mx (lambda () +compiled-ssi-fast-load-count+)))

(def (core-compiled-ssi-fallback-count)
  (with-lock __compiled-ssi-stats-mx (lambda () +compiled-ssi-fallback-count+)))

(def (core-compiled-ssi-binary-hit-count)
  (with-lock __compiled-ssi-stats-mx (lambda () +compiled-ssi-binary-hit-count+)))

;; Fail-closed portable binary `.ssib` v2 snapshot reader for compiled `.ssi`
;; interfaces (`inv_PortableSsibSurvivesCopyInstall`,
;; `inv_SsibNeverReturnsStaleOrCorrupt`). Validates the exact 60-bit content
;; fingerprint `#(total-bytes h1 h2)` (reusing `expected-fp` already computed by
;; `core-import-module` for zero double-read of `.ssi`) so snapshots stay valid
;; across `./install.sh`, CAS restore, and APFS CoW while strictly failing closed
;; on same-second edits or corruption.
(def (core-try-read-binary-ssi path (expected-fp #f))
  (let ((ssib-path (and (string? path) (string-append path "b"))))
    (and ssib-path
         (file-exists? ssib-path)
         (with-catch
          (lambda (exn)
            (if (terminated-thread-exception? exn)
              (raise exn)
              #f))
          (lambda ()
            (let ((fp (or expected-fp (core-file-content-fingerprint path))))
              (and (vector? fp)
                   (fx= (vector-length fp) 3)
                   (let* ((ssib-fi (file-info ssib-path #t))
                          (ssib-sz (file-info-size ssib-fi)))
                     (and (fixnum? ssib-sz)
                          (fx> ssib-sz 0)
                          (fx<= ssib-sz 33554432)
                          (let* ((buf (make-u8vector ssib-sz))
                                 (n (call-with-input-file [path: ssib-path]
                                      (lambda (p) (read-subu8vector buf 0 ssib-sz p)))))
                            (and (fixnum? n)
                                 (fx= n ssib-sz)
                                 (let ((v (u8vector->object buf)))
                                   (and (vector? v)
                                        (fx= (vector-length v) 3)
                                        (eq? (vector-ref v 0) 'gerbil-ssib-v2)
                                        (equal? (vector-ref v 1) fp)
                                        (list? (vector-ref v 2))
                                        (begin
                                          (with-lock __compiled-ssi-stats-mx
                                            (lambda ()
                                              (set! +compiled-ssi-binary-hit-count+
                                                (fx1+ +compiled-ssi-binary-hit-count+))))
                                          (vector-ref v 2)))))))))))))))

;; Direct two-pass loader for compiled `.ssi` module interface files.
;; Bypasses `read-syntax-from-file` AST wrapping, general macro expansion, and
;; eager `core-bind-import!` materialization while preserving exact two-pass
;; deferred exports, multi-phi shifts, hygienic macro resolution, and fail-closed
;; fallback to standard `core-read-module` + `core-expand-module-begin`.
(def (core-try-load-compiled-ssi path (primary-fp #f))
  (let ((raw (or (core-try-read-binary-ssi path primary-fp)
                 (with-catch
                  (lambda (exn)
                    (if (datum-parsing-exception? exn)
                      #f
                      (raise exn)))
                  (lambda ()
                    (call-with-input-source-file path
                      (lambda (port)
                        (if (eqv? (peek-char port) #\#)
                          #f
                          (read-all port read)))))))))
    (and (list? raw)
         (call/cc
          (lambda (bail)
            (def (read-header rest pre ns pkg)
              (cond
               ((and (pair? rest) (pair? (cdr rest)) (eq? (car rest) prelude:))
                (read-header (cddr rest) (cadr rest) ns pkg))
               ((and (pair? rest) (pair? (cdr rest)) (eq? (car rest) namespace:))
                (let* ((v (cadr rest))
                       (ns* (cond
                             ((symbol? v) (symbol->string v))
                             ((string? v) v)
                             ((not v) #!void)
                             (else (bail #f)))))
                  (read-header (cddr rest) pre ns* pkg)))
               ((and (pair? rest) (pair? (cdr rest)) (eq? (car rest) package:))
                (let* ((v (cadr rest))
                       (pkg* (cond
                              ((symbol? v) (symbol->string v))
                              ((or (string? v) (not v)) v)
                              (else (bail #f)))))
                  (read-header (cddr rest) pre ns pkg*)))
               (else
                (let-values (((pre ns pkg)
                              (if pkg
                                (values pre ns pkg)
                                (core-read-module-package path pre ns))))
                  (let* ((prelude-spec
                          (cond
                           ((core-bound-module-prelude? pre)
                            (syntax-local-e pre))
                           ((core-library-module-path? pre)
                            (core-resolve-library-module-path pre))
                           ((string? pre)
                            (core-resolve-imported-module-path pre path))
                           (else pre)))
                         (prelude
                          (cond
                           ((prelude-context? prelude-spec) prelude-spec)
                           ((module-context? prelude-spec)
                            (core-module->prelude-context prelude-spec))
                           ((string? prelude-spec)
                            (core-module->prelude-context
                             (core-import-module prelude-spec)))
                           ((not prelude-spec)
                            (or (current-expander-module-prelude)
                                (make-prelude-context #f)))
                           (else (bail #f))))
                         (path-id (core-module-path->namespace path))
                         (pkg-id (if pkg (string-append pkg "/" path-id) path-id))
                         (module-id (core-module-package-id path pkg))
                         (module-ns (if (void? ns) #f (or ns pkg-id))))
                    (values prelude module-id module-ns rest))))))

            (def (resolve-nested-mod cur-ctx spath)
              (unless (pair? spath) (bail #f))
              (let* ((origin (car spath))
                     (origin-ctx
                      (cond
                       ((not origin) cur-ctx)
                       ((core-library-module-path? origin)
                        (import-module (core-resolve-library-module-path origin)))
                       (else (bail #f)))))
                (let lp ((sub (cdr spath)) (c origin-ctx))
                  (if (pair? sub)
                    (let ((id (car sub)))
                      (unless (symbol? id) (bail #f))
                      (let ((b (resolve-identifier id 0 c)))
                        (unless (and (syntax-binding? b)
                                     (module-context? (&syntax-binding-e b)))
                          (bail #f))
                        (lp (cdr sub) (&syntax-binding-e b))))
                    (if (null? sub) c (bail #f))))))

            (def (resolve-mod-ref cur-ctx ref)
              (cond
               ((core-library-module-path? ref)
                (import-module (core-resolve-library-module-path ref)))
               ((and (pair? ref) (eq? (car ref) in:))
                (resolve-nested-mod cur-ctx (cdr ref)))
               ((symbol? ref)
                (let ((b (resolve-identifier ref 0 cur-ctx)))
                  (if (and (syntax-binding? b)
                           (module-context? (&syntax-binding-e b)))
                    (&syntax-binding-e b)
                    (bail #f))))
               (else (bail #f))))

            (def (load-context-body! cur-ctx forms)
              (let ((lazy-by-phi [])
                    (touched-phis [])
                    (deferred-exports [])
                    (runtime-actions []))
                ;; Guard every newly touched unpublished phase with a `'mutable` lazy
                ;; sentinel BEFORE any Pass 1/2 `resolve-identifier` so `cur-ctx` and
                ;; its shifted phases can never enter whole-chain or single-context caches
                ;; prematurely while using zero-epoch-bump `core-context-init-put!`
                ;; (`inv_SsiInitMutableGuardPreventsEarlyCache`).
                (def (shift-ctx phi)
                  (let ((pctx (if (fxzero? phi) cur-ctx (core-context-shift cur-ctx phi))))
                    (unless (assq phi touched-phis)
                      (set! touched-phis (cons (cons phi pctx) touched-phis))
                      (core-context-init-put! pctx +lazy-imports-key+ (vector 'mutable phi '())))
                    pctx))

                (def (bind-local! phi id val)
                  (let* ((pctx (shift-ctx phi))
                         (xval (core-context-get pctx id)))
                    (cond
                     ((not xval)
                      (core-context-init-put! pctx id val))
                     ((and (extern-binding? xval)
                           (runtime-binding? val)
                           (eq? (&binding-id val) (&binding-id xval)))
                      (core-context-init-put! pctx id val))
                     (else (bail #f)))))

                (def (add-lazy! tphi entry)
                  (let ((cell (assq tphi lazy-by-phi)))
                    (if cell
                      (set-cdr! cell (cons entry (cdr cell)))
                      (set! lazy-by-phi (cons (cons tphi (list entry)) lazy-by-phi)))))

                (def (sync-lazy! tag)
                  (for-each
                   (lambda (cell)
                     (let* ((tphi (car cell))
                            (pctx (shift-ctx tphi)))
                       (core-context-init-put! pctx +lazy-imports-key+
                                               (vector tag tphi (reverse (cdr cell))))))
                   lazy-by-phi)
                  ;; Pass 3 cleanup: remove temporary `'mutable` sentinel from any
                  ;; touched phase that has no lazy imports (`inv_SsiPass3FreezesOrCleansBeforePublish`).
                  (when (eq? tag 'frozen)
                    (for-each
                     (lambda (cell)
                       (unless (assq (car cell) lazy-by-phi)
                         (core-context-init-remove! (cdr cell) +lazy-imports-key+)))
                     touched-phis)))

                (def (process-import! cur-phi specs)
                  (let ((form-items [])
                        (form-lazy-by-phi [])
                        (eval-deps []))
                    (def (add-form-lazy! tphi entry)
                      (let ((cell (assq tphi form-lazy-by-phi)))
                        (if cell
                          (set-cdr! cell (cons entry (cdr cell)))
                          (set! form-lazy-by-phi (cons (cons tphi (list entry)) form-lazy-by-phi)))))

                    (def (add-eval-dep! mctx)
                      (unless (memq mctx eval-deps)
                        (set! eval-deps (cons mctx eval-deps))))

                    (def (import-whole! src imp-phi)
                      (let* ((dphi (fx- imp-phi cur-phi))
                             (iset (make-import-set src dphi #f))
                             (idx (core-module-export-index src)))
                        (set! form-items (cons iset form-items))
                        (for-each
                         (lambda (pair)
                           (add-form-lazy! (fx+ (car pair) dphi) (cdr pair)))
                         idx)
                        (when (fxpositive? dphi)
                          (add-eval-dep! src))))

                    (def (walk-specs rest imp-phi)
                      (for-each
                       (lambda (spec)
                         (cond
                          ((core-library-module-path? spec)
                           (import-whole!
                            (import-module (core-resolve-library-module-path spec))
                            imp-phi))
                          ((symbol? spec)
                           (import-whole! (resolve-mod-ref cur-ctx spec) imp-phi))
                          ((pair? spec)
                           (let ((tag (car spec)))
                             (cond
                              ((eq? tag phi:)
                               (unless (and (pair? (cdr spec)) (fixnum? (cadr spec)))
                                 (bail #f))
                               (walk-specs (cddr spec) (fx+ imp-phi (cadr spec))))
                              ((eq? tag begin:)
                               (walk-specs (cdr spec) imp-phi))
                              ((eq? tag in:)
                               (import-whole! (resolve-nested-mod cur-ctx (cdr spec)) imp-phi))
                              ((eq? tag runtime:)
                               (let ((src (resolve-nested-mod cur-ctx (cdr spec))))
                                 (set! form-items (cons src form-items))))
                              ((eq? tag spec:)
                               (unless (and (fx= imp-phi cur-phi) (pair? (cdr spec)))
                                 (bail #f))
                               (let* ((src (resolve-nested-mod cur-ctx (cadr spec)))
                                      (idx (core-module-export-index src))
                                      (spec-tables []))
                                 (for-each
                                  (lambda (item)
                                    (unless (and (pair? item) (pair? (cdr item))
                                                 (pair? (cddr item)) (pair? (cdddr item))
                                                 (null? (cddddr item)))
                                      (bail #f))
                                    (let ((tphi (car item))
                                          (name (cadr item))
                                          (sphi (caddr item))
                                          (sname (cadddr item)))
                                      (unless (and (fixnum? tphi) (symbol? name)
                                                   (fixnum? sphi) (symbol? sname))
                                        (bail #f))
                                      (let ((out (core-module-export-index-ref/idx idx sphi sname)))
                                        (unless out (bail #f))
                                        (let* ((cell (assq tphi spec-tables))
                                               (ht (if cell
                                                     (cdr cell)
                                                     (let ((t (make-hash-table-symbolic)))
                                                       (set! spec-tables (cons (cons tphi t) spec-tables))
                                                       t)))
                                               (prev (expander-table-ref ht name)))
                                          (when (or (not prev) (&module-export-weak? prev))
                                            (expander-table-set! ht name out)))
                                        (set! form-items
                                          (cons (core-module-export->import out name (fx- tphi sphi))
                                                form-items))
                                        (when (and (fxpositive? tphi) (fxzero? sphi))
                                          (add-eval-dep! (&module-export-context out))))))
                                  (cddr spec))
                                 (for-each
                                  (lambda (cell)
                                    (add-form-lazy! (car cell) (cdr cell)))
                                  (reverse spec-tables))))
                              (else (bail #f)))))
                          (else (bail #f))))
                       rest))

                    (walk-specs specs cur-phi)
                    ;; Match `core-expand-import%`'s exact binding order: within a single
                    ;; `%#import` form `import!` binds `rbody` in reverse spec order, while
                    ;; successive `%#import` forms bind in forward form order.
                    (for-each
                     (lambda (cell)
                       (let ((tphi (car cell)))
                         (for-each (lambda (entry) (add-lazy! tphi entry))
                                   (cdr cell))))
                     form-lazy-by-phi)
                    (set! (&module-context-import cur-ctx)
                      (append form-items (&module-context-import cur-ctx)))
                    (sync-lazy! 'mutable)
                    (when (fxzero? cur-phi)
                      (set! runtime-actions (cons (reverse form-items) runtime-actions)))
                    (for-each eval-module (reverse eval-deps))))

                (def (process-form! cur-phi form)
                  (unless (pair? form) (bail #f))
                  (let ((hd (car form))
                        (rest (cdr form)))
                    (cond
                     ((eq? hd '%#begin)
                      (for-each (lambda (sub) (process-form! cur-phi sub)) rest))
                     ((eq? hd '%#begin-syntax)
                      (let ((next-phi (fx1+ cur-phi)))
                        (parameterize ((current-expander-phi next-phi))
                          (for-each (lambda (sub) (process-form! next-phi sub)) rest))))
                     ((eq? hd '%#call)
                      (match rest
                        ([['%#ref 'load-module] ['%#quote mod]]
                         (unless (string? mod) (bail #f))
                         (cond
                          ((fxpositive? cur-phi)
                           (load-module mod))
                          ((fxzero? cur-phi)
                           (set! runtime-actions (cons mod runtime-actions)))
                          (else (bail #f))))
                        (else (bail #f))))
                     ((eq? hd '%#define-runtime)
                      (unless (and (pair? rest) (pair? (cdr rest))
                                   (symbol? (car rest)) (symbol? (cadr rest)))
                        (bail #f))
                      (let* ((id (car rest))
                             (eid (cadr rest))
                             (bind (make-module-binding eid id cur-phi cur-ctx)))
                        (bind-local! cur-phi id bind)
                        (let lp-props ((pr (cddr rest)))
                          (cond
                           ((null? pr) #!void)
                           ((and (pair? pr) (pair? (cdr pr))
                                 (eq? (car pr) macro:)
                                 (symbol? (cadr pr)))
                            (runtime-binding-macro-set!
                             bind (make-syntax-quote (cadr pr) #f cur-ctx []))
                            (lp-props (cddr pr)))
                           (else (bail #f))))))
                     ((eq? hd '%#define-syntax)
                      (unless (and (pair? rest) (pair? (cdr rest)) (null? (cddr rest))
                                   (symbol? (car rest)) (symbol? (cadr rest)))
                        (bail #f))
                      (let* ((id (car rest))
                             (eid (cadr rest))
                             (val (##global-var-ref (##make-global-var eid))))
                        (when (##unbound? val) (bail #f))
                        (let ((e (if (or (expander? val) (expander-context? val))
                                   val
                                   (make-user-expander val cur-ctx cur-phi))))
                          (bind-local! cur-phi id
                                       (make-syntax-binding
                                        (make-binding-id id #t cur-phi cur-ctx)
                                        id cur-phi e)))))
                     ((eq? hd '%#define-alias)
                      (unless (and (pair? rest) (pair? (cdr rest)) (null? (cddr rest))
                                   (symbol? (car rest)) (symbol? (cadr rest)))
                        (bail #f))
                      (let ((id (car rest))
                            (alias-id (cadr rest)))
                        (bind-local! cur-phi id
                                     (make-alias-binding
                                      (make-binding-id id #t cur-phi cur-ctx)
                                      id cur-phi
                                      (make-syntax-quote alias-id #f cur-ctx [])))))
                     ((eq? hd '%#extern)
                      (for-each
                       (lambda (pair)
                         (unless (and (pair? pair) (pair? (cdr pair)) (null? (cddr pair))
                                      (symbol? (car pair)) (symbol? (cadr pair)))
                           (bail #f))
                         (bind-local! cur-phi (car pair)
                                      (make-extern-binding (cadr pair) (car pair) cur-phi)))
                       rest))
                     ((eq? hd '%#provide)
                      (for-each
                       (lambda (feat)
                         (unless (symbol? feat) (bail #f))
                         (bind-local! cur-phi feat
                                      (make-syntax-binding
                                       (make-binding-id feat #t cur-phi cur-ctx)
                                       feat cur-phi
                                       (make-feature-expander feat))))
                       rest))
                     ((eq? hd '%#import)
                      (unless (fxzero? cur-phi) (bail #f))
                      (process-import! cur-phi rest))
                     ((eq? hd '%#export)
                      (unless (fxzero? cur-phi) (bail #f))
                      (set! deferred-exports (cons (cons cur-phi rest) deferred-exports)))
                     ((eq? hd '%#module)
                      (unless (and (fxzero? cur-phi) (pair? rest) (symbol? (car rest)))
                        (bail #f))
                      (let* ((sub-id (car rest))
                             (mod-id (make-symbol (expander-context-id cur-ctx) "~" sub-id))
                             (sub-ns (symbol->string mod-id))
                             (p (&module-context-path cur-ctx))
                             (sub-path (cond
                                        ((or (pair? p) (null? p)) (cons sub-id p))
                                        ((not p) sub-id)
                                        (else (list sub-id p))))
                             (sub-ctx (make-module-context mod-id cur-ctx sub-ns sub-path)))
                        (load-context-body! sub-ctx (cdr rest))
                        (bind-local! 0 sub-id
                                     (make-syntax-binding
                                      (make-binding-id sub-id #t 0 cur-ctx)
                                      sub-id 0 sub-ctx))))
                     (else (bail #f)))))

                (def (unwrap-import-target b)
                  (let lp ((cur b))
                    (if (import-binding? cur)
                      (lp (&import-binding-e cur))
                      cur)))

                (def (cache-reexport-bind! pctx tphi key bind)
                  (when (import-binding? bind)
                    (let ((existing (core-context-get pctx key)))
                      (when (or (not existing)
                                (and (import-binding? existing)
                                     (&import-binding-weak? existing)))
                        (let ((target (unwrap-import-target bind)))
                          (core-context-init-put! pctx key
                                                  (make-import-binding
                                                   (&binding-id target) key tphi
                                                   target (&import-binding-context bind)
                                                   (&import-binding-weak? bind))))))))

                (def (process-export! exp-phi specs)
                  (let ((rbody []))
                    (def (walk-exp rest cur-phi)
                      (for-each
                       (lambda (spec)
                         (cond
                          ((eq? spec #t)
                           (let* ((pctx (shift-ctx cur-phi))
                                  (phi-bind
                                   (list-sort
                                    (lambda (a b)
                                      (let ((ka (car a)) (kb (car b)))
                                        (string<? (if (symbol? ka) (symbol->string ka) (object->string ka))
                                                  (if (symbol? kb) (symbol->string kb) (object->string kb)))))
                                    (hash->list (&expander-context-table pctx)))))
                             (let lp ((bs phi-bind) (set []))
                               (if (pair? bs)
                                 (let ((bind (cdar bs)))
                                   (if (or (not (binding? bind))
                                           (import-binding? bind)
                                           (private-feature-binding? bind))
                                     (lp (cdr bs) set)
                                     (lp (cdr bs)
                                         (cons (make-module-export
                                                cur-ctx (&binding-key bind) cur-phi (&binding-key bind)
                                                (or (extern-binding? bind) (import-binding? bind)))
                                               set))))
                                 (set! rbody (cons (make-export-set #f cur-phi set) rbody))))))
                          ((symbol? spec)
                           (let* ((pctx (shift-ctx cur-phi))
                                  (bind (core-context-resolve pctx spec)))
                             (unless bind (bail #f))
                             (cache-reexport-bind! pctx cur-phi spec bind)
                             (set! rbody
                               (cons (make-module-export
                                      cur-ctx (&binding-key bind) cur-phi (&binding-key bind)
                                      (or (extern-binding? bind) (import-binding? bind)))
                                     rbody))))
                          ((pair? spec)
                           (let ((tag (car spec)))
                             (cond
                              ((eq? tag phi:)
                               (unless (and (pair? (cdr spec)) (fixnum? (cadr spec)))
                                 (bail #f))
                               (walk-exp (cddr spec) (fx+ cur-phi (cadr spec))))
                              ((eq? tag begin:)
                               (walk-exp (cdr spec) cur-phi))
                              ((eq? tag spec:)
                               (unless (and (pair? (cdr spec)) (pair? (cddr spec))
                                            (pair? (cdddr spec)) (null? (cddddr spec))
                                            (fixnum? (cadr spec))
                                            (symbol? (caddr spec))
                                            (symbol? (cadddr spec)))
                                 (bail #f))
                               (let* ((sphi (cadr spec))
                                      (id (caddr spec))
                                      (name (cadddr spec))
                                      (pctx (shift-ctx sphi))
                                      (bind (core-context-resolve pctx id)))
                                 (unless bind (bail #f))
                                 (cache-reexport-bind! pctx sphi id bind)
                                 (set! rbody
                                   (cons (make-module-export
                                          cur-ctx (&binding-key bind) sphi name
                                          (or (extern-binding? bind) (import-binding? bind)))
                                         rbody))))
                              ((eq? tag rename:)
                               (unless (and (pair? (cdr spec)) (pair? (cddr spec))
                                            (null? (cdddr spec))
                                            (symbol? (cadr spec)) (symbol? (caddr spec)))
                                 (bail #f))
                               (let* ((id (cadr spec))
                                      (name (caddr spec))
                                      (pctx (shift-ctx cur-phi))
                                      (bind (core-context-resolve pctx id)))
                                 (unless bind (bail #f))
                                 (cache-reexport-bind! pctx cur-phi id bind)
                                 (set! rbody
                                   (cons (make-module-export
                                          cur-ctx (&binding-key bind) cur-phi name
                                          (or (extern-binding? bind) (import-binding? bind)))
                                         rbody))))
                              ((eq? tag import:)
                               (for-each
                                (lambda (mref)
                                  (let ((src (resolve-mod-ref cur-ctx mref))
                                        (exports []))
                                    (for-each
                                     (lambda (in)
                                       (cond
                                        ((module-import? in)
                                         (when (and (fx= (&module-import-phi in) cur-phi)
                                                    (eq? src (&module-export-context (&module-import-source in))))
                                           (let* ((out (&module-import-source in))
                                                  (k (&module-import-name in))
                                                  (tphi (&module-import-phi in))
                                                  (pctx (shift-ctx tphi))
                                                  (e (core-resolve-module-export out)))
                                             (when e
                                               (let ((target (unwrap-import-target e))
                                                     (existing (core-context-get pctx k)))
                                                 (when (or (not existing)
                                                           (and (import-binding? existing)
                                                                (&import-binding-weak? existing)))
                                                   (core-context-init-put!
                                                    pctx k
                                                    (make-import-binding
                                                     (&binding-id target) k tphi
                                                     target (&module-export-context out) #t)))))
                                             (set! exports
                                               (cons (make-module-export cur-ctx k tphi k #t)
                                                     exports)))))
                                        ((import-set? in)
                                         (when (and (fx= (&import-set-phi in) cur-phi)
                                                    (eq? src (&import-set-source in)))
                                           (let ((dphi (&import-set-phi in)))
                                             (for-each
                                              (lambda (pair)
                                                (let* ((tphi (fx+ (car pair) dphi))
                                                       (pctx (and (fxzero? dphi) (shift-ctx tphi))))
                                                  (hash-for-each
                                                   (lambda (k out)
                                                     (when pctx
                                                       (let ((e (core-resolve-module-export out)))
                                                         (when e
                                                           (let ((target (unwrap-import-target e))
                                                                 (existing (core-context-get pctx k)))
                                                             (when (or (not existing)
                                                                       (and (import-binding? existing)
                                                                            (&import-binding-weak? existing)))
                                                               (core-context-init-put!
                                                                pctx k
                                                                (make-import-binding
                                                                 (&binding-id target) k tphi
                                                                 target (&module-export-context out)
                                                                 (&module-export-weak? out))))))))
                                                     (set! exports
                                                       (cons (make-module-export
                                                              cur-ctx k tphi k #t)
                                                             exports)))
                                                   (cdr pair))))
                                              (core-module-export-index src)))))))
                                     (&module-context-import cur-ctx))
                                    (set! rbody (cons (make-export-set src cur-phi exports) rbody))))
                                (cdr spec)))
                              (else (bail #f)))))
                          (else (bail #f))))
                       rest))

                    (walk-exp specs exp-phi)
                    (let ((fold-e
                           (lambda (out acc)
                             (cond
                              ((module-export? out) (cons out acc))
                              ((export-set? out) (foldl cons acc (&export-set-exports out)))
                              (else acc)))))
                      (set! (&module-context-export cur-ctx)
                        (foldl fold-e (&module-context-export cur-ctx) (reverse rbody))))))

                ;; Pass 1: bind gerbil-module feature, locals, lazy imports, and defer exports
                ;; Parameterize `current-expander-context` and `current-expander-phi` identically
                ;; to `core-expand-module-begin` so `~1` macro-phase modules loaded inside
                ;; `%#begin-syntax` capture `cur-ctx` in `(current-expander-context)`.
                (parameterize ((current-expander-context cur-ctx)
                               (current-expander-phi 0))
                  (bind-local! 0 'gerbil-module
                               (make-syntax-binding
                                (make-binding-id 'gerbil-module #t 0 cur-ctx)
                                'gerbil-module 0
                                (make-private-feature-expander 'gerbil-module)))
                  (for-each (lambda (form) (process-form! 0 form)) forms)
                  (sync-lazy! 'mutable)
                  ;; Pass 2: resolve deferred exports after all locals & lazy imports exist
                  (for-each (lambda (pair) (process-export! (car pair) (cdr pair)))
                            (reverse deferred-exports)))
                ;; Pass 3: freeze/clean lazy descriptors strictly after all table writes,
                ;; finalize immutable export index, runtime thunk, and minimal code.
                (sync-lazy! 'frozen)
                (core-context-init-put! cur-ctx +export-index-key+
                                        (core-build-module-export-index cur-ctx))
                (let ((acts (reverse runtime-actions)))
                  (set! (&module-context-e cur-ctx)
                    (delay-atomic
                      (for-each
                       (lambda (act)
                         (if (string? act)
                           (load-module act)
                           (__eval-import act)))
                       acts))))
                (set! (&module-context-code cur-ctx)
                  (make-syntax-quote
                   (cons (make-syntax-quote '%#begin #f cur-ctx []) [])
                   path cur-ctx []))
                cur-ctx))

            (parameterize ((current-expander-context (core-context-root))
                           (current-expander-marks [])
                           (current-expander-phi 0)
                           (current-expander-path (cons path (current-expander-path)))
                           (current-import-expander-phi #f)
                           (current-export-expander-phi #f))
              (let-values (((prelude id ns body) (read-header raw #f #f #f)))
                (let ((ctx (make-module-context id prelude ns path)))
                  (load-context-body! ctx body)))))))))

(def (core-import-module rpath (reload? #f))
  (def (expand-source path)
    (let* ((primary-fp (core-file-content-fingerprint path))
           (fast-ctx (and (string-suffix? ".ssi" path)
                          (core-try-load-compiled-ssi path primary-fp))))
      (if fast-ctx
        (begin
          (with-lock __compiled-ssi-stats-mx
            (lambda ()
              (set! +compiled-ssi-fast-load-count+ (fx1+ +compiled-ssi-fast-load-count+))))
          (values fast-ctx (list (cons path primary-fp))))
        (begin
          (when (string-suffix? ".ssi" path)
            (with-lock __compiled-ssi-stats-mx
              (lambda ()
                (set! +compiled-ssi-fallback-count+ (fx1+ +compiled-ssi-fallback-count+)))))
          (let ((inc-box (box [])))
            (parameterize ((current-expander-context (core-context-root))
                           (current-expander-marks [])
                           (current-expander-phi 0)
                           (current-expander-path
                            (cons path (current-expander-path)))
                           (current-expander-included-files inc-box)
                           (current-import-expander-phi #f)
                           (current-export-expander-phi #f))
              (let-values (((pre id ns body) (core-read-module path)))
                (let* ((prelude
                        (cond
                         ((prelude-context? pre) pre)
                         ((module-context? pre)
                          (core-module->prelude-context pre))
                         ((string? pre)
                          (core-module->prelude-context
                           (core-import-module pre)))
                         ((not pre)
                          (or (current-expander-module-prelude)
                              (make-prelude-context #f)))
                         (else
                          (error "cannot import module; unknown prelude" rpath pre))))
                       (ctx
                        (make-module-context id prelude ns path))
                       (body
                        (core-expand-module-begin body ctx))
                       (body
                        (core-quote-syntax
                         (core-cons '%#begin body)
                         path ctx []))
                       (inc-fps
                        (map (lambda (f)
                               (let (nf (__path-normalize-fast f))
                                 (cons nf (core-file-content-fingerprint nf))))
                             (unbox inc-box)))
                       (fps (cons (cons path primary-fp) inc-fps)))
                  (set! (&module-context-e ctx)
                    (delay-atomic (eval-syntax* body)))
                  (set! (&module-context-code ctx)
                    body)
                  (values ctx fps)))))))))

  (def (import-source path)
    (when (member path (current-expander-path))
      (raise-syntax-error #f "Cyclic expansion"
             (append (member path (reverse (current-expander-path))) [path])))
    (let-values (((ctx fps) (expand-source path)))
      (with-module-registry-lock
       (lambda ()
         (let ((replaced? (and (hash-get (__module-registry-snapshot) path) #t)))
           (__module-registry-publish!
            (lambda (reg)
              (hash-put! reg path ctx)
              (hash-put! reg (expander-context-id ctx) ctx)))
           (when replaced?
             (core-expander-bump-invalidation-epoch!))
           (hash-put! __module-source-fingerprints path fps))))
      ctx))

  (def (import-submodule rpath)
    (with ([origin . refs] rpath)
      (let (ctx (if origin
                  (core-import-module origin reload?)
                  (current-expander-context)))
        (let lp ((rest refs) (ctx ctx))
          (match rest
            ([id . rest]
             (let (bind (resolve-identifier id 0 ctx))
               (if (and (syntax-binding? bind)
                        (module-context? (&syntax-binding-e bind)))
                 (lp rest (&syntax-binding-e bind))
                 (error "cannot import submodule; not bound as a module" rpath id bind))))
            (else ctx))))))

  (def (release-in-flight! npath self claimed)
    (__runtime-mx-call-uninterruptible!
     __module-registry-mutex
     (lambda ()
       (when (##vector-ref claimed 0)
         (##vector-set! claimed 0 #f)
         (when (eq? (hash-get __module-in-flight npath) self)
           (hash-remove! __module-in-flight npath))
         (__runtime-cv-broadcast! __module-in-flight-cv)))))

  (def (claim-or-wait! npath self claimed)
    (let loop ()
      (let ((state (##vector 0))
            (inner-eh (##current-exception-handler)))
        (let ((decision
               (##with-exception-handler
                (lambda (e)
                  (declare (not interrupts-enabled))
                  (let ((st (##vector-ref state 0)))
                    (cond
                     ((fx= st 2)
                      (##with-exception-handler
                       (lambda (e2)
                         (declare (not interrupts-enabled))
                         (__runtime-mx-unlock-if-held! __module-registry-mutex self state)
                         (inner-eh e2))
                       (lambda ()
                         (hash-remove! __module-waiting-on self)))
                      (__runtime-mx-unlock-if-held! __module-registry-mutex self state))
                     (else
                      (__runtime-mx-unlock-if-held! __module-registry-mutex self state)
                      (__runtime-mx-call-uninterruptible!
                       __module-registry-mutex
                       (lambda ()
                         (hash-remove! __module-waiting-on self))))))
                  (inner-eh e))
                (lambda ()
                  (__runtime-mx-lock-into! __module-registry-mutex self state)
                  (cond
                   ((and (not reload?) (hash-get __module-registry npath))
                    => (lambda (ctx)
                         (hash-remove! __module-waiting-on self)
                         (__runtime-mx-unlock-if-held! __module-registry-mutex self state)
                         (cons 'found ctx)))
                   ((hash-get __module-in-flight npath)
                    => (lambda (owner)
                         (cond
                          ((eq? owner self)
                           (hash-remove! __module-waiting-on self)
                           (__runtime-mx-unlock-if-held! __module-registry-mutex self state)
                           (cons 'owned #f))
                          ((in-flight-cycle? owner self)
                           (hash-remove! __module-waiting-on self)
                           (__runtime-mx-unlock-if-held! __module-registry-mutex self state)
                           (cons 'cycle #f))
                          (else
                           (hash-put! __module-waiting-on self npath)
                           (let ()
                             (declare (not interrupts-enabled))
                             (##vector-set! state 0 3)
                             (__runtime-cv-wait! __module-registry-mutex __module-in-flight-cv))
                           '(retry)))))
                   (else
                    (hash-remove! __module-waiting-on self)
                    (let ()
                      (declare (not interrupts-enabled))
                      (##vector-set! claimed 0 #t))
                    (hash-put! __module-in-flight npath self)
                    (__runtime-mx-unlock-if-held! __module-registry-mutex self state)
                    (cons 'claimed #f)))))))
          (if (eq? (car decision) 'retry)
            (loop)
            decision)))))

  (cond
   ((and (not reload?)
         (hash-get (__module-registry-snapshot) rpath)))
   ((list? rpath)
    (import-submodule rpath))
   ((core-library-module-path? rpath)
    (or (and (not reload?)
             (alet (mod-id (core-library-module-id rpath))
               (alet (ctx (hash-get (__module-registry-snapshot) mod-id))
                 (with-lock __module-registry-mutex
                   (lambda ()
                     (or (hash-get (__module-registry-snapshot) rpath)
                         (let ((cur-ctx (hash-get (__module-registry-snapshot) mod-id)))
                           (when cur-ctx
                             (__module-registry-publish!
                              (lambda (reg) (hash-put! reg rpath cur-ctx))))
                           cur-ctx)))))))
        (let (ctx (core-import-module (core-resolve-library-module-path rpath)
                                      reload?))
          (with-lock __module-registry-mutex
            (lambda ()
              (__module-registry-publish!
               (lambda (reg) (hash-put! reg rpath ctx)))))
          ctx)))
   (else
    (or (and (not reload?)
             (string? rpath)
             (hash-get (__module-registry-snapshot) rpath))
        (let (npath (__path-normalize-fast rpath))
          (or (and (not reload?)
                   (hash-get (__module-registry-snapshot) npath))
              (begin
                (when (member npath (current-expander-path))
                  (raise-syntax-error #f "Cyclic expansion"
                         (append (member npath (reverse (current-expander-path))) [npath])))
                ;; Install the outer single-flight handler BEFORE claiming npath so async
                ;; interrupts cannot strand peer waiters on __module-in-flight-cv.
                (let ((self (##current-thread))
                      (claimed (##vector #f))
                      (eh (##current-exception-handler)))
                  (##with-exception-handler
                   (lambda (exn)
                     (declare (not interrupts-enabled))
                     (when (##vector-ref claimed 0)
                       (release-in-flight! npath self claimed))
                     (eh exn))
                   (lambda ()
                     (match (claim-or-wait! npath self claimed)
                       (['found . ctx] ctx)
                       (['cycle . _]
                        (raise-syntax-error #f "Cyclic expansion"
                               (append (reverse (current-expander-path)) [npath])))
                       (['owned . _]
                        (import-source npath))
                       (['claimed . _]
                        (let (ctx (import-source npath))
                          (release-in-flight! npath self claimed)
                          ctx)))))))))))))

;; Resolve a source file's module id from its header (`prelude:` / `package:` /
;; `namespace:` or `#lang <prelude> [package: ...]`) without reading or expanding
;; the module body; non-`#lang` custom `#` readers fall back to core-import-module.
(def (core-read-module-id rpath)
  (def (pkg->string obj)
    (cond
     ((string? obj) obj)
     ((symbol? obj) (symbol->string obj))
     (else #f)))
  (let* ((path (core-resolve-module-path rpath))
         (header-info
          (call-with-input-source-file path
            (lambda (port)
              (if (eqv? (peek-char port) #\#)
                (let* ((head (read-line port))
                       (ix (and (string? head) (string-index head #\space))))
                  (if (and ix (equal? (substring head 0 ix) "#lang"))
                    (let* ((rest (substring head (fx1+ ix) (string-length head)))
                           (args (call-with-input-string rest (cut read-all <> read))))
                      (match args
                        ([_ . kw]
                         (cons 'pkg (pkg->string (pgetq package: kw))))
                        (else 'fallback)))
                    'fallback))
                (let lp ((pkg #f))
                  (let (tok (read-syntax port))
                    (cond
                     ((eof-object? tok) (cons 'pkg pkg))
                     ((eq? (stx-e tok) package:)
                      (let (val (read-syntax port))
                        (if (eof-object? val)
                          'fallback
                          (lp (let (e (stx-e val))
                                (and e (pkg->string e)))))))
                     ((memq (stx-e tok) '(prelude: namespace:))
                      (let (val (read-syntax port))
                        (if (eof-object? val)
                          'fallback
                          (lp pkg))))
                     (else (cons 'pkg pkg))))))))))
    (if (pair? header-info)
      (let ((pkg (cdr header-info)))
        (if pkg
          (core-module-package-id path pkg)
          (let-values (((pre ns pkg) (core-read-module-package path #f #f)))
            (core-module-package-id path pkg))))
      (expander-context-id (core-import-module path)))))

(def (core-module-package-id path pkg)
  (let* ((path-id (core-module-path->namespace path))
         (pkg-id (if pkg (string-append pkg "/" path-id) path-id)))
    (string->symbol pkg-id)))

;; Advisory unexpanded body for build scheduling; returns #f for # custom
;; readers so they are never invoked twice.
(def (core-read-module-declaration rpath)
  (let (path (core-resolve-module-path rpath))
    (and (not (call-with-input-source-file path
                (lambda (port) (eqv? (peek-char port) #\#))))
         (let-values (((pre id ns body) (core-read-module path))) body))))

(def (core-read-module path)
  (with-catch
   (lambda (exn)
     (if (datum-parsing-exception? exn)
       (let (pos (datum-parsing-exception-filepos exn))
         (if (= pos 0)
           (core-read-module/lang path)
           (raise-syntax-error 'read-module "error reading module" path
                               (parameterize ((dump-stack-trace? #f))
                                 (call-with-output-string "" (cut display-exception exn <>)))
                               [line: (##filepos-line pos) col: (##filepos-col pos)])))
       (raise-syntax-error 'read-module "error reading module" path
                           (parameterize ((dump-stack-trace? #f))
                             (call-with-output-string "" (cut display-exception exn <>))))))
   (cut core-read-module/sexp path)))

(def (core-read-module/sexp path)
  (let lp ((body (read-syntax-from-file path)) (pre #f) (ns #f) (pkg #f))
    (core-syntax-case body ()
      ((prelude: prelude . rest)
       (lp rest prelude ns pkg))
      ((namespace: ns . rest)
       (let (ns (cond
                 ((identifier? ns)
                  (symbol->string (stx-e ns)))
                 ((stx-string? ns)
                  (stx-e ns))
                 ((stx-false? ns)
                  #!void)
                 (else
                  (raise-syntax-error 'import
                    "Bad syntax; illegal namespace" ns))))
         (lp rest pre ns pkg)))
      ((package: pkg . rest)
       (let (pkg (cond
                  ((identifier? pkg)
                   (symbol->string (stx-e pkg)))
                  ((or (stx-string? pkg) (stx-false? pkg))
                   (stx-e pkg))
                  (else
                   (raise-syntax-error 'import
                     "Bad syntax; Illegal package name" pkg))))
         (lp rest pre ns pkg)))
      (else
       (let* (((values pre ns pkg)
               (if pkg
                 (values pre ns pkg)
                 (core-read-module-package path pre ns)))
              (prelude
               (cond
                ((core-bound-module-prelude? pre)
                 (syntax-local-e pre))
                ((core-library-module-path? pre)
                 (core-resolve-library-module-path pre))
                ((stx-string? pre)
                 (core-resolve-imported-module-path pre path))
                (else
                 (stx-e pre))))
              (path-id   (core-module-path->namespace path))
              (pkg-id (if pkg (string-append pkg "/" path-id) path-id))
              (module-id (core-module-package-id path pkg))
              (module-ns (if (void? ns) #f (or ns pkg-id))))
         (values prelude module-id module-ns body))))))

(def (core-read-module/lang path)
  (def (default-read-module-body inp)
    (let lp ((body []))
      (let (next (read-syntax inp))
        (if (eof-object? next)
          (reverse body)
          (lp (cons next body))))))

  (def (read-body inp pre ns pkg args)
    (let* (((values pre ns pkg)
            (if pkg
              (values pre ns pkg)
              (core-read-module-package path pre ns)))
           (prelude
            (import-module pre))
           (read-module-body
            (cond
             ((find (match <>
                      ((module-export _ _ 1 (eq? 'read-module-body)) #t)
                      (else #f))
                    (&module-context-export prelude))
              => (lambda (xport)
                   (let (proc
                         (with-catch void
                                     (cut eval-syntax (binding-id (core-resolve-module-export xport)))))
                     (if (procedure? proc) proc
                         (raise-syntax-error #f
                           "Illegal #lang prelude; read-module-body is not a procedure"
                           path pre proc)))))
             (else default-read-module-body)))
           (path-id (core-module-path->namespace path))
           (pkg-id (if pkg (string-append pkg "/" path-id) path-id))
           (module-id (core-module-package-id path pkg))
           (module-ns (or ns pkg-id))
           (body
            (parameterize ((current-module-reader-path path)
                           (current-module-reader-args args))
              (read-module-body inp))))
      (values prelude module-id module-ns body)))

  (def (string-e obj what)
    (cond
     ((string? obj) obj)
     ((symbol? obj)
      (symbol->string obj))
     (else
      (raise-syntax-error #f (string-append "Illegal module " what) path obj))))

  (def (read-lang-args inp args)
    (match args
      ([prelude . args]
       (let* ((pkg (pgetq package: args))
              (pkg (and pkg (string-e pkg "package")))
              (ns (pgetq namespace: args))
              (ns (and ns (string-e ns "namespace"))))
         (read-body inp prelude ns pkg args)))
      (else
       (raise-syntax-error #f "Illegal #lang arguments; missing prelude" path))))

  (def (read-lang inp)
    (let (head (read-line inp))
      (cond
       ((string-index head #\space)
        => (lambda (ix)
             (let (lang (substring head 0 ix))
               (if (equal? lang "#lang")
                 (let* ((rest (substring head (fx1+ ix) (string-length head)))
                        (args
                         (with-catch
                          (cut raise-syntax-error #f "Illegal #lang arguments" path <>)
                          (cut call-with-input-string rest (cut read-all <> read)))))
                   (read-lang-args inp args))
                 (raise-syntax-error #f "Illegal module syntax" path)))))
       (else
        (raise-syntax-error #f "Illegal module syntax" path)))))

  (def (read-e inp)
    (if (eq? (peek-char inp) #\#)
      (read-lang inp)
      (raise-syntax-error #f "Illegal module syntax" path)))

  (call-with-input-source-file path read-e))

(def (core-read-module-package path pre ns)
  (def (string-e e)
    (cond
     ((symbol? e)
      (symbol->string e))
     ((string? e) e)
     (else
      (raise-syntax-error #f "Malformed package info; unexpected datum" e))))

  (def (apply-pkg-dir pkg-dir pkg-path)
    (if (not pkg-dir)
      (values pre ns #f)
      (let (plist (core-library-package-plist pkg-dir #t))
        (cond
         ((null? plist)               ; empty
          (let (pkg (and (not (null? pkg-path))
                         (string-join pkg-path "/")))
            (values pre ns pkg)))
         ((list? plist)               ; property list
          (let* ((root (pgetq package: plist))
                 (pkg (let (pkg-path
                            (if root
                              (cons (string-e root) pkg-path)
                              pkg-path))
                        (and (not (null? pkg-path))
                             (string-join pkg-path "/"))))
                 (ns (let (ns (or ns (pgetq namespace: plist)))
                       (and ns (not (void? ns)) (string-e ns))))
                 (pre (or pre (pgetq prelude: plist))))
            (values pre ns pkg)))
         (else
          (raise-syntax-error #f "Malformed package info; unexpected datum" plist))))))

  (let* ((start-dir (path-directory path))
         (snap (__atomic-slot-load __module-pkg-dir-cell 0 (__memory-order-code acquire)))
         (cached (hash-get snap start-dir)))
    (if (and (vector? cached)
             (let ((pdir (vector-ref cached 0)))
               (and (string? pdir)
                    (file-exists? (path-expand "gerbil.pkg" pdir)))))
      (apply-pkg-dir (vector-ref cached 0) (vector-ref cached 1))
      (let lp ((dir start-dir)
               (pkg-path []))
        (let (gerbil.pkg (path-expand "gerbil.pkg" dir))
          (if (file-exists? gerbil.pkg)
            (begin
              (with-lock __module-pkg-mx
                (lambda ()
                  (let* ((cur (__atomic-slot-load __module-pkg-dir-cell 0 (__memory-order-code acquire)))
                         (next (if (fx>= (hash-length cur) 1024)
                                 (make-hash-table)
                                 (hash-copy cur))))
                    (hash-put! next start-dir (vector dir pkg-path))
                    (__atomic-slot-exchange! __module-pkg-dir-cell 0 next (__memory-order-code release)))))
              (apply-pkg-dir dir pkg-path))
            (let (dir* (path-strip-trailing-directory-separator dir))
              (if (or (string-empty? dir*) (equal? dir dir*))
                (values pre ns #f)         ; reached root -- no gerbil.pkg
                (let ((xpath (path-strip-directory dir*))
                      (xdir (path-directory dir*)))
                  (lp xdir (cons xpath pkg-path)))))))))))

(def (core-module-path->namespace path)
  (path-strip-extension (path-strip-directory path)))

(def (core-module-path->id path)
  (string->symbol (core-module-path->namespace path)))

;; rel: source-location/path
(def (core-resolve-module-path stx-path (rel #f))
  (let* ((path (stx-e stx-path))
         (path (if (string-empty? (path-extension path))
                 (string-append path ".ss")
                 path)))
    (core-resolve-path path (or (stx-source stx-path) rel))))

;; Resolve string-imported dependency paths (`(import "./foo.ss")`,
;; `(export (import: "./foo.ss"))`, `prelude: "./pre.ss"`) to their precompiled
;; `.ssi` in `(load-path)` when `(current-expander-compiling?)` is active, the
;; module belongs to a named package, is not currently expanding or cached as raw
;; `.ss`, and `.ssi` is not older than `.ss`. Eliminates quadratic re-expansion of
;; transitive relative-import trees while preserving interactive & standalone-edit
;; soundness (`inv_NoRedundantSourceReexpansion`, `inv_NeverReadsStaleSsi`,
;; `inv_ImportExportIdentityConsistent`, `inv_NonCompilingInteractivePreservesSource`).
(def (core-resolve-imported-module-path stx-path (rel #f))
  (let ((src (core-resolve-module-path stx-path rel)))
    (if (and (current-expander-compiling?)
             (string-suffix? ".ss" src)
             (file-exists? src))
      (let ((norm-src (__path-normalize-fast src)))
        (if (and (not (member norm-src (current-expander-path)))
                 (not (hash-get (__module-registry-snapshot) norm-src)))
          (with-catch
           (lambda (_) norm-src)
           (lambda ()
             (let-values (((_pre _ns pkg) (core-read-module-package norm-src #f #f)))
               (let* ((path-id (and (string? pkg)
                                    (not (string-empty? pkg))
                                    (core-module-path->namespace norm-src)))
                      (lib-sym (and path-id
                                    (string->symbol (string-append ":" pkg "/" path-id))))
                      (resolved (and lib-sym
                                     (core-resolve-library-module-path/load-path lib-sym (load-path)))))
                 (if (and (string? resolved)
                          (string-suffix? ".ssi" resolved)
                          (file-exists? resolved)
                          (not (file-newer? norm-src resolved)))
                   resolved
                   norm-src)))))
          norm-src))
      src)))

;; for each path in dirs look for subpath with .ssi
;; (compiled module interface) or .ss (source)
(def (core-resolve-library-module-path/load-path libpath lpath)
  (let* ((spath (symbol->string (stx-e libpath)))
         (spath (substring spath 1 (string-length spath)))
         (ext (path-extension spath))
         (ssi (if (string-empty? ext)
                (string-append spath ".ssi")
                (string-append (path-strip-extension spath) ".ssi")))
         (srcs (if (string-empty? ext)
                 (map (lambda (ext) (string-append spath ext))
                      '(".ss" ".sld" ".scm"))
                 [spath])))
    (let lp ((rest lpath))
      (match rest
        ([dir . rest]
         (def (resolve ssi srcs)
           (let (compiled-path (path-expand ssi dir))
             (if (file-exists? compiled-path)
               (__path-normalize-fast compiled-path)
               (let lpr ((rest-src srcs))
                 (match rest-src
                   ([src . rest-src]
                    (let (src-path (path-expand src dir))
                      (if (file-exists? src-path)
                        (__path-normalize-fast src-path)
                        (lpr rest-src))))
                   (else
                    (lp rest)))))))
         (cond
          ((core-library-package-path-prefix dir)
           => (lambda (prefix)
                (if (string-prefix? prefix spath)
                  (let ((ssi (substring ssi (string-length prefix) (string-length ssi)))
                        (srcs (map (lambda (src) (substring src (string-length prefix) (string-length src)))
                                   srcs)))
                    (resolve ssi srcs))
                  (lp rest))))
          (else
           (resolve ssi srcs))))
        ([] (raise-syntax-error #f "cannot find library module" libpath))))))

(def (core-resolve-library-module-path libpath)
  (core-resolve-library-module-path/load-path libpath (load-path)))

(def (core-resolve-library-relative-module-path modpath)
  (def (resolve path base)
    (cond
     ((string-rindex base #\/)
      => (lambda (idx)
           (core-resolve-library-module-path
            (string->symbol
             (string-append ":" (substring base 0 idx) "/" path)))))
     (else
      (core-resolve-library-module-path
       (string->symbol
        (string-append ":" path))))))

  (let ((spath (symbol->string (stx-e modpath)))
        (mod (core-context-top (current-expander-context) module-context?)))
    (unless mod
      (raise-syntax-error #f "cannot resolve relative module path; not in module context" modpath))
    (let (mpath (symbol->string (expander-context-id mod)))
      (let lp ((spath spath) (mpath mpath))
        (cond
         ((string-prefix? "../" spath)
          (cond
           ((string-rindex mpath #\/)
            => (lambda (idx)
                 (lp (substring spath 3 (string-length spath))
                     (substring mpath 0 idx))))
           (else
            (raise-syntax-error #f "cannot resolve relative module path; illegal traversal" modpath))))
         ((string-prefix? "./" spath)
          (lp (substring spath 2 (string-length spath)) mpath))
         (else
          (resolve spath mpath)))))))

(def (core-library-package-path-prefix dir)
  (cond
   ((pgetq package: (core-library-package-plist dir))
    => (lambda (pkg)
         (cond
          ((string? pkg) (string-append pkg "/"))
          ((symbol? pkg) (string-append (symbol->string pkg) "/"))
          (else
           (raise-syntax-error #f "Malformed package info; expected symbol or string" pkg)))))
   (else #f)))

(def (core-library-package-plist dir (exists? #f))
  (or (hash-get (__module-pkg-cache-snapshot) dir)
      (with-lock __module-pkg-mx
        (lambda ()
          (or (hash-get (__module-pkg-cache-snapshot) dir)
              (let* ((gerbil.pkg (path-expand "gerbil.pkg" dir))
                     (plist
                      (if (or exists? (file-exists? gerbil.pkg))
                        (let (e (call-with-input-source-file gerbil.pkg read))
                          (cond
                           ((eof-object? e) [])
                           ((list? e) e)
                           (else
                            (raise-syntax-error #f "Malformed package info; unexpected datum"
                                                gerbil.pkg e))))
                        [])))
                (__module-pkg-cache-publish! dir plist)))))))

(def (core-library-module-path? stx)
  (core-special-module-path? stx #\:))

(def (core-library-relative-module-path? stx)
  (core-special-module-path? stx #\.))

(def (core-special-module-path? stx char)
  (and (identifier? stx)
       (interned-symbol? (stx-e stx))
       (let (str (symbol->string (stx-e stx)))
         (and (fx> (string-length str) 1)
              (eq? (string-ref str 0) char)))))

(def (core-bound-prelude? stx)
  (core-bound-identifier? stx
                          (cut expander-binding? <> prelude-context?)))

(def (core-bound-module? stx)
  (core-bound-identifier? stx
                          (cut expander-binding? <> module-context?)))

(def (core-bound-module-prelude? stx)
  (def (module-prelude? e)
    (or (module-context? e)
        (prelude-context? e)))

  (core-bound-identifier? stx
                          (cut expander-binding? <> module-prelude?)))

(def (core-bind-import! in
                        (ctx (current-expander-context))
                        (force-weak? #f))
  (with ((module-import source key phi weak?) in)
    (core-bind! key
                (let (e (core-resolve-module-export source))
                  (make-import-binding (&binding-id e) key phi
                                       e (&module-export-context source)
                                       (or force-weak? weak?)))
                core-context-rebind? phi ctx)))

(def (core-bind-weak-import! in (ctx (current-expander-context)))
  (core-bind-import! in ctx #t))

(def (core-resolve-module-export out)
  (def (subst key)
    (match key
      ([id . mark]
       (or (core-expander-mark-subst-ref mark id)
           (raise-syntax-error #f "Illegal key; missing substitution" key)))
      (else key)))

  (with ((module-export ctx key phi _ _) out)
    (core-context-resolve (core-context-shift ctx phi) (subst key))))

(def (core-module-export->import out (rename #f) (dphi 0))
  (with ((module-export ctx key phi name weak?) out)
    (make-module-import out (or rename name) (fx+ phi dphi) weak?)))

;;; expansion
(def (core-expand-module% stx)
  (def (make-context id)
    (let* ((super
            (current-expander-context))
           (bind-id (stx-e id))
           (mod-id
            (if (module-context? super)
              (make-symbol (expander-context-id super) "~" bind-id)
              bind-id))
           (ns
            (symbol->string mod-id))
           (path
            (if (module-context? super)
              (let (path (&module-context-path super))
                (cond
                 ((or (pair? path) (null? path)) (cons bind-id path))
                 ((not path) bind-id)
                 (else [bind-id path])))
              bind-id)))
      (make-module-context mod-id super ns path)))

  (def (valid-module-id? id)
    (let* ((str (symbol->string id))
           (len (string-length str)))
      (and (fx>= len 1)
           (let loop ((index (fx- (string-length str) 1)))
             (if (fx>= index 0)
               (let (c (string-ref str index))
                 (and (or (and (char>=? c #\a) (char<=? c #\z))
                          (and (char>=? c #\A) (char<=? c #\Z))
                          (and (char>=? c #\0) (char<=? c #\9))
                          (char=? c #\_)
                          (char=? c #\-))
                      (loop (fx- index 1))))
               #t)))))

  (core-syntax-case stx ()
    ((_ id . body)
     (and (identifier? id)
          (stx-list? body))
     (if (valid-module-id? (stx-e id))
       (let* ((ctx (make-context id))
              (body
               (core-expand-module-begin body ctx))
              (body
               (core-quote-syntax
                (core-cons '%#begin body)
                (stx-source stx))))
         (set! (&module-context-e ctx)
           (delay-atomic (eval-syntax* body)))
         (set! (&module-context-code ctx)
           body)
         (core-bind-syntax! id ctx)
         (core-quote-syntax
          (core-list '%#module
                     (core-quote-syntax id)
                     body)
          (stx-source stx)))
       (raise-syntax-error #f "invalid module id; allowed characters are A-Z,a-z,0-9,_,-"
                           stx id)))))

(def (core-expand-module-begin body ctx)
  (parameterize ((current-expander-context ctx)
                 (current-expander-phi 0)
                 (current-expander-module-gensym
                  (cons (core-module-tag-hash (expander-context-id ctx))
                        (box 0)))
                 (current-expander-lazy-cache
                  (or (current-expander-lazy-cache)
                      (make-expander-lazy-cache))))
    (core-bind-feature! 'gerbil-module #t)
    (let (stx (core-expand-head (cons '%%begin-module body)))
      (core-syntax-case stx (%#begin-module)
        ((%#begin-module . body)
         (if (sealed-syntax? stx) ; full expansion
           body
           (core-expand-module-body body)))
        (else
         (raise-syntax-error #f "Illegal module body expansion" stx))))))

(def (core-expand-module-body body)
  (def (expand-special hd K rest r)
    (core-syntax-case hd (%#define-values
			  %#bind-runtime-properties!
			  %#export)
      ((%#define-values hd-bind expr . props)
       (and (core-bind-values? hd-bind)
	    (stx-list? props)
	    (not (stx-null? props)))
       (begin
	 (core-bind-values! hd-bind)
	 (K (cons (core-cons '%#bind-runtime-properties!
		             [hd-bind props])
		  rest)
	    (cons (core-cons '%#define-values
		             [hd-bind expr])
		  r))))
      ((%#define-values hd-bind expr)
       (core-bind-values? hd-bind)
       (begin
         (core-bind-values! hd-bind)
         (K rest (cons hd r))))
      ;; TODO generalize for multi-value properties
      ((%#bind-runtime-properties! (id) props)
       (let (bind (resolve-identifier id))
	 (core-bind-runtime-properties! bind props)
	 (K rest r)))
      ((%#export . _)
       (K rest (cons hd r)))
      (else
       (K rest (cons (core-expand-top hd) r)))))

  (def (expand-body rbody)
    (let lp ((rest rbody) (body []))
      (match rest
        ([hd . rest]
         (core-syntax-case hd (%#define-values %#export)
           ((%#define-values hd-bind expr)
            (lp rest
                (cons
                 (core-quote-syntax
                  (core-list '%#define-values
                             (core-quote-bind-values hd-bind)
                             (core-expand-expression expr))
                  (stx-source hd))
                 body)))
           ((%#export . _)
            (lp rest
                (cons (core-expand-export% hd) body)))
           ((form . _)
            (core-bound-identifier? form special-form-binding?)
            (lp rest (cons hd body)))
           (else
            (lp rest (cons (core-expand-expression hd) body)))))
        (else body))))

  (expand-body
   (core-expand-block
    (cons '%#begin-module body)
    expand-special #f values)))

(def (core-expand-import/export stx expanded? method current-phi expand1)
  (def (K rest r)
    (core-syntax-case rest ()
      ((hd . rest)
       (step hd rest r))
      (else r)))

  (def (step hd rest r)
    (core-syntax-case hd ()
      ((phi: dphi . body)
       (stx-fixnum? dphi)
       (let (rbody
             (parameterize ((current-phi (fx+ (stx-e dphi) (current-phi))))
               (K body [])))
         (K rest (append rbody r))))
      ((begin: . body)
       (K (stx-foldr cons rest body) r))
      ((macro . body)
       (core-bound-identifier? macro syntax-binding?)
       (K (cons (core-apply-expander (syntax-local-e macro) hd method)
                rest)
          r))
      (else
       (if (expanded? (stx-e hd))
         (K rest (cons (stx-e hd) r))
         (expand1 hd K rest r)))))

  (core-syntax-case stx ()
    ((_ . body)
     (cond
      ((current-phi)
       (K body []))
      (else
       (parameterize ((current-phi (current-expander-phi)))
         (K body [])))))))

(def (core-expand-import% stx (internal-expand? #f))
  (def (expand1 hd K rest r)
    (cond
     ((core-bound-module? hd)
      (import1 (syntax-local-e hd)
               K rest r))
     ((core-library-module-path? hd)
      (import1 (import-module
                (core-resolve-library-module-path hd))
               K rest r))
     ((core-library-relative-module-path? hd)
      (import1 (import-module
                (core-resolve-library-relative-module-path hd))
               K rest r))
     (else
      (let (e (stx-e hd))
        (cond
         ((pair? e)
          (case (stx-e (car e))
            ((spec:)
             (import-spec hd K rest r))
            ((in:)
             (import-submodule hd K rest r))
            ((runtime:)
             (import-runtime hd K rest r))
            (else
             (raise-syntax-error #f "Bad syntax; illegal import" stx hd))))
         ((string? e)
          (import1 (import-module
                    (core-resolve-imported-module-path hd (stx-source stx)))
                   K rest r))
         ((module-context? e)
          (K rest (cons e r)))
         (else
          (raise-syntax-error #f "Bad syntax; illegal import" stx hd)))))))

  (def (import1 ctx K rest r)
    (let (dphi (fx- (current-import-expander-phi)
                    (current-expander-phi)))
      (K rest
         (cons (make-import-set ctx dphi
                                (map (cut core-module-export->import <> #f dphi)
                                     (&module-context-export ctx)))
               r))))

  (def (import-submodule hd K rest r)
    (core-syntax-case hd ()
      ((_ . spath)
       (import1 (import-spec-source spath) K rest r))))

  (def (import-runtime hd K rest r)
    (core-syntax-case hd ()
      ((_ . spath)
       (K rest (cons (import-spec-source spath) r)))))

  (def (import-spec hd K rest r)
    (core-syntax-case hd ()
      ((_ path)
       (K rest (cons (import-spec-source path) r)))
      ((_ path . specs)
       (let ((src-ctx (import-spec-source path))
             (specs (syntax->list specs)))
         (let ((idx (core-module-export-index src-ctx)))
           (K rest
              (foldl
                (lambda (spec r)
                  (core-syntax-case spec ()
                    ((phi name src-phi src-name)
                     (and (stx-fixnum? src-phi)
                          (identifier? src-name)
                          (stx-fixnum? phi)
                          (identifier? name))
                     (let ((src-phi (stx-e src-phi))
                           (src-name (core-identifier-key src-name))
                           (phi (stx-e phi))
                           (name (core-identifier-key name)))
                       (cond
                        ((core-module-export-index-ref/idx idx src-phi src-name)
                         => (lambda (out)
                              (cons (core-module-export->import
                                     out name (fx- phi src-phi))
                                    r)))
                        (else
                         (raise-syntax-error #f "Bad syntax; no matching export"
                                             stx hd)))))))
                r specs)))))))

  (def (import-spec-source spath)
    (core-import-nested-module spath stx))

  (def (import! rbody)
    (def current-ctx (current-expander-context))
    (def deps (make-hash-table-eq))

    (def (bind! hd)
      (core-bind-import! hd current-ctx))

    (def (bind-top-lazy-import-set! iset)
      (let* ((src (&import-set-source iset))
             (dphi (&import-set-phi iset))
             (idx (core-module-export-index src)))
        (for-each
         (lambda (pair)
           (let* ((sphi (car pair))
                  (src-ht (cdr pair))
                  (tphi (fx+ sphi dphi))
                  (pctx (core-context-shift current-ctx tphi))
                  (tab (&expander-context-table pctx))
                  (entry (vector 'top-lazy src-ht)))
             (let ((to-remove []))
               (hash-for-each
                (lambda (k _v)
                  (when (and (not (eq? k +lazy-imports-key+))
                             (not (eq? k +export-index-key+))
                             (expander-table-ref src-ht k))
                    (set! to-remove (cons k to-remove))))
                tab)
               (for-each (lambda (k) (hash-remove! tab k)) to-remove))
             (let ((prev (expander-table-ref tab +lazy-imports-key+)))
               (core-context-put! pctx +lazy-imports-key+
                                  (if prev
                                    (vector 'mutable tphi (cons entry (vector-ref prev 2)))
                                    (vector 'mutable tphi (list entry)))))))
         idx)))

    (let lp ((rest rbody) (body []))
      (match rest
        ([hd . rest]
         (cond
          ((module-import? hd)
           (bind! hd)
           (when (and (fxpositive? (&module-import-phi hd))
                      (fxzero? (&module-export-phi (&module-import-source hd))))
             (hash-put! deps
                        (&module-export-context (&module-import-source hd))
                        #t)))
          ((import-set? hd)
           (if (and (top-context? current-ctx)
                    (not (module-context? current-ctx))
                    (not (prelude-context? current-ctx)))
             (bind-top-lazy-import-set! hd)
             (for-each bind! (import-set-imports hd)))
           (when (fxpositive? (&import-set-phi hd))
             (hash-put! deps (&import-set-source hd) #t)))
          ((module-context? hd))
          (else
           (raise-syntax-error #f "Unexpected import" stx hd)))
         (lp rest (cons hd body)))
        (else
         (when (module-context? current-ctx)
           (set! (&module-context-import current-ctx)
             (foldl cons (&module-context-import current-ctx) body)))
         ;; eval expander deps
         (hash-for-each (lambda (ctx _) (eval-module ctx)) deps)
         body))))

  (def (expanded-import? e)
    (or (import-set? e)
        (module-import? e)
        (module-context? e)))

  (let (rbody (core-expand-import/export stx expanded-import?
                                         'apply-import-expander
                                         current-import-expander-phi
                                         expand1))
    (if internal-expand?
      (reverse rbody)
      (core-quote-syntax
       (core-cons '%#import (import! rbody))
       (stx-source stx)))))

(def (core-import-nested-module spath where)
  (core-syntax-case spath ()
    ((origin . sub)
     (let (origin-ctx
           (if (stx-false? origin)
             (current-expander-context)
             (import-module origin)))
       (let lp ((rest sub) (ctx origin-ctx))
         (core-syntax-case rest ()
           ((id . rest)
            (let (bind (resolve-identifier id 0 ctx))
              (unless (and (syntax-binding? bind)
                           (module-context? (&syntax-binding-e bind)))
                (raise-syntax-error #f "Bad syntax; not bound as module"
                                    where spath id))
              (lp rest (&syntax-binding-e bind))))
           (else ctx)))))))

(def (core-expand-import-source hd)
  (core-expand-import% ['import-internal% hd] #t))

(def (core-expand-export% stx (internal-expand? #f))
  (def (make-export bind
                    (phi (current-export-expander-phi))
                    (ctx (current-expander-context))
                    (name #f))
    (let* ((key (&binding-key bind))
           (export-key (if name (core-identifier-key name) key)))
      (make-module-export ctx key phi export-key
                          (or (extern-binding? bind)
                              (import-binding? bind)))))

  (def (expand1 hd K rest r)
    (core-syntax-case hd ()
      (#t
       (let* ((current-ctx (current-expander-context))
              (current-phi (current-export-expander-phi))
              (phi-ctx     (core-context-shift current-ctx current-phi))
              (phi-bind    (list-sort
                            (lambda (a b)
                              (let ((ka (car a)) (kb (car b)))
                                (string<? (if (symbol? ka) (symbol->string ka) (object->string ka))
                                          (if (symbol? kb) (symbol->string kb) (object->string kb)))))
                            (hash->list (&expander-context-table phi-ctx)))))
         (let lp ((bind-rest phi-bind) (set []))
           (match bind-rest
             ([[key . bind] . bind-rest]
              (if (or (not (binding? bind))
                      (import-binding? bind)
                      (private-feature-binding? bind))
                (lp bind-rest set)
                (lp bind-rest
                    (cons (make-export bind current-phi current-ctx)
                          set))))
             (else
              (K rest (cons (make-export-set #f current-phi set) r)))))))
      (id
       (identifier? id)
       (cond
        ((core-resolve-identifier id (current-export-expander-phi))
         => (lambda (bind)
              (K rest (cons (make-export bind) r))))
        (else
         (raise-syntax-error #f "Reference to unbound identifier" stx hd))))
      ((spec: phi id name)
       (and (stx-fixnum? phi) (identifier? id) (identifier? name))
       (let (phi (stx-e phi))
         (cond
          ((core-resolve-identifier id phi)
           => (lambda (bind)
                (K rest (cons (make-export bind phi (current-expander-context)
                                           name)
                              r))))
          (else
           (raise-syntax-error #f "Reference to unbound identifier"
                               stx hd id)))))
      ((rename: id name)
       (let (phi (current-export-expander-phi))
         (cond
          ((core-resolve-identifier id phi)
           => (lambda (bind)
                (K rest (cons (make-export bind phi (current-expander-context)
                                           name)
                              r))))
          (else
           (raise-syntax-error #f "Reference to unbound identifier"
                               stx hd id)))))
      ((import: . in)
       (stx-list? in)
       (let lp ((in-rest in) (r r))
         (core-syntax-case in-rest ()
           ((hd . in-rest)
            (let (src
                  (cond
                   ((core-bound-module? hd)
                    (syntax-local-e hd))
                   ((core-library-module-path? hd)
                    (import-module
                     (core-resolve-library-module-path hd)))
                   ((core-library-relative-module-path? hd)
                    (import-module
                     (core-resolve-library-relative-module-path hd)))
                   ((stx-string? hd)
                    (import-module
                     (core-resolve-imported-module-path hd (stx-source stx))))
                   (else
                    (core-syntax-case hd ()
                      ((in: . spath)
                       (core-import-nested-module spath stx))
                      (else
                       (raise-syntax-error #f
                         "Bad syntax; illegal re-export" stx hd))))))
              (lp in-rest (export-imports src r))))
           (else
            (K rest r)))))
      (else
       (raise-syntax-error #f "Bad syntax; illegal export" stx hd))))

  (def (export-imports src r)
    (def current-ctx (current-expander-context))
    (def current-phi (current-export-expander-phi))

    (def (import->export in)
      (with ((module-import out key phi) in)
        (make-module-export current-ctx key phi key #t)))

    (def (fold-e in r)
      (match in
        ((module-import out key phi)
         (if (and (fx= phi current-phi)
                  (eq? src (&module-export-context out)))
           (cons (import->export in) r)
           r))
        ((import-set ctx phi _imports)
         (if (and (fx= phi current-phi)
                  (eq? src ctx))
           (foldl (lambda (in r) (cons (import->export in) r))
                  r (import-set-imports in))
           r))
        (else r)))

    (cons (make-export-set src current-phi
                           (foldl fold-e [] (&module-context-import current-ctx)))
          r))

  (def (export! rbody)
    (def current-ctx (current-expander-context))

    (def (fold-e out r)
      (cond
       ((module-export? out)
        (cons out r))
       ((export-set? out)
        (foldl cons r (&export-set-exports out)))
       (else r)))

    (let (body (reverse rbody))
      (set! (&module-context-export current-ctx)
        (foldl fold-e (&module-context-export current-ctx) body))
      body))

  (def (expanded-export? e)
    (or (module-export? e)
        (export-set? e)))

  (cond
   ((or (module-context? (current-expander-context)) internal-expand?)
    (let (rbody (core-expand-import/export stx expanded-export?
                                           'apply-export-expander
                                           current-export-expander-phi
                                           expand1))
      (if internal-expand?
        (reverse rbody)
        (core-quote-syntax
         (core-cons '%#export (export! rbody))
         (stx-source stx)))))
   ((top-context? (current-expander-context))
    (core-quote-syntax
     (core-cons '%#begin [])
     (stx-source stx)))
   (else
    (raise-syntax-error #f "Illegal context" stx))))

(def (core-expand-export-source hd)
  (core-expand-export% ['export-macro% hd] #t))

(def (core-expand-provide% stx)
  (core-syntax-case stx ()
    ((_ . body)
     (identifier-list? body)
     (begin
       (stx-for-each core-bind-feature! body)
       (core-quote-syntax
        (core-cons '%#provide (stx-map core-quote-syntax body))
        (stx-source stx))))))

(def (core-bind-feature! id
                         (private? #f)
                         (phi (current-expander-phi))
                         (ctx (current-expander-context)))
  (core-bind-syntax! id
                     ((if private? make-private-feature-expander make-feature-expander)
                      (stx-e id))
                     private? phi ctx))
