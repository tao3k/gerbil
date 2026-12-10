;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Multi-Phase Gerbil Compiler Graph over SnapshotVFS, MemoEngine, CasStore, and ResourceBroker
;;;   - SnapshotVFS         (:std/make/vfs)    epoch-stamped content digests & includes
;;;   - EffectMemoEngine    (:std/make/memo)   direct-style Memo + parallel memo-need-all + Early Cutoff
;;;   - ContentAddressedStore (:std/make/cas)  Merkle ActionManifest + APFS clonefile zero-copy hits
;;;   - SMPResourceBroker   (:std/make/broker) single global CPU budget + Capacity Delegation
;;;
;;; Implements (compiler_graph_cas_cutoff.qnt):
;;;   - inv_NoStaleMacroCasHit:       Separates interface-digest (.ssi/.ssxi.ss) from
;;;                                   macro-digest (.ssi/.ssxi.ss + ~1.scm/~2.scm...)
;;;   - inv_NoAbiMismatchCasHit:      Binds gerbil-version, system-type, target, optimize,
;;;                                   debug, invoke-gsc, and gsc-options into every Merkle key
;;;   - inv_MaterializedBeforeUnblock: CAS hits finish atomic clonefile+rename into libdir
;;;                                   BEFORE returning ModuleBuildResult to consumers
;;;   - inv_NoStaleIncludeCasHit:     Recursively observes static (include ...) & extra-inputs
;;;   - inv_NoWrongMacroCutoff:       phi>=1 macro edits change macro-digest & re-expand consumers
;;;   - inv_NoPartialManifestPublish: Runs compile-module synchronously (parallel: #f inside
;;;                                   broker-managed concurrency) so all .ssi/.ssxi/~*.o1 complete
;;;                                   BEFORE atomic CAS manifest publication

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-build-cores
                 available-perf-cores
                 execute-pending-compile-jobs!
                 abort-pending-compile-jobs!
                 current-compile-canonical-object?
                 current-rt-cutoff-provenance-hook
                 parse-any-compiled-object-filename
                 has-higher-compiled-object?
                 delete-all-compiled-objects!
                 module-commit-lock-path
                 with-module-commit-lock!)
        :gerbil/expander
        (only-in :gerbil/runtime/init gerbil-load-expander! load-scheme)
        :std/encoding/hex
        :std/error
        :std/list/plist
        :std/make/vfs
        :std/make/memo
        :std/make/cas
        :std/make/broker
        (only-in :std/make/build/prepare
                 bs-prune-orphaned-entries!
                 bs-save-owned-entries!)
        :std/misc/ports
        :std/os/pid
        :std/string/path
        :std/sync/atomic)
(export
  ModuleSpec ModuleSpec?
  ModuleBuildResult ModuleBuildResult?
  ModuleBuildResult-mod-id
  ModuleBuildResult-action-key
  ModuleBuildResult-interface-digest
  ModuleBuildResult-macro-digest
  ModuleBuildResult-has-macro?
  ModuleBuildResult-source-path
  ModuleBuildResult-cas-hit?
  ModuleBuildResult-outputs
  ExeBuildResult ExeBuildResult?
  ExeBuildResult-mod-name
  ExeBuildResult-bin-path
  ExeBuildResult-action-key
  ExeBuildResult-cas-hit?
  CompilerGraph CompilerGraph?
  make-compiler-graph
  compiler-graph-build!
  compiler-graph-build-exes!
  compiler-graph-pkg-digests
  compiler-graph-advance-epoch!
  compiler-graph-stats
  compiler-graph-vfs
  compiler-graph-cas
  compiler-graph-broker
  compiler-graph-memo
  compiler-graph-srcdir
  compiler-graph-libdir
  compiler-graph-module-src-path
  compiler-graph-src-path->mod-id)

;;;----------------------------------------------------------------------------
;;; Data Structures

