;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; support for library build scripts
;;; build-spec: see documentation in doc/reference/make.md

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-build-cores
                 available-perf-cores
                 available-host-mem-mb
                 worker-heap-cap-kb
                 env-with-worker-gambopt
                 abort-pending-compile-jobs!
                 compile-executor-pending-count
                 current-compile-bundle-libdir
                 current-dynamic-stage-cas-hook
                 jobserver-with-root
                 jobserver-with-token)
        :gerbil/expander
        :std/sync/completion
        :std/sync/channel
        :std/sync/nursery
        :std/sync/semaphore
        :std/list/list
        :std/list/list-builder
        :std/list/plist
        :std/string/path
        :std/iter)
(export make
        make-clean
        build-directory-bundle!
        shell-config
        env-cppflags
        env-ldflags
        include-gambit-sharp
        pkg-config
        pkg-config-libs
        pkg-config-cflags
        ldflags
        cppflags
        append-options
        enable-shared?
        stage0-worker-pool-stats
        bundle-link-cas-stats
        make-priority-workq
        workq-put!
        workq-get!
        workq-close!
        compute-critical-path-weights)

(def default-gambit-gsc (path-expand "~~bin/gsc"))
(def default-gerbil-gxc (path-expand "~~bin/gxc"))
(def default-gerbil-gxi (path-expand "~~bin/gxi"))

