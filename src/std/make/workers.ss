;;; -*- Gerbil -*-
;;; Persistent source (gxc) and native (gsc) build worker pools for :std/make

(import (only-in :gerbil/compiler/base raise-compile-error)
        (only-in :gerbil/compiler/driver preserve-dyld-command)
        :std/string/path)
(export (struct-out WorkerSlot)
        (struct-out WorkerPool)
        same-executable?
        default-source-worker-gxi
        make-source-worker-pool
        make-native-worker-pool
        close-worker-pool!
        run-source-worker-job!
        run-native-worker-job!
        parse-pure-gsc-options)

(defstruct WorkerSlot
  (process (jobs :- :fixnum) (key : :string) (err-log :? :string))
  final: #t)

(defstruct WorkerPool
  ((mx :- :mutex) (idle :- List) (closed? :- :boolean)
   (max-jobs :- :fixnum) (spawn-fn : :procedure))
  final: #t)

(def (safe-file-size (path : :string))
  => :integer
  (with-catch (lambda (_) 0)
    (lambda () (file-info-size (file-info path)))))

(def (same-executable? (a : :string) (b : :string))
  => :boolean
  (with-catch false
    (lambda () (equal? (path-normalize a) (path-normalize b)))))

(def (default-source-worker-gxi (gxc-path : :string) (default-gxc : :string))
  => (Maybe :string)
  (and (same-executable? gxc-path default-gxc)
       (let (gxi (path-expand "gxi" (path-directory (path-expand default-gxc))))
         (and (file-exists? gxi) gxi))))

;; Persistent source compiler worker loop. Keeps immutable compiled .ssi
;; interfaces and sticky optimizer-info across clean jobs within one build
;; (matching Gerbil's batch optimizer model), evicts non-.ssi source module
;; contexts after each job, and exits immediately on any compile error.
(def source-worker-program
  (object->string
   '(begin
      (import :gerbil/expander
              :gerbil/compiler/base
              :gerbil/compiler/driver
              :gerbil/compiler/optimize
              :gerbil/compiler/optimize-base)
      (def proto-in (current-input-port))
      (def proto-out (current-output-port))
      (def base-dir (current-directory))
      (def base-rt (current-readtable))
      (def base-lp (load-path))
      (def live-limit 536870912.0)
      (optimizer-info-init!)
      (def base-mods
        (let ((t (make-hash-table-eq)))
          (hash-for-each (lambda (_ v) (hash-put! t v #t)) gx#__module-registry)
          t))
      (def (evict-source-modules!)
        (let ((src-ctxs (make-hash-table-eq))
              (drop-keys '()))
          (hash-for-each
            (lambda (k v)
              (when (and (module-context? v)
                         (not (hash-get base-mods v))
                         (let ((p (module-source-path v)))
                           (not (and (string? p)
                                     (equal? (path-extension p) ".ssi")))))
                (hash-put! src-ctxs v #t)
                (set! drop-keys (cons k drop-keys))))
            gx#__module-registry)
          (for-each (lambda (k) (hash-remove! gx#__module-registry k)) drop-keys)
          (hash-for-each
            (lambda (ctx _)
              (hash-remove! gx#__module-prelude-registry ctx)
              (hash-remove! __modstate ctx))
            src-ctxs)
          (hash-clear! gxc#compiled-ssxi-sources)))
      (def (reply! datum)
        (write datum proto-out)
        (newline proto-out)
        (force-output proto-out))
      (let loop ()
        (let ((req (read proto-in)))
          (unless (eof-object? req)
            (if (and (list? req) (= (length req) 11))
              (let ((req-id (list-ref req 0))
                    (cwd (list-ref req 1))
                    (srcpath (list-ref req 2))
                    (libdir (list-ref req 3))
                    (target (list-ref req 4))
                    (opt? (list-ref req 5))
                    (debug? (list-ref req 6))
                    (verbose? (list-ref req 7))
                    (gsc-opts (list-ref req 8))
                    (log-path (list-ref req 9))
                    (result-path (list-ref req 10)))
                (let ((log-port (open-output-file (list path: log-path create: 'maybe truncate: #t))))
                  (let ((ok?
                         (with-catch
                          (lambda (exn)
                            (with-catch void
                              (lambda ()
                                (display-exception exn log-port)
                                (force-output log-port)))
                            #f)
                          (lambda ()
                            (try
                             (parameterize ((current-output-port log-port)
                                            (current-error-port log-port))
                               (current-directory cwd)
                               (let* ((base-opts (list output-dir: libdir
                                                       target: target
                                                       optimize: opt?
                                                       debug: debug?
                                                       verbose: verbose?))
                                      (full-opts (if (pair? gsc-opts)
                                                   (append base-opts (list gsc-options: gsc-opts))
                                                   base-opts))
                                      (res (compile-module-source srcpath full-opts)))
                                 (call-with-output-file result-path
                                   (lambda (p) (write res p) (newline p))))
                               (force-output log-port)
                               #t)
                             (finally
                              (current-directory base-dir)
                              (current-readtable base-rt)
                              (set-load-path! base-lp)
                              (evict-source-modules!)))))))
                    (with-catch void (lambda () (close-output-port log-port)))
                    (if ok?
                      (let ((keep? (<= (f64vector-ref (##process-statistics) 17) live-limit)))
                        (reply! (list 'ok req-id keep?))
                        (when keep? (loop)))
                      (begin
                        (reply! (list 'err req-id))
                        (exit 1))))))
              (exit 1))))))))

;; Persistent Gambit gsc worker loop for pure per-file dynamic compilations
;; (no -e or -prelude flags that could mutate global compiler state).
(def native-worker-program
  (object->string
   '(let ((proto-in (current-input-port))
          (proto-out (current-output-port))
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
                    (cc-opts (list-ref req 4))
                    (ld-opts (list-ref req 5))
                    (log-path (list-ref req 6)))
                (let* ((log-port (open-output-file (list path: log-path create: 'maybe truncate: #t)))
                       (ok?
                        (with-exception-catcher
                         (lambda (exn)
                           (with-exception-catcher
                            (lambda (_) #f)
                            (lambda ()
                              (display-exception exn log-port)
                              (force-output log-port)))
                           #f)
                         (lambda ()
                           (dynamic-wind
                            (lambda () (current-directory cwd))
                            (lambda ()
                              (parameterize ((current-output-port log-port)
                                             (current-error-port log-port)
                                             (##cond-expand-features base-features)
                                             (current-readtable base-rt))
                                (let ((res (compile-file path
                                                         options: opts
                                                         cc-options: cc-opts
                                                         ld-options: ld-opts)))
                                  (force-output log-port)
                                  (and res #t))))
                            (lambda () (current-directory base-dir)))))))
                  (with-exception-catcher (lambda (_) #f) (lambda () (close-output-port log-port)))
                  (if ok?
                      (let ((keep? (and (eq? (##cte-top-cte ##interaction-cte) base-cte)
                                        (<= (f64vector-ref (##process-statistics) 17) live-limit))))
                        (reply! (list 'ok req-id keep?))
                        (if keep? (loop)))
                      (begin
                        (reply! (list 'err req-id))
                        (exit 1)))))))))))

(def +native-worker-seq+ 0)
(def +native-worker-seq-mx+ (make-mutex 'native-worker-seq))

(def (make-source-worker-pool (gxi-fn : :procedure)
                              (register-fn : :procedure))
  => WorkerPool
  (WorkerPool
   (make-mutex 'source-worker-pool) [] #f 128
   (lambda (key loadpath)
     (let* ((gxi (or (gxi-fn) (error "missing gxi for source worker")))
            (cmd (preserve-dyld-command
                  ["env" (string-append "GERBIL_LOADPATH=" loadpath)
                   gxi "-l" ":gerbil/base" "-e" source-worker-program]))
            (process
             (register-fn
              ['source-worker key]
              (lambda ()
                (open-process
                 [path: (car cmd)
                  arguments: (cdr cmd)
                  stdin-redirection: #t
                  stdout-redirection: #t
                  stderr-redirection: #f])))))
       (WorkerSlot process 0 key #f)))))

(def (make-native-worker-pool (directory : :string)
                              (register-fn : :procedure))
  => WorkerPool
  (WorkerPool
   (make-mutex 'native-worker-pool) [] #f 128
   (lambda (key program)
     (let* ((seq (with-lock +native-worker-seq-mx+
                   (lambda ()
                     (set! +native-worker-seq+ (fx1+ +native-worker-seq+))
                     +native-worker-seq+)))
            (err-log (path-expand (string-append "native-worker-" (number->string seq) ".err")
                                  directory))
            (cmd (preserve-dyld-command [program "-e" native-worker-program]))
            (process
             (register-fn
              ['native-worker err-log]
              (lambda ()
                (open-process
                 [path: "/bin/sh"
                  arguments: ["-c" "werr=$1; shift; exec \"$@\" 2>\"$werr\""
                              "gerbil-make-gsc-worker" err-log
                              cmd ...]
                  stdin-redirection: #t
                  stdout-redirection: #t
                  stderr-redirection: #f])))))
       (WorkerSlot process 0 key err-log)))))

(def (retire-worker-slots! (slots : List)
                           (signal-fn : :procedure)
                           (unregister-fn : :procedure))
  => :void
  (when (pair? slots)
    (let (processes (map WorkerSlot-process slots))
      (for-each (lambda (p) (with-catch void (cut close-output-port p))) processes)
      (let* ((deadline (seconds->time (+ (time->seconds (current-time)) 2)))
             (stragglers
              (filter (lambda (p)
                        (not (with-catch false (cut process-status p deadline #f))))
                      processes)))
        (when (pair? stragglers)
          (signal-fn stragglers "TERM")
          (let* ((kill-deadline (seconds->time (+ (time->seconds (current-time)) 1)))
                 (stuck
                  (filter (lambda (p)
                            (not (with-catch false (cut process-status p kill-deadline #f))))
                          stragglers)))
            (when (pair? stuck)
              (signal-fn stuck "KILL")
              (for-each (lambda (p) (with-catch false (cut process-status p))) stuck)))))
      (for-each (lambda (p)
                  (unregister-fn p)
                  (with-catch void (cut close-port p)))
                processes)))
  (void))

(def (retire-worker-slot! (slot : WorkerSlot)
                          (signal-fn : :procedure)
                          (unregister-fn : :procedure))
  => :void
  (retire-worker-slots! [slot] signal-fn unregister-fn))

(def (worker-pool-acquire! (pool : WorkerPool)
                           (key : :string)
                           (spawn-arg : :string)
                           (cancelled? : :procedure))
  => WorkerSlot
  (let (slot
        (with-lock pool.mx
          (lambda ()
            (when (or pool.closed? (cancelled?))
              (error "build cancelled" key))
            (let loop ((rest pool.idle) (acc []))
              (match rest
                ([s . more]
                 (if (equal? (WorkerSlot-key s) key)
                   (begin
                     (set! pool.idle (append (reverse acc) more))
                     s)
                   (loop more (cons s acc))))
                (else #f))))))
    (: (or slot ((WorkerPool-spawn-fn pool) key spawn-arg)) WorkerSlot)))

(def (worker-pool-release! (pool : WorkerPool)
                           (slot : WorkerSlot)
                           (keep? : :boolean)
                           (cancelled? : :procedure)
                           (signal-fn : :procedure)
                           (unregister-fn : :procedure))
  => :void
  (let (parked?
        (and keep?
             (< slot.jobs pool.max-jobs)
             (with-lock pool.mx
               (lambda ()
                 (and (not pool.closed?)
                      (not (cancelled?))
                      (begin
                        (set! pool.idle (cons slot pool.idle))
                        #t))))))
    (unless parked?
      (retire-worker-slot! slot signal-fn unregister-fn)))
  (void))

(def (close-worker-pool! (pool :? WorkerPool)
                         (signal-fn : :procedure)
                         (unregister-fn : :procedure))
  => :void
  (when pool
    (let (slots (with-lock pool.mx
                  (lambda ()
                    (set! pool.closed? #t)
                    (let (s pool.idle)
                      (set! pool.idle [])
                      s))))
      (retire-worker-slots! slots signal-fn unregister-fn)))
  (void))

(def (parse-pure-gsc-options (options : List))
  ;; Return (values compile-opts cc-opts ld-opts) when options contain only
  ;; per-file flags safe for a persistent gsc worker; #f otherwise.
  (let loop ((rest options) (opts []) (cc []) (ld []))
    (match rest
      ([] (values (reverse opts) (reverse cc) (reverse ld)))
      (["-target" target . more]
       (loop more (cons ['target (string->symbol target)] opts) cc ld))
      (["-debug-source" . more]
       (loop more (cons 'debug-source opts) cc ld))
      (["-track-scheme" . more]
       (loop more (cons 'track-scheme opts) cc ld))
      (["-cc-options" val . more]
       (loop more opts (cons val cc) ld))
      (["-ld-options" val . more]
       (loop more opts cc (cons val ld)))
      (_ (values #f #f #f)))))

(def (append-file-slice! (src : :string) (offset : :integer) (dst : :string))
  => :void
  (when (file-exists? src)
    (let (sz (safe-file-size src))
      (when (> sz offset)
        (call-with-input-file src
          (lambda (in)
            (input-port-byte-position in offset)
            (let* ((len (- sz offset))
                   (buf (make-u8vector len))
                   (n (read-subu8vector buf 0 len in)))
              (when (> n 0)
                (call-with-output-file [path: dst append: #t create: 'maybe]
                  (lambda (out) (write-subu8vector buf 0 n out)))))))))))

(def (run-source-worker-job! (pool : WorkerPool)
                             (key : :string)
                             (srcpath : :string)
                             (stem : :string)
                             (libdir : :string)
                             (target : :symbol)
                             (optimize? : :boolean)
                             (debug? : :boolean)
                             (verbose? : :boolean)
                             (gsc-options : List)
                             (cancelled? : :procedure)
                             (signal-fn : :procedure)
                             (unregister-fn : :procedure)
                             (show-output-fn : :procedure))
  (def log (string-append stem ".log"))
  (def result-file (string-append stem ".result"))
  (create-directory* (path-directory stem))
  (let* ((slot-key (string-append (symbol->string target)
                                  (if optimize? ":O1:" ":O0:")
                                  key))
         (slot (worker-pool-acquire! pool slot-key key cancelled?))
         (req-id (fx1+ (WorkerSlot-jobs slot)))
         (keep? #f)
         (status 1))
    (try
     (let (proc (WorkerSlot-process slot))
       (write [req-id
               (current-directory)
               srcpath
               libdir
               target
               optimize?
               debug?
               verbose?
               gsc-options
               log
               result-file]
              proc)
       (newline proc)
       (force-output proc)
       (let (reply (read proc))
         (match reply
           (['ok (? (cut eqv? <> req-id)) (? boolean? k?)]
            (set! (WorkerSlot-jobs slot) req-id)
            (set! keep? k?)
            (set! status 0))
           (_
            (set! status 1)))))
     (catch (e)
       (set! keep? #f)
       (set! status 1))
     (finally
      (worker-pool-release! pool slot keep? cancelled? signal-fn unregister-fn)))
    (show-output-fn srcpath log status)
    (unless (zero? status)
      (error "source compiler process failed" srcpath status log))
    (call-with-input-file result-file read)))

(def (run-native-worker-job! (pool : WorkerPool)
                             (program : :string)
                             (srcpath : :string)
                             (stem : :string)
                             (directory : :string)
                             (path : :string)
                             (compile-opts : List)
                             (cc-opts : List)
                             (ld-opts : List)
                             (cancelled? : :procedure)
                             (signal-fn : :procedure)
                             (unregister-fn : :procedure)
                             (show-output-fn : :procedure))
  => :void
  (def log (string-append stem ".log"))
  (create-directory* (path-directory stem))
  (let* ((slot (worker-pool-acquire! pool program program cancelled?))
         (err-log (WorkerSlot-err-log slot))
         (err-offset (if err-log (safe-file-size err-log) 0))
         (req-id (fx1+ (WorkerSlot-jobs slot)))
         (keep? #f)
         (status 1))
    (try
     (let (proc (WorkerSlot-process slot))
       (write [req-id directory path compile-opts cc-opts ld-opts log] proc)
       (newline proc)
       (force-output proc)
       (let (reply (read proc))
         (match reply
           (['ok (? (cut eqv? <> req-id)) (? boolean? k?)]
            (set! (WorkerSlot-jobs slot) req-id)
            (set! keep? k?)
            (set! status 0))
           (_
            (set! status 1)))))
     (catch (e)
       (set! keep? #f)
       (set! status 1))
     (finally
      (when err-log
        (append-file-slice! err-log err-offset log))
      (worker-pool-release! pool slot keep? cancelled? signal-fn unregister-fn)))
    (show-output-fn srcpath log status)
    (unless (zero? status)
      (raise-compile-error "native compiler process failed" srcpath status log)))
  (void))