(defstruct ModuleSpec
  (mod-name       ; string, e.g. "foo/bar"
   mod-id         ; symbol, e.g. 'pkg/foo/bar
   src-path       ; absolute canonical .ss path
   extra-inputs   ; list of absolute canonical extra-input paths
   gsc-options)   ; list of string gsc options
  final: #t)

(defstruct ModuleBuildResult
  (mod-id
   action-key
   interface-digest ; SHA-256 of (.ssi, .ssxi.ss)
   macro-digest     ; SHA-256 of (.ssi, .ssxi.ss, all ~k.scm for k >= 1)
   has-macro?       ; boolean: #t if module emitted any ~k.scm (k >= 1)
   source-path
   cas-hit?
   outputs)         ; list of relative paths materialized in libdir
  final: #t)

;; Internal pipelined Phase-1 (frontend) result: unblocks downstream runtime consumers
;; immediately after .ssi/.ssxi.ss emission (and macro consumers after ~1.o1),
;; while runtime ~0.scm/.scm native gsc jobs execute in a single flat parallel wave!
(defstruct FrontendBuildResult
  (mod-id
   action-key
   interface-digest
   macro-digest
   has-macro?
   source-path
   cas-hit?
   out-rels
   backend-jobs)    ; vector of runtime (phi? = #f) native gsc jobs
  final: #t)

(defstruct CompilerGraph
  (srcdir
   libdir
   prefix         ; string or #f
   libdir-prefix  ; libdir or libdir/prefix
   target         ; symbol, default 'C
   optimize?      ; boolean
   debug?         ; boolean
   invoke-gsc?    ; boolean
   fast-runtime?  ; boolean (Zero-C pure-Scheme Dev Tier)
   gsc-options    ; global gsc options list
   abi-sig        ; deterministic compiler ABI & flag signature string
   specs-by-id    ; eq? hash-table: mod-id -> ModuleSpec
   specs-by-src   ; equal? hash-table: canonical src-path -> mod-id
   spec-ids       ; ordered list of all mod-ids
   vfs            ; SnapshotVFS
   cas            ; CasStore
   broker         ; SMPResourceBroker
   memo           ; MemoEngine
   lease-box      ; box holding active batch CasLease during compiler-graph-build!
   compiled-box       ; atomic-fxbox
   cas-hits-box       ; atomic-fxbox
   mat-files-box      ; atomic-fxbox
   exe-obj-hits-box; atomic-fxbox (per-object.c/.o CAS hits)
   exe-obj-misses-box); atomic-fxbox (per-object.c/.o CAS misses)
  final: #t)

;;;----------------------------------------------------------------------------
;;; Helpers: Package Prefix, ABI Signature, Header/Include Scanner

(def (cg-read-package-prefix srcdir)
  (let ((pkg-file (path-expand "gerbil.pkg" srcdir)))
    (if (file-exists? pkg-file)
      (let ((plist (with-catch (lambda (e)
                                 (if (no-such-file-or-directory-exception? e) #f (raise e)))
                     (lambda () (call-with-input-file pkg-file read)))))
        (and (list? plist)
             (let ((pkg (pgetq package: plist)))
               (and (symbol? pkg) (symbol->string pkg)))))
      #f)))

(def (cg-prefix/ prefix mod)
  (if (and prefix (> (string-length prefix) 0))
    (string-append prefix "/" mod)
    mod))

(def (cg-compiler-abi-sig target optimize? debug? invoke-gsc? fast-runtime? gsc-options)
  (hex-encode
   (cas-sha256-bytes
    (string->utf8
     (object->string
      (list 'gerbil-compiler-graph-v2
            (gerbil-version-string)
            (system-type-string)
            target
            (and optimize? #t)
            (and debug? #t)
            (and invoke-gsc? #t)
            (and fast-runtime? #t)
            gsc-options))))))

(def (cg-parse-spec raw-spec srcdir prefix)
  (let* ((mod-name
          (cond
           ((string? raw-spec) raw-spec)
           ((and (pair? raw-spec) (eq? (car raw-spec) gxc:) (pair? (cdr raw-spec)) (string? (cadr raw-spec)))
            (cadr raw-spec))
           (else
            (raise-bad-argument make-compiler-graph "string or (gxc: name ...)" raw-spec))))
         (rest (if (pair? raw-spec) (cddr raw-spec) '()))
         (plist (if (and (pair? rest) (pair? (car rest)) (keyword? (caar rest))) (car rest) '()))
         (gsc-opts (if (pair? plist) (cdr rest) rest))
         (raw-extras (or (pgetq extra-inputs: plist) '()))
         (src-path (vfs-canonicalize-path (path-expand (path-default-extension mod-name ".ss") srcdir)))
         (extra-paths (map (lambda (p) (vfs-canonicalize-path (path-expand p srcdir))) raw-extras))
         (mod-id (string->symbol (cg-prefix/ prefix mod-name))))
    (ModuleSpec mod-name mod-id src-path extra-paths gsc-opts)))

;; Parse a module's header forms for in-package dependencies (with phase tag: 0 or 1)
;; and recursively collect all static `(include "...")` file paths.
;; Returns `(values dep-pairs include-paths)` where dep-pairs is a deduped list of `(dep-id . phi)`.
(def (cg-scan-module-deps-and-includes src-path specs-by-id specs-by-src)
  (let ((dep-phases (make-hash-table-eq)) ; dep-id -> max phi (0 or 1)
        (visited-files (make-hash-table))
        (includes '()))
    (def (record-dep! id phi)
      (when (hash-get specs-by-id id)
        (let ((prev (hash-get dep-phases id)))
          (when (or (not prev) (fx> phi prev))
            (hash-put! dep-phases id phi)))))
    (def (resolve-rel-path rel-str base-dir phi)
      (let* ((abs (vfs-canonicalize-path (path-expand (path-default-extension rel-str ".ss") base-dir)))
             (id (hash-get specs-by-src abs)))
        (when id
          (record-dep! id phi))))
    (def (join-group-spec prefix sub)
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
    (def (resolve-import-spec spec base-dir phi)
      (cond
       ((symbol? spec)
        (let ((s (symbol->string spec)))
          (cond
           ((and (fx> (string-length s) 1) (char=? (string-ref s 0) #\:))
            (let ((id (string->symbol (substring s 1 (string-length s)))))
              (record-dep! id phi)))
           ((or (string-prefix? "./" s) (string-prefix? "../" s))
            (resolve-rel-path s base-dir phi)))))
       ((string? spec)
        (resolve-rel-path spec base-dir phi))
       ((pair? spec)
        (case (car spec)
          ((for-syntax for-template)
           (for-each (lambda (sub) (resolve-import-spec sub base-dir 1)) (cdr spec)))
          ((phi:)
           (when (and (pair? (cdr spec)) (integer? (cadr spec)))
             (let ((next-phi (if (fx> (cadr spec) 0) 1 phi)))
               (for-each (lambda (sub) (resolve-import-spec sub base-dir next-phi)) (cddr spec)))))
          ((in: only-in except-in rename-in prefix-in)
           (when (pair? (cdr spec))
             (resolve-import-spec (cadr spec) base-dir phi)))
          ((group-in)
           (when (and (pair? (cdr spec)) (pair? (cddr spec)))
             (let ((prefix (cadr spec)))
               (for-each
                (lambda (sub)
                  (let ((joined (join-group-spec prefix sub)))
                    (when joined
                      (resolve-import-spec joined base-dir phi))))
                (cddr spec)))))
          (else
           (for-each (lambda (sub) (resolve-import-spec sub base-dir phi)) spec))))))
    (def (scan-file! fpath primary?)
      (unless (hash-get visited-files fpath)
        (hash-put! visited-files fpath #t)
        (let ((dir (path-directory fpath)))
          (def (walk form)
            (when (pair? form)
              (case (car form)
                ((import)
                 (for-each (lambda (sp) (resolve-import-spec sp dir 0)) (cdr form)))
                ((include %#include)
                 (when (and (pair? (cdr form)) (string? (cadr form)))
                   (let ((inc (vfs-canonicalize-path (path-expand (cadr form) dir))))
                     (set! includes (cons inc includes))
                     (when (file-exists? inc)
                       (scan-file! inc #f)))))
                ((begin %#begin begin-syntax %#begin-syntax)
                 (for-each walk (cdr form)))
                ((module %#module)
                 (when (pair? (cdr form))
                   (for-each walk (cddr form))))
                ((cond-expand %#cond-expand)
                 (for-each
                  (lambda (clause)
                    (when (pair? clause) (for-each walk (cdr clause))))
                  (cdr form))))))
          (call-with-input-file fpath
            (lambda (port)
              ;; Check optional #lang :<reader> line
              (let skip-ws ()
                (let ((c (peek-char port)))
                  (cond
                   ((eof-object? c) #!void)
                   ((char-whitespace? c) (read-char port) (skip-ws))
                   ((char=? c #\;) (read-line port) (skip-ws))
                   ((char=? c #\#)
                    (let ((line (read-line port)))
                      (when (and (string? line) (string-prefix? "#lang" line))
                        (let* ((rest (substring line 5 (string-length line)))
                               (sym (call-with-input-string rest read)))
                          (when (symbol? sym)
                            (resolve-import-spec sym dir 1))))))
                   (else #!void))))
              (let loop ()
                (let ((form (read port)))
                  (unless (eof-object? form)
                    (cond
                     ((eq? form prelude:)
                      (let ((pre (read port)))
                        (when (or (symbol? pre) (string? pre))
                          (resolve-import-spec pre dir 1)))
                      (loop))
                     ((or (eq? form package:) (eq? form namespace:))
                      (read port)
                      (loop))
                     (else
                      (walk form)
                      (loop)))))))))))
    (scan-file! src-path #t)
    (let* ((dep-list (list-sort (lambda (a b) (string<? (symbol->string (car a))
                                                        (symbol->string (car b))))
                                (hash->list dep-phases)))
           (inc-list (list-sort string<? includes)))
      (values dep-list inc-list))))

;;;----------------------------------------------------------------------------
;;; Deterministic Output Collection & Phase Digests

(def (cg-static-rel-path (cg :- CompilerGraph) (sp :- ModuleSpec))
  (let* ((full (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
         (mangled (string-join (string-split full #\/) "__")))
    (string-append "static/" mangled ".scm")))

(def (cg-module-owned-filename? fname stem)
  (or (string=? fname (string-append stem ".ssi"))
      (string=? fname (string-append stem ".ssib"))
      (string=? fname (string-append stem ".ssxi.ss"))
      (string=? fname (string-append stem ".ssxi.ssb"))
      (string=? fname (string-append stem ".scm"))
      (and (string-prefix? (string-append stem "~") fname)
           (not (string-suffix? ".tmp" fname))
           (not (string-suffix? ".o1tmp" fname)))
      (let-values (((s n) (parse-any-compiled-object-filename fname)))
        (and n (string=? s stem)))))

;; Reconcile `mod-dir` (and `static/<mangled>.scm`) for module `sp` against
;; `expected-rels` (hash-table-string of rel-paths in the authoritative manifest).
;; Deletes any stale `.o2+`, gap-orphaned `.oN`, obsolete macro phase `~k.*`,
;; or standalone `.o1` shadowing Zero-C `.scm` that is NOT in `expected-rels`.
(def (cg-reconcile-module-dir! (cg :- CompilerGraph) (sp :- ModuleSpec) expected-rels)
  (let* ((libdir (CompilerGraph-libdir cg))
         (mod-rel-base (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
         (abs-base (path-expand mod-rel-base libdir))
         (mod-dir (path-directory abs-base))
         (stem (path-strip-directory abs-base))
         (rel-dir (let ((d (path-directory mod-rel-base)))
                    (if (or (string=? d "") (string=? d ".")) "" d))))
    (when (file-exists? mod-dir)
      (for-each
       (lambda (fname)
         (when (cg-module-owned-filename? fname stem)
           (let ((rel (if (string=? rel-dir "")
                        fname
                        (if (char=? (string-ref rel-dir (fx- (string-length rel-dir) 1)) #\/)
                          (string-append rel-dir fname)
                          (string-append rel-dir "/" fname)))))
             (unless (hash-get expected-rels rel)
               (let ((abs (path-expand rel libdir)))
                 (with-catch void (lambda () (when (file-exists? abs) (delete-file abs)))))))))
       (with-catch (lambda (_) '()) (lambda () (directory-files mod-dir)))))
    (let ((st-rel (cg-static-rel-path cg sp)))
      (unless (hash-get expected-rels st-rel)
        (let ((st-abs (path-expand st-rel libdir)))
          (with-catch void (lambda () (when (file-exists? st-abs) (delete-file st-abs)))))))))

;; Pre-compile calibration (CAS Miss): if ANY `.o2+` exists for `stem` or any
;; `stem~*` phase (tainted directory!), purge ALL `.o<digits>` for that tainted
;; stem (including `.o1`!) so a stale `.o1` can never fool `rt-cutoff?`.
;; Clean stems (at most `.o1`, no `.o2+`) are preserved so provenance-verified
;; `rt-cutoff?` stays 100% incremental.
(def (cg-pre-compile-calibrate! (cg :- CompilerGraph) (sp :- ModuleSpec))
  (let* ((libdir (CompilerGraph-libdir cg))
         (mod-rel-base (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
         (abs-base (path-expand mod-rel-base libdir))
         (mod-dir (path-directory abs-base))
         (stem (path-strip-directory abs-base)))
    (when (file-exists? mod-dir)
      (with-module-commit-lock! (module-commit-lock-path abs-base)
        (lambda ()
          (let ((tainted (make-hash-table-string)))
            (for-each
             (lambda (fname)
               (when (cg-module-owned-filename? fname stem)
                 (let-values (((s n) (parse-any-compiled-object-filename fname)))
                   (when (and n (fx>= n 2))
                     (hash-put! tainted s #t)))))
             (with-catch (lambda (_) '()) (lambda () (directory-files mod-dir))))
            (hash-for-each
             (lambda (s _v)
               (delete-all-compiled-objects! (path-expand s mod-dir) #f))
             tainted)))))))

;; Prune any stale `stem~<k>.*` phase files not emitted by the current compilation
;; (e.g. when a module removed `begin-syntax` and no longer emits `~1.scm`).
(def (cg-prune-obsolete-phases! (cg :- CompilerGraph) (sp :- ModuleSpec) emitted-abs-list)
  (when (pair? emitted-abs-list)
    (let* ((libdir (CompilerGraph-libdir cg))
           (mod-rel-base (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
           (abs-base (path-expand mod-rel-base libdir))
           (mod-dir (path-directory abs-base))
           (stem (path-strip-directory abs-base))
           (tilde-pfx (string-append stem "~"))
           (live-phase-stems (make-hash-table-string)))
      (for-each
       (lambda (p)
         (when (and (string? p) (string-suffix? ".scm" p))
           (let ((base (path-strip-extension (path-strip-directory p))))
             (when (string-prefix? tilde-pfx base)
               (hash-put! live-phase-stems base #t)))))
       emitted-abs-list)
      (when (file-exists? mod-dir)
        (with-module-commit-lock! (module-commit-lock-path abs-base)
          (lambda ()
            (for-each
             (lambda (fname)
               (when (and (string-prefix? tilde-pfx fname)
                          (not (string-suffix? ".tmp" fname))
                          (not (string-suffix? ".o1tmp" fname)))
                 (let-values (((obj-s obj-n) (parse-any-compiled-object-filename fname)))
                   (let ((phase-stem (cond
                                      (obj-n obj-s)
                                      ((string-suffix? ".scm" fname)
                                       (path-strip-extension fname))
                                      (else #f))))
                     (when (and phase-stem (not (hash-get live-phase-stems phase-stem)))
                       (let ((full (path-expand fname mod-dir)))
                         (with-catch void (lambda () (when (file-exists? full) (delete-file full))))))))))
             (with-catch (lambda (_) '()) (lambda () (directory-files mod-dir))))))))))

(def (cg-record-outputs-o1-provenance! cas libdir rel-list)
  (for-each
   (lambda (rel)
     (let ((base (path-strip-directory rel)))
       (let-values (((stem n) (parse-any-compiled-object-filename base)))
         (when (and n (fx= n 1))
           (let* ((o1-abs (path-expand rel libdir))
                  (scm-abs (path-expand (string-append stem ".scm") (path-directory o1-abs))))
             (when (and (file-exists? o1-abs) (file-exists? scm-abs))
               (cas-record-o1-provenance! cas scm-abs o1-abs)))))))
   rel-list))

;; Collect all files emitted by compile-module for `sp` relative to `libdir`.
;; Returns sorted list of `(rel-path . abs-path)`.
(def (cg-collect-module-outputs (cg :- CompilerGraph) (sp :- ModuleSpec))
  (let* ((libdir (CompilerGraph-libdir cg))
         (mod-rel-base (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
         (abs-base (path-expand mod-rel-base libdir))
         (mod-dir (path-directory abs-base))
         (stem (path-strip-directory abs-base))
         (rel-dir (let ((d (path-directory mod-rel-base)))
                    (if (or (string=? d "") (string=? d ".")) "" d)))
         (outputs '()))
    (def (add-if-exists! rel)
      (let ((abs (path-expand rel libdir)))
        (when (and (file-exists? abs)
                   (eq? (file-info-type (file-info abs #f)) 'regular))
          (set! outputs (cons (cons rel abs) outputs)))))
    ;; Collect all matching files in mod-dir: stem.ssi, stem.ssxi.ss, stem.scm, stem.o<N>, stem~*
    (when (file-exists? mod-dir)
      (for-each
       (lambda (fname)
         (when (cg-module-owned-filename? fname stem)
           (let ((rel (if (string=? rel-dir "")
                        fname
                        (if (char=? (string-ref rel-dir (fx- (string-length rel-dir) 1)) #\/)
                          (string-append rel-dir fname)
                          (string-append rel-dir "/" fname)))))
             (add-if-exists! rel))))
       (directory-files mod-dir)))
    ;; Collect static/<mangled>.scm if emitted
    (add-if-exists! (cg-static-rel-path cg sp))
    (list-sort (lambda (a b) (string<? (car a) (car b))) outputs)))

;; Compute deterministic `interface-digest` (.ssi + .ssxi.ss) and `macro-digest`
;; (.ssi + .ssxi.ss + all ~k.scm for k >= 1, excluding ~0 runtime body!).
;; Returns `(values interface-digest macro-digest has-macro?)`.
(def (cg-compute-phase-digests outputs)
  (let ((iface-items '())
        (macro-items '())
        (has-macro? #f))
    (for-each
     (lambda (rel-abs)
       (let* ((rel (car rel-abs))
              (abs (cdr rel-abs))
              (base (path-strip-directory rel)))
         (cond
          ((or (string-suffix? ".ssi" base)
               (string-suffix? ".ssxi.ss" base))
           (let ((h (hex-encode (cas-sha256-bytes (read-file-u8vector abs)))))
             (set! iface-items (cons (cons rel h) iface-items))
             (set! macro-items (cons (cons rel h) macro-items))))
          ((and (string-suffix? ".scm" base)
                (let ((ix (string-rindex base #\~)))
                  (and ix
                       (let* ((num-str (substring base (fx+ ix 1) (fx- (string-length base) 4)))
                              (num (string->number num-str)))
                         (and (integer? num) (fx>= num 1))))))
           (set! has-macro? #t)
           (let ((h (hex-encode (cas-sha256-bytes (read-file-u8vector abs)))))
             (set! macro-items (cons (cons rel h) macro-items)))))))
     outputs)
    (let* ((iface-sorted (list-sort (lambda (a b) (string<? (car a) (car b))) iface-items))
           (macro-sorted (list-sort (lambda (a b) (string<? (car a) (car b))) macro-items))
           (iface-dig (hex-encode (cas-sha256-bytes (string->utf8 (object->string iface-sorted)))))
           (macro-dig (hex-encode (cas-sha256-bytes (string->utf8 (object->string macro-sorted))))))
      (values iface-dig macro-dig has-macro?))))

;; Compute deterministic Merkle Action Key (ABI + flags + src + includes + extras + dep phase digests).
;; `dep-ifaces` is a list of `(vector interface-digest macro-digest has-macro?)` matching `dep-pairs`.
(def (cg-compute-action-key (cg :- CompilerGraph)
                            (sp :- ModuleSpec)
                            src-obs
                            inc-obs-list
                            extra-obs-list
                            dep-pairs
                            dep-ifaces)
  (let* ((dep-digs
          (map
           (lambda (dp iv)
             (let ((dep-id (car dp))
                   (phi (cdr dp))
                   (iface-dig (vector-ref iv 0))
                   (macro-dig (vector-ref iv 1))
                   (has-macro? (vector-ref iv 2)))
;; Sound multi-phase binding:
               ;; If consumer imports at phi>=1 OR dependency exports a compile-time macro
               ;; phase (~1.scm), bind to `macro-digest` (still immune to ~0 runtime body edits!);
               ;; otherwise bind strictly to `interface-digest` (.ssi + .ssxi.ss)!
               (list dep-id
                     phi
                     (if (or (fx>= phi 1) has-macro?)
                       macro-dig
                       iface-dig))))
           dep-pairs dep-ifaces))
         (key-form
          (list 'gerbil-module-action-v1
                (CompilerGraph-abi-sig cg)
                (ModuleSpec-mod-id sp)
                (ModuleSpec-gsc-options sp)
                (VfsObservation-digest src-obs)
                (map (lambda (o) (cons (VfsObservation-kind o) (VfsObservation-digest o))) inc-obs-list)
                (map (lambda (o) (cons (VfsObservation-kind o) (VfsObservation-digest o))) extra-obs-list)
                dep-digs)))
    (hex-encode (cas-sha256-bytes (string->utf8 (object->string key-form))))))

;;;----------------------------------------------------------------------------
;;; Two-Phase Pipelined CompilerGraph Construction & Memo Rule Resolver

;; Check if a filename is a macro phase Scheme file `<stem>~<k>.scm` for k >= 1.
(def (cg-macro-phase-scm? rel)
  (let ((base (path-strip-directory rel)))
    (and (string-suffix? ".scm" base)
         (let ((ix (string-rindex base #\~)))
           (and ix
                (let* ((num-str (substring base (fx+ ix 1) (fx- (string-length base) 4)))
                       (num (string->number num-str)))
                  (and (integer? num) (fx>= num 1))))))))

(def +cg-manifest-seq+ (make-atomic-fxbox 0))

;; Capture emitted files and native gsc jobs from `compile-module` using native
;; `:gerbil/compiler` `call-with-compilation-output` + `read-compilation-output`,
;; cleaning up the transient manifest file immediately in `unwind-protect`.
(def (cg-capture-gsc-jobs libdir thunk)
  (let* ((seq (atomic-fxbox-fetch-add! +cg-manifest-seq+ 1 (memory-order relaxed)))
         (mpath (path-expand
                 (string-append ".cg-jobs." (number->string (getpid)) "." (number->string seq))
                 libdir)))
    (unwind-protect
      (let* ((res (call-with-compilation-output mpath thunk))
             (data (read-compilation-output mpath))
             (emitted (match data
                        (['compilation-output ['files . fs] _]
                         (if (list? fs) (map car fs) '()))
                        (_ '())))
             (jobs (match data
                     (['compilation-output _ ['gsc . js]] js)
                     (_ '()))))
        (values res jobs emitted))
      (when (file-exists? mpath)
        (delete-file mpath)))))

;; Execute one captured native gsc job `(program cwd input phi? args environment)`
;; under canonical `.o1` atomic commit mode (`inv_NoShadowAfterCommit`).
(def (cg-run-gsc-job! job)
  (match job
    ([program cwd input phi? args environment]
     (parameterize ((current-directory cwd)
                    (current-compile-canonical-object? #t))
       (gsc-compile-dynamic-file program input phi? args environment)))))

;; Refresh Gerbil's in-process expander & Gambit's macro phase definitions after
;; a module is compiled or CAS-materialized into `libdir`, BEFORE unblocking
;; downstream consumers.
;;
;; Fast-path: skips `core-invalidate-module!` unless the path is actually cached in
;; `__module-registry` (zero global expander mutex contention on cold/clean builds!),
;; and only checks `(list-modules)` when `has-macro?` is true.
;; Crucial for multi-epoch in-process builds and persistent workspace daemons:
;; POSIX dlopen() caches compiled `.o1` libraries by path within a single process,
;; so if a previous epoch already loaded `<mod>~1.o1`, reloading its freshly
;; generated `<mod>~1.scm` via `load-scheme` updates Gambit's global macro bindings
;; in place so downstream consumers expand against the new macro definition!
(def (cg-refresh-inprocess-module! (cg :- CompilerGraph) (sp :- ModuleSpec) out-rels has-macro?)
  (let* ((libdir (CompilerGraph-libdir cg))
         (src-path (ModuleSpec-src-path sp))
         (mod-rel (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
         (ssi-path (path-expand (string-append mod-rel ".ssi") libdir)))
    (when (core-module-cached? src-path)
      (core-invalidate-module! src-path))
    (when (and (file-exists? ssi-path) (core-module-cached? ssi-path))
      (core-invalidate-module! ssi-path))
    (when has-macro?
      (let ((macro-rels (filter cg-macro-phase-scm? out-rels)))
        (when (pair? macro-rels)
          (let ((loaded (list-modules)))
            (for-each
             (lambda (rel)
               (let ((modpath (substring rel 0 (fx- (string-length rel) 4))))
                 (when (assoc modpath loaded)
                   (load-scheme (path-expand rel libdir)))))
             macro-rels)))))))

;; Run `thunk` with the active batch CAS lease if inside `compiler-graph-build!`,
;; otherwise acquire a scoped lease from `cas`.
(def (cg-with-active-lease (cg :- CompilerGraph) proc)
  (let ((lease (unbox (CompilerGraph-lease-box cg))))
    (if lease
      (proc lease)
      (cas-with-lease (CompilerGraph-cas cg) proc))))

;; Pipelined Phase 1: Frontend (.ssi + .ssxi.ss + ~*.scm + phi>=1 macro ~1.o1) OR full CAS hit.
(def (cg-frontend-rule (cg :- CompilerGraph) mod-id)
  (let* ((sp (or (hash-get (CompilerGraph-specs-by-id cg) mod-id)
                 (error "unknown module in compiler graph" mod-id)))
         (src-path (ModuleSpec-src-path sp))
         ;; 1. Observe primary .ss source via SnapshotVFS (tracks Memo trace!)
         (src-obs (memo-observe-path src-path)))
    (unless (eq? (VfsObservation-kind src-obs) 'file)
      (error "module source file missing" src-path))
    ;; 2. Scan module header for phase-tagged in-package deps & static (include ...) files
    (let-values (((dep-pairs inc-paths)
                  (cg-scan-module-deps-and-includes
                   src-path
                   (CompilerGraph-specs-by-id cg)
                   (CompilerGraph-specs-by-src cg))))
      ;; 3. Observe ALL static (include ...) files and extra-inputs via SnapshotVFS
      (let* ((inc-obs (map memo-observe-path inc-paths))
             (extra-obs (map memo-observe-path (ModuleSpec-extra-inputs sp)))
             ;; 4. Demand ALL in-package dependency INTERFACES IN PARALLEL via memo-need-all!
             ;;    PIPELINED: Depends on `(iface . dep-id)`, NOT `(compile . dep-id)` —
             ;;    downstream modules unblock the instant .ssi/.ssxi (and ~1.o1 for macros)
             ;;    are ready, WITHOUT waiting for upstream runtime ~0.o1 C compilation!
             (dep-iface-keys (map (lambda (dp) (cons 'iface (car dp))) dep-pairs))
             (dep-ifaces (if (null? dep-iface-keys) '() (memo-need-all dep-iface-keys)))
;; 5. Compute deterministic Merkle Action Key
             (action-key (cg-compute-action-key cg sp src-obs inc-obs extra-obs dep-pairs dep-ifaces))
             (cas (CompilerGraph-cas cg))
             (libdir (CompilerGraph-libdir cg)))
        ;; 6. Acquire per-module flock (strictly AFTER `memo-need-all` deps, so max 1 lock/thread ->
        ;;    deadlock-free!) and check ContentAddressedStore under active lease!
        ;;    Holding per-module flock across frontend emit prevents multi-agent shared-`libdir`
        ;;    `Changed compilation product` races and enables second-arrival CAS deduplication.
        (let* ((mod-rel-base (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
               (lock-path (module-commit-lock-path (path-expand mod-rel-base libdir))))
          (with-module-commit-lock! lock-path
            (lambda ()
              (cg-with-active-lease
               cg
               (lambda (lease)
                 (let ((man (cas-lookup-manifest cas action-key lease: lease)))
                   (if man
                     ;; === FULL CAS HIT: Reconciled Zero-Copy APFS clonefile materialization ===
                     ;; Under per-module flock -> purge stale .o2+/removed phases -> causal L1/L2 materialize!
                     (let* ((out-rels (map (lambda (e) (vector-ref e 0)) (CasManifest-outputs man)))
                            (expected-rels (let ((t (make-hash-table-string)))
                                             (for-each (lambda (r) (hash-put! t r #t)) out-rels)
                                             t))
                            (mat-paths
                             (begin
                               (cg-reconcile-module-dir! cg sp expected-rels)
                               (let ((ps (cas-materialize-manifest! cas man libdir mode: 'auto)))
                                 (cg-record-outputs-o1-provenance! cas libdir out-rels)
                                 ps)))
                            (meta (CasManifest-meta man))
                            (iface-dig (pgetq interface-digest: meta))
                            (macro-dig (pgetq macro-digest: meta))
                            (has-macro? (and (pgetq has-macro?: meta) #t)))
                       (cg-refresh-inprocess-module! cg sp out-rels has-macro?)
                       (atomic-fxbox-fetch-add! (CompilerGraph-cas-hits-box cg) 1 (memory-order relaxed))
                       (atomic-fxbox-fetch-add! (CompilerGraph-mat-files-box cg) (length mat-paths) (memory-order relaxed))
                       (FrontendBuildResult mod-id action-key iface-dig macro-dig has-macro?
                                            src-path #t out-rels '#()))
                     ;; === CAS MISS: Pipelined Frontend via call-with-captured-gsc-jobs ===
                     (let* ((gsc-opts (append (CompilerGraph-gsc-options cg)
                                              (ModuleSpec-gsc-options sp)))
                            (opts [invoke-gsc: (CompilerGraph-invoke-gsc? cg)
                                   fast-runtime: (CompilerGraph-fast-runtime? cg)
                                   target: (CompilerGraph-target cg)
                                   keep-scm: #t
                                   output-dir: libdir
                                   optimize: (CompilerGraph-optimize? cg)
                                   debug: (CompilerGraph-debug? cg)
                                   generate-ssxi: #t
                                   verbose: #f
                                   parallel: #f
                                   (if (pair? gsc-opts) [gsc-options: gsc-opts] []) ...]))
                       (when (core-module-cached? src-path)
                         (core-invalidate-module! src-path))
                       (cg-pre-compile-calibrate! cg sp)
                       (let-values (((_ captured-jobs emitted-files)
                                     (parameterize ((current-compile-canonical-object? #t)
                                                    (current-rt-cutoff-provenance-hook
                                                     (lambda (scm obj)
                                                       (cas-verify-o1-provenance? cas scm obj))))
                                       (cg-capture-gsc-jobs
                                        libdir
                                        (lambda () (compile-module src-path opts))))))
                         (cg-prune-obsolete-phases! cg sp emitted-files)
                         ;; Partition captured native jobs:
                         ;;   - phi-jobs (phi? = #t, e.g. ~1.scm): compile BEFORE unblocking macro consumers
                         ;;     so inv_MaterializedBeforeUnblock holds with zero dlopen race!
                         ;;   - rt-jobs  (phi? = #f, e.g. ~0.scm, mod.scm): defer to flat parallel backend wave!
                         (let* ((phi-jobs (filter (lambda (j) (cadddr j)) captured-jobs))
                                (rt-jobs  (filter (lambda (j) (not (cadddr j))) captured-jobs)))
                           (for-each cg-run-gsc-job! phi-jobs)
                           (let* ((outputs (cg-collect-module-outputs cg sp))
                                  (out-rels (map car outputs)))
                             (let-values (((iface-dig macro-dig has-macro?) (cg-compute-phase-digests outputs)))
                               (cg-refresh-inprocess-module! cg sp out-rels has-macro?)
                               (FrontendBuildResult mod-id action-key iface-dig macro-dig has-macro?
                                                    src-path #f out-rels (list->vector rt-jobs))))))))))))))))))

;; Early Cutoff Firewall Rule `(iface . mod-id)`:
;; Projects ONLY `(vector interface-digest macro-digest has-macro?)` from `(frontend . mod-id)`.
;; Runtime ~0 body edits change `(frontend . mod-id)`'s action-key (so self backend recompiles),
;; while leaving `(iface . mod-id)`'s digest IDENTICAL -> 100% downstream Early Cutoff!
(def (cg-iface-rule (cg :- CompilerGraph) mod-id)
  (let ((fe (memo-need (cons 'frontend mod-id))))
    (vector (FrontendBuildResult-interface-digest fe)
            (FrontendBuildResult-macro-digest fe)
            (FrontendBuildResult-has-macro? fe))))

;; Parallel Native Backend Leaf Rule `(vector 'gsc-job mod-id idx)`:
;; Executes a single runtime `.scm -> .o1` job under ResourceBroker's global CPU budget.
(def (cg-gsc-job-rule (cg :- CompilerGraph) mod-id idx)
  (let* ((fe (memo-need (cons 'frontend mod-id)))
         (jobs (FrontendBuildResult-backend-jobs fe)))
    (when (fx< idx (vector-length jobs))
      (cg-run-gsc-job! (vector-ref jobs idx)))
    (FrontendBuildResult-action-key fe)))

;; Pipelined Phase 2: Full Module Rule `(compile . mod-id)`:
;; Demands `(frontend . mod-id)`, fans out all runtime native `.scm -> .o1` jobs in parallel
;; via `memo-need-all`, then atomically publishes the COMPLETE module manifest into CAS
;; (inv_NoPartialManifestPublish)!
(def (cg-compile-rule (cg :- CompilerGraph) mod-id)
  (let* ((fe (memo-need (cons 'frontend mod-id)))
         (sp (hash-get (CompilerGraph-specs-by-id cg) mod-id)))
    (if (FrontendBuildResult-cas-hit? fe)
      (ModuleBuildResult mod-id
                         (FrontendBuildResult-action-key fe)
                         (FrontendBuildResult-interface-digest fe)
                         (FrontendBuildResult-macro-digest fe)
                         (FrontendBuildResult-has-macro? fe)
                         (FrontendBuildResult-source-path fe)
                         #t
                         (FrontendBuildResult-out-rels fe))
      (let* ((jobs (FrontendBuildResult-backend-jobs fe))
             (n (vector-length jobs)))
        (when (fx> n 0)
          (let ((job-keys (let loop ((i 0) (acc '()))
                            (if (fx= i n) (reverse acc)
                                (loop (fx+ i 1) (cons (vector 'gsc-job mod-id i) acc))))))
            (memo-need-all job-keys)))
        ;; Collect ALL complete outputs (including newly compiled ~0.o1 / .o1) BEFORE CAS publish!
        ;; Hold per-module flock during final provenance recording + publish gate check:
        ;; if any rogue `.o2+` somehow appeared, purge it and fail closed (never poison CAS!).
        (let* ((libdir (CompilerGraph-libdir cg))
               (cas (CompilerGraph-cas cg))
               (mod-rel-base (cg-prefix/ (CompilerGraph-prefix cg) (ModuleSpec-mod-name sp)))
               (lock-path (module-commit-lock-path (path-expand mod-rel-base libdir))))
          (let ((out-rels
                 (with-module-commit-lock! lock-path
                   (lambda ()
                     (let* ((outputs (cg-collect-module-outputs cg sp))
                            (dirty-higher
                             (filter (lambda (pr)
                                       (let-values (((_s n) (parse-any-compiled-object-filename
                                                             (path-strip-directory (car pr)))))
                                         (and n (fx>= n 2))))
                                     outputs)))
                       (if (pair? dirty-higher)
                         (begin
                           ;; Rogue .o2+ appeared mid-build: purge higher objects and skip CAS publish!
                           (for-each (lambda (pr)
                                       (with-catch void
                                         (lambda () (when (file-exists? (cdr pr)) (delete-file (cdr pr))))))
                                     dirty-higher)
                           (map car (cg-collect-module-outputs cg sp)))
                         (let ((rels (map car outputs)))
                           (cg-record-outputs-o1-provenance! cas libdir rels)
                           (cg-with-active-lease
                            cg
                            (lambda (lease)
                              (cas-publish-manifest!
                               cas
                               (FrontendBuildResult-action-key fe)
                               outputs
                               meta: (list interface-digest: (FrontendBuildResult-interface-digest fe)
                                           macro-digest: (FrontendBuildResult-macro-digest fe)
                                           has-macro?: (FrontendBuildResult-has-macro? fe))
                               lease: lease)))
                           rels)))))))
            (atomic-fxbox-fetch-add! (CompilerGraph-compiled-box cg) 1 (memory-order relaxed))
            (ModuleBuildResult mod-id
                               (FrontendBuildResult-action-key fe)
                               (FrontendBuildResult-interface-digest fe)
                               (FrontendBuildResult-macro-digest fe)
                               (FrontendBuildResult-has-macro? fe)
                               (FrontendBuildResult-source-path fe)
                               #f
                               out-rels)))))))

(def (cg-dispatch-rule (cg :- CompilerGraph) key)
  (cond
   ((pair? key)
    (case (car key)
      ((frontend) (cg-frontend-rule cg (cdr key)))
      ((iface)    (cg-iface-rule cg (cdr key)))
      ((compile)  (cg-compile-rule cg (cdr key)))
      (else (error "unknown compiler graph rule key" key))))
   ((and (vector? key) (fx= (vector-length key) 3) (eq? (vector-ref key 0) 'gsc-job))
    (cg-gsc-job-rule cg (vector-ref key 1) (vector-ref key 2)))
   (else (error "unknown compiler graph rule key" key))))

(def (cg-memo-digest res)
  (cond
   ((FrontendBuildResult? res) (FrontendBuildResult-action-key res))
   ((ModuleBuildResult? res)   (ModuleBuildResult-action-key res))
   (else res)))

(def (make-compiler-graph srcdir: srcdir
                          libdir: libdir
                          specs: specs
                          prefix: (prefix #f)
                          target: (target 'C)
                          optimize: (optimize? #t)
                          debug: (debug? #f)
                          invoke-gsc?: (invoke-gsc? #t)
                          fast-runtime: (fast-runtime_ #f)
                          gsc-options: (gsc-options '())
                          cas: (cas #f)
                          vfs: (vfs #f)
                          broker: (broker #f))
  (let* ((abs-src (vfs-canonicalize-path (path-expand srcdir)))
         (abs-lib (vfs-canonicalize-path (path-expand libdir)))
         (eff-prefix (or prefix (cg-read-package-prefix abs-src)))
         (lib-prefix (if eff-prefix (path-expand eff-prefix abs-lib) abs-lib))
         (eff-fast-rt? (and (eq? target 'C)
                            (gsc-resolve-fast-runtime-flag fast-runtime_)))
         (abi-sig (cg-compiler-abi-sig target optimize? debug? invoke-gsc? eff-fast-rt? gsc-options))
         (specs-by-id (make-hash-table-eq))
         (specs-by-src (make-hash-table))
         (parsed (map (lambda (s) (cg-parse-spec s abs-src eff-prefix)) specs))
         (spec-ids (map ModuleSpec-mod-id parsed))
         (eff-vfs (or vfs (open-snapshot-vfs)))
         (eff-cas (or cas (open-cas-store)))
         (eff-broker (or broker (make-resource-broker))))
    (for-each
     (lambda (sp)
       (hash-put! specs-by-id (ModuleSpec-mod-id sp) sp)
       (hash-put! specs-by-src (ModuleSpec-src-path sp) (ModuleSpec-mod-id sp)))
     parsed)
    (vfs-register-durability-prefix! eff-vfs abs-src +vfs-durability-low+)
;; Tier-separated Scheme Frontend (P-core capped) vs Native C/gsc Backend
    ;; (all CPU cores bounded by RSS memory budget `max-mem-mb`)!
    (let*-values (((on-susp on-res on-kslice)
                   (broker-memo-key-hooks
                    eff-broker
                    tier-fn: (lambda (key)
                               (if (and (pair? key) (eq? (car key) 'frontend))
                                 'scheme
                                 'native))
                    mem-fn:  (lambda (key)
                               (cond
                                ((and (vector? key) (fx= (vector-length key) 3) (eq? (vector-ref key 0) 'gsc-job))
                                 96)
                                ((and (pair? key) (eq? (car key) 'frontend))
                                 24)
                                (else 0))))))
      (let* ((cg-box (box #f))
             (memo (make-memo-engine
                    eff-vfs
                    (lambda (key) (cg-dispatch-rule (unbox cg-box) key))
                    digest-fn: cg-memo-digest
                    on-suspend: on-susp
                    on-resume: on-res
                    on-key-slice: on-kslice))
             (cg (CompilerGraph abs-src abs-lib eff-prefix lib-prefix
                                target optimize? debug? invoke-gsc? eff-fast-rt? gsc-options
                                abi-sig specs-by-id specs-by-src spec-ids
                                eff-vfs eff-cas eff-broker memo
                                (box #f)
                                (make-atomic-fxbox 0)
                                (make-atomic-fxbox 0)
                                (make-atomic-fxbox 0)
                                (make-atomic-fxbox 0)
                                (make-atomic-fxbox 0))))
        (set-box! cg-box cg)
        cg))))

(def +cg-dir-mx+ (make-mutex 'cg-dir))
(def +cg-exe-mx+ (make-mutex 'cg-exe))

(def (cg-ensure-dir! dir)
  (unless (file-exists? dir)
    (with-lock +cg-dir-mx+
      (lambda ()
        (unless (file-exists? dir)
          (create-directory* dir))))))

;; Build all modules (or a subset of `target-ids`) in a Two-Phase Pipelined wave over VFS/Memo/CAS/Broker!
(def (compiler-graph-build! (cg :- CompilerGraph) (target-ids #f))
  (gerbil-load-expander!)
;; (`inv_SchemeFrontendWithinPCores`): align Gambit SMP VPs to P-cores!
  (broker-ensure-smp-vps! (CompilerGraph-broker cg))
  (let* ((srcdir (CompilerGraph-srcdir cg))
         (libdir (CompilerGraph-libdir cg))
         (prefix (CompilerGraph-prefix cg))
         (ids (or target-ids (CompilerGraph-spec-ids cg)))
         (compile-keys (map (lambda (id) (cons 'compile id)) ids))
         (owned-pairs (filter-map
                       (lambda (id)
                         (let ((sp (hash-get (CompilerGraph-specs-by-id cg) id)))
                           (and sp (cons (cg-prefix/ prefix (ModuleSpec-mod-name sp))
                                         (ModuleSpec-src-path sp)))))
                       (CompilerGraph-spec-ids cg)))
         (saved-lp (load-path)))
    (cg-ensure-dir! libdir)
    (cg-ensure-dir! (path-expand "static" libdir))
    (bs-prune-orphaned-entries! srcdir prefix libdir owned-pairs)
    (let ((need-lp? (not (and (pair? saved-lp) (equal? (car saved-lp) libdir)))))
      (unwind-protect
        (begin
          (when need-lp?
            (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) saved-lp))))
          (cas-with-lease
           (CompilerGraph-cas cg)
           (lambda (lease)
             (set-box! (CompilerGraph-lease-box cg) lease)
             (unwind-protect
               (parameterize ((current-directory srcdir)
                              (current-expander-compiling? #t))
                 (let ((res (memo-eval-batch (CompilerGraph-memo cg) compile-keys)))
                   (bs-save-owned-entries! srcdir prefix libdir owned-pairs)
                   res))
               (set-box! (CompilerGraph-lease-box cg) #f)))))
        (begin
;; (`inv_GscWorkerPoolBoundedAndDrained`): reap idle `gsc -i` OS workers post-wave!
          (gsc-worker-pool-shutdown!)
          (when need-lp?
            (set-load-path! saved-lp)))))))

;; Advance the build epoch for dirty paths and invalidate Gerbil's in-process expander cache.
(def (compiler-graph-advance-epoch! (cg :- CompilerGraph) (dirty-paths #f))
  (when (list? dirty-paths)
    (for-each
     (lambda (p)
       (let ((abs (vfs-canonicalize-path (path-expand p (CompilerGraph-srcdir cg)))))
         (when (and (string-suffix? ".ss" abs) (core-module-cached? abs))
           (core-invalidate-module! abs))))
     dirty-paths))
  (memo-engine-advance-epoch! (CompilerGraph-memo cg) dirty-paths))

(def (compiler-graph-stats (cg :- CompilerGraph))
  (let ((cutoffs 0)
        (skips 0))
    (for-each
     (lambda (id)
       (for-each
        (lambda (k)
          (let ((st (memo-entry-stats (CompilerGraph-memo cg) k)))
            (when st
              (set! cutoffs (fx+ cutoffs (pgetq cutoff-count: st)))
              (set! skips (fx+ skips (pgetq durability-skips: st))))))
        (list (cons 'frontend id) (cons 'iface id) (cons 'compile id))))
     (CompilerGraph-spec-ids cg))
    (list compiled: (atomic-fxbox-ref (CompilerGraph-compiled-box cg) (memory-order acquire))
          cas-hits: (atomic-fxbox-ref (CompilerGraph-cas-hits-box cg) (memory-order acquire))
          exe-obj-cas-hits: (atomic-fxbox-ref (CompilerGraph-exe-obj-hits-box cg) (memory-order acquire))
          exe-obj-cas-misses: (atomic-fxbox-ref (CompilerGraph-exe-obj-misses-box cg) (memory-order acquire))
          memo-cutoffs: cutoffs
          salsa-skips: skips
          materialized-files: (atomic-fxbox-ref (CompilerGraph-mat-files-box cg) (memory-order acquire))
          broker: (broker-stats (CompilerGraph-broker cg))
          cas: (cas-stats (CompilerGraph-cas cg)))))

(defstruct ExeBuildResult
  (mod-name       ; string (e.g. "hello")
   bin-path       ; canonical output binary path
   action-key     ; hex SHA-256 Model-40 executable action key
   cas-hit?)      ; boolean (#t if zero-copy clonefile materialized from CAS!)
  final: #t)

(def (cg-parse-exe-spec spec)
  (match spec
    ([(and mode (or exe: optimized-exe: static-exe: optimized-static-exe:)) mod . opts]
     (let lp ((rest opts) (bin-name #f))
       (match rest
         ([bin: b . more] (lp more b))
         ([(? keyword?) _ . more] (lp more bin-name))
         (else
          (values mode mod (or bin-name (path-strip-directory mod)) rest)))))
    (_ (error "invalid executable build spec" spec))))

;; Compute deterministic aggregate (values pkg-iface-digest pkg-runtime-digest)
;; across all built modules in `cg` (cross-package Early Cutoff & Exe CAS).
(def (compiler-graph-pkg-digests (cg :- CompilerGraph) (mod-results #f))
  (let* ((results (or mod-results (compiler-graph-build! cg)))
         (sorted (list-sort (lambda (a b)
                              (string<? (symbol->string (ModuleBuildResult-mod-id a))
                                        (symbol->string (ModuleBuildResult-mod-id b))))
                            results))
         (vfs (CompilerGraph-vfs cg))
         (libdir (CompilerGraph-libdir cg))
         (iface-parts '())
         (rt-parts '()))
    (for-each
     (lambda (r)
       (let ((id-s (symbol->string (ModuleBuildResult-mod-id r))))
         (set! iface-parts
           (cons (list id-s
                       (ModuleBuildResult-interface-digest r)
                       (ModuleBuildResult-macro-digest r))
                 iface-parts))
         (let ((out-digs
                (map (lambda (rel)
                       (let* ((p (path-expand rel libdir))
                              ;; Hash freshly emitted build outputs directly (not via epoch-cached
                              ;; source VFS) so incremental epochs match cold CAS keys bit-for-bit!
                              (dig (if (file-exists? p)
                                     (hex-encode (cas-sha256-bytes (read-file-u8vector p)))
                                     "missing")))
                         (cons rel dig)))
                     (list-sort string<? (ModuleBuildResult-outputs r)))))
           (set! rt-parts
             (cons (list id-s
                         (ModuleBuildResult-action-key r)
                         (ModuleBuildResult-interface-digest r)
                         (ModuleBuildResult-macro-digest r)
                         out-digs)
                   rt-parts)))))
     sorted)
    (let* ((if-str (call-with-output-string (lambda (p) (write (reverse iface-parts) p))))
           (rt-str (call-with-output-string (lambda (p) (write (reverse rt-parts) p)))))
      (values (hex-encode (cas-sha256-bytes (string->utf8 if-str)))
              (hex-encode (cas-sha256-bytes (string->utf8 rt-str)))))))

;; (`inv_SingleSourceExeObjCasHook`, `inv_NoFfiIncludeModuleInCas`):
;; Delegate to canonical `cas-make-exe-obj-cache-hook` in `:std/make/cas` while preserving
;; all `CompilerGraph` hit/miss/materialized atomic counters.
(def (cg-make-exe-obj-cache-hook (cg :- CompilerGraph) lease)
  (cas-make-exe-obj-cache-hook
   (CompilerGraph-cas cg)
   lease
   abi: (CompilerGraph-abi-sig cg)
   on-hit: (lambda ()
             (atomic-fxbox-fetch-add! (CompilerGraph-exe-obj-hits-box cg) 1 (memory-order relaxed))
             (atomic-fxbox-fetch-add! (CompilerGraph-cas-hits-box cg) 1 (memory-order relaxed))
             (atomic-fxbox-fetch-add! (CompilerGraph-mat-files-box cg) 2 (memory-order relaxed)))
   on-miss: (lambda ()
              (atomic-fxbox-fetch-add! (CompilerGraph-exe-obj-misses-box cg) 1 (memory-order relaxed)))
   workers: (max 1 (min (available-build-cores) (available-perf-cores)))))

;; (`inv_ExeCasKeyIncludesTransitiveRuntimeAndFlags`):
;; Build & content-address executable specs (`exe:`, `optimized-exe:`, `static-exe:`,
;; `optimized-static-exe:`) into `bindir` using APFS clonefile CAS + ResourceBroker!
(def (compiler-graph-build-exes! (cg :- CompilerGraph)
                                 exe-specs
                                 bindir: bindir
                                 optimized?: (optimized? #f)
                                 release?: (release? #f)
                                 debug?: (debug? #f)
                                 extra-dep-digests: (extra-dep-digests '()))
  (if (null? exe-specs)
    '()
    (begin
      (gerbil-load-expander!)
      (let* ((mod-results (compiler-graph-build! cg))
             (srcdir (CompilerGraph-srcdir cg))
             (libdir (CompilerGraph-libdir cg))
             (abs-bin (vfs-canonicalize-path (path-expand bindir)))
             (vfs (CompilerGraph-vfs cg))
             (cas (CompilerGraph-cas cg))
             (broker (CompilerGraph-broker cg))
             (saved-lp (load-path)))
        (cg-ensure-dir! abs-bin)
        (let-values (((pkg-iface-dig pkg-rt-dig) (compiler-graph-pkg-digests cg mod-results)))
          (let ((need-lp? (not (and (pair? saved-lp) (equal? (car saved-lp) libdir)))))
            (unwind-protect
              (begin
                (when need-lp?
                  (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) saved-lp))))
                (cas-with-lease
               cas
               (lambda (lease)
                 (map
                  (lambda (spec)
                    (let-values (((mode mod bin-name gsc-opts) (cg-parse-exe-spec spec)))
                      (let* ((src-path (vfs-canonicalize-path
                                        (path-expand (if (string-suffix? ".ss" mod)
                                                       mod
                                                       (string-append mod ".ss"))
                                                     srcdir)))
                             (src-obs (vfs-observe vfs src-path))
                             (src-dig (VfsObservation-digest src-obs)))
                        (let-values (((_exe-deps inc-paths)
                                      (cg-scan-module-deps-and-includes
                                       src-path
                                       (CompilerGraph-specs-by-id cg)
                                       (CompilerGraph-specs-by-src cg))))
                          (let* ((inc-digs (map (lambda (p) (cons p (VfsObservation-digest (vfs-observe vfs p))))
                                                (list-sort string<? inc-paths)))
                             (eff-opt? (or optimized?
                                           (eq? mode optimized-exe:)
                                           (eq? mode optimized-static-exe:)))
                             (eff-static? (cond-expand
                                            (darwin #f)
                                            (else (or release?
                                                      (eq? mode static-exe:)
                                                      (eq? mode optimized-static-exe:)))))
                             (eff-gsc-opts (if eff-static?
                                             (append gsc-opts '("-cc-options" "-Bstatic" "-ld-options" "-static"))
                                             gsc-opts))
                             (key-obj (list 'gerbil-exe-cas-v1
                                            (CompilerGraph-abi-sig cg)
                                            mode eff-opt? eff-static? debug?
                                            bin-name eff-gsc-opts
                                            src-dig inc-digs
                                            pkg-iface-dig pkg-rt-dig
                                            extra-dep-digests))
                             (action-key (hex-encode
                                          (cas-sha256-bytes
                                           (string->utf8
                                            (call-with-output-string (lambda (p) (write key-obj p)))))))
                             (bin-path (vfs-canonicalize-path (path-expand bin-name abs-bin)))
                             (man (cas-lookup-manifest cas action-key lease: lease)))
                        (if man
                          ;; === ZERO-COPY APFS CLONEFILE EXECUTABLE CAS HIT ===
                          (let ((mats (cas-materialize-manifest! cas man abs-bin mode: 'auto)))
                            (atomic-fxbox-fetch-add! (CompilerGraph-cas-hits-box cg) 1 (memory-order relaxed))
                            (atomic-fxbox-fetch-add! (CompilerGraph-mat-files-box cg) (length mats) (memory-order relaxed))
                            (ExeBuildResult mod bin-path action-key #t))
;; === CAS MISS: Parallel compile-exe DAG + Synchronous Drain ===
                          (begin
;; inv_CasImmutableNoCorruption: unlink any prior read-only
                            ;; (#o555) CAS-materialized binary so ld writes a fresh inode cleanly.
                            (when (file-exists? bin-path)
                              (delete-file bin-path))
                            (let ((par? (fx> (broker-max-cpu broker) 1)))
                              (with-lock +cg-exe-mx+
                                (lambda ()
                                  (broker-with-credit
                                   broker
                                   (lambda ()
                                     (parameterize ((current-directory srcdir)
                                                    (current-expander-compiling? #t))
                                       (when (core-module-cached? src-path)
                                         (core-invalidate-module! src-path))
                                       (let ((mod-opts [invoke-gsc: #t
                                                        keep-scm: #t
                                                        output-dir: libdir
                                                        optimize: (CompilerGraph-optimize? cg)
                                                        debug: debug?
                                                        generate-ssxi: #t
                                                        verbose: #f
                                                        parallel: #f
                                                        (if (pair? eff-gsc-opts) [gsc-options: eff-gsc-opts] []) ...])
                                             (exe-opts [invoke-gsc: #t
                                                        output-file: bin-path
                                                        verbose: #f
                                                        debug: debug?
                                                        full-program-optimization: eff-opt?
                                                        parallel: par?
                                                        exe-obj-cache: (cg-make-exe-obj-cache-hook cg lease)
                                                        (if (pair? eff-gsc-opts) [gsc-options: eff-gsc-opts] []) ...]))
                                         (compile-module src-path mod-opts)
                                         (unwind-protect
                                           (begin
                                             (compile-exe src-path exe-opts)
;; inv_ParallelExeDrainBeforeCasPublish:
                                             ;; Drain ALL parallel generate-c/compile-obj/link jobs
                                             ;; synchronously BEFORE publishing executable CAS manifest!
                                             (when par?
                                               (execute-pending-compile-jobs!)))
                                           (when par?
                                             (with-catch void abort-pending-compile-jobs!))))))
                                   tier: 'link))))
                            (cas-publish-manifest! cas action-key
                                                   (list (cons bin-name bin-path))
                                                   meta: (list kind: 'exe mod: mod mode: mode)
                                                   lease: lease)
                            (atomic-fxbox-fetch-add! (CompilerGraph-compiled-box cg) 1 (memory-order relaxed))
                            (ExeBuildResult mod bin-path action-key #f))))))))
                  exe-specs))))
              (when need-lp?
                (set-load-path! saved-lp)))))))))

(def (compiler-graph-vfs (cg :- CompilerGraph)) (CompilerGraph-vfs cg))
(def (compiler-graph-cas (cg :- CompilerGraph)) (CompilerGraph-cas cg))
(def (compiler-graph-broker (cg :- CompilerGraph)) (CompilerGraph-broker cg))
(def (compiler-graph-memo (cg :- CompilerGraph)) (CompilerGraph-memo cg))
(def (compiler-graph-srcdir (cg :- CompilerGraph)) (CompilerGraph-srcdir cg))
(def (compiler-graph-libdir (cg :- CompilerGraph)) (CompilerGraph-libdir cg))
(def (compiler-graph-module-src-path (cg :- CompilerGraph) mod-id)
  (let ((sp (hash-get (CompilerGraph-specs-by-id cg) mod-id)))
    (and sp (ModuleSpec-src-path sp))))
(def (compiler-graph-src-path->mod-id (cg :- CompilerGraph) abs-src)
  (hash-get (CompilerGraph-specs-by-src cg) abs-src))
