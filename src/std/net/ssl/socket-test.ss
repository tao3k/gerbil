;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Mutual TLS socket Reader and native error-queue regressions
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/io
        :std/net/address
        :std/net/ssl
        :std/net/ssl/error
        :std/net/ssl/error-test-support
        (only-in :std/net/ssl/libssl
                 make-self-signed-tls-context
                 make-client-ssl-context
                 make-insecure-client-ssl-context
                 make-actor-tls-context
                 SSL_new
                 SSL_read
                 SSL_write
                 SSL_ERROR_WANT_READ)
        (only-in :std/net/ssl/socket ssl-socket-ssl)
        :std/misc/ports
        :std/misc/process
        :std/test
        :std/os/error
        :std/os/socket
        :std/sync/barrier
        :std/time/timeout
        (only-in "../../io/socket/stream-test.ss" check-stream-reader-minimum))
(export ssl-reader-test
        ssl-error-test)

;; The native factory requires and verifies a certificate on both TLS peers.
(def (call-with-reader-tls-context (hostname : :string)
                                   (proc     : :procedure))
  => :void
  (using (key (generate-ed25519-key) :- PrivKey)
    (unwind-protect
      (let (ctx (check-pointer call-with-reader-tls-context
                               (make-self-signed-tls-context key.key hostname)))
        (unwind-protect
          (proc ctx)
          (foreign-release! ctx)))
      (foreign-release! key.key))))

(def (check-ssl-reader-minimum (chunks : :list)
                               (need   : :fixnum)
                               (eof?   : :boolean))
  => :void
  (call-with-reader-tls-context "reader-server.test"
    (lambda (server-ctx)
      (call-with-reader-tls-context "reader-client.test"
        (lambda (client-ctx)
          (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                           :- ServerSocket)
            (check-stream-reader-minimum
             listener
             (lambda ()
               (ssl-connect (listener.address)
                            timeout: (timeout->deadline 5)
                            context: client-ctx
                            host: "reader-server.test"))
             chunks need eof?)))))))