(def (gerbil-gxi)
  (or (getenv "GERBIL_GXI" #f)
      (let* ((gsc (gerbil-gsc))
             (cand (and (string? gsc) (path-expand "gxi" (path-directory gsc)))))
        (if (and cand (file-exists? cand))
          cand
          default-gerbil-gxi))))

;; Model 68: Critical-Path LPT Priority Ready-Queue (`make-priority-workq`)
;; and Transitive Critical-Path Weight Estimator (`compute-critical-path-weights`).
;; Pops ready modules by max `cp(u) = size(u) + max_{v in dependents(u)} cp(v)`
;; so heavy tail modules and their prerequisite chains launch at `t = 0`.
(defstruct %priority-workq (mx sem items waiters closed?) final: #t)

(def (make-priority-workq)
  (make-%priority-workq (make-mutex 'std/make/priority-workq)
                        (make-semaphore 0)
                        '()
                        0
                        #f))

(def (workq-put! q priority item)
  (let ((pushed?
         (with-lock (%priority-workq-mx q)
           (lambda ()
             (if (%priority-workq-closed? q)
               #f
               (begin
                 (set! (%priority-workq-items q)
                   (cons (cons priority item) (%priority-workq-items q)))
                 #t))))))
    (when pushed?
      (semaphore-release! (%priority-workq-sem q)))
    pushed?))

(def (workq-pop-max! q)
  (let ((xs (%priority-workq-items q)))
    (let find-best ((cur (cdr xs)) (best (car xs)))
      (if (null? cur)
        (begin
          (let remove ((rest xs) (acc '()))
            (cond
             ((null? rest)
              (set! (%priority-workq-items q) (reverse acc)))
             ((eq? (car rest) best)
              (set! (%priority-workq-items q) (append (reverse acc) (cdr rest))))
             (else
              (remove (cdr rest) (cons (car rest) acc)))))
          (cdr best))
        (let ((hd (car cur)))
          (find-best (cdr cur) (if (> (car hd) (car best)) hd best)))))))

(def (workq-get! q)
  (let loop ()
    (let ((res
           (with-lock (%priority-workq-mx q)
             (lambda ()
               (cond
                ((pair? (%priority-workq-items q))
                 (cons 'item (workq-pop-max! q)))
                ((%priority-workq-closed? q)
                 'eof)
                (else
                 (set! (%priority-workq-waiters q)
                   (fx1+ (%priority-workq-waiters q)))
                 'wait))))))
      (cond
       ((eq? res 'eof) #!eof)
       ((pair? res) (cdr res))
       (else
        (unwind-protect
          (semaphore-acquire! (%priority-workq-sem q))
          (with-lock (%priority-workq-mx q)
            (lambda ()
              (set! (%priority-workq-waiters q)
                (fx- (%priority-workq-waiters q) 1)))))
        (loop))))))

(def (workq-close! q)
  (let ((to-wake
         (with-lock (%priority-workq-mx q)
           (lambda ()
             (if (%priority-workq-closed? q)
               0
               (begin
                 (set! (%priority-workq-closed? q) #t)
                 (%priority-workq-waiters q)))))))
    (let loop ((n to-wake))
      (when (fx> n 0)
        (semaphore-release! (%priority-workq-sem q))
        (loop (fx- n 1))))))

(def (compute-critical-path-weights ids src-paths pre-deps)
  (let ((id-set (make-hash-table-eq))
        (dependents (make-hash-table-eq))
        (sizes (make-hash-table-eq))
        (memo (make-hash-table-eq))
        (visiting (make-hash-table-eq)))
    (for-each
      (lambda (id)
        (hash-put! id-set id #t)
        (let* ((f (hash-get src-paths id))
               (sz (if (and (string? f) (file-exists? f))
                     (with-catch (lambda (_) 1)
                       (lambda () (max 1 (file-info-size (file-info f #t)))))
                     1)))
          (hash-put! sizes id sz)))
      ids)
    (for-each
      (lambda (id)
        (for-each
          (lambda (dep)
            (when (and (not (eq? dep id)) (hash-get id-set dep))
              (hash-put! dependents dep (cons id (hash-ref dependents dep '())))))
          (hash-ref pre-deps id '())))
      ids)
    (letrec ((cp
              (lambda (u)
                (or (hash-get memo u)
                    (if (hash-get visiting u)
                      (hash-ref sizes u 1)
                      (begin
                        (hash-put! visiting u #t)
                        (let ((best-child
                               (foldl (lambda (v acc) (max acc (cp v)))
                                      0
                                      (hash-ref dependents u '()))))
                          (hash-remove! visiting u)
                          (let ((w (+ (hash-ref sizes u 1) best-child)))
                            (hash-put! memo u w)
                            w))))))))
      (for-each cp ids)
      memo)))

;; Model 67 v3: Process-Isolated Bounded-Heap Stage-0 Worker Pool with
;; Elastic Work-Conserving Stage-0/Stage-1 Partitioning.
;; Expands & emits `.ssi`/`.ssxi.ss`/`~N.scm`/`static/*.scm` inside isolated `gxi`
;; subprocesses pinned to `GAMBOPT=p1,l50,h<cap-KB>` using native `current-compilation-output`,
;; then hands emitted `.scm` jobs back to the coordinator's single `compile-executor`
;; (preserving 2-stage DAG + live-DAG `exe:` sharing). Workers recycle on
;; `max-jobs` (64) or live-heap > 40% of `max-heap` (before Gambit's copying-GC cliff),
;; returning 100% of physical pages to OS while keeping warm `.ssi` caches intact.
(def +stage0-worker-max-jobs+ 64)
(def +stage0-pool-min-dirty+ 4)
(def +stage0-stats-mx+ (make-mutex 'std/make/stage0-stats))
(def +stage0-last-runs+ 0)
(def +stage0-last-recycles+ 0)
(def +stage0-last-overflow-retries+ 0)
(def +stage0-last-need-deps+ 0)

(def (stage0-worker-pool-stats)
  (with-lock +stage0-stats-mx+
    (lambda ()
      (vector +stage0-last-runs+
              +stage0-last-recycles+
              +stage0-last-overflow-retries+
              +stage0-last-need-deps+))))

(def +bundle-cas-stats-mx+ (make-mutex 'std/make/bundle-cas-stats))
(def +bundle-cas-last-hits+ 0)
(def +bundle-cas-last-misses+ 0)
(def +bundle-cas-last-native-links+ 0)

(def (bundle-link-cas-stats)
  (with-lock +bundle-cas-stats-mx+
    (lambda ()
      (vector +bundle-cas-last-hits+
              +bundle-cas-last-misses+
              +bundle-cas-last-native-links+))))

(defstruct stage0-worker (proc seq jobs cap-kb closed?))

(def +stage0-worker-loop-expr+
  (string-append
   "(import :gerbil/expander :gerbil/compiler :gerbil/compiler/base) "
   "(let ((out-port (current-output-port)) "
   "      (home-lib (path-expand \"\" (path-normalize (path-expand \"lib\" (gerbil-home)))))) "
   "  (define (strip-nest id) "
   "    (let* ((s (symbol->string id)) (len (string-length s))) "
   "      (let lp ((i 0)) "
   "        (cond ((fx>= i len) id) "
   "              ((eqv? (string-ref s i) #\\~) (string->symbol (substring s 0 i))) "
   "              (else (lp (fx1+ i))))))) "
   "  (define (ctx-path-str ctx) "
   "    (let ((mp (and (module-context? ctx) (module-context-path ctx)))) "
   "      (cond ((string? mp) mp) "
   "            ((and (pair? mp) (string? (car mp))) (car mp)) "
   "            (else #f)))) "
   "  (define (collect-deps mod self-id) "
   "    (let ((seen (make-hash-table-eq)) (acc (quote ())) (ss-paths (quote ()))) "
   "      (define (add! in) "
   "        (cond "
   "         ((or (module-context? in) (prelude-context? in)) "
   "          (let ((did (expander-context-id in))) "
   "            (when did "
   "              (let ((top (strip-nest did))) "
   "                (when (and (not (eq? top self-id)) (not (hash-get seen top))) "
   "                  (hash-put! seen top #t) (set! acc (cons top acc)) "
   "                  (let ((p (ctx-path-str in))) "
   "                    (when (and p (string-suffix? \".ss\" p)) "
   "                      (set! ss-paths (cons p ss-paths))))))))) "
   "         ((module-import? in) (add! (module-import-source in))) "
   "         ((module-export? in) (add! (module-export-context in))) "
   "         ((import-set? in) (add! (import-set-source in))))) "
   "      (let ((pre (core-context-prelude mod))) (when pre (add! pre))) "
   "      (for-each add! (module-context-import mod)) "
   "      (cons acc ss-paths))) "
   "  (define (collect-transitive-cas-deps mod self-id srcpath) "
   "    (let ((visited (make-hash-table-eq)) (dep-ids (make-hash-table-eq)) (dep-files (make-hash-table))) "
   "      (define (add-file! p) "
   "        (when (and (string? p) (file-exists? p)) "
   "          (let ((np (path-normalize (path-expand p)))) "
   "            (unless (string-prefix? home-lib np) "
   "              (hash-put! dep-files np #t))))) "
   "      (define (add-fps! np) "
   "        (let ((fps (hash-get gx#__module-source-fingerprints np))) "
   "          (when (list? fps) "
   "            (for-each (lambda (e) (when (pair? e) (add-file! (car e)))) fps)))) "
   "      (define (visit-ctx! c) "
   "        (when (and c (not (hash-get visited c))) "
   "          (hash-put! visited c #t) "
   "          (let ((did (expander-context-id c))) "
   "            (when did "
   "              (let ((top (strip-nest did))) "
   "                (unless (eq? top self-id) "
   "                  (hash-put! dep-ids top #t) "
   "                  (let ((p (ctx-path-str c))) "
   "                    (when (and p (file-exists? p)) "
   "                      (let ((np (path-normalize (path-expand p)))) "
   "                        (unless (string-prefix? home-lib np) "
   "                          (hash-put! dep-files np #t) "
   "                          (add-fps! np) "
   "                          (when (string-suffix? \".ssi\" np) "
   "                            (let* ((base (path-strip-extension np)) "
   "                                   (ssxi (string-append base \".ssxi.ss\"))) "
   "                              (when (file-exists? ssxi) (hash-put! dep-files ssxi #t)) "
   "                              (let ((ph0 (string-append base \"~0.scm\"))) "
   "                                (when (file-exists? ph0) (hash-put! dep-files ph0 #t))) "
   "                              (let lp ((k 1)) "
   "                                (let ((ph (string-append base \"~\" (number->string k) \".scm\"))) "
   "                                  (when (file-exists? ph) "
   "                                    (hash-put! dep-files ph #t) "
   "                                    (lp (fx1+ k))))))))))))))) "
   "          (let ((pre (core-context-prelude c))) (when pre (visit! pre))) "
   "          (when (module-context? c) (for-each visit! (module-context-import c))))) "
   "      (define (visit! in) "
   "        (cond "
   "         ((or (module-context? in) (prelude-context? in)) (visit-ctx! in)) "
   "         ((module-import? in) (visit! (module-import-source in))) "
   "         ((module-export? in) (visit! (module-export-context in))) "
   "         ((import-set? in) (visit! (import-set-source in))))) "
   "      (visit-ctx! mod) "
   "      (add-fps! (path-normalize (path-expand srcpath))) "
   "      (cons (hash-keys dep-ids) (hash-keys dep-files)))) "
   "  (define (over-watermark? recycle-bytes) "
   "    (let* ((ps (##process-statistics)) "
   "           (live (max (f64vector-ref ps 15) (+ (f64vector-ref ps 17) (f64vector-ref ps 19))))) "
   "      (> live recycle-bytes))) "
   "  (define (find-missing-active-dep-in-exn e active-tbl done-tbl) "
   "    (let ((msg (call-with-output-string (lambda (p) (display-exception e p)))) "
   "          (hits (quote ()))) "
   "      (when (or (string-contains msg \"Cannot find library module\") "
   "                (string-contains msg \"cannot find library module\")) "
   "        (hash-for-each "
   "         (lambda (id _) "
   "           (when (not (hash-get done-tbl id)) "
   "             (let ((sym-str (string-append \":\" (symbol->string id)))) "
   "               (when (string-contains msg sym-str) "
   "                 (set! hits (cons id hits)))))) "
   "         active-tbl)) "
   "      hits)) "
   "  (let loop () "
   "    (let ((req (read))) "
   "      (unless (eof-object? req) "
   "        (let* ((seq (list-ref req 0)) "
   "               (srcdir (list-ref req 1)) "
   "               (pkg-bundle-dir (list-ref req 2)) "
   "               (w-load-path (list-ref req 3)) "
   "               (srcpath (list-ref req 4)) "
   "               (gxc-opts (list-ref req 5)) "
   "               (active-ids (list-ref req 6)) "
   "               (completed-ids (list-ref req 7)) "
   "               (recycle-bytes (list-ref req 8)) "
   "               (active-tbl (make-hash-table-eq)) "
   "               (done-tbl (make-hash-table-eq))) "
   "          (for-each (lambda (x) (hash-put! active-tbl x #t)) active-ids) "
   "          (for-each (lambda (x) (hash-put! done-tbl x #t)) completed-ids) "
   "          (with-catch "
   "           (lambda (e) "
   "             (let ((missing (find-missing-active-dep-in-exn e active-tbl done-tbl))) "
   "               (if (pair? missing) "
   "                 (begin "
   "                   (with-catch void (lambda () (core-invalidate-module! srcpath))) "
   "                   (write (list (quote __STAGE0_REPLY__) seq (quote need-deps) missing #f) out-port) "
   "                   (newline out-port) (force-output out-port)) "
   "                 (let ((msg (call-with-output-string (lambda (p) (display-exception e p))))) "
   "                   (write (list (quote __STAGE0_REPLY__) seq (quote err) msg) out-port) "
   "                   (newline out-port) (force-output out-port))))) "
   "           (lambda () "
   "             (current-directory srcdir) "
   "             (set-load-path! w-load-path) "
   "             (parameterize ((current-compilation-target (quote C)) "
   "                            (current-compile-bundle-libdir pkg-bundle-dir) "
   "                            (current-expander-compiling? #t)) "
   "               (let* ((mod (import-module srcpath #f #f)) "
   "                      (eid (expander-context-id mod)) "
   "                      (dep-info (collect-deps mod eid)) "
   "                      (deps (car dep-info)) "
   "                      (dep-ss-paths (cdr dep-info)) "
   "                      (missing (filter (lambda (d) "
   "                                         (and (hash-get active-tbl d) "
   "                                              (not (hash-get done-tbl d)))) "
   "                                       deps))) "
   "                 (if (pair? missing) "
   "                   (begin "
   "                     (core-invalidate-module! srcpath) "
   "                     (write (list (quote __STAGE0_REPLY__) seq (quote need-deps) missing #t) out-port) "
   "                     (newline out-port) (force-output out-port)) "
   "                   (let ((co (vector (make-mutex (quote stage0/out)) "
   "                                     (make-hash-table) (quote ()) (make-hash-table)))) "
   "                     (parameterize ((current-compilation-output co)) "
   "                       (compile-module srcpath gxc-opts)) "
   "                     (let* ((cas-deps (collect-transitive-cas-deps mod eid srcpath)) "
   "                            (raw (reverse (vector-ref co 2))) "
   "                            (jobs (map (lambda (e) "
   "                                         (list (list-ref e 0) (list-ref e 2) "
   "                                               (list-ref e 3) (list-ref e 4))) "
   "                                       raw)) "
   "                            (emitted (hash-keys (vector-ref co 1))) "
   "                            (rec? (over-watermark? recycle-bytes))) "
   "                       (with-catch void (lambda () (core-invalidate-module! srcpath))) "
   "                       (for-each (lambda (p) (with-catch void (lambda () (core-invalidate-module! p)))) dep-ss-paths) "
   "                       (write (list (quote __STAGE0_REPLY__) seq (quote ok) jobs rec? "
   "                                    (car cas-deps) (cdr cas-deps) emitted) out-port) "
   "                       (newline out-port) (force-output out-port))))))))) "
   "        (loop)))))"))

(def (stage0-pool-spec-eligible? spec)
  (cond
   ((string? spec) #t)
   ((and (pair? spec) (eq? (car spec) gxc:) (pair? (cdr spec)) (string? (cadr spec)))
    (not (and (pair? (cddr spec))
              (pair? (caddr spec))
              (eq? (caaddr spec) submodules:))))
   (else #f)))

(def (stage0-spec-modf-and-opts spec)
  (if (string? spec)
    (values spec '())
    (values (cadr spec) (gsc-compile-opts (cddr spec)))))

(def (make-stage0-worker-pool max-workers)
  (let* ((mx (make-mutex 'std/make/stage0-pool))
         (idle '())
         (closed? #f)
         (gxi-path (gerbil-gxi))
         (host-mb (available-host-mem-mb))
         ;; With Gambit-SMP's verified max_heap Concurrent Major trigger cap &
         ;; GC-thrashing fail-fast circuit breaker active, keep Stage-0 workers
         ;; cleanly bounded (`max(2 GB, host_ram / 4)` base cap, `75%` host RAM
         ;; single-worker boosted retry) and omit explicit `l50` so Gambit's
         ;; native adaptive live_percent, sub-linear Immix nursery cap, and
         ;; MemBalancer remain enabled (`Rule 4d`). Post-job recycle watermark
         ;; (`min(1 GB, host_ram / 16)`) returns spike pages promptly to the OS.
         (base-cap-kb
          (fx* (fxmax 2048 (fxquotient host-mb 4)) 1024))
         (recycle-bytes
          (* 1048576.0 (fxmin 1024 (fxmax 256 (fxquotient host-mb 16)))))
         (boost-cap-kb
          (fx* (fxmax 4096 (fxquotient (fx* host-mb 3) 4)) 1024)))
    (def (close-worker! w)
      (when (and w (not (stage0-worker-closed? w)))
        (set! (stage0-worker-closed? w) #t)
        (let ((p (stage0-worker-proc w)))
          (with-catch void (lambda () (close-output-port p)))
          (with-catch void (lambda () (process-status p)))
          (with-catch void (lambda () (close-port p))))))
    (def (spawn-worker cap-kb)
      (let* ((env (env-with-worker-gambopt #f #f cap-kb))
             (p (open-process [path: gxi-path
                               arguments: ["-e" +stage0-worker-loop-expr+]
                               environment: env
                               stdin-redirection: #t
                               stdout-redirection: #t
                               stderr-redirection: #f])))
        (make-stage0-worker p 0 0 cap-kb #f)))
    (def (checkout! boosted?)
      (if boosted?
        (spawn-worker boost-cap-kb)
        (let ((w (with-lock mx
                   (lambda ()
                     (if (and (not closed?) (pair? idle))
                       (let ((hd (car idle)))
                         (set! idle (cdr idle))
                         hd)
                       #f)))))
          (or w (spawn-worker base-cap-kb)))))
    (def (return-or-recycle! w recycle? boosted?)
      (if (or boosted? recycle? (fx>= (stage0-worker-jobs w) +stage0-worker-max-jobs+))
        (begin
          (with-lock +stage0-stats-mx+
            (lambda () (set! +stage0-last-recycles+ (fx1+ +stage0-last-recycles+))))
          (close-worker! w))
        (let ((keep?
               (with-lock mx
                 (lambda ()
                   (if (and (not closed?) (fx< (length idle) max-workers))
                     (begin
                       (set! idle (cons w idle))
                       #t)
                     #f)))))
          (unless keep?
            (close-worker! w)))))
    (def (shutdown!)
      (let ((to-close
             (with-lock mx
               (lambda ()
                 (set! closed? #t)
                 (let ((xs idle))
                   (set! idle '())
                   xs)))))
        (for-each close-worker! to-close)))
    (def (parse-reply-line line expected-seq)
      (and (string? line)
           (string-prefix? "(__STAGE0_REPLY__ " line)
           (let ((datum (with-catch (lambda (_) #f)
                          (lambda () (call-with-input-string line read)))))
             (and (pair? datum)
                  (eq? (car datum) '__STAGE0_REPLY__)
                  (pair? (cdr datum))
                  (eqv? (cadr datum) expected-seq)
                  (cddr datum)))))
    (def (run-once! srcdir pkg-bundle-dir w-load-path srcpath gxc-opts active-ids completed-ids boosted?)
      (let* ((w (checkout! boosted?))
             (seq (fx1+ (stage0-worker-seq w)))
             (p (stage0-worker-proc w))
             (done? #f))
        (set! (stage0-worker-seq w) seq)
        (set! (stage0-worker-jobs w) (fx1+ (stage0-worker-jobs w)))
        (unwind-protect
          (let ((reply
                 (with-catch
                  (lambda (e)
                    (if (or (os-exception? e) (eof-object? e))
                      '(eof)
                      (raise e)))
                  (lambda ()
                    (write (list seq srcdir pkg-bundle-dir w-load-path srcpath gxc-opts active-ids completed-ids recycle-bytes) p)
                    (newline p)
                    (force-output p)
                    (let read-loop ()
                      (let ((ln (read-line p)))
                        (cond
                         ((eof-object? ln) '(eof))
                         ((parse-reply-line ln seq) => identity)
                         (else
                          (unless (string-empty? ln)
                            (message ln))
                          (read-loop)))))))))
            (cond
             ((eq? (car reply) 'ok)
              (set! done? #t)
              (return-or-recycle! w (caddr reply) boosted?)
              reply)
             ((eq? (car reply) 'need-deps)
              (set! done? #t)
              ;; Keep warm worker alive when missing dep threw before loading;
              ;; only recycle if an uncompiled active .ss was actually expanded.
              (let ((rec? (if (pair? (cddr reply)) (caddr reply) #t)))
                (return-or-recycle! w rec? boosted?))
              reply)
             ((eq? (car reply) 'err)
              (set! done? #t)
              (return-or-recycle! w #f boosted?)
              reply)
             (else
              (set! done? #t)
              (close-worker! w)
              '(eof))))
          (unless done?
            (close-worker! w)))))
    (vector run-once! shutdown! base-cap-kb)))

(extern namespace: #f
  ##cvmr
  ##get-min-heap
  ##set-min-heap!
  ##get-max-heap
  ##get-live-percent
  ##set-live-percent!
  ##process-statistics)

;; Model 65 (`inv_WatermarkGcBoundsHeap`):
;; Trigger major `(##gc)` only when live heap exceeds 50% of `GAMBOPT` max-heap
;; (or 512 MB when uncapped), preventing unnecessary all-VP STW pauses on low heap.
(def (make-heap-over-watermark?)
  (let* ((ps (##process-statistics))
         (heap (max (f64vector-ref ps 15)
                    (+ (f64vector-ref ps 17) (f64vector-ref ps 19))))
         (cap (##get-max-heap))
         (limit (if (> cap 0) (* 0.5 cap) 536870912.0)))
    (> heap limit)))

;; Model 48/55 (`inv_SelfBuildVpsWithinPCores`, `inv_SingleSourcePCoreProbeNoRedundantFork`):
;; Delegate to canonical cached `available-perf-cores` in `:gerbil/compiler/base`.
(def (make-host-perf-cores)
  (available-perf-cores))

;; Tune the Gambit SMP VM processor count and heap sizing directly in Scheme
;; when running parallel builds, monotonically scaling UP to P-cores (never
;; spawning E-core VPs that stall STW-GC barriers, and never shrinking live VPs).
(def (ensure-smp-build-runtime! cores)
  (when (and (gerbil-runtime-smp?)
             (fixnum? cores)
             (fx> cores 1))
    (let* ((target (max 1 (min cores (make-host-perf-cores))))
           (cur (##current-vm-processor-count)))
      (when (and (fx> cur 1) (fx< cur target))
        (##cvmr target))
      ;; Derive nursery floor proportionally from active SMP worker count
      ;; (8 MiB per active worker) so GC scales cleanly without hardcoding.
      (let ((min-heap (* target 8 1024 1024)))
        (when (< (##get-min-heap) min-heap)
          (##set-min-heap! min-heap)))
      (when (< (##get-live-percent) 60)
        (##set-live-percent! 60)))))

#|
TODO:

  * Allow static-include: and gsc: without a ssi:, just a gxc:
    and don't nest, just add a dependency.

  * Allow for extra-dependency: to a list of other targets (as identified by spec-file ?)
    in the plist of gxc:, etc.

  * Provide a DSL to extend the spec language, each rule being defining one
    or multiple actions, each with inputs and outputs, its backgroundability,
    is perform method.

  * Learn from the successes and failures of ASDF, Bazel, Dune, Cmake, etc.
;; |#

;;; Functions that should be better moved some library...
(def (force-outputs)
  (force-output (current-error-port))
  (force-output))

(def __output-mx (make-mutex))

(def (message . lst)
  (do-with-lock __output-mx
    (apply displayln lst)
    (force-outputs)))

(def (prefix/ prefix path)
  (if prefix
    (string-append prefix "/" path)
    path))

;;; Settings: see details in doc/reference/make.md
(defstruct settings
  (srcdir libdir bindir prefix force optimize debug verbose build-deps
   libdir-prefix parallelize
   full-program-optimization
   build-release
   build-optimized
   target)
  transparent: #t constructor: :init!)

(defmethod {:init! settings}
  (lambda (self
      srcdir: (srcdir_ #f) libdir: (libdir_ #f) bindir: (bindir_ #f)
      prefix: (prefix_ #f) force: (force? #f)
      optimize: (optimize #t) debug: (debug_ #f)
      static: (_ignore-static #t)
      target: (target 'C)
      verbose: (verbose_ #f) build-deps: (build-deps_ #f)
      parallelize: (parallelize_ #t)
      full-program-optimization: (full-program-optimization #f)
      build-release: (build-release #f)
      build-optimized: (build-optimized #f))

    (def gerbil-path_ (delay-atomic (gerbil-path)))
    (def srcdir (or srcdir_ (error "srcdir must be specified")))
    (def libdir (or libdir_ (path-expand "lib" (force gerbil-path_))))
    (def bindir (or bindir_ (path-expand "bin" (force gerbil-path_))))
    (def prefix (or prefix_ (read-package-prefix srcdir)))
    (def libdir-prefix (if prefix (path-expand prefix libdir) libdir))
    (def build-deps (path-expand (or build-deps_ "build-deps") srcdir))
    (def parallelize (gerbil-build-cores parallelize_))
    (def verbose
      (cond
       (verbose_)
       ((getenv "GERBIL_BUILD_VERBOSE" #f) => string->number)
       (else #f)))
    (def debug
      (cond
       (debug_)
       ((getenv "GERBIL_BUILD_DEBUG" #f) #t)
       (else #f)))
    (struct-instance-init!
      self
      srcdir libdir bindir prefix force? optimize debug verbose build-deps
      libdir-prefix parallelize
      full-program-optimization
      build-release
      build-optimized
      target)))

(def (gerbil-build-cores (cpu-count-spec #t))
  ;; Default to true multi-core SMP build across available host cores;
  ;; GERBIL_BUILD_CORES=<n> (or explicit integer cpu-count-spec) adjusts concurrency.
  (cond
   ((integer? cpu-count-spec) cpu-count-spec)
   ((eq? cpu-count-spec #t) (available-build-cores))
   (else 0)))

(def (settings-verbose>=? settings level)
  (def verbose (settings-verbose settings))
  (and (real? level) (real? verbose) (>= verbose level)))

(def (read-package-prefix srcdir)
  (let (plist (with-catch false (lambda () (call-with-input-file (path-expand "gerbil.pkg" srcdir) read))))
    (alet (pkg (pgetq package: plist)) (and (symbol? pkg) (symbol->string pkg)))))


;;; Build item spec
(def (spec-type spec)
  (match spec
    ((? string? _) gxc:)
    ([(? keyword? type) . _] type)
    (else (error "Bad buildspec" spec))))

(def (spec-file spec settings)
  (match spec
    ((? string? modf)
     (source-path modf ".ss" settings))
    ([gxc: modf . opts]
     (source-path modf ".ss" settings))
    ([gsc: modf . opts]
     (source-path modf ".scm" settings))
    ([ssi: modf . deps]
     (source-path modf ".ssi" settings))
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:)  modf . opts]
     (source-path modf ".ss" settings))
    ([static-include: file]
     (static-file-path file settings))
    ([copy: file]
     file)
    (else
     (error "Bad buildspec" spec))))

(def (spec-inputs spec settings)
  [(spec-file spec settings)
   (spec-extra-inputs spec settings) ...
   (append-map (cut spec-inputs <> settings) (spec-submodules spec)) ...])

(def (spec-extra-inputs spec settings)
  (match spec
    ([gxc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    ([gsc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    (_ [])))

(def (spec-submodules spec)
  (match spec
    ([gxc: . _] (pgetq submodules: (spec-plist spec) []))
    ([ssi: _ . submodules] submodules)
    (_ [])))

(def (spec-plist spec)
  (match spec
    ([(? (cut member <> '(gxc: gsc:))) _ [plist ...] . _] plist)
    (_ [])))

(def (spec-outputs spec settings)
  (match spec
    ((? string? modf) (gxc-outputs modf #f settings))
    ([gxc: modf . opts] (gxc-outputs modf opts settings))
    ([gsc: modf . opts] [(gsc-c-path modf settings)])
    ([ssi: modf . submodules] [(library-path modf ".ssi" settings)
                               (append-map (cut spec-outputs <> settings) submodules) ...])
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . opts]
     [(binary-path modf opts settings)
      (static-path modf settings)])
    ([static-include: file] [(static-file-path file settings)])
    ([copy: file] [(library-path file #f settings)])
    (else (error "unknwon buildspec" spec))))

;; Model 62 (`inv_NoSilentStaleExecutable`, `inv_TransitiveBodyEditUsesFastSkipGxc`):
;; Predicate identifying executable build specs whose linked binary embeds all
;; transitive runtime `static/*.scm` products.
(def (exe-spec? spec)
  (and (pair? spec)
       (memq (car spec) '(exe: static-exe: optimized-exe: optimized-static-exe:))
       #t))

;; Outputs whose mtimes always advance on compilation (Ninja restat semantics,
;; Model 22 v2, Model 32 & Model 62): gxc .ssi/.ssxi.ss and ~0.scm/static/*.scm
;; preserve mtime under early cutoff (and exe static/*.scm preserves mtime under
;; `current-make-exe-skip-gxc?`), so freshness comparisons use the pure loader
;; `.scm` for libraries and the linked binary for executables, while `spec-outputs`
;; still verifies existence of every artifact including `static/*.scm`.
(def (spec-freshness-outputs spec settings)
  (match spec
    ((? string? modf) [(library-path modf ".scm" settings)])
    ([gxc: modf . _] [(library-path modf ".scm" settings)])
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . opts]
     [(binary-path modf opts settings)])
    (else (spec-outputs spec settings))))

;; Model 59 (`inv_LazyCasZeroStartupOnLibOnly`, `inv_LeaseHeldAcrossDeferredCompileJobs`):
;; Build-scoped lazy `:std/make/cas` executable object cache state:
;;   `#(mutex initialized? hook release-fn)`.
;; Never imported or opened on library-only / NO-OP builds; lazily initialized ONLY
;; when an `exe:` target compiles and held across `(execute-pending-compile-jobs!)`
;; so every deferred `compile-and-commit-obj` job commits safely under the active lease.
(def current-make-exe-cas-state (make-parameter #f))

;; Model 62 (`inv_TransitiveBodyEditUsesFastSkipGxc`, `inv_DirectIfaceOrMainEditRunsFullGxc`):
;; Set to `#t` by `build-worker` ONLY when an `exe:` target needs relinking solely
;; because a transitive runtime `static/*.scm` changed (main source, includes, and
;; direct/transitive `.ssi`/`.ssxi.ss` are all fresh, and neither `force:` nor FPO
;; is active), allowing `compile-exe` to skip redundant `(gxc-compile ...)` on `main`.
(def current-make-exe-skip-gxc? (make-parameter #f))

(def (make-ensure-exe-obj-cache! settings)
  (let ((st (current-make-exe-cas-state)))
    (and st
         (with-lock (vector-ref st 0)
           (lambda ()
             (if (vector-ref st 1)
               (vector-ref st 2)
               (begin
                 (vector-set! st 1 #t)
                 (let ((hook
                        (with-catch
                         (lambda (e)
                           (if (or (os-exception? e)
                                   (no-such-file-or-directory-exception? e))
                             #f
                             (raise e)))
                         (lambda ()
                           (let* ((gp (gerbil-path))
                                  (cas-root (and (string? gp)
                                                 (fx> (string-length gp) 0)
                                                 (path-expand "cache/cas" gp))))
                             (and cas-root
                                  (let ((_ (import-module ':std/make/cas #f #t))
                                        (open-cas (eval 'std/make/cas#open-cas-store))
                                        (acq-lease (eval 'std/make/cas#cas-acquire-lease!))
                                        (rel-lease (eval 'std/make/cas#cas-release-lease!))
                                        (mk-hook (eval 'std/make/cas#cas-make-exe-obj-cache-hook))
                                        (mk-s0-hook (eval 'std/make/cas#cas-make-stage0-cache-hook))
                                        (mk-bundle-hook (eval 'std/make/cas#cas-make-bundle-link-cache-hook)))
                                    (let* ((cas (open-cas cas-root))
                                           (lease (acq-lease cas))
                                           (workers (max 1 (min (settings-parallelize settings)
                                                                (available-perf-cores))))
                                           (h (mk-hook cas lease workers: workers))
                                           (s0 (mk-s0-hook cas lease))
                                           (bh (mk-bundle-hook cas lease workers: workers)))
                                      (vector-set! st 3 (lambda () (rel-lease cas lease)))
                                      (vector-set! st 4 s0)
                                      (vector-set! st 5 bh)
                                      h))))))))
                   (vector-set! st 2 hook)
                   hook))))))))

(def (make-ensure-stage0-cache! settings)
  (let ((st (current-make-exe-cas-state)))
    (and st
         (make-ensure-exe-obj-cache! settings)
         (vector-ref st 4))))

(def (make-ensure-bundle-link-cache! settings)
  (let ((st (current-make-exe-cas-state)))
    (and st
         (make-ensure-exe-obj-cache! settings)
         (vector-ref st 5))))

(def (make-release-exe-cas! st)
  (when st
    (let ((rel (with-lock (vector-ref st 0)
                 (lambda ()
                   (let ((fn (vector-ref st 3)))
                     (vector-set! st 3 #f)
                     fn)))))
      (when rel
        (rel)))))

(def (make buildspec . rest)
  (def settings (apply make-settings rest))
  (def exe-cas-st (vector (make-mutex 'make/exe-cas) #f #f #f #f #f))
  (unwind-protect
    (parameterize ((current-make-exe-cas-state exe-cas-st))
      (with-catch
       (lambda (exn)
         (when (> (settings-parallelize settings) 1)
           (abort-pending-compile-jobs!))
         (raise exn))
       (lambda ()
         (parameterize ((current-directory (settings-srcdir settings))
                        (current-expander-compiling? #t))
           (add-load-path! (settings-srcdir settings))
           (make-build buildspec settings))
         (when (> (settings-parallelize settings) 1)
           (execute-pending-compile-jobs!)))))
    (make-release-exe-cas! exe-cas-st)))

;; Order specs by declared consumer count so shared dependencies expand first.
;; Hints are advisory only; actual dependency waits still come from expansion.
(def (dependency-build-order specs module-id source-path (workers 1))
  (def consumers (make-hash-table-eq))
  (def positions (make-hash-table-eq))
  (def sizes (make-hash-table-eq))
  (def source-ids (make-hash-table))
  (def resolved-paths (make-hash-table))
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
                  (let (norm (path-normalize (core-resolve-module-path path)))
                    (hash-put! resolved-paths path norm)
                    (hash-put! source-ids norm id)))))
            specs (iota (length specs)))
  (def (source-hints path)
    (def seen (make-hash-table-eq))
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
            (alet (resolved
                   (with-catch false
                     (lambda () (core-resolve-module-path text path))))
              (alet (id (hash-get source-ids (path-normalize resolved)))
                (hash-put! seen id #t)))))))
       ((string? datum)
        (alet (resolved
               (with-catch false
                 (lambda () (core-resolve-module-path datum path))))
          (alet (id (hash-get source-ids (path-normalize resolved)))
            (hash-put! seen id #t))))
       ((pair? datum) (for-each hint! datum))))
    (def (form! syntax)
      (when (stx-pair? syntax)
        (case (stx-e (stx-car syntax))
          ((import) (for-each hint! (syntax->datum (stx-cdr syntax))))
          ((begin) (for-each form! (syntax->list (stx-cdr syntax))))
          ((module)
           (for-each form! (syntax->list (stx-cdr (stx-cdr syntax)))))
          ((cond-expand)
           (for-each
             (lambda (branch)
               (when (stx-pair? branch)
                 (for-each form! (syntax->list (stx-cdr branch)))))
             (syntax->list (stx-cdr syntax)))))))
    (when (hash-key? resolved-paths path)
      (alet (body (core-read-module-declaration path))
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
          (for-each
            (lambda (dependency)
              (when (and (not (eq? dependency self)) (hash-key? consumers dependency))
                (hash-update! consumers dependency 1+ 0)))
            deps)))
      spec-hints))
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
    specs))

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
                                (on-bundle-stale! #f))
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
                                                     (path-expand ".bundle-obj" build-home)))))
                            (and (file-exists? obj) obj)))))))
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
           (phase-ready?
            (lambda (scm)
              (let* ((base-path (path-strip-extension scm))
                     (base-name (path-strip-directory base-path))
                     (disk-obj (latest-compiled-object base-path)))
                (cond
                 (disk-obj
                  (not (file-newer? scm disk-obj)))
                 ((std-stage-obj base-name)
                  => (lambda (obj) (not (file-newer? scm obj))))
                 ((pkg-stage-obj base-name)
                  => (lambda (obj)
                       (and (not (file-newer? scm obj))
                            (begin
                              (when (and on-bundle-stale!
                                         pkg-bundle-exists?
                                         (file-newer? obj pkg-bundle))
                                (on-bundle-stale!))
                              #t))))
                 ((and (or pkg-bundle-dir
                           (and build-lib norm-dir
                                (string-prefix? (string-append build-lib "std/") norm-dir)))
                       (extract-pure-loader-deps scm))
                  (when (and on-bundle-stale!
                             pkg-bundle-exists?
                             (file-newer? scm pkg-bundle))
                    (on-bundle-stale!))
                  #t)
                 (else #f)))))
           (phase-prefix (string-append stem "~")))
      (and (file-exists? dir)
           (if (file-exists? loader-scm)
             (phase-ready? loader-scm)
             (and (or (latest-compiled-object loader-base)
                      (std-stage-obj stem)
                      (pkg-stage-obj stem))
                  #t))
           (or (not (file-exists? static-scm))
               (zero? (file-info-size (file-info static-scm)))
               (if (file-exists? runtime-scm)
                 (phase-ready? runtime-scm)
                 (and (or (latest-compiled-object runtime-base)
                          (std-stage-obj (string-append stem "~0"))
                          (pkg-stage-obj (string-append stem "~0")))
                      #t)))
           (andmap
            (lambda (name)
              (if (and (string-prefix? phase-prefix name)
                       (string-suffix? ".scm" name))
                (phase-ready? (path-expand name dir))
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
;; without macro-expanding the .ss source (Model 26). Returns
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
;; header (Model 26 & Model 31). Returns `(values includes lang-reader-id)`:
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
     (gxc-native-outputs-ready? modf settings pkg-bundle-dir on-bundle-stale!))
    ([gxc: modf . _]
     (gxc-native-outputs-ready? modf settings pkg-bundle-dir on-bundle-stale!))
    (else #t)))

;; Model 49 & Model 63 (`inv_FastpathDbRaceWindowSound`,
;; `inv_ExeFastpathRespectsRaceWindow`, `inv_CleanExeReachesZeroThreadClean`):
;; Stat-validated persistent fastpath dependency cache stored at `<libdir>/.make-fastpath.db`.
;; Avoids re-parsing hundreds of unchanged `.ss`/`.ssi` files and avoids re-expanding
;; clean `exe:` targets while strictly refusing any cache read/write within the 1.0s
;; same-second filesystem mtime race window!
(def +make-fastpath-db-version+ 'make-fastpath-db-v2)
(def +make-fastpath-db-file+ ".make-fastpath.db")

(defstruct make-fastpath-db
  (now disk-inc disk-ssi disk-exe new-inc new-ssi new-exe mx dirty?)
  final: #t)

(def (fastpath-file-stat path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let ((fi (file-info path)))
       (vector (file-info-size fi)
               (time->seconds (file-info-last-modification-time fi)))))))

(def (fastpath-stat-stable? st now)
  (and st (>= (- now (vector-ref st 1)) 1.0)))

(def (fastpath-stat-match? st entry)
  (and (= (vector-ref st 0) (vector-ref entry 0))
       (= (vector-ref st 1) (vector-ref entry 1))))

(def (load-make-fastpath-db libdir)
  (let ((now (time->seconds (current-time)))
        (disk-inc (make-hash-table))
        (disk-ssi (make-hash-table))
        (disk-exe (make-hash-table)))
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
              (cadddr data))))))
    (make-make-fastpath-db now disk-inc disk-ssi disk-exe
                           (make-hash-table) (make-hash-table) (make-hash-table)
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
                           (hash->list (make-fastpath-db-disk-exe db)))
                     port)
              (newline port)))
          (rename-file tmp dst #t)
          (set! moved? #t))
        (when (and (not moved?) (file-exists? tmp))
          (with-catch void (lambda () (delete-file tmp))))))))

(def (fastpath-exe-key src-path bin-path)
  (string-append src-path "\n" bin-path))

;; Model 63 (`inv_ExeFastpathRespectsRaceWindow`, `inv_CleanExeReachesZeroThreadClean`):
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

(def (make-build buildspec-in settings)
  (let* ((libdir (settings-libdir settings))
         (_ (create-directory* libdir))
         (fp-db (load-make-fastpath-db libdir))
         (pkg-bundle-dir
          (and (eq? (settings-target settings) 'C)
               (not (getenv "GERBIL_BUILD_PREFIX" #f))
               (let ((norm-lib (with-catch (lambda (_) #f)
                                 (lambda () (path-expand "" (path-normalize (path-expand libdir))))))
                     (home-lib (with-catch (lambda (_) #f)
                                 (lambda () (path-expand "" (path-normalize (path-expand "lib" (gerbil-home))))))))
                 (and norm-lib (not (equal? norm-lib home-lib)) norm-lib)))))
    (parameterize ((current-compilation-target (settings-target settings))
                   (current-compile-bundle-libdir pkg-bundle-dir))
      (def buildspec (normalize-buildspec buildspec-in))
    ;; detect and report duplicate files in the buildspec up front
    (let (file-counts (make-hash-table))
      (for (spec buildspec)
        (let (f (spec-file spec settings))
          (hash-put! file-counts f (+ 1 (hash-ref file-counts f 0)))))
      (let (dups (filter-map (lambda (kv) (and (> (cdr kv) 1) (car kv)))
                             (hash->list file-counts)))
        (unless (null? dups)
          (error "Duplicate files in buildspec" dups))))
    ;; fine-grained mutexes for source-identities and dependency timestamp caches;
    ;; module imports run concurrently via expander per-module single-flight (Model 20 v2)
    ;; and library timestamps resolve purely without mutating global load-path (Model 22 v2).
    (def source-id-mx (make-mutex 'make/source-id))
    (def dep-ts-mx (make-mutex 'make/dep-ts))
    (def lib-load-path
      (cons (settings-libdir settings)
            (filter (lambda (p) (not (equal? p (settings-srcdir settings))))
                    (load-path))))
    ;; table of module id -> completion, indicating completion of a build
    (def completions (make-hash-table-eq))
    ;; same-process incremental invalidation tables (Model 24):
    ;;   pre-cached: modules already present in __module-registry before this build
    ;;   stale-ids:  modules whose primary source, included files, or extra-inputs
    ;;               changed content since their cached expansion
    (def pre-cached (make-hash-table-eq))
    (def stale-ids (make-hash-table-eq))
    ;; Model 68: critical-path LPT priority ready-queue replacing FIFO channel
    (def workq (make-priority-workq))
    (def cp-weights (make-hash-table-eq))
    ;; the build workers
    (def build-worker-count
      (max 1 (settings-parallelize settings)))
    (def pipeline-parallel? (> build-worker-count 1))
    ;; Model 65 (`inv_TotalConcurrencyConserved`, `inv_PipelineNativeNotStarvedByFrontend`):
    ;; Scheme expansion accounts for ~15% of total build CPU while native `gsc`+`cc` takes ~85%.
    ;; Cap in-process Scheme frontend workers & Gambit VPs to `ceil(N / 4)` within P-cores so
    ;; frontend workers hold at most `ceil(N / 4) - 1` FIFO tokens (`>= 75%` of cores remain
    ;; immediately available to `compile-executor` with ZERO P+E thread oversubscription).
    (def frontend-worker-count
      (if pipeline-parallel?
        (max 1 (min (make-host-perf-cores)
                    (quotient (fx+ build-worker-count 3) 4)))
        1))
    ;; Model 67 v3 (`inv_Stage0YieldsToNativeQueue`): Process-isolated Stage-0 workers
    ;; are separate `GAMBOPT=p1` OS processes (zero shared heap / STW-GC barrier), so
    ;; they expand elastically up to `min(P-cores, cap)` when native queue is idle and
    ;; yield back to `frontend-worker-count` whenever native jobs are queued.
    (def stage0-worker-count
      (if pipeline-parallel?
        (max 1 (min (make-host-perf-cores) build-worker-count))
        1))
    (def stage0-busy-mx (make-mutex 'std/make/stage0-busy))
    (def stage0-busy-count 0)
    (ensure-smp-build-runtime! frontend-worker-count)
    (def source-identities (make-hash-table))
    ;; spec module id
    (def (module-id spec)
      (let* ((file (spec-file spec settings))
             (ext (path-extension file)))
        (case ext
          ((".ss" ".ssi")
           (or (with-lock source-id-mx
                 (lambda () (hash-get source-identities file)))
               (let (id (core-read-module-id file))
                 (with-lock source-id-mx
                   (lambda ()
                     (or (hash-get source-identities file)
                         (begin
                           (hash-put! source-identities file id)
                           id)))))))
          (else
           (string->symbol file)))))

    ;; does the spec need building?
    (def bundle-stale? #f)
    (def pkg-bundle-path
      (and pkg-bundle-dir (path-expand "libgerbil-bundle.o1" pkg-bundle-dir)))
    (def (mark-bundle-stale!)
      (set! bundle-stale? #t))
    (def (build? spec)
      (or (settings-force settings)
          (not (spec-outputs-complete? spec settings pkg-bundle-dir mark-bundle-stale!))
          (let ((inputs (spec-inputs spec settings))
                (outputs (spec-outputs spec settings))
                (fresh-outputs (spec-freshness-outputs spec settings)))
            (or (ormap (lambda (f) (not (and f (file-exists? f))))
                       outputs)
                (ormap
                 (lambda (input)
                   (ormap (cut file-newer? input <>)
                          fresh-outputs))
                 inputs)))))
    ;; does the spec needs building because of newer dependencies?
    (def (custom-prelude-id? pid)
      (and pid
           (or (hash-get completions (module-strip-nesting pid))
               (not (string-prefix? "gerbil/" (symbol->string pid))))))
    (def (build-dependent? spec mod)
      (def fresh-outputs (spec-freshness-outputs spec settings))
      (def (newer? in)
        (cond
         ((or (module-context? in) (prelude-context? in))
          (let* ((id (expander-context-id in))
                 (ts (and id (with-catch false (lambda () (dependency-timestamp id))))))
            (and id
                 ;; Imports from this file are not external build dependencies.
                 (not (eq? (module-strip-nesting id) (expander-context-id mod)))
                 (if ts
                   (ormap (lambda (output) (> ts (file-timestamp output))) fresh-outputs)
                   #t))))
         ((module-import? in)   (newer? (module-import-source in)))
         ((module-export? in)   (newer? (module-export-context in)))
         ((import-set? in)      (newer? (import-set-source in)))
         (error "unexpected import" in)))
      (or (let (pre (core-context-prelude mod))
            (and pre
                 (custom-prelude-id? (expander-context-id pre))
                 (newer? pre)))
          (ormap newer? (module-context-import mod))))

    ;; per-build memoization of library timestamps (and runtime static/*.scm
    ;; timestamps for exe: specs, Model 62), invalidated before posting
    ;; completion whenever a spec is rebuilt so dependents never read stale data
    (def dep-timestamps (make-hash-table-eq))
    (def static-dep-timestamps (make-hash-table-eq))
    (def exe-skip-mx (make-mutex 'make/exe-skip))
    (def exe-skip-gxc-ids (make-hash-table-eq))
    (def (invalidate-dependency-timestamp! mod-id)
      (with-lock dep-ts-mx
        (lambda ()
          (hash-remove! dep-timestamps mod-id)
          (for-each
            (lambda (k)
              (when (eq? (module-strip-nesting k) mod-id)
                (hash-remove! dep-timestamps k)))
            (hash-keys dep-timestamps))
          (hash-remove! static-dep-timestamps mod-id)
          (for-each
            (lambda (k)
              (when (eq? (module-strip-nesting k) mod-id)
                (hash-remove! static-dep-timestamps k)))
            (hash-keys static-dep-timestamps)))))
    (def (dependency-timestamp id)
      (let (cached (with-lock dep-ts-mx
                     (lambda () (hash-get dep-timestamps id))))
        (if cached
          (if (eq? cached 'missing)
            (error "cannot find library module" id)
            cached)
          ;; Pure functional load-path resolution: zero mutation of global load-path.
          (let (ts (with-catch
                    (lambda (exn)
                      (with-lock dep-ts-mx
                        (lambda () (hash-put! dep-timestamps id 'missing)))
                      (raise exn))
                    (lambda ()
                      (library-timestamp/load-path id lib-load-path))))
            (with-lock dep-ts-mx
              (lambda () (hash-put! dep-timestamps id ts)))
            ts))))
    (def (static-dependency-timestamp id)
      (let (cached (with-lock dep-ts-mx
                     (lambda () (hash-get static-dep-timestamps id))))
        (if cached
          (if (eq? cached 'missing)
            (error "cannot find library module" id)
            cached)
          (let (ts (with-catch
                    (lambda (exn)
                      (with-lock dep-ts-mx
                        (lambda () (hash-put! static-dep-timestamps id 'missing)))
                      (raise exn))
                    (lambda ()
                      (static-library-timestamp/load-path id lib-load-path))))
            (with-lock dep-ts-mx
              (lambda () (hash-put! static-dep-timestamps id ts)))
            ts))))
    ;; Canonical transitive runtime module dependencies for an `exe:` target,
    ;; delegating directly to native `gxc#find-runtime-module-deps` (Rule 4d & Model 62).
    (def (exe-transitive-runtime-deps mod self-id)
      (let ((seen (make-hash-table-eq))
            (ids []))
        (for-each
          (lambda (dep-ctx)
            (alet (dep-id (expander-context-id dep-ctx))
              (unless (or (eq? (module-strip-nesting dep-id) self-id)
                          (hash-get seen dep-id))
                (hash-put! seen dep-id #t)
                (set! ids (cons dep-id ids)))))
          (gxc#find-runtime-module-deps mod))
        ids))
    (def (exe-direct-dep-ids mod self-id)
      (let ((seen (make-hash-table-eq))
            (ids []))
        (def (add! in)
          (cond
           ((or (module-context? in) (prelude-context? in))
            (alet (dep-id (expander-context-id in))
              (unless (or (eq? (module-strip-nesting dep-id) self-id)
                          (hash-get seen dep-id))
                (hash-put! seen dep-id #t)
                (set! ids (cons dep-id ids)))))
           ((module-import? in) (add! (module-import-source in)))
           ((module-export? in) (add! (module-export-context in)))
           ((import-set? in)    (add! (import-set-source in)))))
        (alet (pre (core-context-prelude mod))
          (when (custom-prelude-id? (expander-context-id pre))
            (add! pre)))
        (for-each add! (module-context-import mod))
        ids))

    ;; Abort helper (Model 29 `inv_NurseryCleanAbort`): close workq and fail
    ;; every incomplete completion so blocked coordinators wake immediately
    ;; when a worker or sibling coordinator raises an error.
    (def (abort-build! err)
      (with-catch void (lambda () (workq-close! workq)))
      (hash-for-each
        (lambda (_ c)
          (completion-try-error! c err))
        completions))

    ;; Model 50 (`inv_LibdirFirstResolutionSound`, `inv_HiddenMacroImportReexpandSound`):
    ;; Track modules whose on-disk `.ssi` is guaranteed current (every clean spec outside
    ;; `active-ids` is pre-marked completed; every active spec is marked completed only
    ;; AFTER its compile finishes and its `.ssi` cache entry is invalidated).
    (def completed-mx (make-mutex 'make/completed))
    (def late-reload-mx (make-mutex 'make/late-reload))
    (def completed-ids (make-hash-table-eq))
    (def active-id-set #f)
    (def active-pre-deps (make-hash-table-eq))
    (def active-ssi-paths (make-hash-table-eq))
    (def active-src-paths (make-hash-table-eq))
    (def libdir-first? #f)
    (def stage0-pool #f)
    (def stage0-cas-hook #f)
    (def bundle-cas-hook #f)
    (def stage0-active-ids-list [])
    (def stage0-non-exe-ids [])
    (def stage0-worker-load-path [])
    (def stage0-abs-srcdir (path-expand (settings-srcdir settings)))

    (def (mark-completed! mod-id)
      (with-lock completed-mx
        (lambda () (hash-put! completed-ids mod-id #t))))

    (def (snapshot-completed-ids)
      (with-lock completed-mx
        (lambda () (hash-copy completed-ids))))

    (def (spec-ssi-path spec)
      (cond
       ((string? spec) (library-path spec ".ssi" settings))
       ((and (pair? spec) (eq? (car spec) gxc:) (pair? (cdr spec)) (string? (cadr spec)))
        (library-path (cadr spec) ".ssi" settings))
       (else #f)))

    ;; Lightweight top-level `(import ...)`, `(export (import: ...))`, relative string,
    ;; and effective module prelude scan via native `core-read-module` (respecting file-level
    ;; `prelude:` overrides before `gerbil.pkg` defaults) so dirty modules wait cleanly on
    ;; upstream active deps BEFORE occupying a Stage-0 worker (`inv_LibdirFirstResolutionSound`).
    (def (spec-active-import-hints file self-id active-tbl path->id)
      (let ((seen (make-hash-table-eq))
            (dir (path-directory file)))
        (def (add-if-active! dep-id)
          (when dep-id
            (let ((top (module-strip-nesting dep-id)))
              (when (and (not (eq? top self-id))
                         (hash-get active-tbl top))
                (hash-put! seen top #t)))))
        (def (add-rel-path! rel-str)
          (let ((resolved
                 (or (with-catch false
                       (lambda () (core-resolve-module-path rel-str file)))
                     (let* ((cand (if (string-suffix? ".ss" rel-str)
                                    rel-str
                                    (string-append rel-str ".ss")))
                            (p (path-expand cand dir)))
                       (and (file-exists? p) p)))))
            (when (and resolved (file-exists? resolved))
              (add-if-active! (hash-get path->id (path-normalize resolved))))))
        (def (hint! datum)
          (cond
           ((symbol? datum)
            (let ((s (symbol->string datum)))
              (cond
               ((and (fx> (string-length s) 1) (eqv? (string-ref s 0) #\:))
                (add-if-active! (string->symbol (substring s 1 (string-length s)))))
               ((or (string-prefix? "./" s) (string-prefix? "../" s))
                (add-rel-path! s)))))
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
        (when (and (equal? (path-extension file) ".ss")
                   (file-exists? file)
                   (not (call-with-input-file file
                          (lambda (p) (eqv? (peek-char p) #\#)))))
          (let-values (((pre _id _ns body) (core-read-module file)))
            (when pre
              (hint! (if (AST? pre) (syntax->datum pre) pre)))
            (for-each form! (syntax->list body))))
        (hash-keys seen)))

    ;; Model 67 v5 (`inv_PreWaitGraphAcyclic`): prune any cycle back-edge in advisory
    ;; `active-pre-deps` via 3-color DFS so coordinator `completion-wait!` is guaranteed
    ;; deadlock-free even under unusual `cond-expand` or package prelude overrides.
    (def (prune-active-pre-deps-cycles! deps-tbl)
      (let ((color (make-hash-table-eq)))
        (def (visit! u)
          (hash-put! color u 1)
          (let ((clean
                 (let lp ((ds (hash-ref deps-tbl u [])) (acc []))
                   (if (null? ds)
                     (reverse acc)
                     (let* ((v (car ds))
                            (c (hash-ref color v 0)))
                       (cond
                        ((fx= c 1)
                         (lp (cdr ds) acc))
                        ((fx= c 0)
                         (visit! v)
                         (lp (cdr ds) (cons v acc)))
                        (else
                         (lp (cdr ds) (cons v acc)))))))))
            (hash-put! deps-tbl u clean)
            (hash-put! color u 2)))
        (for-each
          (lambda (k)
            (when (fx= (hash-ref color k 0) 0)
              (visit! k)))
          (hash-keys deps-tbl))))

    ;; Model 58/65 (`inv_ExpandSemBoundedAndDeadlockFree`, `inv_TotalConcurrencyConserved`,
    ;; `inv_PipelineNativeNotStarvedByFrontend`, `inv_WatermarkGcBoundsHeap`):
    ;; Leaf-scoped semaphore bounded to `frontend-worker-count`, shared FIFO jobserver token
    ;; admission (at most `frontend-worker-count - 1` tokens so `>= 75%` stay free for native
    ;; stages while preventing oversubscription), and heap-watermark-checked `(##gc)` every
    ;; 16 built modules.
    (def expand-sem (make-semaphore frontend-worker-count 'std/make/expand))
    (def (bounded-import-module file reload? eval?)
      (semaphore-acquire! expand-sem)
      (unwind-protect
        (import-module file reload? eval?)
        (semaphore-release! expand-sem)))

    ;; the build worker itself
    (def rebuilt-any? #f)
    (def rebuilt-bundle-any? #f)
    (def bundle-linked-in-dag? #f)
    (def built-count 0)
    (def (stage0-acquire-elastic-slot!)
      (let loop ()
        (let ((acquired?
               (with-lock stage0-busy-mx
                 (lambda ()
                   (let ((limit (if (fx> (compile-executor-pending-count) 0)
                                  frontend-worker-count
                                  stage0-worker-count)))
                     (if (fx< stage0-busy-count limit)
                       (begin
                         (set! stage0-busy-count (fx1+ stage0-busy-count))
                         #t)
                       #f))))))
          (unless acquired?
            (thread-sleep! 0.015)
            (loop)))))
    (def (stage0-release-elastic-slot!)
      (with-lock stage0-busy-mx
        (lambda ()
          (set! stage0-busy-count (fxmax 0 (fx1- stage0-busy-count))))))
    (def (stage0-extra-dep-files spec srcpath)
      (let ((files [])
            (ids [])
            (norm-srcdir (path-expand "" (path-normalize stage0-abs-srcdir))))
        ;; Collect any `gerbil.pkg` from srcpath's directory up to srcdir
        (let pkg-lp ((dir (path-expand "" (path-normalize (path-directory srcpath)))))
          (let ((gp (path-expand "gerbil.pkg" dir)))
            (when (file-exists? gp)
              (set! files (cons gp files))))
          (when (and (string-prefix? norm-srcdir dir)
                     (fx> (string-length dir) (string-length norm-srcdir)))
            (let ((parent (path-expand "" (path-normalize (path-directory (path-strip-trailing-directory-separator dir))))))
              (unless (equal? parent dir)
                (pkg-lp parent)))))
        ;; Collect explicit `extra-inputs` from buildspec
        (for-each
          (lambda (inp)
            (when (and (string? inp) (file-exists? inp))
              (set! files (cons inp files))))
          (spec-inputs spec settings))
        ;; Collect `#lang` reader module `.ssi` / `.ssxi.ss` / `~N.scm` if present
        (when (and (equal? (path-extension srcpath) ".ss") (file-exists? srcpath))
          (let ((lang-info (call-with-input-file srcpath port-read-lang-module)))
            (when (pair? lang-info)
              (let ((rids (or (lang-reader-dep-ids (cdr lang-info)) [(cdr lang-info)])))
                (for-each
                  (lambda (rid)
                    (let ((top (module-strip-nesting rid)))
                      (set! ids (cons top ids))
                      (let ((rssi (with-catch false
                                    (lambda ()
                                      (core-resolve-library-module-path/load-path
                                       (library-symbol rid) lib-load-path)))))
                        (when (and rssi (file-exists? rssi))
                          (set! files (cons rssi files))
                          (when (string-suffix? ".ssi" rssi)
                            (let* ((base (path-strip-extension rssi))
                                   (ssxi (string-append base ".ssxi.ss")))
                              (when (file-exists? ssxi) (set! files (cons ssxi files)))
                              (let ((ph0 (string-append base "~0.scm")))
                                (when (file-exists? ph0) (set! files (cons ph0 files))))
                              (let lp ((k 1))
                                (let ((ph (string-append base "~" (number->string k) ".scm")))
                                  (when (file-exists? ph)
                                    (set! files (cons ph files))
                                    (lp (fx1+ k)))))))))))
                  rids)))))
        (values ids files)))

    (def (stage0-compile-spec-once! spec id worker-idx)
      (let-values (((modf gsc-opts) (stage0-spec-modf-and-opts spec)))
        (let* ((srcpath (path-expand (source-path modf ".ss" settings)))
               (norm-libdir (path-expand "" (path-normalize (path-expand (settings-libdir settings)))))
               (gxc-opts-sig (list (settings-target settings)
                                   (settings-optimize settings)
                                   (settings-debug settings)
                                   #t
                                   gsc-opts))
               (gxc-opts
                [invoke-gsc: #t
                 target: (settings-target settings)
                 keep-scm: #f
                 output-dir: (path-expand (settings-libdir settings))
                 optimize: (settings-optimize settings)
                 debug: (settings-debug settings)
                 generate-ssxi: #t
                 verbose: (settings-verbose>=? settings 9)
                 parallel: #f
                 (when/list gsc-opts [gsc-options: gsc-opts]) ...])
               (run-once! (vector-ref stage0-pool 0))
               (est-mem-mb (fxmax 128 (fxmin 512 (fxquotient (vector-ref stage0-pool 2) 4096))))
               ;; Model 72 (`inv_Stage0HitZeroWorkerSpawnAndSingleLease`,
               ;; `inv_Stage0WaitActiveDepsBeforeLookup`, `inv_Stage0NonHermeticAndForceBypass`):
               ;; Probe unified Stage-0 CAS BEFORE acquiring/spawning any isolated `gxi` worker.
               (s0-hit
                (and stage0-cas-hook
                     (not (settings-force settings))
                     ((vector-ref stage0-cas-hook 0)
                      norm-libdir stage0-abs-srcdir id srcpath gxc-opts-sig
                      active-id-set (snapshot-completed-ids)))))
          (cond
           ((and (pair? s0-hit) (eq? (car s0-hit) 'need-deps))
            s0-hit)
           ((and (pair? s0-hit) (eq? (car s0-hit) 'hit))
            (message "... compile " modf)
            (for-each
              (lambda (entry)
                (gsc-submit-dynamic-file-jobs! (list-ref entry 0)
                                               (list-ref entry 1)
                                               (list-ref entry 2)
                                               (list-ref entry 3)))
              (cdr s0-hit))
            'done)
           (else
            (let loop ((boosted? #f))
              (stage0-acquire-elastic-slot!)
              (let ((reply
                     (unwind-protect
                       (jobserver-with-token
                        worker-idx
                        (lambda ()
                          (run-once! stage0-abs-srcdir
                                     pkg-bundle-dir
                                     stage0-worker-load-path
                                     srcpath
                                     gxc-opts
                                     stage0-active-ids-list
                                     (hash-keys (snapshot-completed-ids))
                                     boosted?))
                        est-mem-mb)
                       (stage0-release-elastic-slot!))))
                (cond
                 ((and (pair? reply) (eq? (car reply) 'ok))
                  (message "... compile " modf)
                  (with-lock +stage0-stats-mx+
                    (lambda () (set! +stage0-last-runs+ (fx1+ +stage0-last-runs+))))
                  (let ((jobs (cadr reply)))
                    (for-each
                      (lambda (entry)
                        (gsc-submit-dynamic-file-jobs! (list-ref entry 0)
                                                       (list-ref entry 1)
                                                       (list-ref entry 2)
                                                       (list-ref entry 3)))
                      jobs)
                    (when (and stage0-cas-hook (fx>= (length reply) 6))
                      (let-values (((extra-ids extra-files) (stage0-extra-dep-files spec srcpath)))
                        ((vector-ref stage0-cas-hook 1)
                         norm-libdir stage0-abs-srcdir id srcpath gxc-opts-sig
                         (append (list-ref reply 3) extra-ids)
                         (append (list-ref reply 4) extra-files)
                         (list-ref reply 5)
                         jobs))))
                  'done)
                 ((and (pair? reply) (eq? (car reply) 'need-deps))
                  (with-lock +stage0-stats-mx+
                    (lambda () (set! +stage0-last-need-deps+ (fx1+ +stage0-last-need-deps+))))
                  (cons 'need-deps (cadr reply)))
                 ((and (pair? reply) (eq? (car reply) 'err))
                  (error (cadr reply)))
                 (else
                  (if (not boosted?)
                    (begin
                      (with-lock +stage0-stats-mx+
                        (lambda () (set! +stage0-last-overflow-retries+
                                         (fx1+ +stage0-last-overflow-retries+))))
                      (loop #t))
                    (error "Stage-0 isolated worker exited abnormally" modf)))))))))))
    (def (build-worker worker-idx)
      (let work-loop ()
        (let ((item (workq-get! workq)))
          (unless (eof-object? item)
            (let* ((stage0-item? (and (vector? item) (fx= (vector-length item) 2) (eq? (vector-ref item 0) 'stage0)))
                   (spec (if stage0-item? (car (vector-ref item 1)) item))
                   (resp-ch (and stage0-item? (cdr (vector-ref item 1))))
                   (id (module-id spec)))
              (with-catch
               (lambda (e)
                 (when resp-ch
                   (with-catch void (lambda () (channel-close resp-ch))))
                 (abort-build! e)
                 (raise e))
               (lambda ()
                 (if stage0-item?
                   (let ((res (stage0-compile-spec-once! spec id worker-idx)))
                     (if (eq? res 'done)
                       (begin
                         (set! rebuilt-any? #t)
                         (set! rebuilt-bundle-any? #t)
                         (let ((srcf (spec-file spec settings)))
                           (when (core-module-cached? srcf)
                             (core-invalidate-module! srcf)))
                         (alet (ssi (spec-ssi-path spec))
                           (when (core-module-cached? ssi)
                             (core-invalidate-module! ssi)))
                         (invalidate-dependency-timestamp! id)
                         (with-lock completed-mx
                           (lambda ()
                             (hash-put! completed-ids id #t)
                             (set! built-count (fx1+ built-count))))
                         (completion-try-post! (hash-ref completions id) 'done)
                         (channel-put resp-ch 'done))
                       ;; Non-blocking worker release (`Model 67`): return `need-deps` to
                       ;; `build-coordinator` so this worker immediately serves other specs!
                       (channel-put resp-ch res)))
                   (begin
                     (let ((run-spec
                            (lambda ()
                              (set! rebuilt-any? #t)
                              (unless (exe-spec? spec)
                                (set! rebuilt-bundle-any? #t))
                              (let ((skip-gxc?
                                     (and (exe-spec? spec)
                                          (with-lock exe-skip-mx
                                            (lambda () (hash-get exe-skip-gxc-ids id))))))
                                (parameterize ((current-make-exe-skip-gxc? (and skip-gxc? #t)))
                                  (build spec settings))))))
                       (jobserver-with-token worker-idx run-spec))
                     (alet (ssi (spec-ssi-path spec))
                       (when (core-module-cached? ssi)
                         (core-invalidate-module! ssi)))
                     (invalidate-dependency-timestamp! id)
                     (let ((check-gc?
                            (with-lock completed-mx
                              (lambda ()
                                (hash-put! completed-ids id #t)
                                (set! built-count (fx1+ built-count))
                                (fx= (fxmodulo built-count 16) 0)))))
                       (completion-try-post! (hash-ref completions id) 'done)
                       (unless stage0-pool
                         (when (and check-gc? (make-heap-over-watermark?))
                           (##gc)))))))))
            (work-loop)))))

    ;; the build coordinator
    (def (try-dependency-timestamp dep-id)
      (let (cached (with-lock dep-ts-mx
                     (lambda () (hash-get dep-timestamps dep-id))))
        (if cached
          (if (eq? cached 'missing) #f cached)
          (let (ts (with-catch
                    (lambda (_)
                      (with-lock dep-ts-mx
                        (lambda () (hash-put! dep-timestamps dep-id 'missing)))
                      #f)
                    (lambda ()
                      (library-timestamp/load-path dep-id lib-load-path))))
            (when ts
              (with-lock dep-ts-mx
                (lambda () (hash-put! dep-timestamps dep-id ts))))
            ts))))

    (def (try-static-dependency-timestamp dep-id)
      (let (cached (with-lock dep-ts-mx
                     (lambda () (hash-get static-dep-timestamps dep-id))))
        (if cached
          (if (eq? cached 'missing) #f cached)
          (let (ts (with-catch
                    (lambda (_)
                      (with-lock dep-ts-mx
                        (lambda () (hash-put! static-dep-timestamps dep-id 'missing)))
                      #f)
                    (lambda ()
                      (static-library-timestamp/load-path dep-id lib-load-path))))
            (when ts
              (with-lock dep-ts-mx
                (lambda () (hash-put! static-dep-timestamps dep-id ts))))
            ts))))

    ;; Resolve a `#lang :<reader-mod>` module plus its in-buildspec `.ssi` imports
    ;; (e.g. `lang-reader` at phi=+1) so editing either the `#lang` module OR
    ;; its reader helper always invalidates `#lang` consumers (Model 31).
    (def (lang-reader-dep-ids lang-reader-id)
      (let (r-ssi (with-catch false
                    (lambda ()
                      (core-resolve-library-module-path/load-path
                       (library-symbol lang-reader-id) lib-load-path))))
        (and r-ssi
             (string-suffix? ".ssi" r-ssi)
             (let (r-deps (fastpath-read-ssi-deps r-ssi))
               (and r-deps
                    (let* ((r-pre (car r-deps))
                           (r-imps (filter (lambda (d)
                                             (hash-get completions (module-strip-nesting d)))
                                           (cdr r-deps))))
                      (cons lang-reader-id
                            (if (and r-pre (hash-get completions (module-strip-nesting r-pre)))
                              (cons r-pre r-imps)
                              r-imps))))))))

    ;; Single source of truth for full fast-path freshness verification (Model 26, 31 & 49):
    ;; checks local outputs, static `(include ...)`, `#lang` reader + reader `.ssi` deps,
    ;; and all post-expansion `.ssi` imports using the stat-validated `fp-db`.
    ;; Returns `(values fresh? include-newer? check-ids)` when `return-deps?` is `#t`,
    ;; else `(values fresh? include-newer?)`.
    (def (spec-fastpath-inspect spec id wait-completions? (known-clean? #f))
      (let* ((file (spec-file spec settings))
             (ext (path-extension file))
             (fast-ssi (and (not (hash-get stale-ids id))
                            (not (hash-get pre-cached id))
                            (equal? ext ".ss")
                            (or (string? spec)
                                (and (pair? spec) (eq? (car spec) gxc:)))
                            (let (modf (if (string? spec) spec (cadr spec)))
                              (library-path modf ".ssi" settings)))))
        (if (and fast-ssi
                 (file-exists? fast-ssi)
                 (or known-clean? (not wait-completions?) (not (build? spec))))
          (let-values (((includes lang-reader-id) (fastpath-collect-source-includes/db fp-db file)))
            (let* ((ssi-deps (and includes (fastpath-read-ssi-deps/db fp-db fast-ssi)))
                   (reader-ids (and ssi-deps
                                    (if lang-reader-id
                                      (lang-reader-dep-ids lang-reader-id)
                                      []))))
              (if (and includes ssi-deps reader-ids)
                (let ((prelude-id (car ssi-deps))
                      (dep-ids (cdr ssi-deps))
                      (fresh-outputs (spec-freshness-outputs spec settings)))
                  (if (ormap (lambda (inc)
                               (ormap (cut file-newer? inc <>) fresh-outputs))
                             includes)
                    (values #f #t [])
                    (begin
                      (when wait-completions?
                        (let ()
                          (def (wait-id! dep-id)
                            (let (dep-top (module-strip-nesting dep-id))
                              (unless (eq? dep-top id)
                                (alet (completion (hash-get completions dep-top))
                                  (completion-wait! completion)))))
                          (when prelude-id (wait-id! prelude-id))
                          (for-each wait-id! reader-ids)
                          (for-each wait-id! dep-ids)))
                      (let* ((check-ids (append reader-ids dep-ids))
                             (check-ids
                              (if (and prelude-id (custom-prelude-id? prelude-id))
                                (cons prelude-id check-ids)
                                check-ids))
                             (any-newer?
                              (ormap
                               (lambda (dep-id)
                                 (let (dep-top (module-strip-nesting dep-id))
                                   (and (not (eq? dep-top id))
                                        (let (ts (try-dependency-timestamp dep-id))
                                          (if ts
                                            (ormap (lambda (output)
                                                     (> ts (file-timestamp output)))
                                                   fresh-outputs)
                                            #t)))))
                               check-ids)))
                        (values (not any-newer?) #f check-ids)))))
                (values #f #f []))))
          ;; Model 63 (`inv_CleanExeReachesZeroThreadClean`, `inv_ExeFastpathNoSilentStale`,
          ;; `inv_ExeFastpathRespectsRaceWindow`): stat-validated `exe:` fastpath checking
          ;; static includes, direct `.ssi`/`.ssxi.ss`, AND all transitive runtime
          ;; `static/*.scm` timestamps against `binpath` without full macro expansion.
          (if (and (exe-spec? spec)
                   (not (hash-get stale-ids id))
                   (not (hash-get pre-cached id))
                   (not (settings-force settings))
                   (equal? ext ".ss")
                   (or known-clean? (not wait-completions?) (not (build? spec))))
            (let* ((fresh-outputs (spec-freshness-outputs spec settings))
                   (exe-bin (and (pair? fresh-outputs) (car fresh-outputs)))
                   (exe-deps (and exe-bin (file-exists? exe-bin)
                                  (fastpath-get-exe-deps/db fp-db file exe-bin))))
              (if (not exe-deps)
                (values #f #f [])
                (let-values (((includes lang-reader-id) (fastpath-collect-source-includes/db fp-db file)))
                  (if (not (and includes (not lang-reader-id)))
                    (values #f #f [])
                    (if (ormap (cut file-newer? <> exe-bin) includes)
                      (values #f #t [])
                      (let* ((direct-ids (car exe-deps))
                             (rdep-ids (cdr exe-deps))
                             (all-ids (append direct-ids rdep-ids))
                             (bin-ts (file-timestamp exe-bin)))
                        (when wait-completions?
                          (for-each
                            (lambda (dep-id)
                              (let ((dep-top (module-strip-nesting dep-id)))
                                (unless (eq? dep-top id)
                                  (alet (completion (hash-get completions dep-top))
                                    (completion-wait! completion)))))
                            all-ids))
                        (let ((any-newer?
                               (or (ormap
                                     (lambda (dep-id)
                                       (let ((dep-top (module-strip-nesting dep-id)))
                                         (and (not (eq? dep-top id))
                                              (let ((ts (try-dependency-timestamp dep-id)))
                                                (or (not ts) (> ts bin-ts))))))
                                     direct-ids)
                                   (ormap
                                     (lambda (dep-id)
                                       (let ((dep-top (module-strip-nesting dep-id)))
                                         (and (not (eq? dep-top id))
                                              (let ((ts (try-static-dependency-timestamp dep-id)))
                                                (or (not ts) (> ts bin-ts))))))
                                     rdep-ids))))
                          (values (not any-newer?) #f all-ids))))))))
            (values #f #f [])))))

    (def (spec-fastpath-fresh? spec id wait-completions? (known-clean? #f))
      (let-values (((fresh? inc-newer? _deps)
                    (spec-fastpath-inspect spec id wait-completions? known-clean?)))
        (values fresh? inc-newer?)))

    (def (build-coordinator spec (known-clean? #f))
      (let ((id (module-id spec)))
        (with-catch
         (lambda (e)
           (abort-build! e)
           (raise e))
         (lambda ()
           (let* ((file (spec-file spec settings))
                  (ext (path-extension file))
                  (stale? (hash-get stale-ids id)))
             (let-values (((fresh? include-newer?) (spec-fastpath-fresh? spec id #t known-clean?)))
               (if fresh?
                 ;; All inputs, includes, #lang reader, native outputs, and post-expansion
                 ;; .ssi deps are fresh: skip full macro expansion and unblock dependents.
                 (begin
                   (mark-completed! id)
                   (completion-try-post! (hash-ref completions id) 'done))
                 (begin
                   ;; If this source uses `#lang :<reader>` built in the same buildspec,
                   ;; wait for `<reader>` to finish compiling BEFORE `import-module` loads it.
                   (when (equal? ext ".ss")
                     (let (lang-info (call-with-input-file file port-read-lang-module))
                       (when (pair? lang-info)
                         (let (rdr-top (module-strip-nesting (cdr lang-info)))
                           (unless (eq? rdr-top id)
                             (alet (completion (hash-get completions rdr-top))
                               (completion-wait! completion)))))))
                   ;; Model 50 (`inv_LibdirFirstResolutionSound`): when selective `libdir`-first
                   ;; resolution is active, wait for all known in-`active-ids` dependencies BEFORE
                   ;; calling `import-module` so `libdir/<dep>.ssi` is guaranteed fresh on disk!
                   (when libdir-first?
                     (for-each
                       (lambda (dep-top)
                         (unless (eq? dep-top id)
                           (alet (completion (hash-get completions dep-top))
                             (completion-wait! completion))))
                       (hash-ref active-pre-deps id [])))
                   ;; Model 67 (`inv_CoordHeapBounded`): when Process-Isolated Stage-0 Worker Pool
                   ;; is active, eligible `gxc:` modules bypass in-process parent expansion entirely
                   ;; and execute inside bounded-heap isolated `gxi` workers; `exe:` targets wait
                   ;; for all non-exe modules first so `libdir`-first `.ssi` loads avoid AST bloat.
                   (cond
                    ((and stage0-pool (stage0-pool-spec-eligible? spec))
                     (let ((resp-ch (make-channel))
                           (waited (make-hash-table-eq)))
                       (let retry-loop ()
                         (when (workq-put! workq (hash-ref cp-weights id 0) (vector 'stage0 (cons spec resp-ch)))
                           (let ((res (channel-get resp-ch)))
                             (cond
                              ((or (eq? res 'done) (eof-object? res))
                               (void))
                              ((and (pair? res) (eq? (car res) 'need-deps))
                               (let* ((missing (cdr res))
                                      (new-deps (filter (lambda (d) (not (hash-get waited d))) missing)))
                                 (when (null? new-deps)
                                   (error "Cyclic hidden dependency in Stage-0 compilation" file missing))
                                 (for-each
                                   (lambda (d)
                                     (hash-put! waited d #t)
                                     (alet (completion (hash-get completions d))
                                       (completion-wait! completion)))
                                   new-deps)
                                 (retry-loop)))
                              (else (void))))))))
                    (else
                     (when (and stage0-pool (exe-spec? spec))
                       (for-each
                         (lambda (dep-top)
                           (unless (eq? dep-top id)
                             (alet (completion (hash-get completions dep-top))
                               (completion-wait! completion))))
                         stage0-non-exe-ids))
                     (let* ((pre-done (and libdir-first? (snapshot-completed-ids)))
                            (mod (bounded-import-module file #f #f))
                            (expanded-id (expander-context-id mod)))
                     (when (member ext '(".ss" ".ssi"))
                       (core-module-record-extra-inputs! file (spec-inputs spec settings)))
                     (when (with-lock source-id-mx (lambda () (hash-key? source-identities file)))
                       (unless (eq? id expanded-id)
                         (error "module identity changed between header read and expansion" file)))
                     ;; Wait for custom preludes and all discovered imports in the same buildspec.
                     (let ((discovered-deps []))
                       (def (collect-and-wait! in)
                         (cond
                          ((or (module-context? in) (prelude-context? in))
                           (alet* ((dep-id (expander-context-id in))
                                   (dep-top (module-strip-nesting dep-id)))
                             (unless (eq? dep-top expanded-id)
                               (set! discovered-deps (cons dep-top discovered-deps))
                               (alet (completion (hash-get completions dep-top))
                                 (completion-wait! completion)))))
                          ((module-import? in)   (collect-and-wait! (module-import-source in)))
                          ((module-export? in)   (collect-and-wait! (module-export-context in)))
                          ((import-set? in)      (collect-and-wait! (import-set-source in)))
                          (else (error "unexpected import" in))))
                       (alet (prelude (core-context-prelude mod))
                         (collect-and-wait! prelude))
                       (for (in (module-context-import mod))
                         (collect-and-wait! in))
                       ;; Model 50 (`inv_HiddenMacroImportReexpandSound`): if a hidden
                       ;; macro-generated import referenced an active dep that had NOT completed
                       ;; before `import-module` started, invalidate its stale `.ssi` and `file`
                       ;; and re-expand ONCE now that every discovered dep has finished compiling!
                       (when (and libdir-first? active-id-set pre-done)
                         (let ((late-deps
                                (filter (lambda (d)
                                          (and (hash-get active-id-set d)
                                               (not (hash-get pre-done d))))
                                        discovered-deps)))
                           (unless (null? late-deps)
                             (with-lock late-reload-mx
                               (lambda ()
                                 (for-each
                                   (lambda (d)
                                     (alet (d-ssi (hash-get active-ssi-paths d))
                                       (when (core-module-cached? d-ssi)
                                         (core-invalidate-module! d-ssi))
                                       ;; Reload any already-loaded syntax phases (`~1.scm`, `~2.scm`, ...)
                                       ;; so stale bundle/cached macro bindings cannot survive re-expansion.
                                       (let ((base (path-strip-extension d-ssi))
                                             (d-str (symbol->string d)))
                                         (let ph-lp ((k 1))
                                           (let ((ph-scm (string-append base "~" (number->string k) ".scm")))
                                             (when (file-exists? ph-scm)
                                               (let* ((ph-mod (string-append d-str "~" (number->string k)))
                                                      (res (reload-module! ph-mod)))
                                                 (unless (and (string? res) (equal? (path-extension res) ".scm"))
                                                   (load ph-scm)))
                                               (ph-lp (fx1+ k)))))))
                                     ;; Evict BOTH `d-ssi` and `d-src` (clearing stale `:pkg/mod` keys)
                                     ;; and re-evaluate fresh phi=+1 syntax directly from source!
                                     (alet (d-src (hash-get active-src-paths d))
                                       (when (and (equal? (path-extension d-src) ".ss")
                                                  (file-exists? d-src))
                                         (when (core-module-cached? d-src)
                                           (core-invalidate-module! d-src))
                                         (import-module d-src #f #t))))
                                   late-deps)))
                             (when (member ext '(".ss" ".ssi"))
                               (core-invalidate-module! file))
                             (set! mod (bounded-import-module file #f #f))
                             (set! expanded-id (expander-context-id mod))
                             (alet (prelude (core-context-prelude mod))
                               (consider prelude expanded-id))
                             (for (in (module-context-import mod))
                               (consider in expanded-id))))))
                     ;; Model 62 (`inv_ExeWaitsForAllTransitiveBuilds`,
                     ;; `inv_NoSilentStaleExecutable`, `inv_TransitiveBodyEditUsesFastSkipGxc`):
                     ;; For executable targets, wait on EVERY transitive runtime dependency
                     ;; in the buildspec, then check both compile-time `.ssi`/`.ssxi.ss`
                     ;; and runtime `static/*.scm` timestamps against `binpath`.
                     (let* ((exe? (exe-spec? spec))
                            (exe-rdeps
                             (if exe?
                               (let ((rdeps (exe-transitive-runtime-deps mod expanded-id)))
                                 (for-each
                                   (lambda (dep-id)
                                     (let ((dep-top (module-strip-nesting dep-id)))
                                       (unless (eq? dep-top expanded-id)
                                         (alet (completion (hash-get completions dep-top))
                                           (completion-wait! completion)))))
                                   rdeps)
                                 rdeps)
                               []))
                            (fresh-outputs (and exe? (spec-freshness-outputs spec settings)))
                            (exe-bin (and exe? (pair? fresh-outputs) (car fresh-outputs)))
                            (exe-bin-ts (and exe-bin (file-exists? exe-bin) (file-timestamp exe-bin)))
                            (exe-inc-info
                             (if (and exe? exe-bin-ts (equal? ext ".ss"))
                               (let-values (((incs rdr) (fastpath-collect-source-includes/db fp-db file)))
                                 (let* ((rdr-ids (and rdr (lang-reader-dep-ids rdr)))
                                        (inc-newer?
                                         (or (and incs
                                                  (ormap (cut file-newer? <> exe-bin) incs))
                                             (and rdr
                                                  (or (not rdr-ids)
                                                      (ormap
                                                        (lambda (did)
                                                          (let ((ts (try-dependency-timestamp did)))
                                                            (or (not ts) (> ts exe-bin-ts))))
                                                        rdr-ids)))))
                                        (known? (and incs (not rdr) #t)))
                                   (cons inc-newer? known?)))
                               (cons #f #f)))
                            (exe-inc-newer? (car exe-inc-info))
                            (exe-inc-known? (cdr exe-inc-info))
                            (needs-build? (or stale? include-newer? exe-inc-newer? (build? spec)))
                            (direct-dep-changed? (and (not needs-build?) (build-dependent? spec mod)))
                            (trans-iface-changed?
                             (and exe?
                                  (not needs-build?)
                                  (not direct-dep-changed?)
                                  exe-bin-ts
                                  (ormap
                                    (lambda (dep-id)
                                      (let ((ts (with-catch false
                                                  (lambda () (dependency-timestamp dep-id)))))
                                        (if ts (> ts exe-bin-ts) #t)))
                                    exe-rdeps)))
                            (trans-static-changed?
                             (and exe?
                                  (not needs-build?)
                                  (not direct-dep-changed?)
                                  (not trans-iface-changed?)
                                  exe-bin-ts
                                  (ormap
                                    (lambda (dep-id)
                                      (let ((ts (with-catch false
                                                  (lambda () (static-dependency-timestamp dep-id)))))
                                        (if ts (> ts exe-bin-ts) #t)))
                                    exe-rdeps)))
                            (skip-gxc?
                             (and exe?
                                  trans-static-changed?
                                  (not needs-build?)
                                  (not direct-dep-changed?)
                                  (not trans-iface-changed?)
                                  exe-inc-known?
                                  (not (settings-force settings))
                                  (not (settings-full-program-optimization settings))
                                  (not (settings-build-optimized settings))
                                  (not (getenv "GERBIL_BUILD_OPTIMIZED" #f))
                                  (not (memq (car spec) '(optimized-exe: optimized-static-exe:))))))
                       (if (or needs-build? direct-dep-changed? trans-iface-changed? trans-static-changed?)
                         (begin
                           (when exe?
                             (with-lock exe-skip-mx
                               (lambda ()
                                 (if skip-gxc?
                                   (hash-put! exe-skip-gxc-ids id #t)
                                   (hash-remove! exe-skip-gxc-ids id)))))
                           ;; Re-expand pre-cached modules when a same-process edit triggered
                           ;; a rebuild, without evicting host-evaluated make.ss deps on fresh runs.
                           (when (and (not skip-gxc?)
                                      (fx> (hash-length stale-ids) 0)
                                      (hash-get pre-cached id)
                                      (member ext '(".ss" ".ssi")))
                             (core-invalidate-module! file))
                           ;; it needs to be built, put it to the priority work queue
                           (workq-put! workq (hash-ref cp-weights id 0) spec))
                         ;; no need to build, unblock dependents
                         (begin
                           ;; Model 63: persist stat-validated `exe:` dependency closure in
                           ;; `.make-fastpath.db` (strictly outside 1.0s mtime race window)
                           ;; so subsequent clean builds reach `zero-thread-clean?`.
                           (when (and exe? exe-bin exe-inc-known?)
                             (fastpath-put-exe-deps/db! fp-db file exe-bin
                                                        (exe-direct-dep-ids mod expanded-id)
                                                        exe-rdeps))
                           (mark-completed! id)
                           (completion-try-post! (hash-ref completions id) 'done)))))))))))))))

    (def (consider in self)
      (cond
       ((module-context? in)  (wait-for in self))
       ((prelude-context? in) (wait-for in self))
       ((module-import? in)   (consider (module-import-source in) self))
       ((module-export? in)   (consider (module-export-context in) self))
       ((import-set? in)      (consider (import-set-source in) self))
       (else
        (error "unexpected import" in))))

    (def (wait-for ctx self)
      (alet* ((id (expander-context-id ctx)) ; :<root> prelude has no id
              ;; Nested modules are built with their enclosing file.
              (id (module-strip-nesting id)))
        ;; A module may import its own nested modules; never wait on itself.
        (unless (eq? id self)
          (alet (completion (hash-get completions id))
            (completion-wait! completion)))))

    ;; prepare the build
    (create-directory* (settings-bindir settings))
    (create-directory* (settings-libdir settings))
    (create-directory* (path-expand "static" (settings-libdir settings)))

    ;; Pre-populate module-id and check local staleness concurrently across SMP
    ;; VPs via native :std/sync/nursery `parallel-map`. On 0-edit and small
    ;; incremental builds (<= 16 locally dirty specs), skip the 374-file
    ;; `dependency-build-order` source header scan completely; on larger builds,
    ;; run `dependency-build-order` in parallel across all VPs.
    (let* ((spec-count (length buildspec))
           (pre-info
            (if (and (> build-worker-count 1) (> spec-count 16))
              (parallel-map
                (lambda (spec)
                  (vector spec (module-id spec) (build? spec)))
                buildspec
                workers: (min build-worker-count spec-count))
              (map
                (lambda (spec)
                  (vector spec (module-id spec) (build? spec)))
                buildspec)))
           (local-dirty-count
            (foldl (lambda (info acc) (if (vector-ref info 2) (fx1+ acc) acc))
                   0 pre-info)))
      ;; Prepare the completion table and invalidate any same-process cached
      ;; modules whose source, included files, or extra-inputs changed on disk.
      (for-each
        (lambda (info)
          (let* ((spec (vector-ref info 0))
                 (id (vector-ref info 1))
                 (file (spec-file spec settings))
                 (ext (path-extension file)))
            (hash-put! completions id (make-completion `(build ,id)))
            (when (and (member ext '(".ss" ".ssi"))
                       (core-module-cached? file))
              (let (inputs (spec-inputs spec settings))
                (if (or (settings-force settings)
                        (core-module-source-stale? file inputs))
                  (begin
                    (core-invalidate-module! file)
                    (hash-put! stale-ids id #t))
                  (hash-put! pre-cached id #t))))))
        pre-info)

      ;; Unified stat-validated fastpath inspection (Model 31 & Model 49):
      ;;   - When 0 specs are dirty/forced/stale/pre-cached AND all specs verify clean,
      ;;     `zero-thread-clean?` skips spawning any coordinator or worker threads;
      ;;   - When 1..32 specs are locally dirty (typical incremental edit), compute the
      ;;     exact active subgraph (`dirty ∪ transitive reverse dependents`) via BFS
      ;;     (`inv_SelectiveCoordinatorSubgraphSound`) and spawn coordinators ONLY for
      ;;     active specs instead of all 383+ stdlib modules!
      (let* ((can-selective?
              (and (not (settings-force settings))
                   (fx<= local-dirty-count 32)
                   (fxzero? (hash-length stale-ids))
                   (fxzero? (hash-length pre-cached))))
             (inspected
              (and can-selective?
                   (let ((eval-one
                          (lambda (info)
                            (let ((spec   (vector-ref info 0))
                                  (id     (vector-ref info 1))
                                  (dirty? (vector-ref info 2)))
                              (if dirty?
                                (vector spec id #t #f [])
                                (let-values (((fresh? _inc deps)
                                              (spec-fastpath-inspect spec id #f #t)))
                                  (vector spec id #f fresh? deps)))))))
                     (if (and (> build-worker-count 1) (> spec-count 1))
                       (parallel-map eval-one pre-info workers: (min build-worker-count spec-count))
                       (map eval-one pre-info)))))
             (active-specs
              (if (not inspected)
                #f
                (let ((rev-edges (make-hash-table-eq))
                      (active-ids (make-hash-table-eq))
                      (queue []))
                  (for-each
                    (lambda (row)
                      (let ((id     (vector-ref row 1))
                            (dirty? (vector-ref row 2))
                            (fresh? (vector-ref row 3))
                            (deps   (vector-ref row 4)))
                        (when (or dirty? (not fresh?))
                          (unless (hash-get active-ids id)
                            (hash-put! active-ids id #t)
                            (set! queue (cons id queue))))
                        (for-each
                          (lambda (dep-id)
                            (let ((dep-top (module-strip-nesting dep-id)))
                              (when (and (not (eq? dep-top id))
                                         (hash-get completions dep-top))
                                (hash-put! rev-edges dep-top
                                           (cons id (hash-ref rev-edges dep-top []))))))
                          deps)))
                    inspected)
                  ;; BFS propagate dirtiness along reverse in-buildspec edges
                  (let bfs ((q queue))
                    (unless (null? q)
                      (let ((cur (car q))
                            (rest (cdr q)))
                        (let inner ((consumers (hash-ref rev-edges cur [])) (nq rest))
                          (cond
                           ((null? consumers) (bfs nq))
                           ((hash-get active-ids (car consumers))
                            (inner (cdr consumers) nq))
                           (else
                            (hash-put! active-ids (car consumers) #t)
                            (inner (cdr consumers) (cons (car consumers) nq))))))))
                  ;; Immediately unblock every verified-clean spec outside active-ids,
                  ;; mark them completed, and populate `active-pre-deps` for sound
                  ;; `libdir`-before-`srcdir` resolution (Model 50)!
                  (set! active-id-set active-ids)
                  (let ((path->id (make-hash-table)))
                    (for-each
                      (lambda (row)
                        (let* ((spec (vector-ref row 0))
                               (id   (vector-ref row 1))
                               (f    (spec-file spec settings)))
                          (when (file-exists? f)
                            (hash-put! path->id (path-normalize f) id)
                            (hash-put! active-src-paths id f))
                          (alet (ssi (spec-ssi-path spec))
                            (hash-put! active-ssi-paths id ssi))))
                      inspected)
                    (let lp ((rows inspected) (act []))
                      (if (null? rows)
                        (reverse act)
                        (let* ((row (car rows))
                               (spec (vector-ref row 0))
                               (id   (vector-ref row 1))
                               (dirty? (vector-ref row 2))
                               (deps (vector-ref row 4)))
                          (if (hash-get active-ids id)
                            (begin
                              (let* ((ssi (hash-get active-ssi-paths id))
                                     (prior-ssi-deps
                                      (if (and dirty? ssi (file-exists? ssi))
                                        (let ((sd (fastpath-read-ssi-deps/db fp-db ssi)))
                                          (if sd (cdr sd) []))
                                        []))
                                     (raw-pre
                                      (if (or dirty? (exe-spec? spec))
                                        (append (spec-active-import-hints (spec-file spec settings) id active-ids path->id)
                                                prior-ssi-deps)
                                        deps))
                                     (pre
                                      (filter (lambda (d)
                                                (let ((top (module-strip-nesting d)))
                                                  (and (not (eq? top id))
                                                       (hash-get active-ids top))))
                                              raw-pre)))
                                (hash-put! active-pre-deps id (map module-strip-nesting pre)))
                              (lp (cdr rows) (cons (cons spec (not dirty?)) act)))
                            (begin
                              (mark-completed! id)
                              (completion-try-post! (hash-ref completions id) 'done)
                              (lp (cdr rows) act))))))))))
             (zero-thread-clean? (and active-specs (null? active-specs))))
        (unwind-protect
          (begin
            (unless zero-thread-clean?
              ;; Order specs by dependency fanout only when a large rebuild warrants it.
              (let ((ordered-pairs
                     (if active-specs
                       active-specs
                       (map (lambda (s) (cons s #f))
                            (if (or (settings-force settings) (> local-dirty-count 16))
                              (dependency-build-order buildspec module-id (cut spec-file <> settings) build-worker-count)
                              buildspec))))
                    (orig-load-path (load-path)))
                ;; Model 50/67 (`inv_LibdirFirstResolutionSound`, `inv_LoadPathRestoredOnExit`,
                ;; `inv_CoordHeapBounded`, `inv_Stage0ShutdownReclaimsRamBeforeLink`):
                ;; Activate the Process-Isolated Bounded-Heap Stage-0 Worker Pool when
                ;; building >= 4 dirty C-target `gxc:` modules in parallel outside Gerbil
                ;; self-bootstrap, keeping coordinator RSS flat and shutting down all Stage-0
                ;; workers BEFORE native tail drain and bundle/exe linking.
                (let* ((dirty-eligible-count
                        (foldl (lambda (pair acc)
                                 (if (and (not (cdr pair))
                                          (stage0-pool-spec-eligible? (car pair)))
                                   (fx1+ acc)
                                   acc))
                               0 ordered-pairs))
                       (use-stage0-pool?
                        (and pipeline-parallel?
                             (eq? (settings-target settings) 'C)
                             (not (getenv "GERBIL_BUILD_PREFIX" #f))
                             (not (settings-full-program-optimization settings))
                             (file-exists? (gerbil-gxi))
                             (fx>= dirty-eligible-count +stage0-pool-min-dirty+)))
                       ;; Model 71 (`inv_LazyCasZeroStartupOnSmallLibOnly`,
                       ;; `inv_LeaseHeldAcrossAllDeferredCasOps`):
                       ;; Lazily attach the unified `:std/make/cas` hook to dynamic
                       ;; library `.bundle-obj/*.{c,o}` stages when building >= 4 dirty
                       ;; C-target modules, preserving zero CAS import/startup cost on
                       ;; tiny 1-3 module library-only builds even when ~/.gerbil/cache/cas exists.
                       (use-dyn-stage-cas?
                        (and pkg-bundle-dir
                             (eq? (settings-target settings) 'C)
                             (not (getenv "GERBIL_BUILD_PREFIX" #f))
                             (fx>= dirty-eligible-count +stage0-pool-min-dirty+)
                             (let ((gp (gerbil-path)))
                               (and (string? gp)
                                    (fx> (string-length gp) 0)))))
                       (dyn-cas-hook
                        (and use-dyn-stage-cas?
                             (make-ensure-exe-obj-cache! settings))))
                  (with-lock +bundle-cas-stats-mx+
                    (lambda ()
                      (set! +bundle-cas-last-hits+ 0)
                      (set! +bundle-cas-last-misses+ 0)
                      (set! +bundle-cas-last-native-links+ 0)))
                  (when use-dyn-stage-cas?
                    (set! bundle-cas-hook (make-ensure-bundle-link-cache! settings)))
                  (when use-stage0-pool?
                    (with-lock +stage0-stats-mx+
                      (lambda ()
                        (set! +stage0-last-runs+ 0)
                        (set! +stage0-last-recycles+ 0)
                        (set! +stage0-last-overflow-retries+ 0)
                        (set! +stage0-last-need-deps+ 0)))
                    (let ((act-tbl (or active-id-set (make-hash-table-eq)))
                          (p2id (make-hash-table))
                          (non-exe []))
                      (for-each
                        (lambda (pair)
                          (let* ((sp (car pair))
                                 (id (module-id sp))
                                 (f  (spec-file sp settings)))
                            (unless active-id-set
                              (hash-put! act-tbl id #t))
                            (unless (exe-spec? sp)
                              (set! non-exe (cons id non-exe)))
                            (when (file-exists? f)
                              (hash-put! p2id (path-normalize f) id)
                              (hash-put! active-src-paths id f))
                            (alet (ssi (spec-ssi-path sp))
                              (hash-put! active-ssi-paths id ssi))))
                        ordered-pairs)
                      (unless active-id-set
                        (set! active-id-set act-tbl)
                        (for-each
                          (lambda (pair)
                            (let* ((sp (car pair))
                                   (id (module-id sp))
                                   (f  (spec-file sp settings)))
                              (hash-put! active-pre-deps id
                                         (spec-active-import-hints f id act-tbl p2id))))
                          ordered-pairs))
                      (set! stage0-active-ids-list (hash-keys act-tbl))
                      (set! stage0-non-exe-ids non-exe)
                      (set! stage0-worker-load-path
                            (cons (path-expand libdir)
                                  (cons stage0-abs-srcdir
                                        (filter (lambda (p)
                                                  (and (not (equal? p libdir))
                                                       (not (equal? p (path-expand libdir)))
                                                       (not (equal? p (settings-srcdir settings)))
                                                       (not (equal? p stage0-abs-srcdir))))
                                                orig-load-path))))
                      (set! stage0-pool (make-stage0-worker-pool stage0-worker-count))
                      (when use-dyn-stage-cas?
                        (set! stage0-cas-hook (make-ensure-stage0-cache! settings)))))
                  (parameterize ((current-dynamic-stage-cas-hook dyn-cas-hook))
                    (jobserver-with-root build-worker-count
                      (lambda ()
                        (unwind-protect
                          (begin
                          (when (or use-stage0-pool?
                                    (and active-specs (fx< (length active-specs) spec-count)))
                            (prune-active-pre-deps-cycles! active-pre-deps)
                            (set! libdir-first? #t)
                            (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) orig-load-path))))
                          ;; Model 68: compute transitive critical-path LPT weights over the
                          ;; pruned active DAG so heavy modules and their prerequisites start first.
                          (for-each
                            (lambda (pair)
                              (let ((id (module-id (car pair))))
                                (unless (hash-get active-src-paths id)
                                  (let ((f (spec-file (car pair) settings)))
                                    (when (file-exists? f)
                                      (hash-put! active-src-paths id f))))))
                            ordered-pairs)
                          (set! cp-weights
                            (compute-critical-path-weights
                              (map (lambda (pair) (module-id (car pair))) ordered-pairs)
                              active-src-paths
                              active-pre-deps))
                          ;; Nested native :std/sync/nursery structured concurrency (Model 29):
                          ;; outer nursery supervises build workers; inner nursery supervises
                          ;; per-spec coordinators, then closes `workq` so workers drain cleanly.
                          ;; Any worker or coordinator error triggers `abort-build!`, waking
                          ;; blocked siblings and deterministically reaping every thread.
                          (with-nursery
                           (lambda (worker-nursery)
                             (let ((n-workers (if stage0-pool stage0-worker-count frontend-worker-count)))
                               (for (i (in-range (min n-workers (max 1 (length ordered-pairs)))))
                                 (nursery-spawn/name worker-nursery `(worker ,i) (lambda () (build-worker i)))))
                             (unwind-protect
                               (with-nursery
                                (lambda (coord-nursery)
                                  (for (pair ordered-pairs)
                                    (let ((spec (car pair))
                                          (known-clean? (cdr pair)))
                                      (nursery-spawn/name coord-nursery `(build ,(spec-file spec settings))
                                        (lambda () (build-coordinator spec known-clean?)))))))
                               (with-catch void (lambda () (workq-close! workq)))))))
                        (begin
                          (when stage0-pool
                            (let ((pool stage0-pool))
                              (set! stage0-pool #f)
                              ((vector-ref pool 1))))
                          (when libdir-first?
                            (set! libdir-first? #f)
                            (set-load-path! orig-load-path))))
                      ;; Drain parallel gsc compile jobs AFTER Stage-0 pool has returned all
                      ;; frontend RAM to the OS. Model 70: when building in parallel with
                      ;; a package bundle, submit `link-package-bundle` into `compile-executor`
                      ;; depending strictly on live library `.bundle-obj/*.o` jobs so bundle
                      ;; linking overlaps concurrently with `exe:` linking!
                      (when (> (settings-parallelize settings) 1)
                        (when (and pkg-bundle-dir
                                   (or rebuilt-bundle-any?
                                       bundle-stale?
                                       (not (file-exists? pkg-bundle-path))))
                          (let ((lib-obj-deps (active-dynamic-stage-obj-jobs pkg-bundle-dir)))
                            (when (or (pair? lib-obj-deps)
                                      (> (compile-executor-pending-count) 0))
                              (add-compile-job!
                               (lambda ()
                                 (build-directory-bundle! pkg-bundle-dir #f bundle-cas-hook (settings-force settings))
                                 (set! bundle-linked-in-dag? #t))
                               `(link-package-bundle ,pkg-bundle-dir)
                               lib-obj-deps
                               0))))
                        (execute-pending-compile-jobs!))))))))
            (save-make-fastpath-db! fp-db libdir)
            ;; Link the shared package bundle when not already published in parallel DAG
            ;; (serial builds or clean-module stale-bundle relinks).
            (when (and pkg-bundle-dir
                       (not bundle-linked-in-dag?)
                       (or rebuilt-bundle-any?
                           bundle-stale?
                           (not (file-exists? pkg-bundle-path))))
              (build-directory-bundle! pkg-bundle-dir #t bundle-cas-hook (settings-force settings))))
          (when pkg-bundle-dir
            (gsc-worker-pool-shutdown!))))))))

(def (bundle-find-executable name)
  (let loop ((dirs (string-split (getenv "PATH" "") #\:)))
    (match dirs
      ([dir . rest]
       (let (candidate (and (not (string-empty? dir)) (path-expand name dir)))
         (if (and candidate
                  (file-exists? candidate)
                  (eq? (file-type candidate) 'regular))
           candidate
           (loop rest))))
      (else #f))))

(def (bundle-invoke program args (capture? #f))
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: capture?
                                    stderr-redirection: #f]))
         (output (and capture? (read-line proc #f)))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "process exited abnormally" program status))
    (if (eof-object? output) "" output)))

(def (bundle-file-digests files)
  (def (cmd)
    (cond
     ((bundle-find-executable "sha256sum") => (lambda (c) [c "--"]))
     ((bundle-find-executable "shasum") => (lambda (c) [c "-a" "256" "--"]))
     (else (error "neither sha256sum nor shasum found in PATH"))))
  (def (batch group)
    (let* ((c (cmd))
           (out (bundle-invoke (car c) (append (cdr c) group) #t))
           (lines (filter (lambda (l) (not (string-empty? l)))
                          (string-split out #\newline))))
      (map (lambda (line)
             (let* ((w (car (filter (lambda (x) (not (string-empty? x)))
                                    (string-split line #\space))))
                    (d (if (string-prefix? "\\" w)
                         (substring w 1 (string-length w))
                         w)))
               d))
           lines)))
  (let lp ((rest files) (acc []))
    (if (null? rest)
      (reverse acc)
      (let-values (((group tail) (split-at rest (min (length rest) 32))))
        (lp tail (append (reverse (batch group)) acc))))))

(def (bundle-dedupe-flags flags)
  (let loop ((rest flags) (seen (make-hash-table)) (acc []))
    (match rest
      ([flag . tail]
       (if (and (> (string-length flag) 2)
                (or (string-prefix? "-L" flag) (string-prefix? "-l" flag))
                (hash-get seen flag))
         (loop tail seen acc)
         (begin
           (hash-put! seen flag #t)
           (loop tail seen (cons flag acc)))))
      (else (reverse acc)))))

;; Link staged dynamic objects and pure manifest loaders under <libdir> into
;; <libdir>/libgerbil-bundle.o1 whenever at least one bundleable module exists.
(def (build-directory-bundle! libdir-in (shutdown-gsc-pool? #t) (bundle-cas-hook #f) (force? #f))
  (let* ((libdir (path-expand "" (path-normalize (path-expand libdir-in))))
         (stage-dir (path-expand ".bundle-obj" libdir)))
    (let ((entries [])
          (ld-opts []))
      (def (walk path)
        (when (file-exists? path)
          (let (base (path-strip-directory path))
            (unless (or (string-prefix? "." base)
                        (string-suffix? ".dSYM" base)
                        (equal? base "static"))
              (cond
               ((eq? (file-type path) 'directory)
                (for-each (lambda (n) (walk (path-expand n path)))
                          (list-sort string<? (directory-files path))))
               ((string-suffix? ".scm" base)
                (let* ((norm (path-normalize path))
                       (rel-scm (substring norm (string-length libdir) (string-length norm)))
                       (rel (path-strip-extension rel-scm))
                       (disk-o (latest-compiled-object (path-strip-extension norm)))
                       (stage-c (path-expand (string-append rel ".c") stage-dir))
                       (stage-o (path-expand (string-append rel ".o") stage-dir))
                       (ldd-file (path-expand (string-append rel ".ldd") stage-dir))
                       (pure-deps (and (not disk-o) (extract-pure-loader-deps norm))))
                  (cond
                   (pure-deps
                    (set! entries (cons (vector rel #f pure-deps) entries)))
                   ((and (file-exists? stage-c) (file-exists? stage-o))
                    (set! entries (cons (vector rel disk-o #f) entries))
                    (when (file-exists? ldd-file)
                      (let (flags (call-with-input-file ldd-file read))
                        (when (list? flags)
                          (set! ld-opts (append (reverse flags) ld-opts))))))))))))))
      (walk libdir)
      (let* ((entries (reverse entries))
             (compiled-entries (filter (lambda (e) (not (vector-ref e 2))) entries))
             (pure-entries (filter (lambda (e) (vector-ref e 2)) entries)))
        (when (or (pair? compiled-entries) (pair? pure-entries))
          (create-directory* stage-dir)
          (let* ((pkg-tag (number->string (equal?-hash libdir) 16))
                 (mod-prefix (string-append "gerbil-pkg:" pkg-tag ":"))
                 (manifest-ref (string-append "gerbil-pkg:" pkg-tag ":manifest"))
                 (bundle-name "libgerbil-bundle.o1")
                 (gsc (or (getenv "GERBIL_GSC" #f) default-gambit-gsc))
                 (gcc (or (getenv "GERBIL_GCC" #f)
                          (getenv "CC" #f)
                          (cond-expand (visualc "cl") (else "gcc"))))
                 (gambit-libdir (path-expand "lib" (gerbil-home)))
                 (gambit-sharp (path-expand "_gambit#.scm" gambit-libdir))
                 (include-sharp (string-append "(include " (object->string gambit-sharp) ")"))
                 (gsc-gx-macros
                  (if (gerbil-runtime-smp?)
                    ["-e" "(define-cond-expand-feature|enable-smp|)" "-e" include-sharp]
                    ["-e" include-sharp]))
                 (dyn-cc-opts (cond-expand (visualc "-D___DYNAMIC") (else "-O0 -D___DYNAMIC -fPIC")))
                 (rels (map (lambda (e) (vector-ref e 0)) compiled-entries))
                 (disk-entries (filter (lambda (e) (vector-ref e 1)) compiled-entries))
                 (digest-tbl (make-hash-table))
                 (_ (when (pair? disk-entries)
                      (for-each (lambda (entry digest)
                                  (hash-put! digest-tbl (vector-ref entry 0) digest))
                                disk-entries
                                (bundle-file-digests
                                 (map (lambda (e) (vector-ref e 1)) disk-entries)))))
                 (rows (map (lambda (entry)
                              (let ((rel (vector-ref entry 0))
                                    (pure-deps (vector-ref entry 2)))
                                (if pure-deps
                                  [rel #f pure-deps]
                                  [rel (string->symbol (string-append mod-prefix rel))
                                       (hash-get digest-tbl rel)])))
                            entries))
                 ;; PID-scoped per-link staging filenames prevent concurrent OS processes
                 ;; targeting the same libdir from racing on __bundle_manifest.c / objects.rsp!
                 (pid-tag (number->string (##os-getpid)))
                 (manifest-base (string-append "__bundle_manifest_" pid-tag))
                 (manifest-scm (path-expand (string-append manifest-base ".scm") stage-dir))
                 (manifest-c (path-expand (string-append manifest-base ".c") stage-dir))
                 (manifest-o (path-expand (string-append manifest-base ".o") stage-dir))
                 (link-c (string-append bundle-name "_" pid-tag "_.c"))
                 (link-o (string-append bundle-name "_" pid-tag "_.o"))
                 (rsp-file (path-expand (string-append "objects_" pid-tag ".rsp") stage-dir))
                 (rel-cs (append (map (lambda (r) (string-append r ".c")) rels)
                                 [(string-append manifest-base ".c")]))
                 (rel-os (append (map (lambda (r) (string-append r ".o")) rels)
                                 [(string-append manifest-base ".o") link-o]))
                 (shared? (enable-shared?))
                 (final-ld-opts
                  (bundle-dedupe-flags
                   (if shared?
                     (append (reverse ld-opts) ["-lgambit"])
                     (filter (lambda (f) (not (equal? f "-lgambit")))
                             (reverse ld-opts)))))
                 (tmp-out (path-expand (string-append bundle-name "_" pid-tag ".tmp") stage-dir))
                 (final-out (path-expand bundle-name libdir))
                 (compiled-pairs
                  (and bundle-cas-hook
                       (map (lambda (r)
                              (vector r
                                      (path-expand (string-append r ".c") stage-dir)
                                      (path-expand (string-append r ".o") stage-dir)))
                            rels))))
            ;; Model 73 (`inv_BundleHitZeroNativeLinkAndSingleLease`, `inv_BundleForceBypass`):
            ;; Probe unified package bundle CAS BEFORE running `gsc -link` / `cc` / `ld`.
            (if (and bundle-cas-hook
                     (not force?)
                     ((vector-ref bundle-cas-hook 0)
                      pkg-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts final-out))
              (begin
                (with-lock +bundle-cas-stats-mx+
                  (lambda () (set! +bundle-cas-last-hits+ (fx1+ +bundle-cas-last-hits+))))
                (when shutdown-gsc-pool?
                  (gsc-worker-pool-shutdown!)))
              (begin
                (with-lock +bundle-cas-stats-mx+
                  (lambda ()
                    (when bundle-cas-hook
                      (set! +bundle-cas-last-misses+ (fx1+ +bundle-cas-last-misses+)))
                    (set! +bundle-cas-last-native-links+ (fx1+ +bundle-cas-last-native-links+))))
                (call-with-output-file manifest-scm
                  (lambda (port)
                    (write
                     `(let ((entries (make-table test: equal?)))
                        (for-each (lambda (row)
                                    (table-set! entries (car row) (cdr row)))
                                  ',rows)
                        (__register-shared-bundle!
                         (lambda (modpath)
                           (and (table-ref entries modpath #f) #t))
                         (lambda (modpath)
                           (let ((row (table-ref entries modpath #f)))
                             (and row
                                  (if (car row)
                                    (begin (##load-module (car row)) #t)
                                    (begin (for-each load-module (cadr row)) #t)))))
                         (lambda (modpath disk-path)
                           (let ((row (table-ref entries modpath #f)))
                             (and row
                                  (car row)
                                  (cadr row)
                                  (__shared-bundle-file-matches? disk-path (cadr row))
                                  (begin (##load-module (car row)) disk-path))))))
                     port)
                    (newline port)))
                (unwind-protect
                  (begin
                    (gsc-compile-to-c gsc ["-c" "-o" manifest-c
                                           "-module-ref" manifest-ref
                                           "-target" "C"
                                           gsc-gx-macros ...
                                           manifest-scm])
                    (gsc-compile-object gsc manifest-c ["-cc-options" dyn-cc-opts])
                    (parameterize ((current-directory stage-dir))
                      (bundle-invoke gsc ["-link" "-flat"
                                          "-o" link-c
                                          "-linker-name" bundle-name
                                          rel-cs ...])
                      (gsc-compile-object gsc link-c
                                          ["-cc-options" dyn-cc-opts])
                      (call-with-output-file rsp-file
                        (lambda (port)
                          (for-each (lambda (o) (display o port) (newline port)) rel-os)))
                      (bundle-invoke gcc
                                     [(cond-expand (darwin ["-bundle" "-Wl,-S"])
                                                   (linux ["-shared" "-Wl,--strip-debug"])
                                                   (else ["-shared"])) ...
                                      (if shared?
                                        [(string-append (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
                                                        gambit-libdir)
                                         "-L" gambit-libdir]
                                        (cond-expand (darwin ["-undefined" "dynamic_lookup"]) (else []))) ...
                                      "-o" tmp-out
                                      (string-append "@" rsp-file)
                                      final-ld-opts ...]))
                    (rename-file tmp-out final-out #t)
                    (when bundle-cas-hook
                      ((vector-ref bundle-cas-hook 1)
                       pkg-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts final-out)))
                  (begin
                    (for-each (lambda (p)
                                (when (file-exists? p)
                                  (with-catch void (lambda () (delete-file p)))))
                              (list manifest-scm manifest-c manifest-o
                                    (path-expand link-c stage-dir)
                                    (path-expand link-o stage-dir)
                                    rsp-file tmp-out))
                    (when shutdown-gsc-pool?
                      (gsc-worker-pool-shutdown!))))))))))))

;; Dependencies may have been rebuilt since an earlier freshness check, including
;; in this invocation. Always observe the current file and library timestamps.
(def (file-timestamp (file : :string))
  => :flonum
  (time->seconds (file-info-last-modification-time (file-info file))))

(def (library-timestamp/load-path (id : :symbol) (dirs : :list))
  => :flonum
  (let* ((ssi (core-resolve-library-module-path/load-path (library-symbol id) dirs))
         (ts (file-timestamp ssi))
         (ssxi (string-append (path-strip-extension ssi) ".ssxi.ss")))
    (if (file-exists? ssxi)
      (let (ts2 (file-timestamp ssxi))
        (if (> ts2 ts) ts2 ts))
      ts)))

;; Model 62 (`inv_NoSilentStaleExecutable`): runtime-aware library timestamp
;; for executable freshness — computes max(.ssi, .ssxi.ss, static/<mangled>.scm)
;; across `dirs` using native `gxc#static-module-name` (Rule 4d).
(def (static-library-timestamp/load-path (id : :symbol) (dirs : :list))
  => :flonum
  (let* ((ts (library-timestamp/load-path id dirs))
         (top (module-strip-nesting id))
         (names (if (eq? top id)
                  [(string-append (gxc#static-module-name id) ".scm")]
                  [(string-append (gxc#static-module-name id) ".scm")
                   (string-append (gxc#static-module-name top) ".scm")])))
    (let lp-names ((ns names) (best ts))
      (match ns
        ([scm . rest]
         (let lp-dirs ((ds dirs))
           (match ds
             ([dir . drest]
              (let ((cand (path-expand scm (path-expand "static" dir))))
                (if (file-exists? cand)
                  (let ((t (file-timestamp cand)))
                    (lp-names rest (if (> t best) t best)))
                  (lp-dirs drest))))
             (else (lp-names rest best)))))
        (else best)))))

(def (library-timestamp (id : :symbol))
  => :flonum
  (library-timestamp/load-path id (load-path)))

(def (module-strip-nesting id)
  (let (name (symbol->string id))
    (cond
     ((string-index name #\~)
      => (lambda (ix) (string->symbol (substring name 0 ix))))
     (else id))))

(def (library-symbol id)
  (make-symbol ":" (module-strip-nesting id)))

(def (make-clean . args)
  (defvalues (positionals keywords) (separate-keyword-arguments args #t))
  (def buildspec (match positionals ([x] x) (_ (error "invalid arguments" make positionals))))
  (def settings (apply make-settings keywords))

  (for* ((spec buildspec)
         (f    (spec-outputs spec settings)))
    (when (file-exists? f)
      (displayln "... remove " f)
      (delete-file-or-directory f))))


;; Normalize-buildspec : buildspec -> buildspec
;; Groups the gsc: and static-include: and copy: specs inside the immediately following ssi:
(def (normalize-buildspec buildspec)
  (def submodules '())
  (def (get-submodules)
    (begin0 (reverse submodules) (set! submodules '())))
  (def (no-submodules spec)
    (unless (null? submodules)
      (error "incompatible sequence of build specifications" (reverse (cons spec submodules)))))
  (def (push-submodule spec)
    (set! submodules (cons spec submodules)))
  (with-list-builder (c)
    ((cut for-each <> buildspec)
     (lambda (spec)
       (case (spec-type spec)
         ((gxc:) (let (s (get-submodules))
                   (if (null? s) (c spec)
                       (c
                        (match spec
                          ([gxc: name (? pair? plist) . args]
                           [gxc: name (psetq plist submodules: (append (pgetq plist submodules:) s))])
                          ([gxc: name . args]
                           [gxc: name [submodules: s] . args])
                          ((? string? spec)
                           [gxc: spec [submodules: s]]))))))
         ((exe: static-exe: optimized-exe: optimized-static-exe:) (no-submodules spec) (c spec))
         ((gsc: static-include: copy:) (push-submodule spec))
         ((ssi:) (c (append spec (get-submodules))))
         (else (error "Unrecognized spec type" spec)))))
    (no-submodules #!eof)))

(def +shell-config-cache-mx+ (make-mutex 'shell-config-cache))
(def +shell-config-cache+ (make-hash-table))

(def (shell-config cmd . args)
  (let* ((key (cons cmd args))
         (hit (with-lock +shell-config-cache-mx+
                (lambda () (hash-ref +shell-config-cache+ key #f)))))
    (if hit
      (if (eq? (car hit) 'ok)
        (cdr hit)
        (error "Error executing config script" cmd args (cdr hit)))
      (let* ((proc (open-input-process [path: cmd arguments: args]))
             (line (unwind-protect
                     (read-line proc)
                     (with-catch void (lambda () (close-port proc)))))
             (status (with-catch (lambda (_) 1) (lambda () (process-status proc)))))
        (if (zero? status)
          (begin
            (with-lock +shell-config-cache-mx+
              (lambda () (hash-put! +shell-config-cache+ key (cons 'ok line))))
            line)
          (begin
            (with-lock +shell-config-cache-mx+
              (lambda () (hash-put! +shell-config-cache+ key (cons 'err status))))
            (error "Error executing config script" cmd args status)))))))

(def (env-ldflags)
  (cond
   ((getenv "LDFLAGS" #f)
    => (lambda (flags)
         (lambda (lib)
           (string-append flags " " lib))))
   (else
    identity)))

(def (env-cppflags)
  (cond
   ((getenv "CPPFLAGS" #f)
    => (lambda (flags)
         (lambda (more)
           (if (string-empty? more)
             flags
             (string-append flags " " more)))))
   (else
    identity)))

(def (include-gambit-sharp)
  (let* ((gambit-sharp
          (path-expand "lib/_gambit#.scm"
                       (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         (include-gambit-sharp
          (string-append "(include \"" gambit-sharp "\")")))
    (cond
     ((gerbil-runtime-smp?)
      `("-e" "(define-cond-expand-feature|enable-smp|)"
        "-e" ,include-gambit-sharp))
     (else
      `("-e" ,include-gambit-sharp)))))

(def (build spec settings)
  (match spec
    ((? string? modf)
     (gxc-compile modf #f settings #t))
    ([gxc: modf [submodules: submodules . _] . opts]
     (for-each (cut build <> settings) submodules)
     (gxc-compile modf opts settings #t))
    ([gxc: modf . opts]
     (gxc-compile modf opts settings #t))
    ([gsc: modf . opts]
     (gsc-compile modf opts settings))
    ([ssi: modf . submodules]
     (for-each (cut build <> settings) submodules)
     (compile-ssi modf '() settings))
    ([exe:  modf . opts]
     (compile-exe/context modf opts settings))
    ([static-exe:  modf . opts]
     (compile-exe/static-linkage modf opts settings))
    ([optimized-exe: modf . opts]
     (compile-optimized-exe modf opts settings))
    ([optimized-static-exe: modf . opts]
     (compile-optimized-exe/static-linkage modf opts settings))
    ([static-include: file]
     (copy-target file settings)
     (copy-static file settings))
    ([copy: file]
     (copy-compiled file settings))
    (else
     (error "Bad buildspec" spec))))

(def (gxc-outputs mod opts settings)
  [(library-path mod ".ssi" settings)
   (library-path mod ".scm" settings)
   (static-path mod settings)])

(def (gsc-compile-opts opts)
  (match opts
    ([[plist ...] . rest] (listify rest))
    (_ (listify opts))))

;; TODO: split that (and more?) into many action. See :gerbil/compiler/driver
(def (gxc-compile mod opts settings (invoke-gsc? #t))
  (message "... compile " mod)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".ss" settings))
  (let (gxc-opts
        [invoke-gsc: invoke-gsc?
         target: (settings-target settings)
         keep-scm: (not invoke-gsc?)
         output-dir: (settings-libdir settings)
         optimize: (settings-optimize settings)
         debug: (settings-debug settings)
         generate-ssxi: #t
         verbose: (settings-verbose>=? settings 9)
         parallel: (> (settings-parallelize settings) 1)
         (when/list gsc-opts [gsc-options: gsc-opts]) ...])
      (compile-module srcpath gxc-opts)))

(def (gsc-libpath mod settings)
  (def libdir-prefix (settings-libdir-prefix settings))
  (cond
   ((string-rindex mod #\/) => (lambda (ix) (path-expand (substring mod 0 ix) libdir-prefix)))
   (else libdir-prefix)))

(def (gsc-base mod)
  (cond
   ((string-rindex mod #\/)
    => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
   (else mod)))

(def (gsc-c-path modf settings)
  (def mod (path-strip-extension modf))
  (def libpath (gsc-libpath mod settings))
  (def base (gsc-base mod))
  (let lp ((n 1) (cpath #f))
    (let (next (path-expand (string-append base ".o" (number->string n))
                            libpath))
      (if (file-exists? next)
        (lp (fx1+ n) next)
        cpath))))

(def (gsc-compile mod opts settings)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".scm" settings))
  (def libpath (gsc-libpath mod settings))
  (create-directory* libpath)
  (message "... compile foreign " mod)
  (let* ((proc (open-process [path: (gerbil-gsc)
                                    arguments: ["-o" libpath gsc-opts ... srcpath]
                                    stdout-redirection: #f]))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "Compilation error; gsc exited with nonzero status" status)))
  ;; just copy to libdir/static/ with properly mangled module name
  (let (statpath (static-path mod settings))
    (when (file-exists? statpath)
      (delete-file statpath))
    (copy-file srcpath statpath)))

(def (gerbil-gsc)
  (getenv "GERBIL_GSC" default-gambit-gsc))
(def (gerbil-gxc)
  (getenv "GERBIL_GXC" default-gerbil-gxc))

(def (compile-ssi mod deps settings)
  (def srcpath (source-path mod ".ssi" settings))
  (def libpath (library-path mod ".ssi" settings))
  (def prefix  (settings-prefix settings))
  (message "... copy ssi " mod)
  (create-directory* (path-directory libpath))
  (when (file-exists? libpath)
    (delete-file libpath))
  (copy-file srcpath libpath))

(def (compile-exe-gsc-opts opts)
  (match opts
    ([(? keyword?) opt . rest]
     (compile-exe-gsc-opts rest))
    (else opts)))

(def (compile-exe/context mod opts settings)
  (let* ((optimized? (or (settings-build-optimized settings)
                         (getenv "GERBIL_BUILD_OPTIMIZED" #f)))
         (compile-e (if optimized? compile-optimized-exe compile-exe))
         ;; macOS does not support statically linked executables (-static / crt0.o).
         (static-release?
          (cond-expand
           (darwin #f)
           (else (or (settings-build-release settings)
                     (getenv "GERBIL_BUILD_RELEASE" #f))))))
    (if static-release?
      (compile/static-linkage mod opts settings compile-e)
      (compile-e mod opts settings))))

(def (compile-exe mod opts settings)
  (def srcpath (source-path mod ".ss" settings))
  (def binpath (binary-path mod opts settings))
  (def gsc-opts (compile-exe-gsc-opts opts))
  (def exe-cache
    (and (not (settings-full-program-optimization settings))
         (make-ensure-exe-obj-cache! settings)))
  (def gxc-opts
    [invoke-gsc: #t
     output-file: binpath
     verbose: (settings-verbose>=? settings 9)
     debug: (settings-debug settings)
     full-program-optimization: (settings-full-program-optimization settings)
     parallel: (> (settings-parallelize settings) 1)
     (when/list exe-cache [exe-obj-cache: exe-cache]) ...
     (when/list gsc-opts [gsc-options: gsc-opts]) ...])
  (unless (and (current-make-exe-skip-gxc?)
               (not (settings-full-program-optimization settings))
               (not (settings-force settings))
               (file-exists? (static-path mod settings)))
    (gxc-compile mod gsc-opts settings #f))
  (message "... compile exe " mod " -> " binpath)
  (gxc#compile-exe srcpath gxc-opts))

(def (compile/static-linkage mod opts settings compile-e)
  (when (member "--enable-shared" (string-split (configure-command-string) #\'))
    (error "system is configured with --enable-shared and cannot build static executables"))
  (let (static-opts (append opts '("-cc-options" "-Bstatic" "-ld-options" "-static")))
    (compile-e mod static-opts settings)))

(def (compile-exe/static-linkage mod opts settings)
  (compile/static-linkage mod opts settings compile-exe))

(def (make-settings-optimized settings)
  (def s (struct-copy settings))
  (set! (settings-full-program-optimization s) #t)
  s)

(def (compile-optimized-exe mod opts settings)
  (compile-exe mod opts (make-settings-optimized settings)))

(def (compile-optimized-exe/static-linkage mod opts settings)
  (compile/static-linkage mod opts settings compile-optimized-exe))

(def (copy-static file settings)
  (def spath (static-file-path file settings))
  (message "... copy static include " file)
  (when (file-exists? spath)
    (delete-file spath))
  (copy-file file spath))

(def (copy-target file settings)
  (let* ((libdir (settings-libdir-prefix settings))
         (srcdir (settings-srcdir settings))
         (spath (path-expand file srcdir))
         (tpath (path-expand file libdir)))
    (message "... copy static include to target directory " file)
    (create-directory* (path-directory tpath))
    (when (file-exists? tpath)
      (delete-file tpath))
    (copy-file spath tpath)))

(def (copy-compiled file settings)
  (def srcpath (source-path file #f settings))
  (def libpath (library-path file #f settings))
  (message "... copy std/" file)
  (when (file-exists? libpath)
    (delete-file libpath))
  (copy-file srcpath libpath))

(def (source-path mod ext settings)
  (path-expand (path-default-extension mod ext) (settings-srcdir settings)))

(def (library-path mod ext settings)
  (path-expand (path-force-extension mod ext) (settings-libdir-prefix settings)))

(def (binary-path mod opts settings)
  (let* ((bindir (settings-bindir settings))
         (_ (unless bindir (error "bindir must be specified")))
         (bin
          (cond
           ((pgetq bin: opts))
           ((string-rindex mod #\/)
            => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
           (else mod)))
         (bin
          (if (string-empty? (path-extension bin))
            bin
            (path-strip-extension bin))))
    (path-expand bin bindir)))

(def (static-path mod settings)
  (let* ((libdir (settings-libdir settings))
         (staticdir (path-expand "static" libdir))
         (mod (prefix/ (settings-prefix settings) mod))
         (base (string-join (string-split mod #\/) "__"))
         (scm (path-force-extension base ".scm")))
    (path-expand scm staticdir)))

(def (static-file-path file settings)
  (let* ((libdir (settings-libdir settings))
         (staticdir (path-expand "static" libdir))
         (filename (path-strip-directory file)))
    (path-expand filename staticdir)))

;; lib: library to ask configuration for
;; args: [<arg> ...]
;;  <arg>: additionnal arguments to pass to pkg-config
(def (pkg-config lib . args)
  (apply shell-config "pkg-config" "--silence-errors" lib args))

;; calls pkg-config in order to return `ld-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get ld-options for
(def (pkg-config-libs . libs)
  (string-join (map (lambda (l) (pkg-config l "--libs")) libs) " "))

;; calls pkg-config in order to return `cc-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get cc-options for
(def (pkg-config-cflags . libs)
  (string-join (map (lambda (l) (pkg-config l "--cflags")) libs) " "))

;; tries pkg-config-libs with fallback to env-ldflags
(def (ldflags lib flags)
  (try
   (pkg-config-libs lib)
   (catch (e)
     ((env-ldflags) flags))))

;; tries pkg-confg-cflags with fallback to env-cppflags
(def (cppflags lib flags)
  (try
   (pkg-config-cflags lib)
   (catch (e)
     ((env-cppflags) flags))))

;; appends flags together; useful for -cc-options and -ld-options
(def (append-options . opts)
  (let (opts (filter (? (not string-empty?)) opts))
    (string-join opts " ")))

;; temporarily sets the load-path
(def (with-cons-load-path thunk path)
  (let (current-load-path (load-path))
    (dynamic-wind
        (cut add-load-path! path)
        thunk
        (cut set-load-path! current-load-path))))

(def (enable-shared?)
  (member "--enable-shared" (string-split (configure-command-string) #\')))
