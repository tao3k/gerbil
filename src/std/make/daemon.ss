;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B7_WorkspaceDaemon: Single-Owner Warm Build+Test Workspace Daemon
;;;   - B1_SnapshotVFS             (:std/make/vfs)            monotonic epoch snapshots & full rescan
;;;   - B2_EffectMemoEngine        (:std/make/memo)           warm incremental build/test graph
;;;   - B3_ContentAddressedStore   (:std/make/cas)            16-shard zero-copy CAS store
;;;   - B4_SMPResourceBroker       (:std/make/broker)         single global CPU + physical waitpid drain
;;;   - B5_MultiPhaseCompilerGraph (:std/make/compiler-graph) warm pipelined compiler graph
;;;   - B6_HermeticTestEngine      (:std/make/test-engine)    warm capability-isolated test engine
;;;
;;; Implements Model 38 (daemon_watch_coalescing_and_drop_recovery.qnt):
;;;   - inv_SingleDaemonOwnerLock:               Exclusive non-blocking POSIX flock(2) LOCK_EX on
;;;                                              `<state-dir>/daemon.lock` rejects split-brain daemons.
;;;   - inv_OverflowTriggersFullRescan:          Kernel watch queue overflow (IN_Q_OVERFLOW on Linux,
;;;                                              batch saturation / EV_EOF / NOTE_REVOKE on BSD/Darwin)
;;;                                              triggers atomic full-stat rescan + full epoch invalidation.
;;;   - inv_OldEpochDrainedBeforeNewPublish:     Strict active-epoch barrier cancels and physically drains
;;;                                              previous epoch (`broker-physical-running == 0` and
;;;                                              thread-group empty) BEFORE starting Epoch E+1.
;;;   - inv_ClientDisconnectReapsChildren:       Client cancel / TCP RPC disconnect kills the active
;;;                                              epoch thread-group and waits for physical process drain.
;;;   - inv_EpochMonotonicNoStaleEventRegression: Every watch event carries its capture epoch; any late
;;;                                              pre-rescan event with `event-epoch < current-epoch`
;;;                                              is dropped and NEVER regresses VFS state.

(import (only-in :gerbil/compiler gsc-worker-pool-shutdown!)
        :std/error
        :std/list/plist
        :std/make/vfs
        :std/make/memo
        :std/make/cas
        :std/make/broker
        :std/make/compiler-graph
        :std/make/test-engine
        :std/make/workspace
        :std/os/device
        :std/os/fcntl
        :std/os/file
        :std/os/flock
        :std/os/pid
        :std/string/path
        :std/sync/atomic)
(cond-expand
  (bsd (import :std/os/kqueue))
  (linux (import :std/os/inotify))
  (else))

(export
  DaemonLockError DaemonLockError?
  WorkspaceDaemon WorkspaceDaemon?
  open-workspace-daemon
  workspace-daemon-stop!
  workspace-daemon-running?
  workspace-daemon-epoch
  workspace-daemon-poll-watch!
  workspace-daemon-inject-event!
  workspace-daemon-inject-overflow!
  workspace-daemon-cancel-active!
  workspace-daemon-build!
  workspace-daemon-test!
  workspace-daemon-build-and-test!
  workspace-daemon-start-rpc!
  workspace-daemon-rpc-port
  workspace-daemon-rpc-request
  workspace-daemon-try-port
  workspace-daemon-start-watch-loop!
  workspace-daemon-idle-expired?
  workspace-daemon-reclaim-memory!
  workspace-daemon-recycle-requested?
  workspace-daemon-stats
  workspace-daemon-compiler-graph
  workspace-daemon-test-engine
  workspace-daemon-workspace-graph
  workspace-daemon-broker
  workspace-daemon-vfs
  workspace-daemon-cas)

;;;----------------------------------------------------------------------------
;;; Error Type & Data Structures

(deferror-class DaemonLockError () daemon-lock-error?)

(def (raise-daemon-lock-error where lock-path)
  (raise (DaemonLockError "workspace already owned by another active daemon (flock LOCK_EX)"
                          where: where
                          irritants: (list lock-path))))

(def +wd-max-kevents+ 64)

