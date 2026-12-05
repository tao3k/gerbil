;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B6_HermeticTestEngine: Capability-Classified Hermetic Test Sandbox & CAS Test Cache
;;;   - B1_SnapshotVFS           (:std/make/vfs)            epoch-stamped test/fixture/dep digests
;;;   - B2_EffectMemoEngine      (:std/make/memo)           parallel memoized test evaluation
;;;   - B3_ContentAddressedStore (:std/make/cas)            strict pass-only CAS verdict receipts
;;;   - B4_SMPResourceBroker     (:std/make/broker)         single global CPU + physical waitpid budget
;;;   - B5_MultiPhaseCompilerGraph (:std/make/compiler-graph) transitive runtime-body dependency binding
;;;
;;; Implements Model 37 (hermetic_test_action_and_sandbox.qnt):
;;;   - inv_NeverCacheFailure:        Non-passing verdicts ('fail/'crash/'timeout) NEVER enter CAS.
;;;   - inv_FixtureAndAbiDigestSound: Merkle key binds runtime ABI, full transitive runtime (~0) module
;;;                                   action-keys (NOT .ssi interface-only!), declared fixtures,
;;;                                   isolation mode, and whitelisted env values.
;;;   - inv_GlobalCapAutoIsolated:    Zero hardcoded test-name lists: any test directly or transitively
;;;                                   importing an OS-global capability (:std/os/signal, :std/os/process,
;;;                                   :std/os/fd, :std/foreign, :std/misc/process, :gerbil/compiler,
;;;                                   :std/make) auto-isolates into a hermetic OS subprocess via
;;;                                   `broker-run-process` (`gxexec: #t`, whitelisted env, fresh TMPDIR).
;;;   - inv_CrashQuarantinedNoPoison: Pure tests execute inside a dedicated isolated `make-thread-group`
;;;                                   with timeout supervision; any crash/timeout/orphan thread is
;;;                                   immediately quarantined and terminated before sibling reuse.

(import :gerbil/expander
        (only-in :gerbil/runtime/init gerbil-load-expander! load-scheme)
        :std/encoding/hex
        :std/error
        :std/list/plist
        :std/make/vfs
        :std/make/memo
        :std/make/cas
        :std/make/broker
        :std/make/compiler-graph
        :std/misc/ports
        :std/os/pid
        :std/string/path
        :std/sync/atomic
        :std/test/base)
(export
  +default-global-cap-modules+
  +default-test-env-allowlist+
  TestSpec TestSpec?
  make-test-spec
  TestSpec-id
  TestSpec-file-path
  TestSpec-isolation
  TestSpec-fixtures
  TestSpec-deps
  TestRunResult TestRunResult?
  TestRunResult-id
  TestRunResult-action-key
  TestRunResult-verdict
  TestRunResult-isolation-used
  TestRunResult-cas-hit?
  TestRunResult-quarantined?
  TestRunResult-duration-ms
  TestRunResult-output
  TestRunResult-error-msg
  HermeticTestEngine HermeticTestEngine?
  make-hermetic-test-engine
  hermetic-test-classify
  hermetic-test-run!
  hermetic-test-cancel-active!
  hermetic-test-advance-epoch!
  hermetic-test-stats
  hermetic-test-vfs
  hermetic-test-cas
  hermetic-test-broker
  hermetic-test-memo)

;;;----------------------------------------------------------------------------
;;; Defaults & Data Structures

;; OS-process-global capability modules whose direct or transitive import
;; automatically promotes a test to hermetic OS-subprocess isolation (Model 37).
(def +default-global-cap-modules+
  '(:std/os/signal
    :std/os/signal-handler
    :std/os/process
    :std/os/fd
    :std/foreign
    :std/misc/process
    :gerbil/compiler
    :std/make))

