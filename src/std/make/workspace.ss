;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; WorkspaceGraph: Multi-Package Parallel DAG & Cross-Package Early Cutoff
;;;   - ONE shared SnapshotVFS           (:std/make/vfs)
;;;   - ONE shared ContentAddressedStore (:std/make/cas)
;;;   - ONE shared SMPResourceBroker     (:std/make/broker)  -- zero P x C oversubscription!
;;;   - Per-package CompilerGraph + TestEngine orchestrated via MemoEngine!
;;;
;;; Implements (workspace_pkg_dag_and_exe_cas.qnt):
;;;   - inv_PkgDepsCompletedBeforeBuild:                Upstream dep packages finish before dependents
;;;   - inv_CycleDetectedNoDeadlock:                    Kahn's topo validation rejects cycles up front
;;;   - inv_CrossPkgEarlyCutoffSound:                   Library dependents cut off on upstream pkg-iface
;;;                                                     digest; interface/macro edits rebuild dependents
;;;   - inv_ExeCasKeyIncludesTransitiveRuntimeAndFlags: Executables incorporate upstream pkg-runtime digests
;;;   - inv_GlobalBrokerBudgetRespectedAcrossPkgs:      All concurrent packages share ONE global ResourceBroker
;;;   - inv_FailedPkgBlocksDependentsNoPartialPublish:  Failed upstream package blocks all dependents

(import :gerbil/expander
        (only-in :gerbil/runtime/init load-scheme)
        :std/encoding/hex
        :std/error
        :std/list/plist
        :std/make/vfs
        :std/make/memo
        :std/make/cas
        :std/make/broker
        :std/make/compiler-graph
        :std/make/test-engine
        :std/string/path
        :std/sync/atomic
        :std/sync/nursery)
(export
  WorkspaceCycleError WorkspaceCycleError?
  WorkspacePackage WorkspacePackage?
  make-workspace-package
  WorkspacePackage-id
  WorkspacePackage-root
  WorkspacePackage-deps
  WorkspacePkgResult WorkspacePkgResult?
  WorkspacePkgResult-id
  WorkspacePkgResult-iface-digest
  WorkspacePkgResult-runtime-digest
  WorkspacePkgResult-mod-results
  WorkspacePkgResult-exe-results
  WorkspacePkgResult-cutoff?
  WorkspaceGraph WorkspaceGraph?
  make-workspace-graph
  workspace-graph-validate!
  workspace-graph-topo-layers
  workspace-graph-build!
  workspace-graph-test!
  workspace-graph-cancel-active!
  workspace-graph-advance-epoch!
  workspace-graph-stats
  workspace-graph-vfs
  workspace-graph-cas
  workspace-graph-broker
  workspace-graph-memo
  workspace-graph-package-roots
  workspace-parse-build-script-static
  workspace-discover-packages
  open-discovered-workspace)

;;;----------------------------------------------------------------------------
;;; Errors & Data Structures

(deferror-class WorkspaceCycleError () workspace-cycle-error?)

