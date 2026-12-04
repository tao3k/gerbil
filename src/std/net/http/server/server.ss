;;; -*- Gerbil -*-
;;; © vyzo
;;; http server implementation
(import (only-in :gerbil/runtime/thread construct-actor-thread thread-main)
        :std/error
        :std/interface
        :std/log
        :std/iter
        :std/io
        :std/io/bio/buffer
        :std/net/ssl
        :std/net/address
        :std/sync/mutex-guard
        :std/time/timeout
        :std/os/error
        ../common/ioutil
        ./interface
        ./status
        ./request
        ./handlers/empty)
(export new-http-server)

;; the server system log
(deflogger syslog
  name: "/net/httpd"
  level: INFO)

;; the server implementation
;; Lock order: lifecycle-mx -> mx (never hold mx across socket I/O, thread start/terminate, or log start/stop).
(defstruct http-server
  ((lifecycle-mx :- :mutex)
   (mx           :- :mutex)
   (cv           :- :condvar)
   (tgroup       :- :thread-group)
   (running      :- :boolean)
   (stopping?    :- :boolean)
   (cfg          :- ServerConfig)
   ;; ServerSocket -> thread (Gambit eq? table for zero-___POLL SMP mutation)
   listeners
   ;; StreamSocket -> thread (Gambit eq? table for zero-___POLL SMP mutation)
   handlers)
  final: #t)

(def (new-http-server (cfg : ServerConfig))
  => Server
  (Server
   (http-server
    (make-mutex 'httpd-lifecycle)
    (make-mutex 'httpd)
    (make-condition-variable 'httpd)
    (make-thread-group 'httpd)
    #f #f cfg
    (make-table test: eq?)
    (make-table test: eq?))))

(def (%table-keys tbl)
  (let ((ks []))
    (table-for-each (lambda (k _) (set! ks (cons k ks))) tbl)
    ks))

(def (%table-values tbl)
  (let ((vs []))
    (table-for-each (lambda (_ v) (set! vs (cons v vs))) tbl)
    vs))

(def (%server-register-listener! (self :- http-server) sock thread)
  (let ((mx self.mx))
    (with-internal-mutex-uninterruptible! mx
      (##table-set! self.listeners sock thread)
      (%mx-unlock! mx))))

(def (%server-unregister-listener! (self :- http-server) sock)
  (let ((mx self.mx)
        (cv self.cv))
    (with-internal-mutex-uninterruptible! mx
      (##table-set! self.listeners sock)
      (let ((wake? self.stopping?))
        (%mx-unlock! mx)
        (when wake?
          (%cv-broadcast! cv))))))

(def (%server-can-accept? (self :- http-server))
  => :boolean
  (let ((mx self.mx))
    (with-internal-mutex-uninterruptible! mx
      (let ((ok? (and (##not self.stopping?)
                      (##fx< (##table-length self.handlers) self.cfg.max-connections))))
        (%mx-unlock! mx)
        ok?))))

(def (%server-try-accept-handler! (self :- http-server) cli thread)
  (let ((mx self.mx))
    (with-internal-mutex-uninterruptible! mx
      (if (and (##not self.stopping?)
               (##fx< (##table-length self.handlers) self.cfg.max-connections))
        (begin
          (##table-set! self.handlers cli thread)
          (%mx-unlock! mx)
          #t)
        (begin
          (%mx-unlock! mx)
          #f)))))

(def (%server-unregister-handler! (self :- http-server) sock)
  (let ((mx self.mx)
        (cv self.cv))
    (with-internal-mutex-uninterruptible! mx
      (##table-set! self.handlers sock)
      (let ((wake? self.stopping?))
        (%mx-unlock! mx)
        (when wake?
          (%cv-broadcast! cv))))))

(def (%server-listeners-count (self :- http-server))
  => :fixnum
  (let ((mx self.mx))
    (with-internal-mutex-uninterruptible! mx
      (let ((n (##table-length self.listeners)))
        (%mx-unlock! mx)
        n))))

(def (%server-drained? (self :- http-server))
  (let ((mx self.mx))
    (with-internal-mutex-uninterruptible! mx
      (let ((empty? (and (##fx= (##table-length self.listeners) 0)
                         (##fx= (##table-length self.handlers) 0))))
        (%mx-unlock! mx)
        empty?))))

(def (%server-wait-drain-step! (self :- http-server) (deadline :- :flonum))
  (let ((mx self.mx)
        (cv self.cv))
    (with-internal-mutex-cancellable! mx
      (cond
       ((and (##fx= (##table-length self.listeners) 0)
             (##fx= (##table-length self.handlers) 0))
        (%mx-unlock! mx)
        'drained)
       ((##fl>= (##current-time-point) deadline)
        (%mx-unlock! mx)
        'timeout)
       (else
        (let ((woke? (%cv-wait! mx cv deadline)))
          (if woke? 'woke 'timeout)))))))

(def (server-start! (self : http-server))
  => :void
  (do-with-lock self.lifecycle-mx
    (unless self.running
      (do-server-start! self))))

(def (server-stop! (self : http-server))
  => :void
  (do-with-lock self.lifecycle-mx
    (when self.running
      (do-server-stop! self #t))))

(def (server-restart! (self : http-server) (cfg : ServerConfig))
  => :void
  (do-with-lock self.lifecycle-mx
    (when self.running
      (do-server-stop! self #t))
    (do-with-lock self.mx
      (set! self.cfg cfg))
    (do-server-start! self)))

(def (do-server-start! (self : http-server))
  => :void
  (def log-started? #f)

  (def (start-listener! (sock : ServerSocket) (ssl-ctx : :t := #f))
    (with-error (ignore-errors (sock.close))
      (let* ((address (sock.address))
             (thread (thread-init!
                      (construct-actor-thread #f #f)
                      (cut thread-main
                           (cut with-exception-stack-trace
                                (cut server-listener self sock address ssl-ctx)))
                      'httpd/listener
                      self.tgroup)))
        ;; Register strictly before starting the listener thread so an early
        ;; unregister on another VP can never lose to a late insert.
        (%server-register-listener! self sock thread)
        (with-error (%server-unregister-listener! self sock)
          (thread-start! thread)))))

  (def (add-tcp-listener! addr)
    (syslog.info "adding tcp listener" address: addr)
    (start-listener!
     (tcp-listen addr
                 backlog: self.cfg.backlog
                 sockopts: self.cfg.sockopts)))

  (def (add-ssl-listener! addr ssl-ctx)
    (unless (SSL_CTX? ssl-ctx)
      (raise-bad-argument server-start! "valid SSL_CTX for ssl listener" addr))
    (syslog.info "adding ssl listener" address: addr)
    ;; Accept raw TCP on the listener thread and perform TLS handshake inside
    ;; each per-connection handler thread so a slow peer never stalls accept().
    (start-listener!
     (tcp-listen addr
                 backlog: self.cfg.backlog
                 sockopts: self.cfg.sockopts)
     ssl-ctx))

  (do-with-lock self.mx
    (set! self.stopping? #f))
  (try
   (for (addr self.cfg.listen)
     (try
      (match addr
        ((? InetAddress? inaddr)
         (add-tcp-listener! inaddr))
        ((? string? str)
         (add-tcp-listener! (string->address str)))
        ([ssl: (? InetAddress? inaddr) (? SSL_CTX? ssl-ctx)]
         (add-ssl-listener! inaddr ssl-ctx))
        ([ssl: (? string? str) (? string? cert-path) (? string? key-path)]
         (let ((ctx (make-server-ssl-context cert-path key-path)))
           (unless (SSL_CTX? ctx)
             (raise-io-error server-start! "failed to initialize server SSL context"
                             cert-path key-path))
           (with-error (ignore-errors (foreign-release! ctx))
             (add-ssl-listener! (string->address str) ctx))))
        (else
         (raise-bad-argument server-start! "server address" addr)))
      (catch (e)
        (syslog.error "error starting listener"
                      address: addr
                      exception: (exception->string e)))))
   (when (and (pair? self.cfg.listen)
              (fxzero? (%server-listeners-count self)))
     (raise-io-error server-start! "all configured listeners failed"
                     addresses: self.cfg.listen))
   (self.cfg.log.start!)
   (set! log-started? #t)
   (do-with-lock self.mx
     (set! self.stopping? #f)
     (set! self.running #t))
   (catch (e)
     (syslog.error "unhandled exception in start"
                     exception: (exception->string e))
     (ignore-errors (do-server-stop! self log-started?))
     (raise e))))

(def (do-server-stop! (self : http-server) (stop-log? : :boolean := #t))
  => :void
  (let ((completed? #f))
    (unwind-protect
      (begin
        (let-values (((listener-socks handler-socks)
                      (do-with-lock self.mx
                        (set! self.stopping? #t)
                        (values (%table-keys self.listeners)
                                (%table-keys self.handlers)))))
          ;; Close all listener and handler sockets OUTSIDE self.mx so socket
          ;; write-locks never invert with self.mx and TLS shutdown cannot stall state access.
          (for-each (lambda ((sock :- ServerSocket))
                      (ignore-errors (sock.close)))
                    listener-socks)
          (for-each (lambda ((sock :- StreamSocket))
                      (ignore-errors (sock.close)))
                    handler-socks))
        (let* ((deadline (fl+ (##current-time-point) 3.0))
               (drained?
                (let loop ()
                  (case (%server-wait-drain-step! self deadline)
                    ((drained) #t)
                    ((woke) (loop))
                    ((timeout)
                     (%server-drained? self))))))
          (unless drained?
            (let-values (((lthreads hthreads)
                          (do-with-lock self.mx
                            (let ((ls (%table-values self.listeners))
                                  (hs (%table-values self.handlers)))
                              (set! self.listeners (make-table test: eq?))
                              (set! self.handlers (make-table test: eq?))
                              (values ls hs)))))
              (for-each (lambda (thread)
                          (syslog.warn "terminating thread" thread: thread)
                          (ignore-errors (thread-terminate! thread)))
                        lthreads)
              (for-each (lambda (thread)
                          (syslog.warn "terminating thread" thread: thread)
                          (ignore-errors (thread-terminate! thread)))
                        hthreads))))
        (unwind-protect
          (when stop-log?
            (self.cfg.log.stop!))
          (begin
            (do-with-lock self.mx
              (set! self.stopping? #f)
              (set! self.running #f))
            (set! completed? #t))))
      ;; If stop was asynchronously aborted mid-drain, clear stopping? so a
      ;; subsequent server-stop! can retry cleanly instead of seeing a stuck state.
      (unless completed?
        (do-with-lock self.mx
          (set! self.stopping? #f))))))

(def (server-active-connections (self : http-server))
  => :fixnum
  (let ((mx self.mx))
    (with-internal-mutex-uninterruptible! mx
      (let ((n (##table-length self.handlers)))
        (%mx-unlock! mx)
        n))))

(def (server-config (self : http-server))
  => ServerConfig
  (let ((cfg
         (let ((mx self.mx))
           (with-internal-mutex-uninterruptible! mx
             (let ((c self.cfg))
               (%mx-unlock! mx)
               c)))))
    (##structure-copy cfg)))

(def (server-listener (self : http-server)
                      (sock : ServerSocket)
                      (address : Address)
                      (ssl-ctx : :t := #f))
  => :void
  (def (accept)
    (using (cli (sock.accept) : StreamSocket)
      (let ((handed-off? #f))
        (unwind-protect
          (begin
            (syslog.debug "incoming connection"
                          client: (with-catch (lambda (_) 'unknown)
                                    (cut cli.peer-address)))
            (if (%server-can-accept? self)
              (let* ((thunk (cut with-exception-stack-trace (cut server-handler self cli ssl-ctx)))
                     (thread (thread-init!
                              (construct-actor-thread #f #f)
                              (cut thread-main thunk)
                              'httpd/handler
                              self.tgroup)))
                (if (%server-try-accept-handler! self cli thread)
                  (let ()
                    (declare (not interrupts-enabled))
                    (thread-start! thread)
                    (set! handed-off? #t))
                  (syslog.warn "rejected connection; active request limit reached")))
              (syslog.warn "rejected connection; active request limit reached")))
          (unless handed-off?
            (%server-unregister-handler! self cli)
            (ignore-errors (cli.close))))))
    (accept))

  (syslog.info "listener starting" address: address)
  (unwind-protect
    (let loop ()
      (try
       (accept)
       (catch (OSError? e)
         (cond
          ((fx= (OSError-errno e) EBADF)
           (syslog.info "listener closed" address: address))
          (else
           (syslog.warn "error accepting connection"
                        error: (OSError-message e)
                        errno: (OSError-errno e))
           (loop))))
       (catch (Closed? e)
         (syslog.info "listener closed" address: address))
       (catch (SSLHandshakeError? e)
         (syslog.warn "TLS handshake error accepting connection"
                      exception: (exception->string e))
         (loop))
       (catch (SSLError? e)
         (syslog.warn "TLS error accepting connection"
                      exception: (exception->string e))
         (loop))
       (catch (Timeout? e)
         (syslog.warn "timeout accepting connection"
                      exception: (exception->string e))
         (loop))
       (catch (IOError? e)
         (syslog.warn "I/O error accepting connection"
                      exception: (exception->string e))
         (loop))
       (catch (e)
         (syslog.error "unhandled exception in listener"
                       exception: (exception->string e)))))
    (%server-unregister-listener! self sock)))

;; Called only after new-request validates framing. Unsupported or multiple
;; Expect fields retain their existing ignored behavior; no body input is read.
(def (request-expects-continue? (proto   : :string)
                               (headers : :list))
  => :boolean
  (and (string=? proto "HTTP/1.1")
       (let loop ((rest headers :- :list) (seen? #f :- :boolean))
         => :boolean
         (cond
          ((null? rest) seen?)
          ((equal? (caar rest) "Expect")
           (and (not seen?)
                (string-ci=? (cdar rest) "100-continue")
                (loop (cdr rest) #t)))
          (else (loop (cdr rest) seen?))))
       (if (aget "Transfer-Encoding" headers)
         #t
         (cond
          ((aget "Content-Length" headers)
           => (lambda ((length : :string))
                => :boolean
                ;; Framing validation already checked all digits and duplicate agreement.
                (let (end (string-length length))
                  (let loop ((i 0 :- :fixnum))
                    => :boolean
                    (and (fx< i end)
                         (or (not (char=? (string-ref length i) #\0))
                             (loop (fx1+ i))))))))
          (else #f)))))

(def (server-handler (self : http-server) (reg-sock : StreamSocket) (ssl-ctx : :t := #f))
  => :void
  (using (cfg (let ((mx self.mx))
                (with-internal-mutex-uninterruptible! mx
                  (let ((c self.cfg))
                    (%mx-unlock! mx)
                    c)))
              :- ServerConfig)
    (let ((req-logger (Logger cfg.log)))
      (deflogger-macros cfg.log "/net/httpd/request")

    (def (finalize-response! response)
      (try
       (Closer-close response)
       (catch (OSError? e)
         (let (errno (OSError-errno e))
           (unless (or (fx= errno EPIPE)
                       (fx= errno ECONNRESET))
             (raise e))))))

    (let ((active-sock reg-sock)
          (reader-box #f)
          (writer-box #f))
      (try
       (let ((sock (if ssl-ctx
                     (let ((upgraded (ssl-server-upgrade reg-sock ssl-ctx timeout: cfg.request-timeout)))
                       (set! active-sock upgraded)
                       upgraded)
                     reg-sock)))
         (using (sock :- StreamSocket)
           (let ((reader (open-buffered-reader (sock.reader) cfg.request-buffer)))
         (set! reader-box reader)
         (let ((writer (open-buffered-writer (sock.writer) cfg.response-buffer)))
           (set! writer-box writer)
           (using ((reader :- BufferedReader)
                   (writer :- BufferedWriter))

             ;; The connection boundary must not translate a mux/application exception
             ;; merely because it has the same type as a parser error.
             (def reading-request-head? #f)

             (def (handle-next-request!)
               => :void
               (sock.set-input-timeout! (timeout->deadline cfg.request-timeout))
               (set! reading-request-head? #t)
               (let* (((values method target proto)
                       (read-request-line! reader (box cfg.max-request-line)))
                      (headers
                       (read-headers! reader (box cfg.max-headers)))
                      (_ (validate-request-host! proto headers))
                      (request
                       (new-request method target proto headers
                                    sock reader
                                    req-logger)))
                 (set! reading-request-head? #f)
                 (using (request : Request)
                   (let ((response-box #f))
                     (unwind-protect
                       (let ((handler
                              (case proto
                                (("HTTP/1.1" "HTTP/1.0")
                                 (cfg.mux.request-handler request))
                                (else
                                 HTTP-Version-Not-Supported-handler)))
                             (response
                              (rec response
                                (new-response-handler
                                 (RequestContext sock reader writer)
                                 (Request-url request) headers
                                 (lambda (url headers)
                                   (set! (Request-url request) url)
                                   (set! (Request-headers request)
                                     (foldr cons
                                            (Request-headers request)
                                            headers))
                                   (using (handler (cfg.mux.request-handler request)
                                                   : RequestHandler)
                                     (handler.handle-request! request response)))
                                 method))))
                         (set! response-box response)
                         (using ((handler  : RequestHandler)
                                 (response : ResponseHandler))
                           (try
                            (cfg.log.info method
                                          target: target
                                          proto: proto)
                            (sock.set-output-timeout! (timeout->deadline cfg.response-timeout))
                            (when (request-expects-continue? proto headers)
                              (write-status-line! writer "HTTP/1.1" 100 "Continue")
                              (write-newline! writer)
                              (writer.flush))
                            (handler.handle-request! request response)
                            (catch (e)
                              (cfg.log.error "unhandled exception in handler"
                                             exception: (call-with-output-string ""
                                                          (cut display-exception e <>)))
                              (unless (response-handler-acted? response)
                                (response.write! Internal-Server-Error [] #u8()))))))
                       ;; Finalize response BEFORE closing request.body: on HTTPS,
                       ;; request.body.close propagates to bidirectional ssl-socket shutdown,
                       ;; which would destroy SSL* before compressed/chunked trailers flush.
                       (unwind-protect
                         (when response-box
                           (finalize-response! response-box))
                         (ignore-errors (request.body.close))))))))

         (try
          (handle-next-request!)
          (catch (e)
            (try
             (if (and reading-request-head?
                      (HTTPInputError? e))
               (begin
                 (sock.set-output-timeout! (timeout->deadline cfg.response-timeout))
                 (write-status-line! writer "HTTP/1.1" 400 "Bad Request")
                 (write-header! writer "Connection" "close")
                 (write-header! writer "Content-Length" "0")
                 (write-newline! writer)
                 (writer.flush))
               (raise e))
             (catch (e)
               (syslog.error "unhandled exception in handler"
                             exception: (call-with-output-string ""
                                          (cut display-exception e <>))))))))))))
       (catch (e)
         (syslog.error "unhandled exception in handler setup"
                       exception: (call-with-output-string ""
                                    (cut display-exception e <>))))
       (finally
        (when reader-box
          (ignore-errors (Closer-close reader-box)))
        (when writer-box
          (ignore-errors (Closer-close writer-box)))
        (ignore-errors (Closer-close active-sock))
        (unless (eq? active-sock reg-sock)
          (ignore-errors (reg-sock.close)))
        (%server-unregister-handler! self reg-sock)))))))

(implement Server http-server
  (start!   __server-start!)
  (stop!    __server-stop!)
  (restart! __server-restart!)
  (config   __server-config)
  (active-connections __server-active-connections))