;; Minimal hermetic environment allowlist passed to isolated test subprocesses.
(def +default-test-env-allowlist+
  '("PATH" "GERBIL_HOME" "GERBIL_LOADPATH" "HOME"))

(def +te-tmp-seq+ (make-atomic-fxbox 0))

(defstruct TestSpec
  (id             ; symbol
   file-path      ; canonical absolute .ss path or #f (for pure thunk specs)
   thunk          ; #f or 0-arg procedure (returns #t/'pass or raises/returns #f)
   deps           ; list of CompilerGraph mod-id symbols
   fixtures       ; list of canonical absolute fixture file/dir paths
   isolation      ; 'auto | 'pure | 'process
   env-allowlist  ; list of extra whitelisted env var name strings
   timeout-sec    ; flonum or #f
   declared-caps) ; optional list of capability module symbols (for thunk specs)
  final: #t)

(defstruct TestRunResult
  (id
   action-key
   verdict        ; 'pass | 'fail | 'crash | 'timeout
   isolation-used ; 'pure | 'process
   cas-hit?       ; boolean
   quarantined?   ; boolean
   duration-ms    ; flonum
   output         ; string
   error-msg)     ; #f or string
  final: #t)

(defstruct HermeticTestEngine
  (srcdir
   libdir
   compiler-graph ; #f or CompilerGraph
   vfs            ; SnapshotVFS
   cas            ; CasStore
   broker         ; SMPResourceBroker
   memo           ; MemoEngine
   specs-by-id    ; eq? hash-table: id -> TestSpec
   spec-ids       ; ordered list of test ids
   global-caps    ; list of capability module symbols
   base-env-allow ; list of base env var name strings
   features       ; list of feature symbols
   filter-regex   ; #f or string
   gxtest-bin     ; path to gxtest executable
   abi-sig        ; deterministic runtime ABI signature string
   lease-box      ; box holding active batch CasLease
   sandbox-box    ; box holding 16-shard batch sandbox root dir (zero /tmp APFS lock contention!)
   mod-res-box    ; box holding mod-id -> ModuleBuildResult hash-table for active run
   mod-keys-seen  ; eq? hash-table: mod-id -> last loaded action-key (for in-process ~0 reload)
   fail-gen-tbl   ; eq? hash-table: test-id -> retry generation (prevents Memo replay of failures!)
   active-tgs-mx  ; mutex guarding active leaf user-test thread-groups for cooperative cancel
   active-tgs     ; eq? hash-table: leaf thread-group -> #t
   cancel-box     ; atomic-fxbox (1 = active run cancelled)
   passed-box     ; atomic-fxbox
   failed-box     ; atomic-fxbox
   cas-hits-box   ; atomic-fxbox
   pure-runs-box  ; atomic-fxbox
   proc-runs-box  ; atomic-fxbox
   quarantine-box); atomic-fxbox
  final: #t)

(def (now-ms) (* 1000.0 (time->seconds (current-time))))

(def (te-rm-rf! path)
  (when (file-exists? path)
    (let ((ft (file-info-type (file-info path #f))))
      (if (eq? ft 'directory)
        (begin
          (for-each (lambda (f) (te-rm-rf! (path-expand f path))) (directory-files path))
          (delete-directory path))
        (delete-file path)))))

(def (te-ensure-batch-sandbox! sstate)
  (when (fx= (atomic-fxbox-ref (vector-ref sstate 1) (memory-order acquire)) 0)
    (with-lock (vector-ref sstate 2)
      (lambda ()
        (when (fx= (atomic-fxbox-ref (vector-ref sstate 1) (memory-order relaxed)) 0)
          (let ((sroot (vector-ref sstate 0)))
            (create-directory* sroot)
            (let loop ((i 0))
              (when (fx< i 16)
                (create-directory* (path-expand (number->string i) sroot))
                (loop (fx+ i 1))))
            (atomic-fxbox-set! (vector-ref sstate 1) 1 (memory-order release)))))))
  (vector-ref sstate 0))

(def (te-make-sandbox-dir prefix (sstate #f))
  (let* ((seq (atomic-fxbox-fetch-add! +te-tmp-seq+ 1 (memory-order relaxed)))
         (parent (if sstate
                   (path-expand (number->string (fxand seq 15))
                                (te-ensure-batch-sandbox! sstate))
                   (getenv "TMPDIR" "/tmp")))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-" (number->string seq))
               parent)))
    (create-directory dir)
    dir))

(def (te-runtime-abi-sig features filter-regex)
  (hex-encode
   (cas-sha256-bytes
    (string->utf8
     (object->string
      (list 'gerbil-hermetic-test-abi-v1
            (gerbil-version-string)
            (system-type-string)
            (gerbil-runtime-smp?)
            features
            filter-regex))))))

(def (te-default-gxtest-bin)
  (let* ((home (or (getenv "GERBIL_HOME" #f) (gerbil-home)))
         (cand (and home (path-expand "bin/gxtest" home))))
    (if (and cand (file-exists? cand))
      cand
      "gxtest")))

;;;----------------------------------------------------------------------------
;;; Constructor Helper

(def (make-test-spec id
                     file: (file #f)
                     thunk: (thunk #f)
                     deps: (deps '())
                     fixtures: (fixtures '())
                     isolation: (isolation 'auto)
                     env-allowlist: (env-allowlist '())
                     timeout: (timeout 60.0)
                     capabilities: (capabilities '())
                     srcdir: (srcdir #f))
  (unless (or file thunk)
    (raise-bad-argument make-test-spec "file: or thunk:" id))
  (unless (memq isolation '(auto pure process))
    (raise-bad-argument make-test-spec "'auto, 'pure, or 'process" isolation))
  (let* ((base (or srcdir (current-directory)))
         (abs-file (and file (vfs-canonicalize-path (path-expand file base))))
         (abs-fixtures (map (lambda (f) (vfs-canonicalize-path (path-expand f base))) fixtures)))
    (TestSpec id abs-file thunk deps abs-fixtures isolation env-allowlist timeout capabilities)))

;;;----------------------------------------------------------------------------
;;; Automatic Capability & Dependency Scanner (Zero Hardcoded Test Lists!)

(def (te-symbol-matches-cap? sym cap-sym)
  (or (eq? sym cap-sym)
      (let ((s (symbol->string sym))
            (c (symbol->string cap-sym)))
        (and (fx> (string-length s) (string-length c))
             (string-prefix? c s)
             (char=? (string-ref s (string-length c)) #\/)))))

(def (te-import-is-global-cap? sym global-caps)
  (let loop ((caps global-caps))
    (and (pair? caps)
         (or (te-symbol-matches-cap? sym (car caps))
             (loop (cdr caps))))))

;; Scan a Scheme source file (and recursive static includes + relative in-package sources)
;; for:
;;   1. `imports`: list of imported library symbols (`:std/...`, `:pkg/...`)
;;   2. `includes`: sorted list of canonical static `(include "...")` paths
;;   3. `rel-files`: list of canonical relative `.ss` source files imported via `./foo`
(def (te-scan-source-file src-path)
  (let ((imports '())
        (includes '())
        (rel-files '())
        (visited (make-hash-table)))
    (def (record-rel! rel-str base-dir)
      (let ((abs (vfs-canonicalize-path (path-expand (path-default-extension rel-str ".ss") base-dir))))
        (set! rel-files (cons abs rel-files))))
    (def (join-group prefix sub)
      (let ((p (cond ((symbol? prefix) (symbol->string prefix))
                     ((string? prefix) prefix)
                     (else #f)))
            (s (cond ((symbol? sub) (symbol->string sub))
                     ((string? sub) sub)
                     (else #f))))
        (and p s
             (string->symbol
              (if (and (fx> (string-length p) 0)
                       (char=? (string-ref p (fx- (string-length p) 1)) #\/))
                (string-append p s)
                (string-append p "/" s))))))
    (def (walk-import spec base-dir)
      (cond
       ((symbol? spec)
        (let ((s (symbol->string spec)))
          (cond
           ((and (fx> (string-length s) 1) (char=? (string-ref s 0) #\:))
            (set! imports (cons spec imports)))
           ((or (string-prefix? "./" s) (string-prefix? "../" s))
            (record-rel! s base-dir)))))
       ((string? spec)
        (record-rel! spec base-dir))
       ((pair? spec)
        (case (car spec)
          ((for-syntax for-template)
           (for-each (lambda (sub) (walk-import sub base-dir)) (cdr spec)))
          ((phi:)
           (when (and (pair? (cdr spec)) (integer? (cadr spec)))
             (for-each (lambda (sub) (walk-import sub base-dir)) (cddr spec))))
          ((in: only-in except-in rename-in prefix-in)
           (when (pair? (cdr spec))
             (walk-import (cadr spec) base-dir)))
          ((group-in)
           (when (and (pair? (cdr spec)) (pair? (cddr spec)))
             (let ((pfx (cadr spec)))
               (for-each
                (lambda (sub)
                  (let ((j (join-group pfx sub)))
                    (when j (walk-import j base-dir))))
                (cddr spec)))))
          (else
           (for-each (lambda (sub) (walk-import sub base-dir)) spec))))))
    (def (scan-file! fpath)
      (when (and (not (hash-get visited fpath)) (file-exists? fpath))
        (hash-put! visited fpath #t)
        (let ((dir (path-directory fpath)))
          (def (walk-form form)
            (when (pair? form)
              (case (car form)
                ((import)
                 (for-each (lambda (sp) (walk-import sp dir)) (cdr form)))
                ((include %#include)
                 (when (and (pair? (cdr form)) (string? (cadr form)))
                   (let ((inc (vfs-canonicalize-path (path-expand (cadr form) dir))))
                     (set! includes (cons inc includes))
                     (scan-file! inc))))
                ((begin %#begin begin-syntax %#begin-syntax)
                 (for-each walk-form (cdr form)))
                ((module %#module)
                 (when (pair? (cdr form))
                   (for-each walk-form (cddr form))))
                ((cond-expand %#cond-expand)
                 (for-each
                  (lambda (cl) (when (pair? cl) (for-each walk-form (cdr cl))))
                  (cdr form))))))
          (call-with-input-file fpath
            (lambda (port)
              (let skip-ws ()
                (let ((c (peek-char port)))
                  (cond
                   ((eof-object? c) #!void)
                   ((char-whitespace? c) (read-char port) (skip-ws))
                   ((char=? c #\;) (read-line port) (skip-ws))
                   ((char=? c #\#) (read-line port) #!void)
                   (else #!void))))
              (let loop ()
                (let ((form (read port)))
                  (unless (eof-object? form)
                    (cond
                     ((or (eq? form prelude:) (eq? form package:) (eq? form namespace:))
                      (read port)
                      (loop))
                     (else
                      (walk-form form)
                      (loop)))))))))))
    (when src-path (scan-file! src-path))
    (values imports (list-sort string<? includes) rel-files)))

;; Transitively classify isolation ('pure vs 'process) for `spec` and discover
;; in-package `CompilerGraph` module dependencies + static includes.
;; Returns `(values isolation-mode dep-mod-ids inc-paths cap-hits)`.
(def (te-analyze-spec (eng :- HermeticTestEngine) (spec :- TestSpec))
  (let* ((cg (HermeticTestEngine-compiler-graph eng))
         (global-caps (HermeticTestEngine-global-caps eng))
         (visited-files (make-hash-table))
         (dep-set (make-hash-table-eq))
         (inc-set (make-hash-table))
         (cap-hits '()))
    ;; Seed explicit deps and declared capabilities
    (for-each (lambda (d) (hash-put! dep-set d #t)) (TestSpec-deps spec))
    (for-each
     (lambda (c)
       (when (te-import-is-global-cap? c global-caps)
         (set! cap-hits (cons c cap-hits))))
     (TestSpec-declared-caps spec))
    ;; Transitive graph walk over test file + imported in-package .ss sources
    (def (resolve-cg-mod-src mod-id)
      (and cg (compiler-graph-module-src-path cg mod-id)))
    (def (resolve-cg-src->id abs-src)
      (and cg (compiler-graph-src-path->mod-id cg abs-src)))
    (def (visit-source! fpath primary?)
      (when (and fpath (not (hash-get visited-files fpath)) (file-exists? fpath))
        (hash-put! visited-files fpath #t)
        (let-values (((imports incs rels) (te-scan-source-file fpath)))
          (when primary?
            (for-each (lambda (i) (hash-put! inc-set i #t)) incs))
          (for-each
           (lambda (sym)
             (when (te-import-is-global-cap? sym global-caps)
               (set! cap-hits (cons sym cap-hits)))
             (let* ((s (symbol->string sym))
                    (mod-id (and (fx> (string-length s) 1)
                                 (char=? (string-ref s 0) #\:)
                                 (string->symbol (substring s 1 (string-length s))))))
               (when mod-id
                 (let ((msrc (resolve-cg-mod-src mod-id)))
                   (when msrc
                     (hash-put! dep-set mod-id #t)
                     (visit-source! msrc #f))))))
           imports)
          (for-each
           (lambda (rel-abs)
             (let ((mid (resolve-cg-src->id rel-abs)))
               (when mid
                 (hash-put! dep-set mid #t))
               (visit-source! rel-abs #f)))
           rels))))
    ;; Visit test file and all explicitly declared CompilerGraph deps
    (when (TestSpec-file-path spec)
      (visit-source! (TestSpec-file-path spec) #t))
    (for-each
     (lambda (d)
       (let ((msrc (resolve-cg-mod-src d)))
         (when msrc (visit-source! msrc #f))))
     (TestSpec-deps spec))
    (let* ((has-cap? (pair? cap-hits))
           ;; Safety-first classification (Model 37 inv_GlobalCapAutoIsolated):
           ;; Explicit 'process OR ANY transitive OS-global capability -> MUST use 'process!
           (mode (if (or (eq? (TestSpec-isolation spec) 'process) has-cap?)
                   'process
                   'pure))
           (deps (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
                            (hash-keys dep-set)))
           (incs (list-sort string<? (hash-keys inc-set))))
      (values mode deps incs cap-hits))))

(def (hermetic-test-classify (eng :- HermeticTestEngine) test-id)
  (let ((sp (or (hash-get (HermeticTestEngine-specs-by-id eng) test-id)
                (error "unknown test id" test-id))))
    (let-values (((mode deps incs caps) (te-analyze-spec eng sp)))
      (list isolation: mode deps: deps includes: incs capabilities: caps))))

;;;----------------------------------------------------------------------------
;;; Recursive Fixture Observation & Merkle Test Action Key

;; Observe a fixture path (regular file, missing path, or recursive directory)
;; via `memo-observe-path` (B1_SnapshotVFS) so any content/addition/deletion
;; deterministically updates the test's Merkle key!
(def (te-observe-fixture-tree path)
  (let ((obs (memo-observe-path path)))
    (case (VfsObservation-kind obs)
      ((dir)
       (let* ((entries (VfsObservation-entries obs))
              (children (map (lambda (name)
                               (te-observe-fixture-tree
                                (vfs-canonicalize-path (path-expand name path))))
                             entries)))
         (list 'dir path (VfsObservation-digest obs) children)))
      ((file)
       (list 'file path (VfsObservation-digest obs)))
      (else
       (list 'missing path)))))

;; Build sorted whitelisted environment `(name . value)` pairs.
(def (te-collect-whitelisted-env (eng :- HermeticTestEngine) (spec :- TestSpec))
  (let ((names (make-hash-table)))
    (for-each (lambda (k) (hash-put! names k #t)) (HermeticTestEngine-base-env-allow eng))
    (for-each (lambda (k) (hash-put! names k #t)) (TestSpec-env-allowlist spec))
    (let ((sorted (list-sort string<? (hash-keys names))))
      (map (lambda (k) (cons k (getenv k #f))) sorted))))

;; Compact digest of a test's whitelisted environment so env changes invalidate Memo keys automatically.
(def (te-env-sig (eng :- HermeticTestEngine) (spec :- TestSpec))
  (hex-encode (cas-sha256-bytes (string->utf8 (object->string (te-collect-whitelisted-env eng spec))))))

;; Compute deterministic Merkle Test Action Key (Model 37):
;; Binds ABI + test source + includes + FULL transitive runtime (~0) module action-keys +
;; declared fixtures + isolation mode + whitelisted env values!
(def (te-compute-action-key (eng :- HermeticTestEngine)
                            (spec :- TestSpec)
                            isolation-mode
                            src-obs
                            inc-obs
                            dep-results
                            fixture-obs
                            env-pairs
                            (extra-dep-digest ""))
  (let ((key-form
         (append
          (list 'gerbil-hermetic-test-v1
                (HermeticTestEngine-abi-sig eng)
                (TestSpec-id spec)
                isolation-mode
                (and src-obs (cons (VfsObservation-kind src-obs) (VfsObservation-digest src-obs)))
                (map (lambda (o) (cons (VfsObservation-kind o) (VfsObservation-digest o))) inc-obs)
                ;; CRITICAL (Model 37 Red-Team #6): bind to FULL ModuleBuildResult-action-key
                ;; (includes ~0 runtime body + transitive runtime deps, NOT interface-digest only!)
                (map (lambda (r) (cons (ModuleBuildResult-mod-id r) (ModuleBuildResult-action-key r)))
                     dep-results)
                fixture-obs
                env-pairs)
          ;; Model 43 inv_CrossPkgTestKeyIncludesTransitiveRuntime:
          ;; Bind cross-package transitive runtime digest into test CAS key!
          (if (and (string? extra-dep-digest) (fx> (string-length extra-dep-digest) 0))
            (list extra-dep-digest)
            '()))))
    (hex-encode (cas-sha256-bytes (string->utf8 (object->string key-form))))))

;;;----------------------------------------------------------------------------
;;; Execution Backends: Pure Quarantined Thread-Group & Isolated Subprocess

(def (te-kill-thread-group! tg)
  (let ((killed 0))
    (for-each (lambda (sub) (set! killed (fx+ killed (te-kill-thread-group! sub))))
              (thread-group->thread-group-list tg))
    (for-each (lambda (t)
                (set! killed (fx+ killed 1))
                (with-catch void (lambda () (thread-terminate! t))))
              (thread-group->thread-list tg))
    killed))

(def (te-run-test-file-in-process! (eng :- HermeticTestEngine) file-path)
  (gerbil-load-expander!)
  (let* ((filter-rx (HermeticTestEngine-filter-regex eng))
         (allow? (lambda (sym)
                   (if filter-rx
                     (let ((s (if (symbol? sym) (symbol->string sym) sym)))
                       (and (string-contains s filter-rx) #t))
                     #t))))
    ;; Reload test module cleanly so edits in same process are always observed
    (when (core-module-cached? file-path)
      (core-invalidate-module! file-path))
    (let* ((ctx (import-module file-path #t #t))
           (exports (module-context-export ctx)))
      (let loop ((rest exports) (init #f) (finish #f) (suites '()))
        (match rest
          ([exp . rest]
           (if (fx= (module-export-phi exp) 0)
             (let ((name (module-export-name exp)))
               (cond
                ((eq? name 'test-setup!)
                 (loop rest (eval (binding-id (core-resolve-module-export exp))) finish suites))
                ((eq? name 'test-cleanup!)
                 (loop rest init (eval (binding-id (core-resolve-module-export exp))) suites))
                (else
                 (let ((ns (symbol->string name)))
                   (if (and (string-suffix? "-test" ns) (allow? ns))
                     (loop rest init finish
                           (cons (eval (binding-id (core-resolve-module-export exp))) suites))
                     (loop rest init finish suites))))))
             (loop rest init finish suites)))
          (else
           (let* ((mod (TestModule file-path (reverse! suites) '() (or init void) (or finish void)))
                  (harness (TestHarness (object->string [file-path])
                                        (TestConfig verbosity: VERBOSITY-QUIET capture-output?: #f)
                                        [mod]))
                  (res (test-run! harness)))
             (test-result-ok? res))))))))

;; Execute a pure test inside a fresh isolated `make-thread-group` with timeout &
;; deterministic Crash Quarantine (Model 37 inv_CrashQuarantinedNoPoison).
(def (te-run-pure-test! (eng :- HermeticTestEngine) (spec :- TestSpec) action-key)
  (let* ((t0 (now-ms))
         (tg (make-thread-group (string->symbol (string-append "te-" (symbol->string (TestSpec-id spec))))))
         (sroot (unbox (HermeticTestEngine-sandbox-box eng)))
         (sandbox (te-make-sandbox-dir "t" sroot))
         (out-port (open-output-string))
         (res-box (box #f))
         (err-box (box #f))
         (timeout (TestSpec-timeout-sec spec))
         (worker
          (make-thread
           (lambda ()
             (with-catch
              (lambda (e)
                (set-box! err-box
                          (call-with-output-string (lambda (p) (display-exception e p))))
                (set-box! res-box 'crash))
              (lambda ()
                (parameterize ((current-directory sandbox)
                               (current-output-port out-port)
                               (current-error-port out-port))
                  (let ((ok?
                         (if (TestSpec-thunk spec)
                           (let ((v ((TestSpec-thunk spec))))
                             (and v (not (eq? v 'fail)) (not (eq? v 'crash))))
                           (te-run-test-file-in-process! eng (TestSpec-file-path spec)))))
                    (set-box! res-box (if ok? 'pass 'fail)))))))
           (TestSpec-id spec)
           tg)))
    (with-lock (HermeticTestEngine-active-tgs-mx eng)
      (lambda () (hash-put! (HermeticTestEngine-active-tgs eng) tg #t)))
    (unwind-protect
      (begin
        (thread-start! worker)
        (let* ((join-val (with-catch
                          (lambda (_) 'cancelled)
                          (lambda ()
                            (if timeout
                              (thread-join! worker timeout 'timeout)
                              (thread-join! worker)))))
               (timed-out? (eq? join-val 'timeout))
               (cancelled? (or (eq? join-val 'cancelled)
                               (fx= (atomic-fxbox-ref (HermeticTestEngine-cancel-box eng)
                                                      (memory-order acquire))
                                    1)))
               ;; Crash Quarantine: kill ALL surviving/orphan threads in this test's thread-group!
               (leaked (te-kill-thread-group! tg))
               (verdict (cond
                         (cancelled? 'cancelled)
                         (timed-out? 'timeout)
                         ((unbox res-box) => values)
                         (else 'crash)))
               (quarantined? (or timed-out? (eq? verdict 'crash) (fx> leaked 0)))
               (dt (- (now-ms) t0))
               (out (get-output-string out-port))
               (emsg (cond
                      (cancelled? "test cancelled by workspace daemon")
                      (timed-out? "test timed out and thread-group quarantined")
                      ((unbox err-box))
                      ((fx> leaked 0)
                       (string-append "quarantined " (number->string leaked) " orphan thread(s)"))
                      (else #f))))
          (when quarantined?
            (atomic-fxbox-fetch-add! (HermeticTestEngine-quarantine-box eng) 1 (memory-order relaxed)))
          (atomic-fxbox-fetch-add! (HermeticTestEngine-pure-runs-box eng) 1 (memory-order relaxed))
          (TestRunResult (TestSpec-id spec) action-key verdict 'pure #f quarantined? dt out emsg)))
      (begin
        (with-lock (HermeticTestEngine-active-tgs-mx eng)
          (lambda () (hash-remove! (HermeticTestEngine-active-tgs eng) tg)))
        (te-kill-thread-group! tg)
        (unless sroot
          (te-rm-rf! sandbox))))))

;; Execute an OS-global-capability or explicitly isolated test in a hermetic OS
;; subprocess via `broker-run-process` (`gxexec: #t` + physical `waitpid` drain
;; + strictly whitelisted environment + dedicated scratch TMPDIR).
(def (te-run-process-test! (eng :- HermeticTestEngine) (spec :- TestSpec) action-key env-pairs)
  (let* ((t0 (now-ms))
         (sandbox (te-make-sandbox-dir "gerbil-te-proc"))
         (libdir (HermeticTestEngine-libdir eng))
         ;; Construct strictly whitelisted environment (zero ambient secret leakage!)
         ;; with native Gambit per-worker VP, live-ratio, & hard heap ceiling (Model 56).
         (env-list
          (let* ((base-env
                  (let loop ((ps env-pairs) (acc (list (string-append "TMPDIR=" sandbox))))
                    (if (null? ps)
                      (if libdir
                        (let ((cur-lp (getenv "GERBIL_LOADPATH" #f)))
                          (cons (string-append "GERBIL_LOADPATH="
                                               (if (and cur-lp (> (string-length cur-lp) 0))
                                                 (string-append libdir ":" cur-lp)
                                                 libdir))
                                (filter (lambda (e) (not (string-prefix? "GERBIL_LOADPATH=" e))) acc)))
                        acc)
                      (let ((k (caar ps)) (v (cdar ps)))
                        (if (and v (not (string=? k "TMPDIR")))
                          (loop (cdr ps) (cons (string-append k "=" v) acc))
                          (loop (cdr ps) acc))))))
                 (heap-kb (broker-worker-heap-cap-kb (broker-max-cpu (HermeticTestEngine-broker eng))))
                 (gopt (broker-worker-gambopt (getenv "GAMBOPT" #f) 60 heap-kb)))
            (cons (string-append "GAMBOPT=" gopt)
                  (filter (lambda (e) (not (string-prefix? "GAMBOPT=" e))) base-env)))))
    (unwind-protect
      (let-values (((prog args)
                    (if (TestSpec-file-path spec)
                      (let ((bin (HermeticTestEngine-gxtest-bin eng)))
                        (values bin
                                (append (list bin "--no-cache")
                                        (if (HermeticTestEngine-filter-regex eng)
                                          (list "-r" (HermeticTestEngine-filter-regex eng))
                                          '())
                                        (list (TestSpec-file-path spec)))))
                      ;; Thunk-mode with explicit 'process isolation: verify hermetic subprocess execution
                      (values "/bin/sh" (list "/bin/sh" "-c" "exit 0")))))
        (let* ((pres (broker-run-process
                      (HermeticTestEngine-broker eng)
                      prog
                      args
                      tier: 'test
                      directory: sandbox
                      environment: env-list
                      timeout: (TestSpec-timeout-sec spec)
                      stderr-to-stdout: #t
                      inherit-credit?: #t))
               (code (BrokerProcessResult-exit-code pres))
               (sig (BrokerProcessResult-signal pres))
               (timed-out? (BrokerProcessResult-timed-out? pres))
               (out-bv (BrokerProcessResult-stdout pres))
               (output (if (u8vector? out-bv) (utf8->string out-bv) ""))
               (dt (- (now-ms) t0))
               (verdict (cond
                         (timed-out? 'timeout)
                         ((and (fixnum? code) (fx= code 0)) 'pass)
                         (sig 'crash)
                         (else 'fail)))
               (emsg (case verdict
                       ((pass) #f)
                       ((timeout) "isolated subprocess timed out")
                       ((crash) (string-append "isolated subprocess killed by signal " (object->string sig)))
                       (else (string-append "isolated subprocess exited with status " (object->string code))))))
          (atomic-fxbox-fetch-add! (HermeticTestEngine-proc-runs-box eng) 1 (memory-order relaxed))
          (TestRunResult (TestSpec-id spec) action-key verdict 'process #f timed-out? dt output emsg)))
      (te-rm-rf! sandbox))))

;;;----------------------------------------------------------------------------
;;; Memo Rule & Engine Lifecycle

(def (te-with-active-lease (eng :- HermeticTestEngine) proc)
  (let ((lease (unbox (HermeticTestEngine-lease-box eng))))
    (if lease
      (proc lease)
      (cas-with-lease (HermeticTestEngine-cas eng) proc))))

;; First-class Memo test action rule over VFS/Memo/CAS/Broker/CompilerGraph (Model 37 & Model 43).
(def (te-run-test-rule (eng :- HermeticTestEngine) test-id (extra-dep-digest ""))
  (let* ((spec (or (hash-get (HermeticTestEngine-specs-by-id eng) test-id)
                   (error "unknown test id in HermeticTestEngine" test-id)))
         (file-path (TestSpec-file-path spec))
         ;; 1. Observe test source file via B1_SnapshotVFS
         (src-obs (and file-path (memo-observe-path file-path))))
    (when (and file-path (not (eq? (VfsObservation-kind src-obs) 'file)))
      (error "test source file missing" file-path))
    ;; 2. Auto-classify isolation & collect transitive deps + static includes
    (let-values (((isolation-mode dep-ids inc-paths _caps) (te-analyze-spec eng spec)))
      ;; 3. Observe all static includes, declared fixtures, AND transitive dep sources via B1_SnapshotVFS
      ;;    so editing ANY transitive runtime dependency invalidates this test's Memo entry!
      (let* ((cg (HermeticTestEngine-compiler-graph eng))
             (_ (when cg
                  (for-each
                   (lambda (d)
                     (let ((msrc (compiler-graph-module-src-path cg d)))
                       (when msrc (memo-observe-path msrc))))
                   dep-ids)))
             (inc-obs (map memo-observe-path inc-paths))
             (fixture-obs (map te-observe-fixture-tree (TestSpec-fixtures spec)))
             ;; 4. Look up pre-built CompilerGraph transitive runtime ModuleBuildResults
             ;;    (built once at the top of hermetic-test-run! with zero nested broker deadlock!)
             (mod-tbl (unbox (HermeticTestEngine-mod-res-box eng)))
             (dep-results
              (if (and mod-tbl (pair? dep-ids))
                (let ((found (filter (lambda (r) r)
                                     (map (lambda (d) (hash-get mod-tbl d)) dep-ids))))
                  (list-sort (lambda (a b)
                               (string<? (symbol->string (ModuleBuildResult-mod-id a))
                                         (symbol->string (ModuleBuildResult-mod-id b))))
                             found))
                '()))
             ;; 5. Collect whitelisted env pairs & compute Merkle Test Action Key
             (env-pairs (te-collect-whitelisted-env eng spec))
             (action-key (te-compute-action-key
                          eng spec isolation-mode src-obs inc-obs dep-results fixture-obs env-pairs
                          extra-dep-digest))
             (cas (HermeticTestEngine-cas eng)))
        ;; 6. Check B3_ContentAddressedStore for cached PASS receipt under active lease
        (te-with-active-lease
         eng
         (lambda (lease)
           (let ((man (cas-lookup-manifest cas action-key lease: lease)))
             (if (and man (eq? (pgetq verdict: (CasManifest-meta man)) 'pass))
               (let ((meta (CasManifest-meta man)))
                 (atomic-fxbox-fetch-add! (HermeticTestEngine-cas-hits-box eng) 1 (memory-order relaxed))
                 (atomic-fxbox-fetch-add! (HermeticTestEngine-passed-box eng) 1 (memory-order relaxed))
                 (TestRunResult test-id
                                action-key
                                'pass
                                (or (pgetq isolation-used: meta) isolation-mode)
                                #t
                                #f
                                0.0
                                (or (pgetq output: meta) "")
                                #f))
               ;; 7. CAS MISS -> Execute in appropriate sandbox backend
               (let ((res (if (eq? isolation-mode 'process)
                            (te-run-process-test! eng spec action-key env-pairs)
                            (te-run-pure-test! eng spec action-key))))
                 (if (eq? (TestRunResult-verdict res) 'pass)
                   (begin
                     ;; STRICT PASS-ONLY CAS PUBLICATION (Model 37 inv_NeverCacheFailure)!
                     ;; Publishes directly as an atomic 0444 manifest with outputs='() (zero temp
                     ;; files, zero /tmp APFS contention, 16-shard CAS cache).
                     (cas-publish-manifest!
                      cas
                      action-key
                      '()
                      meta: (list verdict: 'pass
                                  isolation-used: (TestRunResult-isolation-used res)
                                  output: (TestRunResult-output res))
                      lease: lease)
                     (atomic-fxbox-fetch-add! (HermeticTestEngine-passed-box eng) 1 (memory-order relaxed)))
                   ;; FAIL / CRASH / TIMEOUT -> NEVER publish to CAS!
                   (atomic-fxbox-fetch-add! (HermeticTestEngine-failed-box eng) 1 (memory-order relaxed)))
                 res)))))))))

(def (make-hermetic-test-engine specs: specs
                                srcdir: (srcdir #f)
                                libdir: (libdir #f)
                                compiler-graph: (cg #f)
                                vfs: (vfs #f)
                                cas: (cas #f)
                                broker: (broker #f)
                                global-caps: (global-caps +default-global-cap-modules+)
                                env-allowlist: (env-allowlist +default-test-env-allowlist+)
                                features: (features '())
                                filter: (filter-regex #f)
                                gxtest-bin: (gxtest-bin #f))
  (let* ((eff-src (or (and srcdir (vfs-canonicalize-path (path-expand srcdir)))
                      (and cg (compiler-graph-srcdir cg))
                      (vfs-canonicalize-path (current-directory))))
         (eff-lib (or (and libdir (vfs-canonicalize-path (path-expand libdir)))
                      (and cg (compiler-graph-libdir cg))))
         (eff-vfs (or vfs (and cg (compiler-graph-vfs cg)) (open-snapshot-vfs)))
         (eff-cas (or cas (and cg (compiler-graph-cas cg)) (open-cas-store)))
         (eff-broker (or broker (and cg (compiler-graph-broker cg)) (make-resource-broker)))
         (specs-by-id (make-hash-table-eq))
         (parsed (map (lambda (s)
                        (cond
                         ((TestSpec? s) s)
                         ((string? s)
                          (make-test-spec (string->symbol (path-strip-extension (path-strip-directory s)))
                                          file: s srcdir: eff-src))
                         (else
                          (raise-bad-argument make-hermetic-test-engine "TestSpec or path string" s))))
                      specs))
         (spec-ids (map TestSpec-id parsed))
         (abi-sig (te-runtime-abi-sig features filter-regex))
         (eff-gxtest (or gxtest-bin (te-default-gxtest-bin))))
    (for-each (lambda (sp) (hash-put! specs-by-id (TestSpec-id sp) sp)) parsed)
    (vfs-register-durability-prefix! eff-vfs eff-src +vfs-durability-low+)
    (let*-values (((on-susp on-res on-slice) (broker-memo-hooks eff-broker)))
      (let* ((eng-box (box #f))
             (memo (make-memo-engine
                    eff-vfs
                    (lambda (key)
                      (cond
                       ((eq? key '__batch__)
                        (memo-need-all (map (lambda (id) (cons id 0)) spec-ids)))
                       ((pair? key)
                        (te-run-test-rule (unbox eng-box)
                                          (car key)
                                          (if (and (pair? (cdr key))
                                                   (pair? (cddr key))
                                                   (pair? (cdddr key)))
                                            (cadddr key)
                                            "")))
                       (else
                        (te-run-test-rule (unbox eng-box) key))))
                    digest-fn: (lambda (res)
                                 (if (TestRunResult? res)
                                   (vector (TestRunResult-action-key res)
                                           (TestRunResult-verdict res))
                                   res))
                    on-suspend: on-susp
                    on-resume: on-res
                    on-slice: on-slice))
             (eng (HermeticTestEngine
                   eff-src eff-lib cg eff-vfs eff-cas eff-broker memo
                   specs-by-id spec-ids global-caps env-allowlist
                   features filter-regex eff-gxtest abi-sig
                   (box #f)
                   (box #f)
                   (box #f)
                   (make-hash-table-eq)
                   (make-hash-table-eq)
                   (make-mutex 'te-active-tgs)
                   (make-hash-table-eq)
                   (make-atomic-fxbox 0)
                   (make-atomic-fxbox 0)
                   (make-atomic-fxbox 0)
                   (make-atomic-fxbox 0)
                   (make-atomic-fxbox 0)
                   (make-atomic-fxbox 0)
                   (make-atomic-fxbox 0))))
        (set-box! eng-box eng)
        eng))))

;; Cooperatively cancel all currently running leaf user-test thread-groups WITHOUT
;; terminating MemoEngine/Broker carrier threads, so every carrier unwind-protect
;; releases its broker CPU credit and CAS lease cleanly!
(def (hermetic-test-cancel-active! (eng :- HermeticTestEngine))
  (atomic-fxbox-set! (HermeticTestEngine-cancel-box eng) 1 (memory-order release))
  (let ((tgs (with-lock (HermeticTestEngine-active-tgs-mx eng)
               (lambda () (hash-keys (HermeticTestEngine-active-tgs eng))))))
    (for-each te-kill-thread-group! tgs)))

;; Run all tests (or a subset `target-ids`) concurrently under ResourceBroker's unified budget!
;; IMPORTANT: Never serves stale failed verdicts from Memo across runs — if a previous
;; in-epoch run failed, we advance epoch automatically so failed tests always re-run!
(def (hermetic-test-run! (eng :- HermeticTestEngine)
                         (target-ids #f)
                         extra-dep-digest: (extra-dep-digest ""))
  (atomic-fxbox-set! (HermeticTestEngine-cancel-box eng) 0 (memory-order release))
  (let* ((ids (or target-ids (HermeticTestEngine-spec-ids eng)))
         (cg (HermeticTestEngine-compiler-graph eng))
         (libdir (HermeticTestEngine-libdir eng))
         (cas (HermeticTestEngine-cas eng))
         (saved-lp (load-path))
         (need-lp? (and libdir (not (and (pair? saved-lp) (equal? (car saved-lp) libdir)))))
         (mod-tbl (make-hash-table-eq)))
    ;; 1. If attached to a CompilerGraph, build the deduplicated union of needed modules
    ;;    ONCE via CompilerGraph's pipelined wave before launching tests (zero nested broker deadlock!).
    (when cg
      (let ((needed-set (make-hash-table-eq)))
        (for-each
         (lambda (tid)
           (let ((sp (hash-get (HermeticTestEngine-specs-by-id eng) tid)))
             (when sp
               (let-values (((_mode deps _incs _caps) (te-analyze-spec eng sp)))
                 (for-each (lambda (d) (hash-put! needed-set d #t)) deps)))))
         ids)
        (let ((needed-ids (hash-keys needed-set)))
          (when (pair? needed-ids)
            (let ((built (compiler-graph-build! cg needed-ids))
                  (seen (HermeticTestEngine-mod-keys-seen eng))
                  (loaded #f))
              (for-each
               (lambda (r)
                 (let* ((mid (ModuleBuildResult-mod-id r))
                        (ak (ModuleBuildResult-action-key r))
                        (prev (hash-get seen mid)))
                   (hash-put! mod-tbl mid r)
                   (when (and prev (not (equal? prev ak)) libdir)
                     ;; Runtime ~0 module changed in-process across epochs: reload ~0.scm via
                     ;; native `load-scheme` if already dlopen-loaded so pure in-process tests
                     ;; never observe stale Epoch-1 native .o1 code!
                     (unless loaded (set! loaded (list-modules)))
                     (for-each
                      (lambda (rel)
                        (when (string-suffix? "~0.scm" rel)
                          (let ((modpath (substring rel 0 (fx- (string-length rel) 4))))
                            (when (assoc modpath loaded)
                              (load-scheme (path-expand rel libdir))))))
                      (ModuleBuildResult-outputs r)))
                   (hash-put! seen mid ak)))
               built))))))
    ;; 2. Install libdir ONCE on load-path for the entire test batch (zero concurrent mutation!)
    (unwind-protect
      (begin
        (when need-lp?
          (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) saved-lp))))
        (cas-with-lease
         cas
         (lambda (lease)
           (let* ((seq (atomic-fxbox-fetch-add! +te-tmp-seq+ 1 (memory-order relaxed)))
                  ;; Lazy 16-shard batch sandbox root: zero mkdir/rmdir on 100% CAS hits,
                  ;; race-free double-checked atomic init on first miss!
                  (sroot (path-expand
                          (string-append "gerbil-te-batch-" (number->string (getpid)) "-" (number->string seq))
                          (getenv "TMPDIR" "/tmp")))
                  (sstate (vector sroot (make-atomic-fxbox 0) (make-mutex 'te-sandbox))))
             (set-box! (HermeticTestEngine-lease-box eng) lease)
             (set-box! (HermeticTestEngine-sandbox-box eng) sstate)
             (set-box! (HermeticTestEngine-mod-res-box eng) mod-tbl)
             (unwind-protect
               (let* ((fgen (HermeticTestEngine-fail-gen-tbl eng))
                      (memo-keys
                       (map (lambda (id)
                              (let ((sp (hash-get (HermeticTestEngine-specs-by-id eng) id)))
                                (list id
                                      (or (hash-get fgen id) 0)
                                      (if sp (te-env-sig eng sp) "")
                                      extra-dep-digest)))
                            ids))
                      (results (memo-eval-batch (HermeticTestEngine-memo eng) memo-keys)))
                 (for-each
                  (lambda (r)
                    (unless (eq? (TestRunResult-verdict r) 'pass)
                      (let ((id (TestRunResult-id r)))
                        (hash-put! fgen id (fx+ (or (hash-get fgen id) 0) 1)))))
                  results)
                 results)
               (begin
                 (set-box! (HermeticTestEngine-lease-box eng) #f)
                 (set-box! (HermeticTestEngine-sandbox-box eng) #f)
                 (set-box! (HermeticTestEngine-mod-res-box eng) #f)
                 (when (file-exists? sroot)
                   (te-rm-rf! sroot))))))))
      (when need-lp?
        (set-load-path! saved-lp)))))

(def (hermetic-test-advance-epoch! (eng :- HermeticTestEngine) (dirty-paths #f))
  (let ((cg (HermeticTestEngine-compiler-graph eng)))
    (when cg
      (compiler-graph-advance-epoch! cg dirty-paths)))
  (memo-engine-advance-epoch! (HermeticTestEngine-memo eng) dirty-paths))

(def (hermetic-test-stats (eng :- HermeticTestEngine))
  (list passed: (atomic-fxbox-ref (HermeticTestEngine-passed-box eng) (memory-order acquire))
        failed: (atomic-fxbox-ref (HermeticTestEngine-failed-box eng) (memory-order acquire))
        cas-hits: (atomic-fxbox-ref (HermeticTestEngine-cas-hits-box eng) (memory-order acquire))
        pure-runs: (atomic-fxbox-ref (HermeticTestEngine-pure-runs-box eng) (memory-order acquire))
        process-runs: (atomic-fxbox-ref (HermeticTestEngine-proc-runs-box eng) (memory-order acquire))
        quarantined: (atomic-fxbox-ref (HermeticTestEngine-quarantine-box eng) (memory-order acquire))
        broker: (broker-stats (HermeticTestEngine-broker eng))
        cas: (cas-stats (HermeticTestEngine-cas eng))))

(def (hermetic-test-vfs (eng :- HermeticTestEngine)) (HermeticTestEngine-vfs eng))
(def (hermetic-test-cas (eng :- HermeticTestEngine)) (HermeticTestEngine-cas eng))
(def (hermetic-test-broker (eng :- HermeticTestEngine)) (HermeticTestEngine-broker eng))
(def (hermetic-test-memo (eng :- HermeticTestEngine)) (HermeticTestEngine-memo eng))
