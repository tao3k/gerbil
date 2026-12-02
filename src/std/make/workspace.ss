;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B8_WorkspaceGraph: Multi-Package Parallel DAG & Cross-Package Early Cutoff over B1-B6
;;;   - ONE shared B1_SnapshotVFS           (:std/make/vfs)
;;;   - ONE shared B3_ContentAddressedStore (:std/make/cas)
;;;   - ONE shared B4_SMPResourceBroker     (:std/make/broker)  -- zero P x C oversubscription!
;;;   - Per-package B5_MultiPhaseCompilerGraph + B6_HermeticTestEngine orchestrated via B2 Memo!
;;;
;;; Implements Model 40 (workspace_pkg_dag_and_exe_cas.qnt):
;;;   - inv_PkgDepsCompletedBeforeBuild:                Upstream dep packages finish before dependents
;;;   - inv_CycleDetectedNoDeadlock:                    Kahn's topo validation rejects cycles up front
;;;   - inv_CrossPkgEarlyCutoffSound:                   Library dependents cut off on upstream pkg-iface
;;;                                                     digest; interface/macro edits rebuild dependents
;;;   - inv_ExeCasKeyIncludesTransitiveRuntimeAndFlags: Executables incorporate upstream pkg-runtime digests
;;;   - inv_GlobalBrokerBudgetRespectedAcrossPkgs:      All concurrent packages share ONE global B4 Broker
;;;   - inv_FailedPkgBlocksDependentsNoPartialPublish:  Failed upstream package blocks all dependents

(import :gerbil/expander
        :std/crypto/digest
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
        :std/sync/atomic)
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
  workspace-graph-advance-epoch!
  workspace-graph-stats
  workspace-graph-vfs
  workspace-graph-cas
  workspace-graph-broker
  workspace-graph-memo
  workspace-graph-package-roots)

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
   broker         ; SINGLE shared SMPResourceBroker (Model 40 inv_GlobalBrokerBudgetRespectedAcrossPkgs!)
   memo           ; workspace-level MemoEngine orchestrating cross-pkg DAG & Early Cutoff
   pkgs-built-box ; atomic-fxbox count of actual package builds executed
   cutoffs-box)   ; atomic-fxbox count of cross-package Early Cutoffs
  final: #t)

;;;----------------------------------------------------------------------------
;;; Deterministic Acyclicity & Topological Layer Validation (Kahn's Algorithm)

;; Validates that all referenced deps exist and that the package graph is a DAG.
;; Raises `WorkspaceCycleError` on any cycle (Model 40 inv_CycleDetectedNoDeadlock).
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
;;; Memo Rules: Cross-Package DAG + Early Cutoff Firewall (Model 40)

(def (wg-memo-digest val)
  (cond
   ((WorkspacePkgResult? val)
    (string-append (WorkspacePkgResult-iface-digest val) ":" (WorkspacePkgResult-runtime-digest val)))
   ((string? val) val)
   (else
    (hex-encode (sha256 (string->utf8 (call-with-output-string (lambda (p) (write val p)))))))))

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
           ;; Build this package's modules via its B5 CompilerGraph (sharing global VFS/CAS/Broker!)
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
;; (Model 40 inv_ExeCasKeyIncludesTransitiveRuntimeAndFlags)!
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
             (sha256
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
                           vfs: (vfs #f)
                           cas: (cas #f)
                           broker: (broker #f))
  (let* ((abs-root (vfs-canonicalize-path (path-expand root)))
         (abs-lib (vfs-canonicalize-path (path-expand (or libdir ".gerbil/lib") abs-root)))
         (abs-bin (vfs-canonicalize-path (path-expand (or bindir ".gerbil/bin") abs-root)))
         (eff-vfs (or vfs (open-snapshot-vfs)))
         (eff-cas (or cas (open-cas-store (or cas-dir (path-expand ".gerbil/cache/cas" abs-root)))))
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
                               (make-atomic-fxbox 0))))
      (set-box! wg-box wg)
      ;; Validate acyclicity immediately on construction (Model 40 inv_CycleDetectedNoDeadlock)!
      (workspace-graph-validate! wg)
      wg)))

;; Build all packages (or `target-pkg-ids`) in parallel topological order over ONE global B4 Broker!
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

;; Build dependencies and run hermetic tests across all packages (or `target-pkg-ids`) in parallel!
(def (workspace-graph-test! (wg :- WorkspaceGraph) (target-pkg-ids #f))
  (workspace-graph-build! wg target-pkg-ids)
  (let* ((ids (or target-pkg-ids (WorkspaceGraph-pkg-order wg)))
         (tes (WorkspaceGraph-tes-by-id wg))
         (libdir (WorkspaceGraph-libdir wg))
         (saved-lp (load-path)))
    (unwind-protect
      (begin
        (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) saved-lp)))
        (apply append
               (map (lambda (id)
                      (let ((te (hash-get tes id)))
                        (if te (hermetic-test-run! te) '())))
                    ids)))
      (set-load-path! saved-lp))))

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
        (total-cas-hits 0))
    (for-each
     (lambda (id)
       (let ((st (memo-entry-stats (WorkspaceGraph-memo wg) (cons 'pkg-iface id))))
         (when st (set! cutoffs (fx+ cutoffs (pgetq cutoff-count: st)))))
       (let ((cgst (compiler-graph-stats (hash-get (WorkspaceGraph-cgs-by-id wg) id))))
         (set! total-compiled (fx+ total-compiled (pgetq compiled: cgst)))
         (set! total-cas-hits (fx+ total-cas-hits (pgetq cas-hits: cgst)))))
     (WorkspaceGraph-pkg-order wg))
    (list packages: (length (WorkspaceGraph-pkg-order wg))
          pkg-builds: (atomic-fxbox-ref (WorkspaceGraph-pkgs-built-box wg) (memory-order acquire))
          cross-pkg-cutoffs: cutoffs
          modules-compiled: total-compiled
          cas-hits: total-cas-hits
          broker: (broker-stats (WorkspaceGraph-broker wg))
          cas: (cas-stats (WorkspaceGraph-cas wg)))))

(def (workspace-graph-vfs (wg :- WorkspaceGraph)) (WorkspaceGraph-vfs wg))
(def (workspace-graph-cas (wg :- WorkspaceGraph)) (WorkspaceGraph-cas wg))
(def (workspace-graph-broker (wg :- WorkspaceGraph)) (WorkspaceGraph-broker wg))
(def (workspace-graph-memo (wg :- WorkspaceGraph)) (WorkspaceGraph-memo wg))
(def (workspace-graph-package-roots (wg :- WorkspaceGraph))
  (map (lambda (id) (WorkspacePackage-root (hash-get (WorkspaceGraph-pkgs-by-id wg) id)))
       (WorkspaceGraph-pkg-order wg)))