(def ssl-reader-test
  (test-suite "mutual TLS socket Reader minimum input"
    (test-case "tls short EOF"
      (check-ssl-reader-minimum [#u8(1 2 3 4 5 6 7)] 13 #t))
    (test-case "tls zero minimum at EOF"
      (check-ssl-reader-minimum [] 0 #t))
    (test-case "tls exact minimum with open peer"
      (check-ssl-reader-minimum [#u8(1 2 3 4 5 6 7)] 7 #f))
    (test-case "tls accumulated partial reads before EOF"
      (check-ssl-reader-minimum [#u8(1 2 3) #u8(4 5) #u8(6 7)] 13 #t))
    (test-case "tls accumulated exact minimum with open peer"
      (check-ssl-reader-minimum [#u8(1 2 3) #u8(4 5) #u8(6 7)] 7 #f))
    (test-case "SMP concurrent TLS recv/send/peer-cert vs close, shutdown, and async abort"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (abort-tag (gensym 'tls-abort)))
        (call-with-reader-tls-context "reader-server.test"
          (lambda (server-ctx)
            (call-with-reader-tls-context "reader-client.test"
              (lambda (client-ctx)
                (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                                 :- ServerSocket)
                  (unwind-protect
                    (let loop ((round 0))
                      (when (fx< round 6)
                        (let ((server #f)
                              (client #f)
                              (acc #f))
                          (unwind-protect
                            (begin
                              (set! acc
                                (spawn/name `(smp-tls-acc ,round)
                                  (lambda () (set! server (listener.accept)))))
                              (set! client
                                (ssl-connect (listener.address)
                                             timeout: (timeout->deadline 5)
                                             context: client-ctx
                                             host: "reader-server.test"))
                              (thread-join! acc 5.0)
                              (StreamSocket-set-input-timeout! client (timeout->deadline 2))
                              (StreamSocket-set-output-timeout! client (timeout->deadline 2))
                              (let* ((bar (make-barrier (fx+ nworkers 1)))
                                     (workers
                                      (let mk ((i 0) (acc []))
                                        (if (fx< i nworkers)
                                          (mk (fx+ i 1)
                                              (cons
                                               (spawn/name `(smp-tls-w ,round ,i)
                                                 (lambda ()
                                                   (parameterize ((dump-stack-trace? #f))
                                                     (with-catch
                                                      (lambda (e)
                                                        (unless (or (io-closed-error? e)
                                                                    (ssl-error? e)
                                                                    (timeout-error? e)
                                                                    (OSError? e)
                                                                    (eq? e abort-tag))
                                                          (raise e))
                                                        'ok)
                                                      (lambda ()
                                                        (barrier-post! bar)
                                                        (barrier-wait! bar)
                                                        (case (fxmodulo i 4)
                                                          ((0)
                                                           (let ((buf (make-u8vector 32)))
                                                             (StreamSocket-recv client buf)))
                                                          ((1)
                                                           (StreamSocket-send client #u8(1 2 3 4)))
                                                          ((2)
                                                           (TLS-peer-certificate client))
                                                          (else
                                                           (if (fx= (fxmodulo round 2) 0)
                                                             (Closer-close client)
                                                             (StreamSocket-shutdown client SHUT_RDWR))))
                                                        'ok)))))
                                               acc))
                                          acc))))
                                (barrier-post! bar)
                                (barrier-wait! bar)
                                (let abort-lp ((xs workers) (n (fxquotient cores 2)))
                                  (when (and (pair? xs) (fx> n 0))
                                    (with-catch void
                                      (lambda ()
                                        (##thread-intr! (car xs) #t (lambda () (raise abort-tag)))))
                                    (abort-lp (cdr xs) (fx- n 1))))
                                (for-each
                                 (lambda (th)
                                   (let ((res (with-catch
                                               (lambda (e)
                                                 (unless (and (uncaught-exception? e)
                                                              (eq? (uncaught-exception-reason e) abort-tag))
                                                   (raise e))
                                                 'aborted)
                                               (lambda ()
                                                 (thread-join! th 5.0)))))
                                     (check (or (eq? res 'ok) (eq? res 'aborted)) => #t)))
                                 workers)
                                (ignore-errors (Closer-close client))
                                ;; Post-close operations must never crash on NULL SSL*:
                                ;; recv/send always raise io-closed-error?; peer-certificate returns
                                ;; cached X509* if queried before close or raises io-closed-error?.
                                (check-exception (StreamSocket-recv client (make-u8vector 8)) io-closed-error?)
                                (check-exception (StreamSocket-send client #u8(1)) io-closed-error?)
                                (check (with-catch
                                        (lambda (e) (io-closed-error? e))
                                        (lambda () (foreign? (TLS-peer-certificate client))))
                                       => #t)
                                ;; Uncached closed peer must cleanly raise io-closed-error?
                                (ignore-errors (Closer-close server))
                                (check-exception (TLS-peer-certificate server) io-closed-error?)))
                            (begin
                              (when client (ignore-errors (Closer-close client)))
                              (when server (ignore-errors (Closer-close server))))))
                        (loop (fx+ round 1))))
                    (ignore-errors (listener.close))))))))))))

(def ssl-error-test
  (test-suite "TLS native error queue isolation"
    (test-case "stale errors do not poison healthy I/O or hide a real peer EOF"
      (unwind-protect
        (call-with-reader-tls-context "reader-server.test"
          (lambda (server-ctx)
            (call-with-reader-tls-context "reader-client.test"
              (lambda (client-ctx)
                (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                                 :- ServerSocket)
                  (let ((client #f) (server #f) (worker #f))
                    (unwind-protect
                      (begin
                        (listener.set-input-timeout! (timeout->deadline 5))
                        (set! worker
                          (spawn-thread
                           (lambda () (set! server (listener.accept)))
                           'ssl-error-peer))
                        (set! client
                          (ssl-connect (listener.address)
                                       timeout: (timeout->deadline 5)
                                       context: client-ctx
                                       host: "reader-server.test"))
                        ;; No other thread can touch TLS between queue seeding
                        ;; and the adjacent nonblocking native operation below.
                        ;; Under true-multicore SMP, pin this green thread to a
                        ;; single OS processor so OpenSSL's OS-thread-local ERR
                        ;; queue stays consistent across separate FFI calls.
                        (thread-join! worker 10)
                        (let* ((self (current-thread))
                               (pid (##current-processor-id))
                               (proc (##processor pid))
                               (client-ssl (ssl-socket-ssl (interface-instance-object client)))
                               (server-ssl (ssl-socket-ssl (interface-instance-object server)))
                               (output (make-u8vector 1 255))
                               (input #u8(42)))
                          (##thread-pin! self proc)
                          (##thread-migrate-to! pid)
                          (unwind-protect
                            (begin
                              (ssl-test-clear-errors!)
                              (check (SSL_read client-ssl output 0 1) => SSL_ERROR_WANT_READ)
                              (let (result
                                    (begin
                                      (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                                      (SSL_read client-ssl output 0 1)))
                                (check result => SSL_ERROR_WANT_READ))
                              (check (ssl-test-last-error) => 0)
                              (check output => #u8(255))
                              (let (result
                                    (begin
                                      (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                                      (SSL_write server-ssl input 0 1)))
                                (check result => 1))
                              (check (ssl-test-last-error) => 0)
                              (StreamSocket-set-input-timeout! client (timeout->deadline 5))
                              (check (StreamSocket-recv client output) => 1)
                              (check output => input)
                              ;; Closer closes TCP without sending TLS close_notify.
                              ;; A fresh native failure must still retain its code.
                              (Closer-close server)
                              (ssl-test-push-error! TEST_SSL_NEGOTIATION)
                              (let (failure
                                    (with-catch values
                                      (lambda () (StreamSocket-recv client output))))
                                (check failure ? SSLError?)
                                (match (Error-irritants failure)
                                  ([_ detail [r code last]]
                                   (check (fx<= r 0) => #t)
                                   (check code => TEST_SSL_ERROR_SSL)
                                   (check (fx> last 0) => #t)
                                   (check last => (ssl-test-last-error))
                                   (check (string-suffix? "unexpected eof while reading" detail) => #t)))))
                            (begin
                              (ssl-test-clear-errors!)
                              (##thread-pin! self #f)))))
                      (when client (Closer-close client))
                      (listener.close)
                      (when worker
                        (unwind-protect
                          (thread-join! worker 10)
                          (when server (Closer-close server)))))))))))
        (ssl-test-clear-errors!)))
    (test-case "failed TLS upgrade closes underlying socket and releases SSL cleanly"
      (call-with-reader-tls-context "reader-client.test"
        (lambda (client-ctx)
          (using (plain-srv (tcp-listen (string->address "inet4:127.0.0.1:0")) :- ServerSocket)
            (let ((peer #f))
              (unwind-protect
                (begin
                  (set! peer
                    (spawn-thread
                     (lambda ()
                       (let lp ((i 0))
                         (when (fx< i 4)
                           (using (cli (plain-srv.accept) : StreamSocket)
                             (unwind-protect
                               (cli.send (string->utf8 "NOT-TLS\r\n"))
                               (ignore-errors (cli.close))))
                           (lp (fx+ i 1)))))
                     'ssl-bad-upgrade-peer))
                  (let lp ((i 0))
                    (when (fx< i 4)
                      (let ((sock (tcp-connect (plain-srv.address) (timeout->deadline 5))))
                        (check-exception
                         (ssl-client-upgrade sock
                                             timeout: (timeout->deadline 5)
                                             context: client-ctx
                                             host: "reader-server.test")
                         SSLError?)
                        ;; Underlying TCP socket must already be closed by upgrade unwind.
                        (check-exception
                         (StreamSocket-send sock (string->utf8 "x"))
                         io-closed-error?))
                      (lp (fx+ i 1)))))
                (begin
                  (ignore-errors (plain-srv.close))
                  (when peer
                    (ignore-errors (thread-join! peer 5.0))))))))))
    (test-case "C FFI and socket slice bounds validation on SSL_read / SSL_write"
      (call-with-reader-tls-context "bounds-server.test"
        (lambda (server-ctx)
          (call-with-reader-tls-context "bounds-client.test"
            (lambda (client-ctx)
              (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server-ctx)
                               :- ServerSocket)
                (let ((client #f) (server #f) (worker #f))
                  (unwind-protect
                    (begin
                      (set! worker
                        (spawn-thread
                         (lambda () (set! server (listener.accept)))
                         'ssl-bounds-peer))
                      (set! client
                        (ssl-connect (listener.address)
                                     timeout: (timeout->deadline 5)
                                     context: client-ctx
                                     host: "bounds-server.test"))
                      (thread-join! worker 10)
                      (let ((client-ssl (ssl-socket-ssl (interface-instance-object client)))
                            (buf (make-u8vector 4 0)))
                        ;; Direct C FFI bounds guards must reject OOB slices without crashing
                        (check (SSL_read client-ssl buf -1 2) => #f)
                        (check (SSL_read client-ssl buf 3 2) => #f)
                        (check (SSL_read client-ssl buf 0 5) => #f)
                        (check (SSL_read client-ssl "not-u8" 0 1) => #f)
                        (check (SSL_write client-ssl buf -1 2) => #f)
                        (check (SSL_write client-ssl buf 3 2) => #f)
                        (check (SSL_write client-ssl buf 0 5) => #f)
                        (check (SSL_write client-ssl "not-u8" 0 1) => #f)
                        ;; Scheme StreamSocket boundary raises ContractViolation
                        (check-exception (StreamSocket-recv client buf -1 2) ContractViolation?)
                        (check-exception (StreamSocket-recv client buf 3 2) ContractViolation?)
                        (check-exception (StreamSocket-recv client buf 0 5) ContractViolation?)
                        (check-exception (StreamSocket-send client buf -1 2) ContractViolation?)
                        (check-exception (StreamSocket-send client buf 3 2) ContractViolation?)
                        (check-exception (StreamSocket-send client buf 0 5) ContractViolation?)))
                    (begin
                      (when client (ignore-errors (Closer-close client)))
                      (ignore-errors (listener.close))
                      (when worker
                        (unwind-protect
                          (ignore-errors (thread-join! worker 5))
                          (when server (ignore-errors (Closer-close server))))))))))))))
    (test-case "SMP cold-start SSL_CTX / SSL_new pthread_once & refcount-safe actor ex_data lifetime"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (bar (make-barrier (fx+ nworkers 1)))
             (workers
              (let mk ((i 0) (acc []))
                (if (fx< i nworkers)
                  (mk (fx+ i 1)
                      (cons
                       (spawn/name `(smp-ssl-init ,i)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let lp ((k 0))
                             (when (fx< k 16)
                               (let ((ctx (check-pointer smp-ssl-init (make-insecure-client-ssl-context))))
                                 (unwind-protect
                                   (let ((ssl (check-pointer smp-ssl-init (SSL_new ctx))))
                                     (foreign-release! ssl))
                                   (foreign-release! ctx)))
                               (lp (fx+ k 1))))
                           'ok))
                       acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
      ;; Verify Model 33 exact scenario: actor TLS context attaches catrust via
      ;; SSL_CTX_get_ex_new_index(..., ffi_ssl_ctx_free_catrust), handles early error
      ;; teardown without leak, and survives SSL_CTX release while child SSL* still
      ;; verifies peer certificates in ffi_ssl_verify_actor!
      (let* ((tmpdir (make-temporary-file-name "actor-tls-test"))
             (ca-key (path-expand "ca.key" tmpdir))
             (ca-crt (path-expand "ca.crt" tmpdir))
             (leaf-key (path-expand "leaf.key" tmpdir))
             (leaf-csr (path-expand "leaf.csr" tmpdir))
             (leaf-crt (path-expand "leaf.crt" tmpdir)))
        (unwind-protect
          (begin
            (create-directory* tmpdir)
            (invoke "openssl" ["req" "-x509" "-newkey" "rsa:2048" "-nodes" "-days" "1"
                               "-subj" "/CN=gerbil-actor-ca"
                               "-addext" "basicConstraints=critical,CA:TRUE"
                               "-addext" "keyUsage=critical,keyCertSign,cRLSign"
                               "-keyout" ca-key "-out" ca-crt])
            (invoke "openssl" ["req" "-newkey" "rsa:2048" "-nodes"
                               "-subj" "/CN=gerbil-actor-peer"
                               "-keyout" leaf-key "-out" leaf-csr])
            (call-with-output-file (path-expand "leaf.ext" tmpdir)
              (lambda (p)
                (display "basicConstraints=CA:FALSE\nsubjectAltName=DNS:gerbil-actor-peer\n" p)))
            (invoke "openssl" ["x509" "-req" "-in" leaf-csr "-CA" ca-crt "-CAkey" ca-key
                               "-CAcreateserial" "-extfile" (path-expand "leaf.ext" tmpdir)
                               "-out" leaf-crt "-days" "1"])
            (let ((chain-crt (path-expand "chain.crt" tmpdir)))
              (call-with-output-file chain-crt
                (lambda (p)
                  (display (read-file-string leaf-crt) p)
                  (display (read-file-string ca-crt) p)))
              ;; Early error path after caroot loaded must cleanly release catrust & return #f
              (check (make-actor-tls-context ca-crt ca-crt tmpdir
                                             (path-expand "missing.crt" tmpdir) leaf-key)
                     => #f)
              ;; Live actor mutual-TLS handshake where client SSL_CTX* is released
              ;; while child SSL* is still alive and verified via catrust!
              (let ((srv-ctx (check-pointer actor-tls-test
                                            (make-actor-tls-context ca-crt ca-crt tmpdir chain-crt leaf-key)))
                    (cli-ctx (check-pointer actor-tls-test
                                            (make-actor-tls-context ca-crt ca-crt tmpdir chain-crt leaf-key))))
                (unwind-protect
                  (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") srv-ctx)
                                   :- ServerSocket)
                    (let ((srv #f) (cli #f) (acc #f) (orphan-ssl #f))
                      (unwind-protect
                        (begin
                          ;; Spawn an orphan child SSL*, release cli-ctx FIRST, then still
                          ;; verify normal handshake on another ctx and release orphan-ssl last.
                          (set! orphan-ssl (check-pointer actor-tls-test (SSL_new cli-ctx)))
                          (set! acc
                            (spawn-thread
                             (lambda () (set! srv (listener.accept)))
                             'actor-tls-acc))
                          (set! cli
                            (ssl-connect (listener.address)
                                         timeout: (timeout->deadline 5)
                                         context: cli-ctx
                                         host: "gerbil-actor-peer"))
                          ;; Drop Scheme's handle to cli-ctx while cli and orphan-ssl still hold OpenSSL refs
                          (foreign-release! cli-ctx)
                          (set! cli-ctx #f)
                          (thread-join! acc 5.0)
                          (StreamSocket-send cli #u8(7 8 9))
                          (let ((buf (make-u8vector 3 0)))
                            (check (StreamSocket-recv srv buf) => 3)
                            (check buf => #u8(7 8 9))))
                        (begin
                          (when cli (ignore-errors (Closer-close cli)))
                          (when srv (ignore-errors (Closer-close srv)))
                          (when orphan-ssl (ignore-errors (foreign-release! orphan-ssl)))
                          (ignore-errors (listener.close))))))
                  (begin
                    (when cli-ctx (ignore-errors (foreign-release! cli-ctx)))
                    (ignore-errors (foreign-release! srv-ctx)))))))
          (when (file-exists? tmpdir)
            (ignore-errors (delete-file-or-directory tmpdir #t))))))

    (test-case "M21: SSL double-upgrade rejection, negative error code safety, and non-deadlocking close vs shutdown"
      ;; Negative / invalid SSL error code must raise clean SSLError without crashing ERR_error_string
      (check-exception (raise-ssl-error m21-neg-test -1) ssl-error?)
      (check-exception (raise-ssl-error m21-zero-test 0) ssl-error?)
      ;; Double-upgrading an already-SSL socket must raise ContractViolation;
      ;; concurrent Closer-close must unblock stalled peer shutdown cleanly.
      (call-with-reader-tls-context "m21-server.test"
        (lambda (srv-ctx)
          (call-with-reader-tls-context "m21-client.test"
            (lambda (cli-ctx)
              (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") srv-ctx)
                               :- ServerSocket)
                (unwind-protect
                  (let* ((srv #f)
                         (cli #f)
                         (acc (spawn (lambda ()
                                       (set! srv (listener.accept))))))
                    (unwind-protect
                      (begin
                        (set! cli (ssl-connect (listener.address) context: cli-ctx host: "m21-server.test"))
                        (thread-join! acc 5.0)
                        (check-exception
                          (ssl-client-upgrade cli context: cli-ctx host: "m21-server.test")
                          ContractViolation?)
                        (check-exception
                          (ssl-server-upgrade srv srv-ctx)
                          ContractViolation?)
                        ;; Concurrent shutdown + close must complete promptly with zero deadlock
                        (let ((t-shut (spawn (lambda () (ignore-errors (StreamSocket-shutdown cli 'inout)))))
                              (t-cls  (spawn (lambda () (ignore-errors (Closer-close cli))))))
                          (check (not (eq? (thread-join! t-shut 5.0 'hung) 'hung)) => #t)
                          (check (not (eq? (thread-join! t-cls  5.0 'hung) 'hung)) => #t)))
                      (begin
                        (when cli (ignore-errors (Closer-close cli)))
                        (when srv (ignore-errors (Closer-close srv))))))
                  (ignore-errors (listener.close))))))))

    (test-case "M22: ffi_ssl_verify_actor caroot-only path accepts CA-signed leaf and rejects rogue cert"
      (let* ((tmpdir (make-temporary-file-name "actor-caroot-m22"))
             (emptydir (path-expand "empty-capath" tmpdir))
             (ca-key (path-expand "ca.key" tmpdir))
             (ca-crt (path-expand "ca.crt" tmpdir))
             (leaf-key (path-expand "leaf.key" tmpdir))
             (leaf-csr (path-expand "leaf.csr" tmpdir))
             (leaf-crt (path-expand "leaf.crt" tmpdir))
             (rogue-key (path-expand "rogue.key" tmpdir))
             (rogue-crt (path-expand "rogue.crt" tmpdir)))
        (unwind-protect
          (begin
            (create-directory* emptydir)
            (invoke "openssl" ["req" "-x509" "-newkey" "rsa:2048" "-nodes" "-days" "1"
                               "-subj" "/CN=m22-actor-ca"
                               "-addext" "basicConstraints=critical,CA:TRUE"
                               "-addext" "keyUsage=critical,keyCertSign,cRLSign"
                               "-keyout" ca-key "-out" ca-crt])
            (invoke "openssl" ["req" "-newkey" "rsa:2048" "-nodes"
                               "-subj" "/CN=m22-actor-peer"
                               "-keyout" leaf-key "-out" leaf-csr])
            (call-with-output-file (path-expand "leaf.ext" tmpdir)
              (lambda (p)
                (display "basicConstraints=CA:FALSE\nsubjectAltName=DNS:m22-actor-peer\n" p)))
            (invoke "openssl" ["x509" "-req" "-in" leaf-csr "-CA" ca-crt "-CAkey" ca-key
                               "-CAcreateserial" "-extfile" (path-expand "leaf.ext" tmpdir)
                               "-out" leaf-crt "-days" "1"])
            (invoke "openssl" ["req" "-x509" "-newkey" "rsa:2048" "-nodes" "-days" "1"
                               "-subj" "/CN=m22-actor-peer"
                               "-addext" "subjectAltName=DNS:m22-actor-peer"
                               "-keyout" rogue-key "-out" rogue-crt])
            ;; Note: cafile="" (not trusted in default store) and capath=emptydir,
            ;; so verification MUST succeed exclusively via caroot in ffi_ssl_verify_actor!
            (let ((srv-ctx (check-pointer m22-caroot
                                          (make-actor-tls-context ca-crt "" emptydir leaf-crt leaf-key)))
                  (cli-ctx (check-pointer m22-caroot
                                          (make-actor-tls-context ca-crt "" emptydir leaf-crt leaf-key)))
                  (rogue-ctx (check-pointer m22-caroot
                                            (make-actor-tls-context ca-crt "" emptydir rogue-crt rogue-key))))
              (unwind-protect
                (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") srv-ctx)
                                 :- ServerSocket)
                  (unwind-protect
                    (begin
                      ;; 1. CA-signed leaf must pass mutual TLS verification via caroot
                      (let ((srv #f) (cli #f) (acc #f))
                        (unwind-protect
                          (begin
                            (set! acc (spawn (lambda () (set! srv (listener.accept)))))
                            (set! cli (ssl-connect (listener.address)
                                                   timeout: (timeout->deadline 5)
                                                   context: cli-ctx
                                                   host: "m22-actor-peer"))
                            (thread-join! acc 5.0)
                            (StreamSocket-send cli #u8(42 43))
                            (let ((buf (make-u8vector 2 0)))
                              (check (StreamSocket-recv srv buf) => 2)
                              (check buf => #u8(42 43))))
                          (begin
                            (when cli (ignore-errors (Closer-close cli)))
                            (when srv (ignore-errors (Closer-close srv))))))
                      ;; 2. Untrusted rogue self-signed cert must be rejected
                      (let ((acc (spawn (lambda ()
                                          (with-catch (lambda (_) 'rejected)
                                            (lambda ()
                                              (let ((s (listener.accept)))
                                                (ignore-errors (Closer-close s))
                                                'accepted)))))))
                        (check-exception
                          (let ((c (ssl-connect (listener.address)
                                                timeout: (timeout->deadline 5)
                                                context: rogue-ctx
                                                host: "m22-actor-peer")))
                            ;; TLS 1.3 delivers post-handshake client-cert alert on first read
                            (unwind-protect
                              (StreamSocket-recv c (make-u8vector 1 0))
                              (ignore-errors (Closer-close c))))
                          (lambda (e) (or (ssl-error? e) (io-error? e))))
                        (check (thread-join! acc 5.0 'hung) => 'rejected)))
                    (ignore-errors (listener.close))))
                (begin
                  (ignore-errors (foreign-release! rogue-ctx))
                  (ignore-errors (foreign-release! cli-ctx))
                  (ignore-errors (foreign-release! srv-ctx))))))
          (when (file-exists? tmpdir)
            (ignore-errors (delete-file-or-directory tmpdir #t)))))))
    ))
