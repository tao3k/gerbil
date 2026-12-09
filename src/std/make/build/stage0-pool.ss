;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Critical-Path Priority Work Queue, Condensation LPT Weights, and
;;; Process-Isolated Bounded-Heap Stage-0 Frontend Worker Pool
;;; (`:std/make/build/stage0-pool`).

(import (only-in :gerbil/compiler/base
                 available-host-mem-mb
                 worker-heap-cap-kb
                 env-with-worker-gambopt)
        :std/sync/semaphore
        :std/algorithm/graph
        :std/algorithm/scc
        :std/make/build/settings)
(export
  make-priority-workq
  workq-put!
  workq-get!
  workq-close!
  compute-critical-path-weights
  +stage0-worker-max-jobs+
  +stage0-pool-min-dirty+
  stage0-worker-pool-stats
  stage0-zygote-fork-count
  stage0-reset-stats!
  stage0-inc-runs!
  stage0-inc-recycles!
  stage0-inc-overflow-retries!
  stage0-inc-need-deps!
  stage0-pool-spec-eligible?
  stage0-spec-modf-and-opts
  stage0-external-prewarm-ids
  make-stage0-worker-pool)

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
  (let ((memo (make-hash-table-eq)))
    (when (pair? ids)
      (let* ((g (make-compact-graph ids (lambda (id) (hash-ref pre-deps id '()))))
             (scc (compact-graph-scc g))
             (n (compact-graph-node-count g))
             (wvec (make-vector n 1)))
        (let lp ((u 0))
          (when (fx< u n)
            (let* ((id (compact-graph-key g u))
                   (f (hash-get src-paths id))
                   (sz (if (and (string? f) (file-exists? f))
                         (with-catch (lambda (_) 1)
                           (lambda () (max 1 (file-info-size (file-info f #t)))))
                         1)))
              (vector-set! wvec u sz))
            (lp (fx1+ u))))
        (let ((cp (scc-critical-path-weights scc wvec)))
          (let lp ((u 0))
            (when (fx< u n)
              (hash-put! memo (compact-graph-key g u) (vector-ref cp u))
              (lp (fx1+ u)))))))
    memo))

;; v3: Process-Isolated Bounded-Heap Stage-0 Worker Pool with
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
(def +stage0-last-zygote-forks+ 0)
(def +stage0-zygote-dir-seq+ 0)

(def (stage0-worker-pool-stats)
  (with-lock +stage0-stats-mx+
    (lambda ()
      (vector +stage0-last-runs+
              +stage0-last-recycles+
              +stage0-last-overflow-retries+
              +stage0-last-need-deps+))))

(def (stage0-zygote-fork-count)
  (with-lock +stage0-stats-mx+
    (lambda () +stage0-last-zygote-forks+)))

(def (stage0-reset-stats!)
  (with-lock +stage0-stats-mx+
    (lambda ()
      (set! +stage0-last-runs+ 0)
      (set! +stage0-last-recycles+ 0)
      (set! +stage0-last-overflow-retries+ 0)
      (set! +stage0-last-need-deps+ 0)
      (set! +stage0-last-zygote-forks+ 0))))

(def (stage0-inc-zygote-forks!)
  (with-lock +stage0-stats-mx+
    (lambda () (set! +stage0-last-zygote-forks+ (fx1+ +stage0-last-zygote-forks+)))))

(def (stage0-next-zygote-dir-seq!)
  (with-lock +stage0-stats-mx+
    (lambda ()
      (set! +stage0-zygote-dir-seq+ (fx1+ +stage0-zygote-dir-seq+))
      +stage0-zygote-dir-seq+)))

(def (stage0-inc-runs!)
  (with-lock +stage0-stats-mx+
    (lambda () (set! +stage0-last-runs+ (fx1+ +stage0-last-runs+)))))

(def (stage0-inc-recycles!)
  (with-lock +stage0-stats-mx+
    (lambda () (set! +stage0-last-recycles+ (fx1+ +stage0-last-recycles+)))))

(def (stage0-inc-overflow-retries!)
  (with-lock +stage0-stats-mx+
    (lambda () (set! +stage0-last-overflow-retries+ (fx1+ +stage0-last-overflow-retries+)))))

(def (stage0-inc-need-deps!)
  (with-lock +stage0-stats-mx+
    (lambda () (set! +stage0-last-need-deps+ (fx1+ +stage0-last-need-deps+)))))

(defstruct stage0-worker (kind proc sock reader writer seq jobs cap-kb closed?))

(def +stage0-worker-compiled-expr+
  "(import :std/make/build/stage0-worker) (stage0-worker-stdio-main)")

(def +stage0-zygote-max-prewarm+ 64)

(def (stage0-zygote-skip-prewarm-id? id)
  (let ((s (symbol->string id)))
    (or (string-prefix? "std/os/zygote" s)
        (string-prefix? "std/net/httpd" s)
        (string-prefix? "std/net/http/server" s)
        (string-prefix? "std/db/" s)
        (string-prefix? "std/misc/process" s)
        (string-prefix? "std/make/daemon" s)
        (string-prefix? "std/make/build/stage0-" s)
        (string-prefix? "gerbil/compiler" s)
        (string-prefix? "gerbil/expander" s))))

(def (stage0-external-prewarm-ids pre-scanned-hints active-id-set)
  (if (not pre-scanned-hints)
    '()
    (let ((counts (make-hash-table-eq)))
      (hash-for-each
        (lambda (_mod deps)
          (when (list? deps)
            (for-each
              (lambda (d)
                (when (and (symbol? d)
                           (not (and active-id-set (hash-get active-id-set d)))
                           (not (stage0-zygote-skip-prewarm-id? d)))
                  (hash-put! counts d (fx1+ (hash-ref counts d 0)))))
              deps)))
        pre-scanned-hints)
      (let* ((pairs (list-sort (lambda (a b) (fx> (cdr a) (cdr b)))
                               (hash->list counts)))
             (limit +stage0-zygote-max-prewarm+))
        (let lp ((rest pairs) (n 0) (acc '()))
          (if (or (null? rest) (fx>= n limit))
            (reverse acc)
            (let* ((sym (caar rest))
                   (lib-sym (string->symbol (string-append ":" (symbol->string sym)))))
              (lp (cdr rest) (fx1+ n) (cons lib-sym acc)))))))))

;; Lazily load `:std/os/zygote` and `:std/io` runtime bindings on first real
;; build invocation so `:std/make` bootstrap (`src/std/build.ss`) never pulls
;; `:std/ffi` or `:std/io` during `stdlib` compilation.
;; Vector layout: #(zygote-supported? unix-connect StreamSocket-reader StreamSocket-writer
;;                  open-buffered-reader open-buffered-writer BufferedReader-read-line-utf8
;;                  BufferedWriter-write-string-utf8 BufferedWriter-flush Socket-close)
(def +stage0-zygote-rt-mx+ (make-mutex 'std/make/stage0-zygote-rt))
(def +stage0-zygote-rt+ 'uninit)

(def (stage0-zygote-runtime)
  (let ((cur +stage0-zygote-rt+))
    (if (not (eq? cur 'uninit))
      cur
      (with-lock +stage0-zygote-rt-mx+
        (lambda ()
          (if (not (eq? +stage0-zygote-rt+ 'uninit))
            +stage0-zygote-rt+
            (let ((rt (with-catch (lambda (_) #f)
                        (lambda ()
                          (eval '(begin
                                   (import :std/os/zygote :std/io :std/net/address)
                                   (vector zygote-supported?
                                           unix-connect
                                           StreamSocket-reader
                                           StreamSocket-writer
                                           open-buffered-reader
                                           open-buffered-writer
                                           BufferedReader-read-line-utf8
                                           BufferedWriter-write-string-utf8
                                           BufferedWriter-flush
                                           Socket-close
                                           (lambda (p) (UnixAddress p)))))))))
              (set! +stage0-zygote-rt+ rt)
              rt)))))))

(def (stage0-zygote-enabled? srcdir libdir w-load-path)
  (and srcdir
       libdir
       w-load-path
       (not (equal? (getenv "GERBIL_STAGE0_NO_ZYGOTE" #f) "1"))
       (not (getenv "GERBIL_BUILD_PREFIX" #f))
       (let ((rt (stage0-zygote-runtime)))
         (and rt ((vector-ref rt 0))))))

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

(def (make-stage0-worker-pool max-workers
                              (srcdir #f) (libdir #f) (w-load-path #f) (prewarm-ids '()))
  (let* ((mx (make-mutex 'std/make/stage0-pool))
         (seed-mx (make-mutex 'std/make/stage0-zygote-seed))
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
          (fx* (fxmax 4096 (fxquotient (fx* host-mb 3) 4)) 1024))
         (zygote-enabled? (stage0-zygote-enabled? srcdir libdir w-load-path))
         (seed-dir #f)
         (seed-sock #f)
         (seed-ready #f)
         (seed-cfg #f)
         (seed-proc #f)
         (seed-state (if zygote-enabled? 'launching 'disabled)))
    ;; Eagerly launch the single-threaded Stage-0 CoW Zygote seed in the
    ;; background so its ~0.7s external pre-warm overlaps with build scheduling.
    (when zygote-enabled?
      (with-catch
        (lambda (_)
          (set! seed-state 'disabled))
        (lambda ()
          (let* ((seq (stage0-next-zygote-dir-seq!))
                 (dir (string-append "/tmp/gerbil-s0z-"
                                     (number->string (##os-getpid))
                                     "-" (number->string seq)))
                 (sock (path-expand "z.sock" dir))
                 (rdy  (path-expand "ready" dir))
                 (cfg  (path-expand "cfg.sexp" dir))
                 (env  (env-with-worker-gambopt #f #f base-cap-kb))
                 (expr (string-append
                        "(import :std/make/build/stage0-worker) "
                        "(stage0-zygote-seed-main "
                        (call-with-output-string (lambda (p) (write cfg p)))
                        ")")))
            (create-directory* dir)
            (call-with-output-file [path: cfg create: 'maybe truncate: #t]
              (lambda (p)
                (write (list sock rdy srcdir libdir w-load-path prewarm-ids) p)
                (newline p)))
            (let ((p (open-process [path: gxi-path
                                    arguments: ["-e" expr]
                                    environment: env
                                    stdin-redirection: #t
                                    stdout-redirection: #f
                                    stderr-redirection: #f])))
              (set! seed-dir dir)
              (set! seed-sock sock)
              (set! seed-ready rdy)
              (set! seed-cfg cfg)
              (set! seed-proc p))))))
    (def (ensure-seed-ready!)
      (with-lock seed-mx
        (lambda ()
          (cond
           ((eq? seed-state 'ready) #t)
           ((eq? seed-state 'disabled) #f)
           ((or closed? (not seed-proc))
            (set! seed-state 'disabled)
            #f)
           (else
            (let ((deadline (+ (time->seconds (current-time)) 15.0)))
              (let lp ()
                (cond
                 (closed?
                  (set! seed-state 'disabled)
                  #f)
                 ((and seed-ready (file-exists? seed-ready) seed-sock (file-exists? seed-sock))
                  (set! seed-state 'ready)
                  #t)
                 ((>= (time->seconds (current-time)) deadline)
                  (set! seed-state 'disabled)
                  #f)
                 (else
                  (let ((st (with-catch (lambda (_) #f)
                              (lambda () (process-status seed-proc 0 #f)))))
                    (if st
                      (begin
                        (set! seed-state 'disabled)
                        #f)
                      (begin
                        (thread-sleep! 0.005)
                        (lp)))))))))))))
    (def (close-worker! w)
      (when (and w (not (stage0-worker-closed? w)))
        (set! (stage0-worker-closed? w) #t)
        (if (eq? (stage0-worker-kind w) 'zygote)
          (let ((s (stage0-worker-sock w))
                (rt (stage0-zygote-runtime)))
            (when (and s rt)
              (with-catch void (lambda () ((vector-ref rt 9) s)))))
          (let ((p (stage0-worker-proc w)))
            (with-catch void (lambda () (close-output-port p)))
            (with-catch void (lambda () (process-status p)))
            (with-catch void (lambda () (close-port p)))))))
    (def (spawn-direct-worker cap-kb)
      (let* ((env (env-with-worker-gambopt #f #f cap-kb))
             (p (open-process [path: gxi-path
                               arguments: ["-e" +stage0-worker-compiled-expr+]
                               environment: env
                               stdin-redirection: #t
                               stdout-redirection: #t
                               stderr-redirection: #f])))
        (make-stage0-worker 'direct p #f #f #f 0 0 cap-kb #f)))
    (def (spawn-zygote-worker)
      (let ((rt (stage0-zygote-runtime)))
        (and rt
             (ensure-seed-ready!)
             (with-catch
               (lambda (_)
                 (with-lock seed-mx (lambda () (set! seed-state 'disabled)))
                 #f)
               (lambda ()
                 (let* ((sock ((vector-ref rt 1) ((vector-ref rt 10) seed-sock)))
                        (rdr  ((vector-ref rt 4) ((vector-ref rt 2) sock)))
                        (wtr  ((vector-ref rt 5) ((vector-ref rt 3) sock))))
                   (stage0-inc-zygote-forks!)
                   (make-stage0-worker 'zygote #f sock rdr wtr 0 0 base-cap-kb #f)))))))
    (def (spawn-worker cap-kb boosted?)
      ;; `inv_BoostedRetryBypassesZygote`: boosted 75%-RAM overflow retries
      ;; ALWAYS bypass the base-cap Zygote and spawn a direct high-cap worker.
      (if boosted?
        (spawn-direct-worker cap-kb)
        (or (spawn-zygote-worker)
            (spawn-direct-worker cap-kb))))
    (def (checkout! boosted?)
      (if boosted?
        (spawn-worker boost-cap-kb #t)
        (let ((w (with-lock mx
                   (lambda ()
                     (if (and (not closed?) (pair? idle))
                       (let ((hd (car idle)))
                         (set! idle (cdr idle))
                         hd)
                       #f)))))
          (or w (spawn-worker base-cap-kb #f)))))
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
        (for-each close-worker! to-close)
        (let ((sp (with-lock seed-mx
                    (lambda ()
                      (set! seed-state 'disabled)
                      (let ((p seed-proc))
                        (set! seed-proc #f)
                        p)))))
          (when sp
            ;; Closing stdin triggers POLLHUP in the seed, which synchronously
            ;; reaps all forked children before exiting (`inv_ZeroOrphanedWorkersOnShutdown`).
            (with-catch void (lambda () (close-output-port sp)))
            (with-catch void (lambda () (process-status sp)))
            (with-catch void (lambda () (close-port sp)))))
        (when seed-dir
          (with-catch void (lambda () (when (and seed-sock (file-exists? seed-sock)) (delete-file seed-sock))))
          (with-catch void (lambda () (when (and seed-ready (file-exists? seed-ready)) (delete-file seed-ready))))
          (with-catch void (lambda () (when (and seed-cfg (file-exists? seed-cfg)) (delete-file seed-cfg))))
          (with-catch void (lambda () (when (file-exists? seed-dir) (delete-file-or-directory seed-dir #t)))))))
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
             (done? #f))
        (set! (stage0-worker-seq w) seq)
        (set! (stage0-worker-jobs w) (fx1+ (stage0-worker-jobs w)))
        (unwind-protect
          (let ((reply
                 (with-catch
                  (lambda (e)
                    (if (or (os-exception? e) (eof-object? e) (eq? (stage0-worker-kind w) 'zygote))
                      '(eof)
                      (raise e)))
                  (lambda ()
                    (let ((req (list seq srcdir pkg-bundle-dir w-load-path srcpath gxc-opts active-ids completed-ids recycle-bytes)))
                      (if (eq? (stage0-worker-kind w) 'zygote)
                        (let ((rt (stage0-zygote-runtime))
                              (wtr (stage0-worker-writer w))
                              (rdr (stage0-worker-reader w))
                              (req-str (call-with-output-string
                                         (lambda (p) (write req p) (newline p)))))
                          ((vector-ref rt 7) wtr req-str)
                          ((vector-ref rt 8) wtr)
                          (let read-loop ()
                            (let ((ln ((vector-ref rt 6) rdr)))
                              (cond
                               ((eof-object? ln) '(eof))
                               ((parse-reply-line ln seq) => identity)
                               (else
                                (unless (string-empty? ln)
                                  (message ln))
                                (read-loop))))))
                        (let ((p (stage0-worker-proc w)))
                          (write req p)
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
                                (read-loop))))))))))))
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

