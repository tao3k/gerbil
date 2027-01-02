(define default-gambit-gsc
  (path-expand "bin/gsc"
               (getenv "GERBIL_BUILD_PREFIX" (path-expand "~~"))))

(define (gambit-gsc)
  (getenv "GERBIL_GSC" default-gambit-gsc))

(define (false . _) #f)

(define (displayln . args)
  (for-each display args)
  (newline)
  (force-output))

(define (gerbil-build-cores) (string->number (getenv "GERBIL_BUILD_CORES" "1")))

(define (read-all-as-lines port)
  (let loop ((lines '()))
    (let ((line (read-line port)))
      (if (string? line)
        (loop (cons line lines))
        (reverse lines)))))

(define (compiler options)
  (lambda (modf)
    (displayln "... compile " modf)
    (let* ((proc
            (open-process
             (list path: (gambit-gsc)
                   arguments: `(,@options ,modf)
                   stdout-redirection: #f)))
           (status (process-status proc)))
      (close-port proc)
      (when (not (zero? status))
        (error "Compilation error; gsc exit with nonzero status" status modf)))))

(define (persistent-gsc-workers-supported?)
  (cond-expand
   ((or windows mingw64 mingw32) #f)
   (else #t)))

(define build0-gsc-worker-program
  (object->string
   '(begin
      (include "~~lib/_gambit#.scm")
      (let ((base-cte (##cte-top-cte ##interaction-cte))
            (base-features (##cond-expand-features))
            (base-rt (current-readtable))
            (proto-in (current-input-port))
            (proto-out (current-output-port))
            (err-port (current-error-port)))
        (let loop ((n 0))
          (let ((req (read proto-in)))
            (if (pair? req)
              (let ((id (car req))
                    (modf (cadr req))
                    (opts (caddr req))
                    (cc-opts (cadddr req)))
                (let ((ok?
                       (with-exception-catcher
                        (lambda (exn)
                          (display-exception exn err-port)
                          (force-output err-port)
                          #f)
                        (lambda ()
                          (parameterize ((current-output-port err-port)
                                         (current-error-port err-port)
                                         (##cond-expand-features base-features)
                                         (current-readtable base-rt))
                            (let ((res (compile-file modf options: opts cc-options: cc-opts)))
                              (force-output err-port)
                              (and res #t)))))))
                  (if ok?
                    (let* ((next-n (+ n 1))
                           (keep? (and (< next-n 128)
                                       (eq? (##cte-top-cte ##interaction-cte) base-cte)
                                       (<= (f64vector-ref (##process-statistics) 17) 268435456.0))))
                      (write (list 'ok id keep?) proto-out)
                      (newline proto-out)
                      (force-output proto-out)
                      (if keep? (loop next-n)))
                    (begin
                      (write (list 'err id) proto-out)
                      (newline proto-out)
                      (force-output proto-out)
                      (exit 1))))))))))))

(define (build0-close-worker! proc)
  (when proc
    (with-exception-catcher
     (lambda (_) #f)
     (lambda () (close-output-port proc)))
    (with-exception-catcher
     (lambda (_) #f)
     (lambda () (process-status proc)))
    (with-exception-catcher
     (lambda (_) #f)
     (lambda () (close-port proc)))))

(define (parallel-gsc-build files compile-opts cc-opts)
  (let* ((max-workers (max 1 (min (gerbil-build-cores) (length files))))
         (mx (make-mutex 'build0-gsc-workers))
         (queue files)
         (failed #f)
         (req-seq 0))
    (define (next-item!)
      (mutex-lock! mx)
      (let ((item (if (or failed (null? queue))
                    #f
                    (let ((x (car queue)))
                      (set! queue (cdr queue))
                      (set! req-seq (+ req-seq 1))
                      (cons req-seq x)))))
        (mutex-unlock! mx)
        item))
    (define (record-failure! exn)
      (mutex-lock! mx)
      (unless failed (set! failed exn))
      (set! queue '())
      (mutex-unlock! mx))
    (define (spawn-worker)
      (open-process
       (list path: (gambit-gsc)
             arguments: (list "-e" build0-gsc-worker-program)
             stdin-redirection: #t
             stdout-redirection: #t
             stderr-redirection: #f)))
    (define (worker-loop)
      (let ((proc #f))
        (dynamic-wind
          (lambda () #f)
          (lambda ()
            (let loop ()
              (let ((item (next-item!)))
                (when item
                  (let ((id (car item))
                        (modf (cdr item)))
                    (displayln "... compile " modf)
                    (unless proc
                      (set! proc (spawn-worker)))
                    (write (list id modf compile-opts cc-opts) proc)
                    (newline proc)
                    (force-output proc)
                    (let ((reply (read proc)))
                      (if (and (pair? reply)
                               (eq? (car reply) 'ok)
                               (pair? (cdr reply))
                               (eqv? (cadr reply) id)
                               (pair? (cddr reply)))
                        (begin
                          (unless (caddr reply)
                            (build0-close-worker! proc)
                            (set! proc #f))
                          (loop))
                        (error "Compilation error; gsc worker failed" modf reply))))))))
          (lambda ()
            (build0-close-worker! proc)
            (set! proc #f)))))
    (let ((threads
           (let loop ((i 0) (acc '()))
             (if (< i max-workers)
               (let ((th (thread-start!
                          (make-thread
                           (lambda ()
                             (with-exception-catcher
                              (lambda (exn)
                                (record-failure! exn))
                              worker-loop))
                           `(build0-worker: ,i)))))
                 (loop (+ i 1) (cons th acc)))
               (reverse acc)))))
      (for-each thread-join! threads)
      (when failed
        (raise failed)))))

(define (parallel-build queue build on-success)
  (define foreground-thread (current-thread)) ;; this thread
  (define workers 0) ;; number of currently active workers
  (define max-workers (gerbil-build-cores))
  (let loop ()
    (define ready-to-spawn? ;; are we ready to spawn a new process?
      (and (pair? queue) (< workers max-workers)))
    (cond
     (;; If there are workers running, listen to them; wait if there's nothing better to do.
      (and (< 0 workers) (thread-receive (and ready-to-spawn? 0) #f))
      => (lambda (msg)
           (define worker (car msg)) ;; Some background process reports termination
           (define item (cadr msg))
           (set! workers (- workers 1))
           (on-success item (thread-join! worker)) ;; NB: may propagate build error.
           (loop)))
     (;; Can run stuff in the background? Keep those CPUs busy!
      ready-to-spawn?
      (let ((item (car queue)))
        (set! queue (cdr queue))
        (set! workers (+ workers 1))
        (thread-start!
         (make-thread
          (lambda ()
            (with-exception-catcher
             (lambda (exn)
               (display-exception exn (current-error-port)))
             (lambda ()
               (dynamic-wind void
                   (lambda () (build item))
                   (lambda () (thread-send foreground-thread (list (current-thread) item)))))))
          `(worker: ,item)))
        (loop))))))
