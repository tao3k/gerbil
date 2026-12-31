;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Content-Addressed Build Subsystem Facade (`:std/make/cas`):
;;;   - Polyglot Native Backends: LLVM Clang (`.pch`), GCC 16+ (`.gch`), `c2mir`, `TPDE-LLVM`
;;;   - GVM Multi-Host Shard-Level `.o` CAS (`#if ... ___GAMBIT_SHARD == k`) + `-MD -MF` C-FFI
;;;   - Path-Independent Stage-0 Frontend CAS with `.ssi`/`.ssxi` Semantic Early Cutoff
;;;   - Declarative Incremental Workspace Projection Ledger (Zero `gerbil clean`)
;;;   - Generational (`Nursery` / `Tenured`) Worktree-Rooted Incremental Bucket GC

(import :std/make/cas/toolchain
        :std/make/cas/store
        :std/make/cas/stat-index
        :std/make/cas/sharding
        :std/make/cas/projection
        :std/make/cas/test-cache)
(export
  (import: :std/make/cas/toolchain)
  (import: :std/make/cas/store)
  (import: :std/make/cas/stat-index)
  (import: :std/make/cas/sharding)
  (import: :std/make/cas/projection)
  (import: :std/make/cas/test-cache)
  cas-current-track
  cas-driver-compile-dynamic-o1!
  cas-driver-compile-static-module!
  cas-driver-link-executable!
  cas-make-stage0-try-hit!
  cas-make-stage0-record!
  cas-make-reconcile-workspace!
  cas-format-receipt)

(def (cas-report-self-heal! (where : :symbol) err)
  => :void
  (with-catch void
    (lambda ()
      (parameterize ((current-output-port (current-error-port)))
        (displayln "[cas] self-heal fallback in " where ": "
                   (if (error? err) (Error-message err) err)))))
  (void))

(def (cas-format-receipt (store : CasStore))
  => :string
  (let* ((st (cas-stats store))
         (pr (cas-projection-stats))
         (sh (cas-shard-stats))
         (s0-hits   (cadr (memq stage0-hits: pr)))
         (s0-misses (cadr (memq stage0-misses: pr)))
         (wh-hits   (cadr (memq whole-hits: sh)))
         (wh-misses (cadr (memq whole-misses: sh)))
         (sh-hits   (cadr (memq shard-hits: sh)))
         (sh-misses (cadr (memq shard-misses: sh)))
         (heals     (cadr (memq heals: st)))
         (drifts    (cadr (memq drifts: st)))
         (quars     (cadr (memq quarantines: st)))
         (pruned    (cadr (memq pruned-outputs: pr))))
    (string-append "[cas mode=" (symbol->string (cas-mode))
                   "] stage0=" (number->string s0-hits) "h/" (number->string s0-misses) "m"
                   " native=" (number->string wh-hits) "h/" (number->string wh-misses) "m"
                   " shards=" (number->string sh-hits) "h/" (number->string sh-misses) "m"
                   " heal=" (number->string heals)
                   (if (> quars 0) (string-append " quarantine=" (number->string quars)) "")
                   " drift=" (number->string drifts)
                   " pruned=" (number->string pruned))))