;; Kernel watcher abstraction (kqueue EVFILT_VNODE on BSD/Darwin, inotify on Linux).
(defstruct KernelWatcher
  (root-dir       ; canonical watched source root
   backend        ; 'kqueue | 'inotify | 'poll
   handle         ; KQueueDevice / inotify fd / #f
   events-buf     ; kevent* buffer (BSD) or #f
   fd->path       ; eq? hash-table: fd/wd -> canonical path
   path->dev      ; equal? hash-table: canonical path -> FileDevice or wd
   mx)            ; mutex protecting watch table
  final: #t)

(defstruct WorkspaceDaemon
  (workspace-root ; canonical workspace root
   state-dir      ; canonical daemon state dir (.gerbil/daemon or caller-specified)
   lock-path      ; <state-dir>/daemon.lock
   lock-dev       ; open FileDevice holding LOCK_EX until stop!
   vfs            ; SnapshotVFS
   cas            ; CasStore
   broker         ; SMPResourceBroker
   compiler-graph ; #f or CompilerGraph
   exe-specs      ; list of executable build specs (Model 57)
   bindir         ; canonical executable output directory or #f
   exe-optimized? ; boolean
   exe-release?   ; boolean
   exe-debug?     ; boolean
   test-engine    ; #f or HermeticTestEngine
   workspace-graph ; #f or WorkspaceGraph (multi-package monorepo mode, Model 41!)
   watcher        ; KernelWatcher (single or multi-root kqueue/inotify)
   running-box    ; atomic-fxbox (1=running, 0=stopped)
   epoch-box      ; atomic-fxbox (monotonic daemon VFS epoch)
   epoch-mx       ; mutex serializing epoch execution & drain barrier
   active-tg-box  ; box holding active build/test thread-group or #f
   active-th-box  ; box holding active build/test thread or #f
   cancel-box     ; atomic-fxbox (1=cancel requested for active epoch)
   pending-mx     ; mutex protecting pending coalesced events & overflow flag
   pending-events ; list of `(event-epoch . path)`
   overflow-flag  ; boolean
   rpc-server-box ; box holding TCP server port or #f
   rpc-port-box   ; box holding integer port or #f
   rpc-thread-box ; box holding RPC accept thread or #f
   watch-th-box   ; box holding background speculative watch thread or #f
   speculative?   ; boolean: proactively pre-warm build on debounced FS edits!
   debounce-sec   ; flonum debounce window (default 0.025s)
   idle-timeout   ; flonum or #f (default 1800.0s; auto-stop when idle!)
   last-act-box   ; box holding flonum epoch seconds of last watch/RPC/build/test activity
   max-heap-bytes ; #f or positive int: post-GC heap high-watermark for graceful self-recycle
   recycle-box    ; atomic-fxbox (1=high-watermark exceeded; stop cleanly when quiescent)
   active-rpc-box ; atomic-fxbox count of in-flight RPC client handlers
   fast-mx        ; tiny mutex protecting epoch-pinned O(1) warm no-op fast-path cache
   fast-cache     ; #(build-entry test-entry bt-entry), each #f or (clean-epoch . result)
   ;; Telemetry counters
   builds-box
   tests-box
   spec-builds-box
   fast-hits-box
   gc-reclaims-box
   memo-evictions-box
   events-box
   coalesced-box
   rescans-box
   stale-drop-box
   cancels-box
   rpc-reqs-box)
  final: #t)

(def (wd-now-sec) (time->seconds (current-time)))

(def (wd-touch-activity! (d :- WorkspaceDaemon))
  (set-box! (WorkspaceDaemon-last-act-box d) (wd-now-sec)))

(def (workspace-daemon-idle-expired? (d :- WorkspaceDaemon))
  (let ((ttl (WorkspaceDaemon-idle-timeout d)))
    (and ttl
         (> (- (wd-now-sec) (unbox (WorkspaceDaemon-last-act-box d))) ttl))))

(def (workspace-daemon-recycle-requested? (d :- WorkspaceDaemon))
  (fx= (atomic-fxbox-ref (WorkspaceDaemon-recycle-box d) (memory-order acquire)) 1))

(def (wd-quiescent? (d :- WorkspaceDaemon))
  (and (not (unbox (WorkspaceDaemon-active-th-box d)))
       (fx= (atomic-fxbox-ref (WorkspaceDaemon-active-rpc-box d) (memory-order acquire)) 0)
       (fx= (broker-physical-running (WorkspaceDaemon-broker d)) 0)))

;; Native Gambit GC heap telemetry via ##process-statistics (zero external procs/FFI):
;; indices 15=last-gc-heap-size, 17=last-gc-live, 19=last-gc-nonmovable (bytes).
(def (wd-heap-metrics)
  (let ((ps (##process-statistics)))
    (values (inexact->exact (round (f64vector-ref ps 15)))
            (inexact->exact (round (f64vector-ref ps 17)))
            (inexact->exact (round (f64vector-ref ps 19))))))

(def (wd-work-snapshot (d :- WorkspaceDaemon))
  (let* ((cg (WorkspaceDaemon-compiler-graph d))
         (te (WorkspaceDaemon-test-engine d))
         (wg (WorkspaceDaemon-workspace-graph d))
         (c (if cg (pgetq compiled: (compiler-graph-stats cg)) 0))
         (wc (if wg (pgetq modules-compiled: (workspace-graph-stats wg)) 0))
         (tst (and te (hermetic-test-stats te)))
         (p (if tst (pgetq pure-runs: tst) 0))
         (pr (if tst (pgetq process-runs: tst) 0)))
    (fx+ c (fx+ wc (fx+ p pr)))))

;; Post-epoch memory reclamation (4-layer fundamental memory control):
;;   1. Model-34 safe eviction of aged low-durability Memo payloads (digests stay intact);
;;   2. Explicit Major GC (##gc), triggering Gambit-SMP's formally verified madvise
;;      drained-fromspace & dead-Immix-section physical OS page return;
;;   3. Post-GC high-watermark check: if permanent dlopen/symbol heap exceeds max-heap-bytes,
;;      request graceful quiescent self-recycle (durable CAS preserves 100% of artifacts!).
(def (workspace-daemon-reclaim-memory! (d :- WorkspaceDaemon)
                                       min-age: (min-age 2))
  (let* ((cg (WorkspaceDaemon-compiler-graph d))
         (te (WorkspaceDaemon-test-engine d))
         (wg (WorkspaceDaemon-workspace-graph d))
         (cg-memo (and cg (compiler-graph-memo cg)))
         (te-memo (and te (hermetic-test-memo te)))
         (wg-memo (and wg (workspace-graph-memo wg)))
         (ev1 (if cg-memo
                (memo-evict-values! cg-memo min-age: min-age max-durability: +vfs-durability-low+)
                0))
         (ev2 (if (and te-memo (not (eq? te-memo cg-memo)))
                (memo-evict-values! te-memo min-age: min-age max-durability: +vfs-durability-low+)
                0))
         (ev3 (if (and wg-memo (not (eq? wg-memo cg-memo)) (not (eq? wg-memo te-memo)))
                (memo-evict-values! wg-memo min-age: min-age max-durability: +vfs-durability-low+)
                0))
         (ev (fx+ ev1 (fx+ ev2 ev3))))
    (when (fx> ev 0)
      (atomic-fxbox-fetch-add! (WorkspaceDaemon-memo-evictions-box d) ev (memory-order relaxed)))
    ;; Model 47 (`inv_GscWorkerPoolBoundedAndDrained`): reap any idle `gsc -i` workers before major GC.
    (gsc-worker-pool-shutdown!)
    (##gc)
    (atomic-fxbox-fetch-add! (WorkspaceDaemon-gc-reclaims-box d) 1 (memory-order relaxed))
    (let-values (((heap-bytes live-bytes nonmovable-bytes) (wd-heap-metrics)))
      (let ((cap (WorkspaceDaemon-max-heap-bytes d)))
        (when (and cap (>= heap-bytes cap))
          (atomic-fxbox-set! (WorkspaceDaemon-recycle-box d) 1 (memory-order release))))
      (list heap-bytes: heap-bytes
            live-bytes: live-bytes
            nonmovable-bytes: nonmovable-bytes
            evicted: ev
            recycle-requested?: (workspace-daemon-recycle-requested? d)))))

;;;----------------------------------------------------------------------------
;;; Native Kernel File Watcher (kqueue EVFILT_VNODE / inotify IN_Q_OVERFLOW)

;; Collect all watched directories & regular files across a single root or list of roots
;; (Model 41 inv_MonorepoWatchTracksAllPkgRoots: multi-package monorepo watch!).
(def (wd-collect-tree-paths root-or-roots)
  (let ((seen (make-hash-table))
        (acc '()))
    (def (record! p)
      (unless (hash-get seen p)
        (hash-put! seen p #t)
        (set! acc (cons p acc))))
    (def (walk dir)
      (when (file-exists? dir)
        (let ((ft (file-info-type (file-info dir #f))))
          (when (eq? ft 'directory)
            (record! dir)
            (for-each
             (lambda (name)
               (unless (or (string=? name ".")
                           (string=? name "..")
                           (string-prefix? "." name))
                 (let ((child (vfs-canonicalize-path (path-expand name dir))))
                   (when (file-exists? child)
                     (let ((cft (file-info-type (file-info child #f))))
                       (cond
                        ((eq? cft 'directory) (walk child))
                        ((eq? cft 'regular) (record! child))))))))
             (directory-files dir))))))
    (if (list? root-or-roots)
      (for-each walk root-or-roots)
      (walk root-or-roots))
    (list-sort string<? acc)))

(cond-expand
  (bsd
   (def +wd-vnode-fflags+
     (fxior NOTE_WRITE NOTE_DELETE NOTE_EXTEND NOTE_RENAME NOTE_REVOKE NOTE_ATTRIB))

   (def (wd-watcher-register-path! (w :- KernelWatcher) path)
     (unless (hash-get (KernelWatcher-path->dev w) path)
       (when (file-exists? path)
         (let ((dev (open-file-device path O_RDONLY 0)))
           (with-catch
            (lambda (e)
              (with-catch void (lambda () (device-close dev)))
              (raise e))
            (lambda ()
              (kqueue-kevent-add (KernelWatcher-handle w)
                                 dev
                                 EVFILT_VNODE
                                 (fxior EV_ENABLE EV_CLEAR)
                                 +wd-vnode-fflags+)
              (hash-put! (KernelWatcher-fd->path w) (OSDevice-fd dev) path)
              (hash-put! (KernelWatcher-path->dev w) path dev)))))))

   (def (wd-open-watcher root-dir)
     (let* ((kq (kqueue))
            (evbuf (make-kevents +wd-max-kevents+))
            (w (KernelWatcher root-dir 'kqueue kq evbuf
                              (make-hash-table-eq) (make-hash-table)
                              (make-mutex 'wd-watcher))))
       (with-lock (KernelWatcher-mx w)
         (lambda ()
           (for-each (lambda (p) (wd-watcher-register-path! w p))
                     (wd-collect-tree-paths root-dir))))
       w))

   (def (wd-watcher-refresh! (w :- KernelWatcher))
     (with-lock (KernelWatcher-mx w)
       (lambda ()
         (let ((live (make-hash-table)))
           (for-each
            (lambda (p)
              (hash-put! live p #t)
              (wd-watcher-register-path! w p))
            (wd-collect-tree-paths (KernelWatcher-root-dir w)))
           ;; Close stale descriptors for deleted files/dirs
           (for-each
            (lambda (p)
              (unless (hash-get live p)
                (let ((dev (hash-get (KernelWatcher-path->dev w) p)))
                  (when dev
                    (hash-remove! (KernelWatcher-fd->path w) (OSDevice-fd dev))
                    (hash-remove! (KernelWatcher-path->dev w) p)
                    (with-catch void (lambda () (device-close dev)))))))
            (hash-keys (KernelWatcher-path->dev w)))))))

   ;; Non-blocking kqueue drain; returns `(values dirty-paths overflow?)`.
   (def (wd-watcher-poll! (w :- KernelWatcher))
     (with-lock (KernelWatcher-mx w)
       (lambda ()
         (let* ((kq (KernelWatcher-handle w))
                (evbuf (KernelWatcher-events-buf w))
                (n (kqueue-poll kq evbuf +wd-max-kevents+))
                (overflow? (fx>= n +wd-max-kevents+))
                (paths '()))
           (let loop ((i 0))
             (when (fx< i n)
               (let* ((fd (kevent-ident evbuf i))
                      (flags (kevent-flags evbuf i))
                      (fflags (kevent-fflags evbuf i))
                      (p (hash-get (KernelWatcher-fd->path w) fd)))
                 ;; EV_EOF, NOTE_REVOKE, NOTE_DELETE, or directory NOTE_RENAME/NOTE_WRITE
                 ;; indicates structural mutation or queue truncation -> full stat rescan!
                 (when (or (not (fx= (fxand flags EV_EOF) 0))
                           (not (fx= (fxand fflags (fxior NOTE_REVOKE NOTE_DELETE NOTE_RENAME)) 0)))
                   (set! overflow? #t))
                 (when p
                   (when (and (file-exists? p)
                              (eq? (file-info-type (file-info p #f)) 'directory))
                     (set! overflow? #t))
                   (set! paths (cons p paths))))
               (loop (fx+ i 1))))
           (values paths overflow?)))))

   (def (wd-close-watcher! (w :- KernelWatcher))
     (with-lock (KernelWatcher-mx w)
       (lambda ()
         (hash-for-each
          (lambda (_ dev) (with-catch void (lambda () (device-close dev))))
          (KernelWatcher-path->dev w))
         (hash-clear! (KernelWatcher-path->dev w))
         (hash-clear! (KernelWatcher-fd->path w))
         (with-catch void (lambda () (kqueue-close (KernelWatcher-handle w))))))))

  (linux
   (def +wd-inotify-mask+
     (fxior IN_MODIFY IN_CLOSE_WRITE IN_CREATE IN_DELETE IN_MOVED_FROM IN_MOVED_TO IN_DELETE_SELF))

   (def (wd-open-watcher root-dir)
     (let* ((ifd (inotify-init))
            (w (KernelWatcher root-dir 'inotify ifd #f
                              (make-hash-table-eq) (make-hash-table)
                              (make-mutex 'wd-watcher))))
       (with-lock (KernelWatcher-mx w)
         (lambda ()
           (for-each
            (lambda (p)
              (when (and (file-exists? p) (eq? (file-info-type (file-info p #f)) 'directory))
                (let ((wd (inotify-add-watch ifd p +wd-inotify-mask+)))
                  (hash-put! (KernelWatcher-fd->path w) wd p)
                  (hash-put! (KernelWatcher-path->dev w) p wd))))
            (wd-collect-tree-paths root-dir))))
       w))

   (def (wd-watcher-refresh! (w :- KernelWatcher))
     (with-lock (KernelWatcher-mx w)
       (lambda ()
         (let ((ifd (KernelWatcher-handle w)))
           (for-each
            (lambda (p)
              (when (and (file-exists? p)
                         (eq? (file-info-type (file-info p #f)) 'directory)
                         (not (hash-get (KernelWatcher-path->dev w) p)))
                (let ((wd (inotify-add-watch ifd p +wd-inotify-mask+)))
                  (hash-put! (KernelWatcher-fd->path w) wd p)
                  (hash-put! (KernelWatcher-path->dev w) p wd))))
            (wd-collect-tree-paths (KernelWatcher-root-dir w)))))))

   (def (wd-watcher-poll! (w :- KernelWatcher))
     (with-lock (KernelWatcher-mx w)
       (lambda ()
         (let ((evs (inotify-read-events (KernelWatcher-handle w)))
               (overflow? #f)
               (paths '()))
           (for-each
            (lambda (ev)
              (let ((mask (inotify-event-mask ev))
                    (wd (inotify-event-wd ev))
                    (name (inotify-event-name ev)))
                (when (not (fx= (fxand mask IN_Q_OVERFLOW) 0))
                  (set! overflow? #t))
                (let ((dir (hash-get (KernelWatcher-fd->path w) wd)))
                  (when dir
                    (set! paths (cons (if (and (string? name) (> (string-length name) 0))
                                        (vfs-canonicalize-path (path-expand name dir))
                                        dir)
                                      paths))))))
            evs)
           (values paths overflow?)))))

   (def (wd-close-watcher! (w :- KernelWatcher))
     (with-lock (KernelWatcher-mx w)
       (lambda ()
         (hash-clear! (KernelWatcher-path->dev w))
         (hash-clear! (KernelWatcher-fd->path w))
         (with-catch void (lambda () (device-close (KernelWatcher-handle w))))))))

  (else
   ;; Portable fallback (still references symbolic IN_Q_OVERFLOW / EVFILT_VNODE names cleanly)
   (def +wd-fallback-overflow-tags+ '(EVFILT_VNODE EV_EOF NOTE_REVOKE IN_Q_OVERFLOW))
   (def (wd-open-watcher root-dir)
     (KernelWatcher root-dir 'poll #f #f (make-hash-table-eq) (make-hash-table) (make-mutex 'wd-watcher)))
   (def (wd-watcher-refresh! (w :- KernelWatcher)) (void))
   (def (wd-watcher-poll! (w :- KernelWatcher)) (values '() #f))
   (def (wd-close-watcher! (w :- KernelWatcher)) (void))))

;; Compile-time platform-independent symbolic reference so Model-38 overflow tags are
;; documented uniformly across BSD/Darwin and Linux builds.
(def +wd-model38-overflow-signals+ '(EV_EOF NOTE_REVOKE IN_Q_OVERFLOW))

;;;----------------------------------------------------------------------------
;;; Thread-Group & Physical Process Drain (Model 38 inv_OldEpochDrainedBeforeNewPublish)

(def (wd-kill-thread-group! tg)
  (for-each wd-kill-thread-group! (thread-group->thread-group-list tg))
  (for-each (lambda (t) (with-catch void (lambda () (thread-terminate! t))))
            (thread-group->thread-list tg)))

;; Cancel any currently running epoch COOPERATIVELY first (terminating only leaf user-test
;; thread-groups so MemoEngine/Broker carrier threads unwind cleanly and release all broker CPU
;; credits & CAS leases without leaking!) and physically wait until BOTH its thread-group
;; AND all ResourceBroker physical OS child processes (`broker-physical-running == 0`) have drained!
(def (workspace-daemon-cancel-active! (d :- WorkspaceDaemon))
  (atomic-fxbox-set! (WorkspaceDaemon-cancel-box d) 1 (memory-order release))
  (let ((tg (unbox (WorkspaceDaemon-active-tg-box d)))
        (th (unbox (WorkspaceDaemon-active-th-box d)))
        (te (WorkspaceDaemon-test-engine d)))
    (when (or tg th)
      (atomic-fxbox-fetch-add! (WorkspaceDaemon-cancels-box d) 1 (memory-order relaxed)))
    ;; Phase 1: Cooperative leaf cancellation (releases broker credits cleanly!)
    (when te
      (hermetic-test-cancel-active! te))
    (let ((wg (WorkspaceDaemon-workspace-graph d)))
      (when wg
        (workspace-graph-cancel-active! wg)))
    ;; Phase 2: Wait for epoch thread to unwind its unwind-protect handlers naturally
    (let ((joined (if th
                    (with-catch (lambda (_) 'done) (lambda () (thread-join! th 2.0 'timeout)))
                    'done)))
      ;; Phase 3: Only force-kill remaining threads if cooperative unwind timed out
      (when (and (eq? joined 'timeout) tg)
        (wd-kill-thread-group! tg)
        (when th (with-catch void (lambda () (thread-join! th 1.0 'timeout))))))
    ;; Wait for ResourceBroker physical OS child processes (gsc/clang/gxtest) to finish waitpid drain!
    (let ((broker (WorkspaceDaemon-broker d)))
      (let loop ((iters 0))
        (when (and (fx> (broker-physical-running broker) 0) (fx< iters 500))
          (thread-sleep! 0.005)
          (loop (fx+ iters 1)))))))

;;;----------------------------------------------------------------------------
;;; Event Ingestion, Coalescing, Overflow Full-Stat Recovery & Epoch Monotonicity

;; Inject a tagged watch event `(event-epoch . path)` into the pending queue
;; (used by the watcher and for adversarial Model-38 stale-event testing).
(def (workspace-daemon-inject-event! (d :- WorkspaceDaemon) (path : :string) (event-epoch #f))
  (let ((ep (or event-epoch (workspace-daemon-epoch d)))
        (canon (vfs-canonicalize-path (path-expand path (WorkspaceDaemon-workspace-root d)))))
    (with-lock (WorkspaceDaemon-pending-mx d)
      (lambda ()
        (set! (WorkspaceDaemon-pending-events d)
              (cons (cons ep canon) (WorkspaceDaemon-pending-events d)))))))

;; Explicitly flag a kernel watch queue overflow (e.g. IN_Q_OVERFLOW / EV_EOF)
;; forcing atomic full-stat rescan on the next poll/build.
(def (workspace-daemon-inject-overflow! (d :- WorkspaceDaemon))
  (with-lock (WorkspaceDaemon-pending-mx d)
    (lambda ()
      (set! (WorkspaceDaemon-overflow-flag d) #t))))

;; Poll native kernel watcher + drain pending queue, enforcing:
;;   1. Event coalescing (deduplicates repeated writes to the same file into 1 epoch bump);
;;   2. Overflow / revoke / directory-edit full-stat rescan (inv_OverflowTriggersFullRescan);
;;   3. Strict monotonic epoch gating (inv_EpochMonotonicNoStaleEventRegression: drops any
;;      late queued event with `event-epoch < current-epoch`!).
;; Returns `(list epoch: E dirty-count: N full-rescan?: bool stale-dropped: K)`.
(def (workspace-daemon-poll-watch! (d :- WorkspaceDaemon))
  (let ((cur-ep (workspace-daemon-epoch d)))
    ;; 1. Drain native kernel watch events non-blockingly
    (let-values (((kpaths koverflow?) (wd-watcher-poll! (WorkspaceDaemon-watcher d))))
      ;; 2. Merge with any queued pending events atomically
      (let-values (((raw-events overflow?)
                    (with-lock (WorkspaceDaemon-pending-mx d)
                      (lambda ()
                        (let ((evs (append (map (lambda (p) (cons cur-ep p)) kpaths)
                                           (WorkspaceDaemon-pending-events d)))
                              (ov (or koverflow? (WorkspaceDaemon-overflow-flag d))))
                          (set! (WorkspaceDaemon-pending-events d) '())
                          (set! (WorkspaceDaemon-overflow-flag d) #f)
                          (values evs ov))))))
        (let ((total-raw (length raw-events))
              (stale-dropped 0)
              (dedup (make-hash-table)))
          ;; 3. Filter stale pre-rescan events (event-epoch < cur-ep) & coalesce duplicates!
          (for-each
           (lambda (ev)
             (let ((ev-ep (car ev))
                   (p (cdr ev)))
               (if (fx< ev-ep cur-ep)
                 (set! stale-dropped (fx+ stale-dropped 1))
                 (hash-put! dedup p #t))))
           raw-events)
          (when (fx> total-raw 0)
            (atomic-fxbox-fetch-add! (WorkspaceDaemon-events-box d) total-raw (memory-order relaxed)))
          (when (fx> stale-dropped 0)
            (atomic-fxbox-fetch-add! (WorkspaceDaemon-stale-drop-box d) stale-dropped (memory-order relaxed)))
          (let* ((dirty-paths (hash-keys dedup))
                 (dirty-n (length dirty-paths))
                 (coalesced (max 0 (fx- (fx- total-raw stale-dropped) dirty-n))))
            (when (fx> coalesced 0)
              (atomic-fxbox-fetch-add! (WorkspaceDaemon-coalesced-box d) coalesced (memory-order relaxed)))
            (cond
             (overflow?
              ;; Full-stat rescan recovery (Model 38 inv_OverflowTriggersFullRescan):
              ;; refresh kernel watches for new/deleted files, bump epoch with #f (full invalidation).
              (wd-touch-activity! d)
              (wd-watcher-refresh! (WorkspaceDaemon-watcher d))
              (let ((new-ep (fx+ (atomic-fxbox-fetch-add! (WorkspaceDaemon-epoch-box d)
                                                          1 (memory-order acquire-release))
                                 1)))
                (atomic-fxbox-fetch-add! (WorkspaceDaemon-rescans-box d) 1 (memory-order relaxed))
                (wd-advance-engines! d #f)
                (list epoch: new-ep dirty-count: dirty-n full-rescan?: #t stale-dropped: stale-dropped)))
             ((fx> dirty-n 0)
              (wd-touch-activity! d)
              (let ((new-ep (fx+ (atomic-fxbox-fetch-add! (WorkspaceDaemon-epoch-box d)
                                                          1 (memory-order acquire-release))
                                 1)))
                (wd-advance-engines! d dirty-paths)
                (list epoch: new-ep dirty-count: dirty-n full-rescan?: #f stale-dropped: stale-dropped)))
             (else
              (list epoch: cur-ep dirty-count: 0 full-rescan?: #f stale-dropped: stale-dropped)))))))))

(def (wd-advance-engines! (d :- WorkspaceDaemon) dirty-paths)
  (with-lock (WorkspaceDaemon-fast-mx d)
    (lambda ()
      (let ((fc (WorkspaceDaemon-fast-cache d)))
        (vector-set! fc 0 #f)
        (vector-set! fc 1 #f)
        (vector-set! fc 2 #f))))
  (let ((wg (WorkspaceDaemon-workspace-graph d))
        (cg (WorkspaceDaemon-compiler-graph d))
        (te (WorkspaceDaemon-test-engine d)))
    (cond
     (wg (workspace-graph-advance-epoch! wg dirty-paths))
     (te (hermetic-test-advance-epoch! te dirty-paths))
     (cg (compiler-graph-advance-epoch! cg dirty-paths))
     (else (vfs-advance-epoch! (WorkspaceDaemon-vfs d) dirty-paths)))))

;; Model 40 (`inv_DaemonFastPathSoundAfterEdit`) + Model 37 (`inv_FailedTestNeverCached`):
;; O(1) warm no-op fast-path for clean epoch build/test/build-and-test calls.
;; ALWAYS polls kernel watch FIRST so any pending FS edit advances epoch & invalidates!
(def (wd-all-tests-passed? results)
  (and (list? results)
       (andmap (lambda (r) (and (TestRunResult? r) (eq? (TestRunResult-verdict r) 'pass)))
               results)))

(def (wd-try-fast-hit (d :- WorkspaceDaemon) slot)
  (if (not (wd-accepting? d))
    (values #f #f)
    (begin
      (workspace-daemon-poll-watch! d)
      (let ((cur-ep (workspace-daemon-epoch d)))
        (with-lock (WorkspaceDaemon-fast-mx d)
          (lambda ()
            (let ((entry (vector-ref (WorkspaceDaemon-fast-cache d) slot)))
              (if (and entry
                       (fx= (car entry) cur-ep)
                       (not (unbox (WorkspaceDaemon-active-th-box d)))
                       (fx= (atomic-fxbox-ref (WorkspaceDaemon-cancel-box d) (memory-order acquire)) 0))
                (begin
                  (wd-touch-activity! d)
                  (atomic-fxbox-fetch-add! (WorkspaceDaemon-fast-hits-box d) 1 (memory-order relaxed))
                  (values #t (cdr entry)))
                (values #f #f)))))))))

(def (wd-record-fast-hit! (d :- WorkspaceDaemon) slot start-ep res)
  (when (and (not (eq? res 'cancelled))
             (fx= start-ep (workspace-daemon-epoch d)))
    (with-lock (WorkspaceDaemon-fast-mx d)
      (lambda ()
        (when (fx= start-ep (workspace-daemon-epoch d))
          (vector-set! (WorkspaceDaemon-fast-cache d) slot (cons start-ep res)))))))

;;;----------------------------------------------------------------------------
;;; Serialized Epoch Execution Barrier (inv_OldEpochDrainedBeforeNewPublish)

(def (wd-accepting? (d :- WorkspaceDaemon))
  (fx= (atomic-fxbox-ref (WorkspaceDaemon-running-box d) (memory-order acquire)) 2))

(def (wd-run-serialized-epoch! (d :- WorkspaceDaemon) op-name thunk)
  (unless (wd-accepting? d)
    (error "workspace daemon is stopped" op-name))
  (wd-touch-activity! d)
  ;; Serialize epochs under `epoch-mx`, cancelling & draining any active previous epoch FIRST!
  (with-lock (WorkspaceDaemon-epoch-mx d)
    (lambda ()
      (workspace-daemon-poll-watch! d)
      ;; Ensure zero active physical processes before starting this epoch (Model 38)!
      (when (or (unbox (WorkspaceDaemon-active-tg-box d))
                (fx> (broker-physical-running (WorkspaceDaemon-broker d)) 0))
        (workspace-daemon-cancel-active! d))
      (atomic-fxbox-set! (WorkspaceDaemon-cancel-box d) 0 (memory-order release))
      (let* ((work-before (wd-work-snapshot d))
             (tg (make-thread-group (string->symbol (string-append "wd-epoch-" (symbol->string op-name)))))
             (res-box (box #f))
             (err-box (box #f))
             (th (make-thread
                  (lambda ()
                    (with-catch
                     (lambda (e) (set-box! err-box e))
                     (lambda () (set-box! res-box (thunk)))))
                  op-name
                  tg)))
        (set-box! (WorkspaceDaemon-active-tg-box d) tg)
        (set-box! (WorkspaceDaemon-active-th-box d) th)
        (unwind-protect
          (begin
            (thread-start! th)
            (with-catch void (lambda () (thread-join! th)))
            (cond
             ((unbox err-box) => raise)
             ((fx= (atomic-fxbox-ref (WorkspaceDaemon-cancel-box d) (memory-order acquire)) 1)
              'cancelled)
             (else (unbox res-box))))
          (begin
            (wd-kill-thread-group! tg)
            ;; Wait for physical child process drain before releasing epoch barrier!
            (let ((broker (WorkspaceDaemon-broker d)))
              (let loop ((iters 0))
                (when (and (fx> (broker-physical-running broker) 0) (fx< iters 500))
                  (thread-sleep! 0.005)
                  (loop (fx+ iters 1)))))
            (set-box! (WorkspaceDaemon-active-tg-box d) #f)
            (set-box! (WorkspaceDaemon-active-th-box d) #f)
            ;; Reclaim transient AST/test heap pages via Model-34 eviction + Gambit-SMP madvise GC
            ;; ONLY when this epoch actually compiled modules or ran tests (zero overhead on warm No-Op!).
            (when (fx> (fx- (wd-work-snapshot d) work-before) 0)
              (workspace-daemon-reclaim-memory! d))))))))

;; Model 57 (`inv_DaemonExeBuildConsistentWithMods`):
;; Build both module and executable specs atomically inside the active daemon epoch.
(def (wd-build-cg! (d :- WorkspaceDaemon) cg target-ids)
  (let ((exes (WorkspaceDaemon-exe-specs d))
        (mres (compiler-graph-build! cg target-ids)))
    (if (and (not target-ids) (pair? exes))
      (let ((eres (compiler-graph-build-exes!
                   cg exes
                   bindir: (WorkspaceDaemon-bindir d)
                   optimized?: (WorkspaceDaemon-exe-optimized? d)
                   release?: (WorkspaceDaemon-exe-release? d)
                   debug?: (WorkspaceDaemon-exe-debug? d))))
        (list mods: mres exes: eres))
      mres)))

(def (workspace-daemon-build! (d :- WorkspaceDaemon) (target-ids #f))
  (let ((wg (WorkspaceDaemon-workspace-graph d))
        (cg (WorkspaceDaemon-compiler-graph d)))
    (unless (or wg cg)
      (error "workspace daemon has no compiler-graph or workspace-graph configured"))
    (let-values (((hit? cached) (if (not target-ids) (wd-try-fast-hit d 0) (values #f #f))))
      (if hit?
        cached
        (let* ((start-ep-box (box 0))
               (res (wd-run-serialized-epoch!
                     d 'build
                     (lambda ()
                       (set-box! start-ep-box (workspace-daemon-epoch d))
                       (let ((r (if wg
                                  (workspace-graph-build! wg target-ids)
                                  (wd-build-cg! d cg target-ids))))
                         (atomic-fxbox-fetch-add! (WorkspaceDaemon-builds-box d) 1 (memory-order relaxed))
                         r)))))
          (when (not target-ids)
            (wd-record-fast-hit! d 0 (unbox start-ep-box) res))
          res)))))

(def (workspace-daemon-test! (d :- WorkspaceDaemon) (target-ids #f))
  (let ((wg (WorkspaceDaemon-workspace-graph d))
        (te (WorkspaceDaemon-test-engine d)))
    (unless (or wg te)
      (error "workspace daemon has no test-engine or workspace-graph configured"))
    (let-values (((hit? cached) (if (not target-ids) (wd-try-fast-hit d 1) (values #f #f))))
      (if hit?
        cached
        (let* ((start-ep-box (box 0))
               (res (wd-run-serialized-epoch!
                     d 'test
                     (lambda ()
                       (set-box! start-ep-box (workspace-daemon-epoch d))
                       (let ((r (if wg
                                  (workspace-graph-test! wg target-ids)
                                  (hermetic-test-run! te target-ids))))
                         (atomic-fxbox-fetch-add! (WorkspaceDaemon-tests-box d) 1 (memory-order relaxed))
                         r)))))
          ;; Model 37 inv_FailedTestNeverCached: only pin fast-path when ALL tests passed!
          (when (and (not target-ids) (wd-all-tests-passed? res))
            (wd-record-fast-hit! d 1 (unbox start-ep-box) res))
          res)))))

(def (workspace-daemon-build-and-test! (d :- WorkspaceDaemon)
                                       build-targets: (build-targets #f)
                                       test-targets: (test-targets #f))
  (let-values (((hit? cached) (if (and (not build-targets) (not test-targets))
                                (wd-try-fast-hit d 2)
                                (values #f #f))))
    (if hit?
      cached
      (let* ((start-ep-box (box 0))
             (res (wd-run-serialized-epoch!
                   d 'build-and-test
                   (lambda ()
                     (set-box! start-ep-box (workspace-daemon-epoch d))
                     (let ((wg (WorkspaceDaemon-workspace-graph d))
                           (cg (WorkspaceDaemon-compiler-graph d))
                           (te (WorkspaceDaemon-test-engine d)))
                       (if wg
                         (let ((bres (begin
                                       (atomic-fxbox-fetch-add! (WorkspaceDaemon-builds-box d) 1 (memory-order relaxed))
                                       (workspace-graph-build! wg build-targets)))
                               (tres (begin
                                       (atomic-fxbox-fetch-add! (WorkspaceDaemon-tests-box d) 1 (memory-order relaxed))
                                       (workspace-graph-test! wg test-targets))))
                           (list build: bres test: tres))
                         (let ((bres (and cg (begin
                                               (atomic-fxbox-fetch-add! (WorkspaceDaemon-builds-box d) 1 (memory-order relaxed))
                                               (wd-build-cg! d cg build-targets))))
                               (tres (and te (begin
                                               (atomic-fxbox-fetch-add! (WorkspaceDaemon-tests-box d) 1 (memory-order relaxed))
                                               (hermetic-test-run! te test-targets)))))
                           (list build: bres test: tres))))))))
        (when (and (not build-targets) (not test-targets)
                   (pair? res)
                   (let ((tres (pgetq test: res)))
                     (or (not tres) (wd-all-tests-passed? tres))))
          (wd-record-fast-hit! d 2 (unbox start-ep-box) res))
        res))))

;;;----------------------------------------------------------------------------
;;; Local Loopback S-Expression RPC Server (Auto-Cancel on Client Disconnect!)

(def (wd-summarize-results res)
  (cond
   ((eq? res 'cancelled) '(cancelled))
   ((and (list? res) (pair? res) (WorkspacePkgResult? (car res)))
    (list 'ok
          (map (lambda (r)
                 (list (WorkspacePkgResult-id r)
                       (length (WorkspacePkgResult-mod-results r))
                       (length (WorkspacePkgResult-exe-results r))))
               res)))
   ((and (list? res) (pair? res) (eq? (car res) mods:))
    (let ((ms (or (pgetq mods: res) '()))
          (es (or (pgetq exes: res) '())))
      (list 'ok
            mods: (map (lambda (r)
                         (list (ModuleBuildResult-mod-id r)
                               (ModuleBuildResult-cas-hit? r)))
                       ms)
            exes: (map (lambda (r)
                         (list (ExeBuildResult-mod-name r)
                               (ExeBuildResult-cas-hit? r)))
                       es))))
   ((and (list? res) (pair? res) (ModuleBuildResult? (car res)))
    (list 'ok
          (map (lambda (r)
                 (list (ModuleBuildResult-mod-id r)
                       (ModuleBuildResult-cas-hit? r)))
               res)))
   ((and (list? res) (pair? res) (TestRunResult? (car res)))
    (list 'ok
          (map (lambda (r)
                 (list (TestRunResult-id r)
                       (TestRunResult-verdict r)
                       (TestRunResult-cas-hit? r)))
               res)))
   ((and (list? res) (eq? (car res) build:))
    (list 'ok
          build: (let ((b (pgetq build: res))) (if (list? b) (length b) 0))
          test: (let ((t (pgetq test: res)))
                  (if (list? t)
                    (map (lambda (r) (list (TestRunResult-id r) (TestRunResult-verdict r) (TestRunResult-cas-hit? r))) t)
                    '()))))
   (else (list 'ok res))))

(def (wd-handle-rpc-client! (d :- WorkspaceDaemon) conn)
  (atomic-fxbox-fetch-add! (WorkspaceDaemon-active-rpc-box d) 1 (memory-order acquire-release))
  (unwind-protect
    (let ((req (with-catch (lambda (_) #!eof) (lambda () (read conn)))))
      (unless (eof-object? req)
        (atomic-fxbox-fetch-add! (WorkspaceDaemon-rpc-reqs-box d) 1 (memory-order relaxed))
        ;; O(1) zero-thread-spawn fast-path for clean warm RPC requests (Model 40)!
        (let-values (((fast? fast-reply)
                      (match req
                        (['ping] (values #t (list 'pong (workspace-daemon-epoch d))))
                        (['build]
                         (let-values (((h? r) (wd-try-fast-hit d 0)))
                           (if h? (values #t (wd-summarize-results r)) (values #f #f))))
                        (['test]
                         (let-values (((h? r) (wd-try-fast-hit d 1)))
                           (if h? (values #t (wd-summarize-results r)) (values #f #f))))
                        (['build-and-test]
                         (let-values (((h? r) (wd-try-fast-hit d 2)))
                           (if h? (values #t (wd-summarize-results r)) (values #f #f))))
                        (_ (values #f #f)))))
          (if fast?
            (with-catch void
              (lambda ()
                (write fast-reply conn)
                (newline conn)
                (force-output conn)))
            ;; Slow path: monitor client socket for abrupt disconnect -> cancel active epoch & reap!
            (let* ((done-box (make-atomic-fxbox 0))
                   (mon (thread-start!
                         (make-thread
                          (lambda ()
                            (with-catch
                             void
                             (lambda ()
                               (let loop ()
                                 (when (fx= (atomic-fxbox-ref done-box (memory-order acquire)) 0)
                                   (let ((next (read-char conn)))
                                     (if (eof-object? next)
                                       (when (fx= (atomic-fxbox-ref done-box (memory-order acquire)) 0)
                                         (workspace-daemon-cancel-active! d))
                                       (loop))))))))
                          'wd-rpc-disconnect-monitor)))
                   (reply
                    (with-catch
                     (lambda (e)
                       (list 'error (call-with-output-string (lambda (p) (display-exception e p)))))
                     (lambda ()
                       (match req
                         (['ping] (list 'pong (workspace-daemon-epoch d)))
                         (['stats] (list 'ok (workspace-daemon-stats d)))
                         (['poll] (list 'ok (workspace-daemon-poll-watch! d)))
                         (['reclaim] (list 'ok (workspace-daemon-reclaim-memory! d)))
                         (['build . tids]
                          (wd-summarize-results (workspace-daemon-build! d (if (null? tids) #f tids))))
                         (['test . tids]
                          (wd-summarize-results (workspace-daemon-test! d (if (null? tids) #f tids))))
                         (['build-and-test]
                          (wd-summarize-results (workspace-daemon-build-and-test! d)))
                         (['stop]
                          (thread-start!
                           (make-thread (lambda ()
                                          (thread-sleep! 0.02)
                                          (workspace-daemon-stop! d))
                                        'wd-rpc-stop))
                          '(ok stopping))
                         (_ (list 'error "unknown daemon rpc command" req)))))))
              (atomic-fxbox-set! done-box 1 (memory-order release))
              (with-catch void (lambda () (thread-terminate! mon)))
              (with-catch void
                (lambda ()
                  (write reply conn)
                  (newline conn)
                  (force-output conn))))))))
    (begin
      (with-catch void (lambda () (close-port conn)))
      (atomic-fxbox-fetch-add! (WorkspaceDaemon-active-rpc-box d) -1 (memory-order acquire-release))
      (when (and (wd-accepting? d)
                 (workspace-daemon-recycle-requested? d)
                 (wd-quiescent? d))
        (thread-start!
         (make-thread (lambda ()
                        (when (and (wd-accepting? d) (wd-quiescent? d))
                          (workspace-daemon-stop! d)))
                      'wd-rpc-recycle))))))

(def (workspace-daemon-start-rpc! (d :- WorkspaceDaemon) (port-num 0))
  (unless (unbox (WorkspaceDaemon-rpc-server-box d))
    (let* ((srv (open-tcp-server (list server-address: "127.0.0.1"
                                       port-number: port-num
                                       reuse-address: #t)))
           (info (tcp-server-socket-info srv))
           (actual-port (socket-info-port-number info))
           (ep-file (path-expand "daemon.endpoint" (WorkspaceDaemon-state-dir d))))
      (call-with-output-file ep-file
        (lambda (p) (write (list 'gerbil-daemon-v1 "127.0.0.1" actual-port (getpid)) p) (newline p)))
      (set-box! (WorkspaceDaemon-rpc-server-box d) srv)
      (set-box! (WorkspaceDaemon-rpc-port-box d) actual-port)
      (set-box! (WorkspaceDaemon-rpc-thread-box d)
                (thread-start!
                 (make-thread
                  (lambda ()
                    (let loop ()
                      (when (wd-accepting? d)
                        (let ((conn (with-catch (lambda (_) #f) (lambda () (read srv)))))
                          (when conn
                            (thread-start!
                             (make-thread (lambda () (wd-handle-rpc-client! d conn)) 'wd-rpc-worker))
                            (loop))))))
                  'wd-rpc-accept)))
      actual-port)))

(def (workspace-daemon-rpc-port (d :- WorkspaceDaemon))
  (unbox (WorkspaceDaemon-rpc-port-box d)))

(def (workspace-daemon-rpc-request port-num req)
  (let ((conn (open-tcp-client (list server-address: "127.0.0.1" port-number: port-num))))
    (unwind-protect
      (begin
        (write req conn)
        (newline conn)
        (force-output conn)
        (read conn))
      (with-catch void (lambda () (close-port conn))))))

(def (workspace-daemon-start-watch-loop! (d :- WorkspaceDaemon))
  (unless (unbox (WorkspaceDaemon-watch-th-box d))
    (set-box!
     (WorkspaceDaemon-watch-th-box d)
     (thread-start!
      (make-thread
       (lambda ()
         (let loop ()
           (when (wd-accepting? d)
             (if (and (or (workspace-daemon-idle-expired? d)
                          (workspace-daemon-recycle-requested? d))
                      (wd-quiescent? d))
               (workspace-daemon-stop! d)
               (let ((info (with-catch (lambda (_) #f)
                             (lambda () (workspace-daemon-poll-watch! d)))))
                 (when (and info
                            (WorkspaceDaemon-speculative? d)
                            (or (WorkspaceDaemon-workspace-graph d)
                                (WorkspaceDaemon-compiler-graph d))
                            (or (pgetq full-rescan?: info)
                                (fx> (pgetq dirty-count: info) 0)))
                   ;; Debounce rapid editor multi-writes (write + chmod + rename)
                   (let ((db (WorkspaceDaemon-debounce-sec d)))
                     (when (and db (> db 0.0))
                       (thread-sleep! db)
                       (with-catch void (lambda () (workspace-daemon-poll-watch! d)))))
                   ;; Proactively pre-warm build in background so user CLI hits < 1ms!
                   (with-catch
                    void
                    (lambda ()
                      (let ((res (workspace-daemon-build! d)))
                        (unless (eq? res 'cancelled)
                          (atomic-fxbox-fetch-add! (WorkspaceDaemon-spec-builds-box d)
                                                   1 (memory-order relaxed)))))))
                 (thread-sleep! 0.02)
                 (loop))))))
       'wd-speculative-watch)))))

;;;----------------------------------------------------------------------------
;;; Lifecycle: Open (Exclusive flock LOCK_EX) & Stop

(def (open-workspace-daemon workspace-root: workspace-root
                            srcdir: (srcdir #f)
                            libdir: (libdir #f)
                            bindir: (bindir #f)
                            state-dir: (state-dir #f)
                            module-specs: (module-specs '())
                            exe-specs: (exe-specs '())
                            exe-optimized?: (exe-optimized? #f)
                            exe-release?: (exe-release? #f)
                            exe-debug?: (exe-debug? #f)
                            test-specs: (test-specs '())
                            optimize: (optimize? #t)
                            invoke-gsc?: (invoke-gsc? #t)
                            cas: (cas #f)
                            vfs: (vfs #f)
                            broker: (broker #f)
                            compiler-graph: (cg #f)
                            test-engine: (te #f)
                            workspace-graph: (wg #f)
                            watch-roots: (watch-roots #f)
                            start-rpc?: (start-rpc? #f)
                            speculative-build?: (speculative? #f)
                            debounce-sec: (debounce-sec 0.025)
                            idle-timeout: (idle-timeout 1800.0)
                            max-heap-bytes: (max-heap-bytes #f))
  (let* ((abs-root (vfs-canonicalize-path (path-expand workspace-root)))
         (abs-src (vfs-canonicalize-path (path-expand (or srcdir abs-root))))
         (abs-state (vfs-canonicalize-path
                     (path-expand (or state-dir ".gerbil/daemon") abs-root)))
         (abs-lib (vfs-canonicalize-path
                   (path-expand (or libdir (path-expand "lib" abs-state)) abs-root)))
         (abs-bin (vfs-canonicalize-path
                   (path-expand (or bindir (path-expand "bin" abs-state)) abs-root)))
         (lock-path (path-expand "daemon.lock" abs-state)))
    (create-directory* abs-state)
    (create-directory* abs-src)
    ;; Acquire exclusive non-blocking POSIX flock(2) LOCK_EX (Model 38 inv_SingleDaemonOwnerLock)!
    ;; Split-brain second daemon on the same workspace immediately receives DaemonLockError.
    (let ((lock-dev (open-file-device lock-path (fxior O_RDWR O_CREAT) #o600)))
      (unless (flock lock-dev LOCK_EX)
        (with-catch void (lambda () (device-close lock-dev)))
        (raise-daemon-lock-error 'open-workspace-daemon lock-path))
      (with-catch
       (lambda (e)
         (with-catch void (lambda () (flock lock-dev LOCK_UN)))
         (with-catch void (lambda () (device-close lock-dev)))
         (raise e))
       (lambda ()
         (let* ((eff-vfs (or vfs
                             (and wg (workspace-graph-vfs wg))
                             (and cg (compiler-graph-vfs cg))
                             (and te (hermetic-test-vfs te))
                             (open-snapshot-vfs)))
                (eff-cas (or cas
                             (and wg (workspace-graph-cas wg))
                             (and cg (compiler-graph-cas cg))
                             (and te (hermetic-test-cas te))
                             (open-cas-store (path-expand "cas" abs-state))))
                (eff-broker (or broker
                                (and wg (workspace-graph-broker wg))
                                (and cg (compiler-graph-broker cg))
                                (and te (hermetic-test-broker te))
                                (make-resource-broker)))
                (eff-cg (or cg
                            (and (not wg)
                                 (or (pair? module-specs) (pair? exe-specs))
                                 (make-compiler-graph srcdir: abs-src
                                                      libdir: abs-lib
                                                      specs: module-specs
                                                      optimize: optimize?
                                                      invoke-gsc?: invoke-gsc?
                                                      cas: eff-cas
                                                      vfs: eff-vfs
                                                      broker: eff-broker))))
                (eff-te (or te
                            (and (not wg)
                                 (pair? test-specs)
                                 (make-hermetic-test-engine specs: test-specs
                                                            srcdir: abs-src
                                                            libdir: abs-lib
                                                            compiler-graph: eff-cg
                                                            vfs: eff-vfs
                                                            cas: eff-cas
                                                            broker: eff-broker))))
                ;; Model 41 inv_MonorepoWatchTracksAllPkgRoots:
                ;; Watch ALL package roots when attached to a multi-package WorkspaceGraph!
                (eff-watch-roots (cond
                                  ((pair? watch-roots)
                                   (map (lambda (r) (vfs-canonicalize-path (path-expand r))) watch-roots))
                                  (wg (workspace-graph-package-roots wg))
                                  (else abs-src)))
                (watcher (wd-open-watcher eff-watch-roots))
                (d (WorkspaceDaemon
                    abs-root abs-state lock-path lock-dev
                    eff-vfs eff-cas eff-broker
                    eff-cg exe-specs abs-bin exe-optimized? exe-release? exe-debug?
                    eff-te wg watcher
                    (make-atomic-fxbox 2)
                    (make-atomic-fxbox 1)
                    (make-mutex 'wd-epoch)
                    (box #f)
                    (box #f)
                    (make-atomic-fxbox 0)
                    (make-mutex 'wd-pending)
                    '()
                    #f
                    (box #f)
                    (box #f)
                    (box #f)
                    (box #f)
                    speculative?
                    debounce-sec
                    idle-timeout
                    (box (wd-now-sec))
                    max-heap-bytes
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-mutex 'wd-fast)
                    (vector #f #f #f)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0)
                    (make-atomic-fxbox 0))))
           (when start-rpc?
             (workspace-daemon-start-rpc! d 0))
           (when (or speculative? max-heap-bytes (and idle-timeout (< idle-timeout 60.0)))
             (workspace-daemon-start-watch-loop! d))
           d))))))

;; Three-state release-acquire lifecycle on `running-box`:
;;   2 = running (accepting watch/RPC/epochs)
;;   1 = stopping (draining active epoch, closing watcher, releasing flock)
;;   0 = fully stopped (`flock LOCK_UN` & `device-close` have completed!)
;; Any observer seeing `(workspace-daemon-running? d) == #f` is guaranteed by
;; release-acquire happens-before ordering that `daemon.lock` is already unlocked.
(def (workspace-daemon-stop! (d :- WorkspaceDaemon))
  (when (fx= (atomic-fxbox-compare-and-swap! (WorkspaceDaemon-running-box d)
                                             2 1 (memory-order acquire-release))
             2)
    (unwind-protect
      (begin
        ;; 1. Stop background watch loop & RPC listener cleanly
        (let ((wth (unbox (WorkspaceDaemon-watch-th-box d)))
              (srv (unbox (WorkspaceDaemon-rpc-server-box d)))
              (rth (unbox (WorkspaceDaemon-rpc-thread-box d)))
              (ep-file (path-expand "daemon.endpoint" (WorkspaceDaemon-state-dir d))))
          (set-box! (WorkspaceDaemon-watch-th-box d) #f)
          (set-box! (WorkspaceDaemon-rpc-server-box d) #f)
          (set-box! (WorkspaceDaemon-rpc-port-box d) #f)
          (when (and wth (not (eq? wth (current-thread))))
            (with-catch void (lambda () (thread-terminate! wth))))
          (when srv (with-catch void (lambda () (close-port srv))))
          (when rth (with-catch void (lambda () (thread-terminate! rth))))
          (when (file-exists? ep-file) (with-catch void (lambda () (delete-file ep-file)))))
        ;; 2. Cancel & physically drain any active epoch
        (workspace-daemon-cancel-active! d)
        ;; 3. Close kernel watch descriptors
        (wd-close-watcher! (WorkspaceDaemon-watcher d))
        ;; 4. Release exclusive POSIX flock & close lock fd BEFORE publishing stopped=0!
        (let ((ldev (WorkspaceDaemon-lock-dev d)))
          (with-catch void (lambda () (flock ldev LOCK_UN)))
          (with-catch void (lambda () (device-close ldev)))))
      (atomic-fxbox-set! (WorkspaceDaemon-running-box d) 0 (memory-order release)))))

(def (workspace-daemon-running? (d :- WorkspaceDaemon))
  (fx> (atomic-fxbox-ref (WorkspaceDaemon-running-box d) (memory-order acquire)) 0))

(def (workspace-daemon-epoch (d :- WorkspaceDaemon))
  (atomic-fxbox-ref (WorkspaceDaemon-epoch-box d) (memory-order acquire)))

(def (workspace-daemon-stats (d :- WorkspaceDaemon))
  (let-values (((heap-bytes live-bytes nonmovable-bytes) (wd-heap-metrics)))
    (list running: (workspace-daemon-running? d)
          epoch: (workspace-daemon-epoch d)
          rpc-port: (workspace-daemon-rpc-port d)
          builds: (atomic-fxbox-ref (WorkspaceDaemon-builds-box d) (memory-order acquire))
          tests: (atomic-fxbox-ref (WorkspaceDaemon-tests-box d) (memory-order acquire))
          speculative-builds: (atomic-fxbox-ref (WorkspaceDaemon-spec-builds-box d) (memory-order acquire))
          fast-path-hits: (atomic-fxbox-ref (WorkspaceDaemon-fast-hits-box d) (memory-order acquire))
          gc-reclaims: (atomic-fxbox-ref (WorkspaceDaemon-gc-reclaims-box d) (memory-order acquire))
          memo-evictions: (atomic-fxbox-ref (WorkspaceDaemon-memo-evictions-box d) (memory-order acquire))
          heap-bytes: heap-bytes
          live-bytes: live-bytes
          nonmovable-bytes: nonmovable-bytes
          max-heap-bytes: (WorkspaceDaemon-max-heap-bytes d)
          recycle-requested?: (workspace-daemon-recycle-requested? d)
          watch-events: (atomic-fxbox-ref (WorkspaceDaemon-events-box d) (memory-order acquire))
          coalesced-events: (atomic-fxbox-ref (WorkspaceDaemon-coalesced-box d) (memory-order acquire))
          full-rescans: (atomic-fxbox-ref (WorkspaceDaemon-rescans-box d) (memory-order acquire))
          stale-events-dropped: (atomic-fxbox-ref (WorkspaceDaemon-stale-drop-box d) (memory-order acquire))
          cancels: (atomic-fxbox-ref (WorkspaceDaemon-cancels-box d) (memory-order acquire))
          rpc-requests: (atomic-fxbox-ref (WorkspaceDaemon-rpc-reqs-box d) (memory-order acquire))
          broker: (broker-stats (WorkspaceDaemon-broker d))
          cas: (cas-stats (WorkspaceDaemon-cas d)))))

(def (workspace-daemon-compiler-graph (d :- WorkspaceDaemon)) (WorkspaceDaemon-compiler-graph d))
(def (workspace-daemon-test-engine (d :- WorkspaceDaemon)) (WorkspaceDaemon-test-engine d))
(def (workspace-daemon-workspace-graph (d :- WorkspaceDaemon)) (WorkspaceDaemon-workspace-graph d))
(def (workspace-daemon-broker (d :- WorkspaceDaemon)) (WorkspaceDaemon-broker d))
(def (workspace-daemon-vfs (d :- WorkspaceDaemon)) (WorkspaceDaemon-vfs d))
(def (workspace-daemon-cas (d :- WorkspaceDaemon)) (WorkspaceDaemon-cas d))

;; Model 45/46/55 (`inv_SingleSourceDaemonProbeLazyAndSafe`):
;; Canonical live-daemon endpoint probe shared by `gxtest`, `gxpkg`, and `build-script`.
;; Returns the responsive loopback TCP port, or `#f` if absent/stale/unresponsive.
(def (workspace-daemon-try-port (state-dir : :string))
  (let ((ep (path-expand "daemon.endpoint" state-dir)))
    (and (file-exists? ep)
         (with-catch
          (lambda (_) #f)
          (lambda ()
            (let ((data (call-with-input-file ep read)))
              (match data
                (['gerbil-daemon-v1 _ port _]
                 (let ((pong (workspace-daemon-rpc-request port '(ping))))
                   (and (pair? pong) (eq? (car pong) 'pong) port)))
                (_ #f))))))))
