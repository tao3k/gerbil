;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Critical-Path Priority Work Queue, Condensation LPT Weights, and
;;; Process-Isolated Bounded-Heap Stage-0 Frontend Worker Pool
;;; (`:std/make/build/stage0-pool`, Model 67, 68, 72, 74).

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
  stage0-reset-stats!
  stage0-inc-runs!
  stage0-inc-recycles!
  stage0-inc-overflow-retries!
  stage0-inc-need-deps!
  stage0-pool-spec-eligible?
  stage0-spec-modf-and-opts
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


(def (stage0-reset-stats!)
  (with-lock +stage0-stats-mx+
    (lambda ()
      (set! +stage0-last-runs+ 0)
      (set! +stage0-last-recycles+ 0)
      (set! +stage0-last-overflow-retries+ 0)
      (set! +stage0-last-need-deps+ 0))))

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