(def (cas-current-track)
  => :symbol
  (let (v (getenv "GERBIL_CAS_TRACK" #f))
    (if (and v (member (string-downcase v) '("fast" "dev" "single-pass" "l0")))
      'fast
      'prod)))

(def (with-cas-fail-open (where       : :symbol)
                         (fault-only? : :boolean)
                         (on-fault    : :procedure)
                         (thunk       : :procedure))
  (with-catch
   (lambda (e)
     (cond
      ((CasConflictMarkerError? e) (raise e))
      ((or (not fault-only?)
           (CasDigestMismatchError? e)
           (CasMissingBlobError? e))
       (cas-report-self-heal! where e)
       (with-catch void
         (lambda ()
           (using (tc (cas-current-toolchain) :- CasToolchain)
             (cas-record-toolchain-fault! (open-cas-store) tc.abi-key))))
       (on-fault e))
      (else (raise e))))
   thunk))

(def (cas-driver-compile-dynamic-o1! (scm-path     : :string)
                                     (o1-dest      : :string)
                                     (stem         : :string)
                                     (o1-name      : :string)
                                     (rt-opts      : List)
                                     (compile-opts : List)
                                     (srcdir       :? :string := #f)
                                     (libdir       :? :string := #f)
                                     (fallback-run :? :procedure := #f))
  => :symbol
  (:- (with-cas-fail-open 'cas-driver-compile-dynamic-o1! #t
        (lambda (e)
          (if (not fallback-run)
            (raise e)
            (begin
              (using (tc (cas-current-toolchain) :- CasToolchain)
                (fallback-run tc.gsc-path
                              [(if (gerbil-runtime-smp?) ["-:p1"] []) ...
                               rt-opts ...
                               "-module-ref" stem
                               "-linker-name" o1-name
                               "-o" o1-dest
                               compile-opts ...
                               scm-path]))
              'healed-fallback)))
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (cas-compile-dynamic-o1-cached!
                 store scm-path o1-dest stem o1-name rt-opts compile-opts
                 track: (cas-current-track)
                 srcdir: srcdir
                 libdir: libdir
                 lease: lease
                 fallback-run: fallback-run))))))
      :symbol))

(def (cas-driver-compile-static-module! (scm-path   : :string)
                                        (c-dest     : :string)
                                        (o-dest     : :string)
                                        (ref        : :string)
                                        (gsc-c-opts : List)
                                        (cc-opts    : List))
  => :boolean
  (:- (with-cas-fail-open 'cas-driver-compile-static-module! #t
        (lambda (_) #f)
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (cas-compile-static-module-cached!
                 store scm-path c-dest o-dest ref gsc-c-opts cc-opts
                 track: (cas-current-track)
                 lease: lease))))))
      :boolean))

(def (cas-driver-link-executable! (cc-bin     : :string)
                                  (obj-paths  : List)
                                  (link-args  : List)
                                  (dest-bin   : :string)
                                  (link-thunk : :procedure)
                                  (accepts-extra-args? : :boolean := #f))
  => :symbol
  (:- (with-cas-fail-open 'cas-driver-link-executable! #t
        (lambda (_) (link-thunk) 'healed-built)
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (cas-link-executable-cached!
                 store cc-bin obj-paths link-args dest-bin link-thunk
                 accepts-extra-args?: accepts-extra-args?
                 lease: lease))))))
      :symbol))

;; Returns `['hit akey outs jobs]` on Stage-0 CAS hit, or `['miss pre-akey]` on miss
;; (binding `pre-akey` BEFORE compilation so `cas-make-stage0-record!` rejects torn
;; mid-flight edits). Raises `CasConflictMarkerError` upfront if `srcpath`
;; contains unresolved Git merge-conflict markers.
(def (cas-make-stage0-try-hit! (pkg-prefix   :? :string)
                               (mod-id       : :symbol)
                               (srcpath      : :string)
                               (srcdir       : :string)
                               (libdir       : :string)
                               (search-paths : List)
                               (import-ids   : List)
                               (extra-inputs : List)
                               (gxc-opts-sig : List))
  => List
  (let (store (open-cas-store))
    (cas-check-source-no-conflict! srcpath store)
    (:- (with-cas-fail-open 'cas-make-stage0-try-hit! #f
          (lambda (_) (list 'miss #f))
          (lambda ()
            (cas-with-lease store
              (lambda (lease)
                (let-values (((hit-key outs-or-pre jobs)
                              (cas-stage0-lookup! store pkg-prefix mod-id srcpath srcdir libdir
                                                  search-paths import-ids extra-inputs gxc-opts-sig
                                                  lease: lease)))
                  (if hit-key
                    (begin
                      (cas-projection-record-module!
                       libdir pkg-prefix mod-id hit-key
                       srcdir: srcdir srcpath: srcpath
                       expected-rels: (expected-module-relpaths-from-stage0
                                       mod-id libdir (: outs-or-pre List) (: jobs List)))
                      (list 'hit hit-key outs-or-pre jobs))
                    (list 'miss outs-or-pre)))))))
        List)))

(def (cas-make-stage0-record! (pkg-prefix       :? :string)
                              (mod-id           : :symbol)
                              (srcpath          : :string)
                              (srcdir           : :string)
                              (libdir           : :string)
                              (search-paths     : List)
                              (import-ids       : List)
                              (extra-inputs     : List)
                              (gxc-opts-sig     : List)
                              (emitted-outputs  : List)
                              (native-jobs      : List)
                              (expected-pre-key :? :string := #f))
  => (Maybe :string)
  (:- (with-cas-fail-open 'cas-make-stage0-record! #f
        (lambda (_) #f)
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (let (akey (cas-stage0-commit! store pkg-prefix mod-id srcpath srcdir libdir
                                               search-paths import-ids extra-inputs gxc-opts-sig
                                               emitted-outputs native-jobs
                                               expected-pre-key: expected-pre-key
                                               lease: lease))
                  (when akey
                    (cas-projection-record-module!
                     libdir pkg-prefix mod-id akey
                     srcdir: srcdir srcpath: srcpath
                     expected-rels: (expected-module-relpaths-from-stage0
                                     mod-id libdir emitted-outputs native-jobs)))
                  akey))))))
      (Maybe :string)))

(def (cas-make-reconcile-workspace! (libdir                : :string)
                                    (pkg-prefix            :? :string)
                                    (active-module-entries : List)
                                    (srcdir                :? :string := #f)
                                    (authoritative-clean?  : :boolean := #f))
  => :fixnum
  (:- (with-cas-fail-open 'cas-make-reconcile-workspace! #f
        (lambda (_) 0)
        (lambda ()
          (let (store (open-cas-store))
            (cas-projection-reconcile-buildspec! store libdir pkg-prefix active-module-entries
                                                 srcdir: srcdir
                                                 authoritative-clean?: authoritative-clean?))))
      :fixnum))