(defstruct WorkspacePackage
  (id             ; symbol (e.g. 'pkg-a)
   root           ; canonical package source directory
   libdir         ; canonical shared/per-package lib output directory
   bindir         ; canonical executable output directory
   deps           ; list of upstream WorkspacePackage ID symbols
   module-specs   ; list of module specs ("mod" or (gxc: "mod" ...))
   exe-specs      ; list of executable specs ((exe: "main" ...) etc.)
   test-specs     ; list of TestSpec structs
   optimize?      ; boolean (module-level optimization, default #t)
   build-opt?     ; boolean (executable full-program optimization `--optimized`, default #f)
   debug?         ; boolean
   release?)      ; boolean
  final: #t)

(def (make-workspace-package id: id
                             root: root
                             libdir: (libdir #f)
                             bindir: (bindir #f)
                             deps: (deps '())
                             module-specs: (module-specs '())
                             exe-specs: (exe-specs '())
                             test-specs: (test-specs '())
                             optimize: (optimize? #t)
                             build-optimized: (build-opt? #f)
                             debug: (debug? #f)
                             release: (release? #f))
  (let* ((abs-root (vfs-canonicalize-path (path-expand root)))
         (abs-lib (and libdir (vfs-canonicalize-path (path-expand libdir))))
         (abs-bin (and bindir (vfs-canonicalize-path (path-expand bindir)))))
    (WorkspacePackage id abs-root abs-lib abs-bin deps
                      module-specs exe-specs test-specs
                      optimize? build-opt? debug? release?)))

(defstruct WorkspacePkgResult
  (id             ; symbol
   iface-digest   ; hex SHA-256 of exported .ssi/.ssxi + ~1+ macro digests (for cross-pkg Early Cutoff!)
   runtime-digest ; hex SHA-256 of ALL outputs incl. ~0.o1 (for downstream Exe CAS & Test CAS!)
   mod-results    ; list of ModuleBuildResult
   exe-results    ; list of ExeBuildResult
   cutoff?)       ; boolean (#t if this package skipped compile via Early Cutoff!)
  final: #t)

(defstruct WorkspaceGraph
  (root           ; canonical workspace root
   libdir         ; shared default libdir (placed on load-path for cross-package imports!)
   bindir         ; shared default bindir
   pkg-order      ; list of package IDs in declaration order
   pkgs-by-id     ; eq? hash-table: id -> WorkspacePackage
   cgs-by-id      ; eq? hash-table: id -> CompilerGraph (sharing ONE VFS/CAS/Broker!)
   tes-by-id      ; eq? hash-table: id -> HermeticTestEngine or #f
   last-ifaces    ; eq? hash-table: id -> last-dep-iface-signature (for cutoff telemetry)
   vfs            ; SINGLE shared SnapshotVFS
   cas            ; SINGLE shared CasStore
   broker; SINGLE shared SMPResourceBroker (inv_GlobalBrokerBudgetRespectedAcrossPkgs!)
   memo           ; workspace-level MemoEngine orchestrating cross-pkg DAG & Early Cutoff
   pkgs-built-box ; atomic-fxbox count of actual package builds executed
   cutoffs-box    ; atomic-fxbox count of cross-package Early Cutoffs
   mod-keys-mx    ; mutex protecting in-process ~0.scm reload tracker
   mod-keys-seen) ; eq? hash-table: mod-id -> last action-key loaded in-process
  final: #t)

;;;----------------------------------------------------------------------------
;;; Deterministic Acyclicity & Topological Layer Validation (Kahn's Algorithm)

;; Validates that all referenced deps exist and that the package graph is a DAG.
;; Raises `WorkspaceCycleError` on any cycle (inv_CycleDetectedNoDeadlock).
;; Returns list of parallel topological layers: `((id ...) (id ...) ...)`.
(def (workspace-graph-topo-layers (wg :- WorkspaceGraph))
  (let* ((ids (WorkspaceGraph-pkg-order wg))
         (pkgs (WorkspaceGraph-pkgs-by-id wg))
         (indeg (make-hash-table-eq))
         (rdeps (make-hash-table-eq)))
    (for-each
     (lambda (id)
       (hash-put! indeg id 0)
       (hash-put! rdeps id '()))
     ids)
    (for-each
     (lambda (id)
       (let ((p (hash-get pkgs id)))
         (for-each
          (lambda (dep)
            (unless (hash-get pkgs dep)
              (error "unknown workspace package dependency" id dep))
            (hash-put! indeg id (fx+ (hash-get indeg id) 1))
            (hash-put! rdeps dep (cons id (hash-get rdeps dep))))
          (WorkspacePackage-deps p))))
     ids)
    (let loop ((ready (filter (lambda (id) (fx= (hash-get indeg id) 0)) ids))
               (visited 0)
               (layers '()))
      (if (null? ready)
        (if (fx< visited (length ids))
          (let ((stuck (filter (lambda (id) (fx> (hash-get indeg id) 0)) ids)))
            (raise (WorkspaceCycleError "cyclic dependency detected in workspace package graph"
                                        where: 'workspace-graph-validate!
                                        irritants: stuck)))
          (reverse layers))
        (let ((next-ready '()))
          (for-each
           (lambda (u)
             (for-each
              (lambda (v)
                (let ((d (fx- (hash-get indeg v) 1)))
                  (hash-put! indeg v d)
                  (when (fx= d 0)
                    (set! next-ready (cons v next-ready)))))
              (hash-get rdeps u)))
           ready)
          (loop (reverse next-ready) (fx+ visited (length ready)) (cons ready layers)))))))

(def (workspace-graph-validate! (wg :- WorkspaceGraph))
  (workspace-graph-topo-layers wg)
  #t)

;;;----------------------------------------------------------------------------
;;; Memo Rules: Cross-Package DAG + Early Cutoff Firewall

(def (wg-memo-digest val)
  (cond
   ((WorkspacePkgResult? val)
    (string-append (WorkspacePkgResult-iface-digest val) ":" (WorkspacePkgResult-runtime-digest val)))
   ((string? val) val)
   (else
    (hex-encode (cas-sha256-bytes (string->utf8 (call-with-output-string (lambda (p) (write val p)))))))))

;; Observe all declared source files of a package via the shared VFS so Memo tracks edits.
(def (wg-observe-pkg-sources (wg :- WorkspaceGraph) (pkg :- WorkspacePackage))
  (let* ((root (WorkspacePackage-root pkg))
         (cg (hash-get (WorkspaceGraph-cgs-by-id wg) (WorkspacePackage-id pkg)))
         (mod-srcs (filter values
                           (map (lambda (sp)
                                  (let ((nm (if (pair? sp) (cadr sp) sp)))
                                    (vfs-canonicalize-path
                                     (path-expand (if (string-suffix? ".ss" nm) nm (string-append nm ".ss"))
                                                  root))))
                                (WorkspacePackage-module-specs pkg))))
         (exe-srcs (map (lambda (sp)
                          (let ((nm (cadr sp)))
                            (vfs-canonicalize-path
                             (path-expand (if (string-suffix? ".ss" nm) nm (string-append nm ".ss"))
                                          root))))
                        (WorkspacePackage-exe-specs pkg)))
         (pkg-file (vfs-canonicalize-path (path-expand "gerbil.pkg" root)))
         (all-paths (cons pkg-file (append mod-srcs exe-srcs))))
    (map (lambda (p) (VfsObservation-digest (memo-observe-path p))) all-paths)))

(def (wg-pkg-lib-rule (wg :- WorkspaceGraph) pkg-id)
  (let* ((pkg (hash-get (WorkspaceGraph-pkgs-by-id wg) pkg-id))
         (cg (hash-get (WorkspaceGraph-cgs-by-id wg) pkg-id))
         (deps (WorkspacePackage-deps pkg)))
    ;; 1. Demand ALL upstream dependency INTERFACES IN PARALLEL via memo-need-all!
    ;;    If any upstream package fails, memo-need-all raises -> dependent NEVER builds!
    (let* ((dep-iface-keys (map (lambda (d) (cons 'pkg-iface d)) deps))
           (dep-ifaces (if (null? dep-iface-keys) '() (memo-need-all dep-iface-keys)))
           (_src-digs (wg-observe-pkg-sources wg pkg))
           ;; Build this package's modules via its CompilerGraph (sharing global VFS/CAS/Broker!)
           (mod-results (if (pair? (WorkspacePackage-module-specs pkg))
                          (compiler-graph-build! cg)
                          '())))
      (let-values (((iface-dig rt-dig) (compiler-graph-pkg-digests cg mod-results)))
        (atomic-fxbox-fetch-add! (WorkspaceGraph-pkgs-built-box wg) 1 (memory-order relaxed))
        (WorkspacePkgResult pkg-id iface-dig rt-dig mod-results '() #f)))))

;; Cross-Package Early Cutoff Firewall Rule `(pkg-iface . pkg-id)`:
;; Projects ONLY `iface-digest`! When upstream pkg A edits a runtime body without
;; changing its exported .ssi/.ssxi or phi>=1 macro code, `(pkg-iface . A)` produces
;; the IDENTICAL digest -> downstream library package B cuts off completely!
(def (wg-pkg-iface-rule (wg :- WorkspaceGraph) pkg-id)
  (let ((res (memo-need (cons 'pkg-lib pkg-id))))
    (WorkspacePkgResult-iface-digest res)))

;; Full Package Rule `(pkg-full . pkg-id)`:
;; Builds library modules (with Early Cutoff via `pkg-lib`), folds transitive upstream
;; `runtime-digest` values (in O(1) without recompiling cut-off libraries!), and builds
;; any executable targets (`exe-specs`) bound to ALL transitive runtime digests
;; (inv_ExeCasKeyIncludesTransitiveRuntimeAndFlags)!
(def (wg-pkg-full-rule (wg :- WorkspaceGraph) pkg-id)
  (let* ((pkg (hash-get (WorkspaceGraph-pkgs-by-id wg) pkg-id))
         (cg (hash-get (WorkspaceGraph-cgs-by-id wg) pkg-id))
         (deps (WorkspacePackage-deps pkg))
         (lib-res (memo-need (cons 'pkg-lib pkg-id)))
         (dep-full-keys (map (lambda (d) (cons 'pkg-full d)) deps))
         (dep-fulls (if (null? dep-full-keys) '() (memo-need-all dep-full-keys)))
         (extra-rt-digs (map (lambda (r)
                               (list (WorkspacePkgResult-id r)
                                     (WorkspacePkgResult-iface-digest r)
                                     (WorkspacePkgResult-runtime-digest r)))
                             dep-fulls))
         (own-rt-dig (WorkspacePkgResult-runtime-digest lib-res))
         (trans-rt-dig
          (if (null? extra-rt-digs)
            own-rt-dig
            (hex-encode
             (cas-sha256-bytes
              (string->utf8
               (call-with-output-string
                (lambda (p) (write (list own-rt-dig extra-rt-digs) p))))))))
         (exes (WorkspacePackage-exe-specs pkg)))
    (if (null? exes)
      (WorkspacePkgResult pkg-id
                          (WorkspacePkgResult-iface-digest lib-res)
                          trans-rt-dig
                          (WorkspacePkgResult-mod-results lib-res)
                          '()
                          #f)
      (let* ((bindir (or (WorkspacePackage-bindir pkg) (WorkspaceGraph-bindir wg)))
             (exe-results (compiler-graph-build-exes! cg exes
                                                      bindir: bindir
                                                      optimized?: (WorkspacePackage-build-opt? pkg)
                                                      release?: (WorkspacePackage-release? pkg)
                                                      debug?: (WorkspacePackage-debug? pkg)
                                                      extra-dep-digests: extra-rt-digs)))
        (WorkspacePkgResult pkg-id
                            (WorkspacePkgResult-iface-digest lib-res)
                            trans-rt-dig
                            (WorkspacePkgResult-mod-results lib-res)
                            exe-results
                            #f)))))

(def (wg-dispatch-rule (wg :- WorkspaceGraph) key)
  (match key
    (['pkg-lib . id]   (wg-pkg-lib-rule wg id))
    (['pkg-iface . id] (wg-pkg-iface-rule wg id))
    (['pkg-full . id]  (wg-pkg-full-rule wg id))
    (_ (error "unknown WorkspaceGraph memo key" key))))

;;;----------------------------------------------------------------------------
;;; Public API

(def (make-workspace-graph root: root
                           packages: packages
                           libdir: (libdir #f)
                           bindir: (bindir #f)
                           cas-dir: (cas-dir #f)
                           remote-cas: (remote-cas #f)
                           write-through-cas?: (write-through-cas? #f)
                           auth-token: (auth-token #f)
                           vfs: (vfs #f)
                           cas: (cas #f)
                           broker: (broker #f))
  (let* ((abs-root (vfs-canonicalize-path (path-expand root)))
         (abs-lib (vfs-canonicalize-path (path-expand (or libdir ".gerbil/lib") abs-root)))
         (abs-bin (vfs-canonicalize-path (path-expand (or bindir ".gerbil/bin") abs-root)))
         (eff-vfs (or vfs (open-snapshot-vfs)))
         (eff-cas (or cas (open-cas-store (or cas-dir
                                              (let ((e (getenv "GERBIL_CAS_DIR" #f)))
                                                (and (string? e) (fx> (string-length e) 0) e))
                                              (path-expand ".gerbil/cas" abs-root))
                                          remote: remote-cas
                                          write-through?: write-through-cas?
                                          auth-token: auth-token)))
         (eff-broker (or broker (make-resource-broker)))
         (pkg-order (map WorkspacePackage-id packages))
         (pkgs-by-id (make-hash-table-eq))
         (cgs-by-id (make-hash-table-eq))
         (tes-by-id (make-hash-table-eq))
         (last-ifaces (make-hash-table-eq)))
    (create-directory* abs-lib)
    (create-directory* (path-expand "static" abs-lib))
    (create-directory* abs-bin)
    (for-each
     (lambda (pkg)
       (let* ((id (WorkspacePackage-id pkg))
              (plib (or (WorkspacePackage-libdir pkg) abs-lib))
              (cg (make-compiler-graph
                   srcdir: (WorkspacePackage-root pkg)
                   libdir: plib
                   specs: (WorkspacePackage-module-specs pkg)
                   optimize: (WorkspacePackage-optimize? pkg)
                   debug: (WorkspacePackage-debug? pkg)
                   invoke-gsc?: #t
                   vfs: eff-vfs
                   cas: eff-cas
                   broker: eff-broker))
              (te (and (pair? (WorkspacePackage-test-specs pkg))
                       (make-hermetic-test-engine
                        specs: (WorkspacePackage-test-specs pkg)
                        srcdir: (WorkspacePackage-root pkg)
                        libdir: plib
                        compiler-graph: cg
                        vfs: eff-vfs
                        cas: eff-cas
                        broker: eff-broker))))
         (hash-put! pkgs-by-id id pkg)
         (hash-put! cgs-by-id id cg)
         (hash-put! tes-by-id id te)))
     packages)
    (let* ((wg-box (box #f))
           ;; Note: workspace memo coordinates packages asynchronously WITHOUT holding a CPU
           ;; slot while waiting on child CompilerGraphs (all real CPU work runs under eff-broker!).
           (memo (make-memo-engine
                  eff-vfs
                  (lambda (key) (wg-dispatch-rule (unbox wg-box) key))
                  digest-fn: wg-memo-digest))
           (wg (WorkspaceGraph abs-root abs-lib abs-bin
                               pkg-order pkgs-by-id cgs-by-id tes-by-id last-ifaces
                               eff-vfs eff-cas eff-broker memo
                               (make-atomic-fxbox 0)
                               (make-atomic-fxbox 0)
                               (make-mutex 'wg-mod-keys)
                               (make-hash-table-eq))))
      (set-box! wg-box wg)
;; Validate acyclicity immediately on construction (inv_CycleDetectedNoDeadlock)!
      (workspace-graph-validate! wg)
      wg)))

;; Build all packages (or `target-pkg-ids`) in parallel topological order over ONE global ResourceBroker!
(def (workspace-graph-build! (wg :- WorkspaceGraph) (target-pkg-ids #f))
  (workspace-graph-validate! wg)
  (let* ((ids (or target-pkg-ids (WorkspaceGraph-pkg-order wg)))
         (keys (map (lambda (id) (cons 'pkg-full id)) ids))
         (libdir (WorkspaceGraph-libdir wg))
         (saved-lp (load-path)))
    (unwind-protect
      (begin
        (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) saved-lp)))
        (memo-eval-batch (WorkspaceGraph-memo wg) keys))
      (set-load-path! saved-lp))))

;; Reload any ~0.scm modules whose action-key changed across epochs so pure in-process
;; cross-package tests inside a warm WorkspaceDaemon never run stale dlopen .o1 code!
(def (wg-reload-changed-runtime-modules! (wg :- WorkspaceGraph) built-results)
  (let ((libdir (WorkspaceGraph-libdir wg))
        (seen (WorkspaceGraph-mod-keys-seen wg))
        (loaded #f))
    (with-lock (WorkspaceGraph-mod-keys-mx wg)
      (lambda ()
        (for-each
         (lambda (pkg-res)
           (for-each
            (lambda (mr)
              (let* ((mid (ModuleBuildResult-mod-id mr))
                     (ak (ModuleBuildResult-action-key mr))
                     (prev (hash-get seen mid)))
                (when (and prev (not (equal? prev ak)))
                  (unless loaded (set! loaded (list-modules)))
                  (for-each
                   (lambda (rel)
                     (when (string-suffix? "~0.scm" rel)
                       (let ((modpath (substring rel 0 (fx- (string-length rel) 4))))
                         (when (assoc modpath loaded)
                           (load-scheme (path-expand rel libdir))))))
                   (ModuleBuildResult-outputs mr)))
                (hash-put! seen mid ak)))
            (WorkspacePkgResult-mod-results pkg-res)))
         built-results)))))

;; Cooperatively cancel all active package test-engine thread-groups in this workspace.
(def (workspace-graph-cancel-active! (wg :- WorkspaceGraph))
  (let ((tes (WorkspaceGraph-tes-by-id wg)))
    (for-each
     (lambda (id)
       (let ((te (hash-get tes id)))
         (when te (hermetic-test-cancel-active! te))))
     (WorkspaceGraph-pkg-order wg))))

;; Collect the transitive dependency closure (including `ids`) in declaration order.
(def (wg-transitive-closure (wg :- WorkspaceGraph) ids)
  (let ((pkgs (WorkspaceGraph-pkgs-by-id wg))
        (seen (make-hash-table-eq)))
    (def (visit id)
      (unless (hash-get seen id)
        (hash-put! seen id #t)
        (let ((p (hash-get pkgs id)))
          (when p
            (for-each visit (WorkspacePackage-deps p))))))
    (for-each visit ids)
    (filter (lambda (id) (hash-get seen id)) (WorkspaceGraph-pkg-order wg))))

;; Build dependencies and run hermetic tests across all packages (or `target-pkg-ids`)
;; IN PARALLEL over ONE global ResourceBroker, binding each package's transitive runtime digest
;; into its test CAS key (inv_CrossPkgTestKeyIncludesTransitiveRuntime)!
(def (workspace-graph-test! (wg :- WorkspaceGraph) (target-pkg-ids #f))
  (let* ((ids (or target-pkg-ids (WorkspaceGraph-pkg-order wg)))
         (all-needed (wg-transitive-closure wg ids))
         ;; Build transitive closure to obtain every upstream runtime digest AND reload
         ;; any modified upstream ~0.scm modules in-process before running pure tests!
         (built (workspace-graph-build! wg all-needed))
         (rt-by-id (make-hash-table-eq))
         (tes (WorkspaceGraph-tes-by-id wg))
         (libdir (WorkspaceGraph-libdir wg))
         (saved-lp (load-path)))
    (for-each
     (lambda (r)
       (hash-put! rt-by-id (WorkspacePkgResult-id r) (WorkspacePkgResult-runtime-digest r)))
     built)
    (wg-reload-changed-runtime-modules! wg built)
    (let* ((test-targets (filter (lambda (id) (hash-get tes id)) ids))
           (n (length test-targets))
           (slots (make-vector n '())))
      (if (fx= n 0)
        '()
        (unwind-protect
          (begin
            (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) saved-lp)))
            (if (fx= n 1)
              (let* ((id (car test-targets))
                     (te (hash-get tes id))
                     (rtd (or (hash-get rt-by-id id) "")))
                (hermetic-test-run! te extra-dep-digest: rtd))
              (begin
                (with-nursery
                 (lambda (nursery)
                   (let lp ((rest test-targets) (i 0))
                     (unless (null? rest)
                       (let* ((id (car rest))
                              (idx i)
                              (te (hash-get tes id))
                              (rtd (or (hash-get rt-by-id id) "")))
                         (nursery-spawn
                          nursery
                          (lambda ()
                            (vector-set! slots idx
                                         (hermetic-test-run! te extra-dep-digest: rtd))))
                         (lp (cdr rest) (fx+ i 1)))))))
                (apply append (vector->list slots)))))
          (set-load-path! saved-lp))))))

(def (workspace-graph-advance-epoch! (wg :- WorkspaceGraph) (dirty-paths #f))
  (when (list? dirty-paths)
    (for-each
     (lambda (p)
       (let ((abs (vfs-canonicalize-path (path-expand p (WorkspaceGraph-root wg)))))
         (when (and (string-suffix? ".ss" abs) (core-module-cached? abs))
           (core-invalidate-module! abs))))
     dirty-paths))
  (memo-engine-advance-epoch! (WorkspaceGraph-memo wg) dirty-paths))

(def (workspace-graph-stats (wg :- WorkspaceGraph))
  (let ((cutoffs 0)
        (total-compiled 0)
        (total-cas-hits 0)
        (total-obj-hits 0)
        (total-obj-misses 0))
    (for-each
     (lambda (id)
       (let ((st (memo-entry-stats (WorkspaceGraph-memo wg) (cons 'pkg-iface id))))
         (when st (set! cutoffs (fx+ cutoffs (pgetq cutoff-count: st)))))
       (let ((cgst (compiler-graph-stats (hash-get (WorkspaceGraph-cgs-by-id wg) id))))
         (set! total-compiled (fx+ total-compiled (pgetq compiled: cgst)))
         (set! total-cas-hits (fx+ total-cas-hits (pgetq cas-hits: cgst)))
         (set! total-obj-hits (fx+ total-obj-hits (pgetq exe-obj-cas-hits: cgst)))
         (set! total-obj-misses (fx+ total-obj-misses (pgetq exe-obj-cas-misses: cgst)))))
     (WorkspaceGraph-pkg-order wg))
    (list packages: (length (WorkspaceGraph-pkg-order wg))
          pkg-builds: (atomic-fxbox-ref (WorkspaceGraph-pkgs-built-box wg) (memory-order acquire))
          cross-pkg-cutoffs: cutoffs
          modules-compiled: total-compiled
          cas-hits: total-cas-hits
          exe-obj-cas-hits: total-obj-hits
          exe-obj-cas-misses: total-obj-misses
          broker: (broker-stats (WorkspaceGraph-broker wg))
          cas: (cas-stats (WorkspaceGraph-cas wg)))))

(def (workspace-graph-vfs (wg :- WorkspaceGraph)) (WorkspaceGraph-vfs wg))
(def (workspace-graph-cas (wg :- WorkspaceGraph)) (WorkspaceGraph-cas wg))
(def (workspace-graph-broker (wg :- WorkspaceGraph)) (WorkspaceGraph-broker wg))
(def (workspace-graph-memo (wg :- WorkspaceGraph)) (WorkspaceGraph-memo wg))
(def (workspace-graph-package-roots (wg :- WorkspaceGraph))
  (map (lambda (id) (WorkspacePackage-root (hash-get (WorkspaceGraph-pkgs-by-id wg) id)))
       (WorkspaceGraph-pkg-order wg)))

;;;----------------------------------------------------------------------------
;;; Zero-Config Multi-Package Monorepo Auto-Discovery
;;;   - inv_AutoDiscoveredWorkspaceAcyclicAndComplete:
;;;     Discovers every subdirectory containing `gerbil.pkg`, parses `package:` &
;;;     `depend:` plus static `defbuild-script` module/exe specs and `*-test.ss`,
;;;     wires in-workspace peer dependencies, and validates acyclicity via Kahn's
;;;     algorithm (`WorkspaceCycleError` on any cycle).

(def (wg-read-sexps-skipping-shebang path)
  (let ((has-shebang?
         (call-with-input-file path
           (lambda (p)
             (and (eqv? (read-char p) #\#)
                  (eqv? (read-char p) #\!))))))
    (call-with-input-file path
      (lambda (port)
        (when has-shebang?
          (read-line port))
        (let lp ((acc '()))
          (let ((form (read port)))
            (if (eof-object? form)
              (reverse acc)
              (lp (cons form acc)))))))))

(def (wg-discover-files-under root pred)
  (let ((acc '()))
    (def (walk dir rel-prefix)
      (when (file-exists? dir)
        (for-each
         (lambda (name)
           (unless (or (string=? name ".")
                       (string=? name "..")
                       (string-prefix? "." name))
             (let ((p (vfs-canonicalize-path (path-expand name dir)))
                   (rel (if (string=? rel-prefix "") name (string-append rel-prefix "/" name))))
               (when (file-exists? p)
                 (case (file-info-type (file-info p #f))
                   ((directory) (walk p rel))
                   ((regular)
                    (when (pred name rel p)
                      (set! acc (cons (cons rel p) acc)))))))))
         (directory-files dir))))
    (walk root "")
    (list-sort (lambda (a b) (string<? (car a) (car b))) acc)))

(def (wg-module-spec? sp)
  (or (string? sp)
      (and (pair? sp) (eq? (car sp) gxc:) (pair? (cdr sp)) (string? (cadr sp)))))

(def (wg-exe-spec? sp)
  (and (pair? sp)
       (memq (car sp) '(exe: optimized-exe: static-exe: optimized-static-exe:))
       (pair? (cdr sp))
       (string? (cadr sp))))

;; Statically inspect `build.ss` for a literal `(defbuild-script '(...) keys ...)`.
;; Returns `(values mod-specs exe-specs keys pure-static?)` where `pure-static?` is `#t`
;; ONLY when `build.ss` contains a standard literal `defbuild-script` with ZERO custom
;; non-module/non-exe build steps (safe for zero-subprocess in-process WorkspaceGraph execution!).
(def (workspace-parse-build-script-static pkg-dir)
  (let ((bs (path-expand "build.ss" pkg-dir)))
    (if (not (file-exists? bs))
      (values #f '() '() #f)
      (let ((forms (with-catch (lambda (_) '()) (lambda () (wg-read-sexps-skipping-shebang bs)))))
        (let lp ((rest forms) (other-top 0) (found #f))
          (if (null? rest)
            (if found
              (let* ((specs (car found))
                     (keys (cdr found))
                     (mods (filter wg-module-spec? specs))
                     (exes (filter wg-exe-spec? specs))
                     (all-known? (fx= (fx+ (length mods) (length exes)) (length specs))))
                (values mods exes keys (and all-known? (fx= other-top 0))))
              (values #f '() '() #f))
            (match (car rest)
              (['import . _] (lp (cdr rest) other-top found))
              (['defbuild-script ['quote (? list? specs)] . keys]
               (lp (cdr rest) other-top (cons specs keys)))
              (['defbuild-script (? (lambda (s) (and (list? s) (or (null? s) (wg-module-spec? (car s)) (wg-exe-spec? (car s))))) specs) . keys]
               (lp (cdr rest) other-top (cons specs keys)))
              (_ (lp (cdr rest) (fx+ other-top 1) found)))))))))

(def (wg-parse-build-script-static pkg-dir)
  (let-values (((mods exes keys _pure?) (workspace-parse-build-script-static pkg-dir)))
    (values mods exes keys)))

(def (wg-normalize-dep-name d)
  (cond
   ((symbol? d) (symbol->string d))
   ((string? d) d)
   (else #f)))

;; Scan `root-dir` (or explicit `dirs:`) for Gerbil packages (`gerbil.pkg`),
;; wire in-workspace `depend:` edges, and return a list of `WorkspacePackage` structs.
(def (workspace-discover-packages root-dir dirs: (dirs #f))
  (let* ((abs-root (vfs-canonicalize-path (path-expand root-dir)))
         (cand-dirs
          (if (list? dirs)
            (map (lambda (d) (vfs-canonicalize-path (path-expand d abs-root))) dirs)
            (let ((subs (if (file-exists? abs-root) (directory-files abs-root) '())))
              (filter
               (lambda (p)
                 (and (file-exists? p)
                      (eq? (file-info-type (file-info p #f)) 'directory)
                      (file-exists? (path-expand "gerbil.pkg" p))))
               (map (lambda (nm) (vfs-canonicalize-path (path-expand nm abs-root)))
                    (list-sort string<?
                               (filter (lambda (nm)
                                         (not (or (string=? nm ".")
                                                  (string=? nm "..")
                                                  (string-prefix? "." nm))))
                                       subs)))))))
         (raw-pkgs '())
         (name->id (make-hash-table-string)))
    ;; Pass 1: Read gerbil.pkg + build.ss + *-test.ss for every discovered package.
    (for-each
     (lambda (pdir)
       (let ((pkg-file (path-expand "gerbil.pkg" pdir)))
         (when (file-exists? pkg-file)
           (let* ((plist (call-with-input-file pkg-file read))
                  (plist (if (list? plist) plist '()))
                  (base-nm (path-strip-directory pdir))
                  (raw-pkg (pgetq package: plist))
                  (pkg-id (cond
                           ((symbol? raw-pkg) raw-pkg)
                           ((string? raw-pkg) (string->symbol raw-pkg))
                           (else (string->symbol base-nm))))
                  (raw-deps (let ((d (pgetq depend: plist)))
                              (if (list? d) d '())))
                  (test-files (wg-discover-files-under
                               pdir
                               (lambda (name _rel _p) (string-suffix? "-test.ss" name))))
                  (test-specs (map (lambda (pair)
                                     (let ((fp (cdr pair)))
                                       (make-test-spec
                                        (string->symbol (path-strip-extension (path-strip-directory fp)))
                                        file: fp srcdir: pdir)))
                                   test-files)))
             (let-values (((mods exes keys) (wg-parse-build-script-static pdir)))
               (let* ((eff-mods
                       (or mods
                           (map (lambda (pair) (path-strip-extension (car pair)))
                                (wg-discover-files-under
                                 pdir
                                 (lambda (name _rel _p)
                                   (and (string-suffix? ".ss" name)
                                        (not (string=? name "build.ss"))
                                        (not (string-suffix? "-test.ss" name))))))))
                      (opt? (if (memq optimize: keys) (and (pgetq optimize: keys) #t) #t))
                      (bopt? (and (pgetq build-optimized: keys) #t))
                      (dbg? (and (pgetq debug: keys) #t))
                      (rel? (and (pgetq release: keys) #t)))
                 (hash-put! name->id (symbol->string pkg-id) pkg-id)
                 (hash-put! name->id base-nm pkg-id)
                 (set! raw-pkgs
                   (cons (vector pkg-id pdir raw-deps eff-mods exes test-specs opt? bopt? dbg? rel?)
                         raw-pkgs))))))))
     cand-dirs)
    ;; Pass 2: Resolve in-workspace `depend:` entries to peer package IDs.
    (map
     (lambda (rec)
       (let* ((pkg-id (vector-ref rec 0))
              (pdir (vector-ref rec 1))
              (raw-deps (vector-ref rec 2))
              (seen (make-hash-table-eq))
              (deps '()))
         (for-each
          (lambda (d)
            (let ((ds (wg-normalize-dep-name d)))
              (when ds
                (let ((target (or (hash-get name->id ds)
                                  (hash-get name->id (path-strip-directory ds)))))
                  (when (and target (not (hash-get seen target)))
                    (hash-put! seen target #t)
                    (set! deps (cons target deps)))))))
          raw-deps)
         (make-workspace-package
          id: pkg-id
          root: pdir
          deps: (reverse deps)
          module-specs: (vector-ref rec 3)
          exe-specs: (vector-ref rec 4)
          test-specs: (vector-ref rec 5)
          optimize: (vector-ref rec 6)
          build-optimized: (vector-ref rec 7)
          debug: (vector-ref rec 8)
          release: (vector-ref rec 9))))
     (reverse raw-pkgs))))

;; Zero-config monorepo loader: discovers all Gerbil packages under `root`, constructs
;; a single shared VFS/CAS/Broker WorkspaceGraph, and validates acyclicity immediately!
(def (open-discovered-workspace root: root
                                dirs: (dirs #f)
                                libdir: (libdir #f)
                                bindir: (bindir #f)
                                cas-dir: (cas-dir #f)
                                remote-cas: (remote-cas #f)
                                write-through-cas?: (write-through-cas? #f)
                                auth-token: (auth-token #f)
                                vfs: (vfs #f)
                                cas: (cas #f)
                                broker: (broker #f))
  (let* ((abs-root (vfs-canonicalize-path (path-expand root)))
         (pkgs (workspace-discover-packages abs-root dirs: dirs)))
    (make-workspace-graph
     root: abs-root
     packages: pkgs
     libdir: libdir
     bindir: bindir
     cas-dir: cas-dir
     remote-cas: remote-cas
     write-through-cas?: write-through-cas?
     auth-token: auth-token
     vfs: vfs
     cas: cas
     broker: broker)))
