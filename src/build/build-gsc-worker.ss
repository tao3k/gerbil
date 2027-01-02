;;; -*- Gerbil -*-
;;; Shared persistent gsc worker pool for Gerbil bootstrap and static object builds

(def (build-gsc-worker-cores)
  (let (cores (string->number (getenv "GERBIL_BUILD_CORES" "1")))
    (if (and (fixnum? cores) (> cores 1))
      cores
      1)))

(def (build-gsc-safe-file-size path)
  (with-catch (lambda (_) 0)
    (lambda () (file-info-size (file-info path)))))

(def (build-gsc-workers-supported?)
  (cond-expand
    ((or windows mingw64 mingw32) #f)
    (else #t)))

(def (build-gsc-worker-command gsc-bin worker-prog)
  (preserve-dyld-command
   (if (gerbil-runtime-smp?)
     [gsc-bin "-:p1" "-e" worker-prog]
     [gsc-bin "-e" worker-prog])))

(def (build-gsc-close-worker! proc)
  (when proc
    (with-catch void (cut close-output-port proc))
    (with-catch void (cut process-status proc))
    (with-catch void (cut close-port proc))))

(def (make-build-gsc-worker-program setup-forms)
  (object->string
   `(begin
      ,@setup-forms
      (let ((proto-in (current-input-port))
            (proto-out (current-output-port))
            (err-out (current-error-port))
            (base-dir (current-directory))
            (base-rt (current-readtable))
            (base-features (##cond-expand-features))
            (base-cte (##cte-top-cte ##interaction-cte))
            (live-limit 268435456.0))
        (define (reply! datum)
          (write datum proto-out)
          (newline proto-out)
          (force-output proto-out))
        (let loop ()
          (let ((req (read proto-in)))
            (if (not (eof-object? req))
              (let ((req-id (list-ref req 0))
                    (cwd (list-ref req 1))
                    (path (list-ref req 2))
                    (opts (list-ref req 3))
                    (cc-opts (list-ref req 4)))
                (let ((ok?
                       (with-exception-catcher
                        (lambda (exn)
                          (with-exception-catcher
                           (lambda (_) #f)
                           (lambda ()
                             (display-exception exn err-out)
                             (force-output err-out)))
                          #f)
                        (lambda ()
                          (dynamic-wind
                           (lambda () (if cwd (current-directory cwd)))
                           (lambda ()
                             (parameterize ((current-output-port err-out)
                                            (current-error-port err-out)
                                            (##cond-expand-features base-features)
                                            (current-readtable base-rt))
                               (let ((res (compile-file path
                                                        options: opts
                                                        cc-options: cc-opts)))
                                 (force-output err-out)
                                 (and res #t))))
                           (lambda () (current-directory base-dir)))))))
                  (if ok?
                    (let ((keep? (and (eq? (##cte-top-cte ##interaction-cte) base-cte)
                                      (<= (f64vector-ref (##process-statistics) 17) live-limit))))
                      (reply! (list 'ok req-id keep?))
                      (if keep? (loop)))
                    (begin
                      (reply! (list 'err req-id))
                      (exit 1))))))))))))

;; Execute a batch of (path opts cc-opts) jobs sorted descending by source file
;; size across persistent gsc workers. Each worker evaluates setup-forms once.
(def (run-build-gsc-workers! jobs cores gsc-bin worker-prog (on-start #f))
  (let* ((sorted-jobs
          (map car
               (list-sort (lambda (a b) (> (cdr a) (cdr b)))
                          (map (lambda (j) (cons j (build-gsc-safe-file-size (car j))))
                               jobs))))
         (worker-count (min cores (max 1 (length sorted-jobs))))
         (queue sorted-jobs)
         (mx (make-mutex 'build-gsc-workers))
         (failed #f)
         (max-jobs 128))
    (def (next-job!)
      (with-lock mx
        (lambda ()
          (if (or failed (null? queue))
            #f
            (let (j (car queue))
              (set! queue (cdr queue))
              j)))))
    (def (record-failure! exn)
      (with-lock mx
        (lambda ()
          (unless failed
            (set! failed exn)
            (set! queue [])))))
    (def (spawn-worker)
      (let (cmd (build-gsc-worker-command gsc-bin worker-prog))
        (open-process [path: (car cmd)
                       arguments: (cdr cmd)
                       stdin-redirection: #t
                       stdout-redirection: #t
                       stderr-redirection: #f])))
    (def (worker-loop)
      (let ((proc #f)
            (count 0))
        (unwind-protect
          (with-catch record-failure!
            (lambda ()
              (let lp ()
                (let (job (next-job!))
                  (when job
                    (match job
                      ([path opts cc-opts]
                       (when on-start (on-start path))
                       (unless proc
                         (set! proc (spawn-worker))
                         (set! count 0))
                       (set! count (fx1+ count))
                       (write [count #f path opts cc-opts] proc)
                       (newline proc)
                       (force-output proc)
                       (match (read proc)
                         (['ok (? (cut eqv? <> count)) (? boolean? keep?)]
                          (when (or (not keep?) (>= count max-jobs))
                            (build-gsc-close-worker! proc)
                            (set! proc #f)))
                         (_
                          (build-gsc-close-worker! proc)
                          (set! proc #f)
                          (error "error executing persistent gsc worker" path)))))
                    (lp))))))
          (build-gsc-close-worker! proc))))
    (if (= worker-count 1)
      (worker-loop)
      (let (threads (map (lambda (_) (spawn worker-loop)) (iota worker-count)))
        (for-each thread-join! threads)))
    (when failed
      (raise failed))))
