;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Zero-Trust HTTP/1.1 REST Remote CAS Server (`:std/make/cas-http`)
;;;
;;; Implements (`http_cas_transport_and_monorepo_test_guard.qnt`):
;;;   - HEAD /cas/blobs/<digest>         -> 200 OK | 404 Not Found
;;;   - GET  /cas/blobs/<digest>         -> 200 OK (raw bytes) | 404 Not Found
;;;   - PUT  /cas/blobs/<digest>         -> 201 Created | 400 Bad Request (SHA-256 mismatch!)
;;;   - HEAD /cas/manifests/<action-key> -> 200 OK | 404 Not Found
;;;   - GET  /cas/manifests/<action-key> -> 200 OK (S-exp) | 404 Not Found
;;;   - PUT  /cas/manifests/<action-key> -> 201 Created | 412 Precondition Failed (dangling blobs!)
;;;   - GET  /cas/manifests              -> 200 OK (S-exp list of action keys)

(import :std/error
        :std/interface
        :std/io
        :std/log
        :std/make/cas
        :std/net/address
        :std/net/http/server
        :std/net/url
        :std/sync/atomic
        :std/time/timeout)
(export
  CasHttpServer CasHttpServer?
  start-cas-http-server!
  stop-cas-http-server!
  cas-http-server-url
  cas-http-server-port
  cas-http-server-store
  cas-http-server-stats)

(def +cas-http-manifest-magic+ 'gerbil-cas-manifest-v1)

(def +status-200+ (Status 200 "OK"))
(def +status-201+ (Status 201 "Created"))
(def +status-400+ (Status 400 "Bad Request"))
(def +status-401+ (Status 401 "Unauthorized"))
(def +status-403+ (Status 403 "Forbidden"))
(def +status-404+ (Status 404 "Not Found"))
(def +status-405+ (Status 405 "Method Not Allowed"))
(def +status-412+ (Status 412 "Precondition Failed"))

;; Constant-time token comparison (avoids timing side-channels on Bearer RBAC checks).
(def (cas-http-token-equal? a b)
  (and (string? a)
       (string? b)
       (let ((na (string-length a))
             (nb (string-length b)))
         (if (not (fx= na nb))
           #f
           (let loop ((i 0) (diff 0))
             (if (fx= i na)
               (fx= diff 0)
               (loop (fx+ i 1)
                     (fxior diff (fxxor (char->integer (string-ref a i))
                                        (char->integer (string-ref b i)))))))))))

(def (cas-http-extract-bearer-token headers)
  (let loop ((rest headers))
    (if (null? rest)
      #f
      (let ((h (car rest)))
        (if (and (pair? h)
                 (string? (car h))
                 (string-ci=? (car h) "Authorization")
                 (string? (cdr h)))
          (let ((v (cdr h)))
            (if (and (fx> (string-length v) 7)
                     (string-ci=? (substring v 0 7) "Bearer "))
              (substring v 7 (string-length v))
              #f))
          (loop (cdr rest)))))))

;; RBAC check (`inv_AuthRequiredForProtectedRead`, `inv_WriteTokenRequiredForPut`):
;; Returns `#f` if authorized, or a `Status` (+status-401+ / +status-403+) on denial!
(def (cas-http-check-auth method headers auth-token write-token)
  (let ((tok (cas-http-extract-bearer-token headers))
        (is-write? (string=? method "PUT")))
    (if is-write?
      (let ((req-write (or write-token auth-token)))
        (cond
         ((not req-write) #f)
         ((not tok) +status-401+)
         ((cas-http-token-equal? tok req-write) #f)
         (else +status-403+)))
      (cond
       ((not auth-token) #f)
       ((not tok) +status-401+)
       ((or (cas-http-token-equal? tok auth-token)
            (and write-token (cas-http-token-equal? tok write-token)))
        #f)
       (else +status-401+)))))

(defclass (cas-null-log-sink BasicLogger) () final: #t)
(defmethod {log cas-null-log-sink} void interface: Logger)
(defmethod {start! cas-null-log-sink} void interface: LogSink)
(defmethod {stop! cas-null-log-sink} void interface: LogSink)
(@implement Logger cas-null-log-sink)
(@implement LogSink cas-null-log-sink)

(defstruct CasHttpServer
  (store          ; backing CasStore
   server         ; :std/net/http/server Server
   host           ; string (e.g. "127.0.0.1")
   port           ; fixnum
   url            ; string (e.g. "http://127.0.0.1:18989")
   gets-box       ; atomic-fxbox
   puts-box       ; atomic-fxbox
   heads-box      ; atomic-fxbox
   rejects-box)   ; atomic-fxbox (400 digest mismatch + 412 dangling manifest)
  final: #t)

(def (cas-http-pick-free-port host)
  (let* ((probe (open-tcp-server (list server-address: host port-number: 0 reuse-address: #t)))
         (p (socket-info-port-number (tcp-server-socket-info probe))))
    (close-port probe)
    p))

(def (cas-http-valid-key? s)
  (and (string? s)
       (fx>= (string-length s) 4)
       (let ((n (string-length s)))
         (let loop ((i 0))
           (if (fx= i n)
             #t
             (let ((c (string-ref s i)))
               (if (or (and (char>=? c #\0) (char<=? c #\9))
                       (and (char>=? c #\a) (char<=? c #\f))
                       (and (char>=? c #\A) (char<=? c #\F)))
                 (loop (fx+ i 1))
                 #f)))))))

(def (cas-http-handle-request! (store :- CasStore)
                               auth-token write-token
                               gets-box puts-box heads-box rejects-box
                               (req : Request)
                               (resp : ResponseHandler))
  (let* ((method (Request-method req))
         (path (URL-path (Request-url req)))
         (auth-err (cas-http-check-auth method (Request-headers req) auth-token write-token)))
    (using (resp resp : ResponseHandler)
      (if auth-err
        (begin
          (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
          (resp.write! auth-err
                       '(("WWW-Authenticate" . "Bearer realm=\"gerbil-cas\""))
                       (string->utf8 "unauthorized")))
        (cond
       ;; 1. /cas/blobs/<digest>
       ((string-prefix? "/cas/blobs/" path)
        (let ((dig (substring path 11 (string-length path))))
          (if (not (cas-http-valid-key? dig))
            (begin
              (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
              (resp.write! +status-400+ '() (string->utf8 "invalid digest")))
            (cond
             ((string=? method "HEAD")
              (atomic-fxbox-fetch-add! heads-box 1 (memory-order relaxed))
              (if (cas-has-blob? store dig)
                (resp.write! +status-200+ '() '#u8())
                (resp.write! +status-404+ '() '#u8())))
             ((string=? method "GET")
              (atomic-fxbox-fetch-add! gets-box 1 (memory-order relaxed))
              (if (cas-has-blob? store dig)
                ;; Zero-trust read directly from backing store (verify?: #f so adversarial
                ;; tamper tests can observe client-side SHA-256 verification too!)
                (let ((bytes (cas-get-bytes store dig verify?: #f)))
                  (resp.write! +status-200+
                               '(("Content-Type" . "application/octet-stream"))
                               bytes))
                (resp.write! +status-404+ '() '#u8())))
             ((string=? method "PUT")
              (let ((bytes (read-all-from-reader (Request-body req))))
                ;; Zero-trust server upload validation: MUST match SHA-256 of <digest>!
                (with-catch
                 (lambda (exn)
                   (if (CasDigestMismatchError? exn)
                     (begin
                       (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
                       (resp.write! +status-400+ '() (string->utf8 "SHA-256 digest mismatch")))
                     (raise exn)))
                 (lambda ()
                   (cas-put-bytes! store bytes expected-digest: dig)
                   (atomic-fxbox-fetch-add! puts-box 1 (memory-order relaxed))
                   (resp.write! +status-201+ '() '#u8())))))
             (else
              (resp.write! +status-405+ '() '#u8()))))))

       ;; 2. /cas/manifests (GET list)
       ((and (string=? path "/cas/manifests") (string=? method "GET"))
        (atomic-fxbox-fetch-add! gets-box 1 (memory-order relaxed))
        (let ((payload (string->utf8
                        (call-with-output-string
                         (lambda (p) (write (cas-list-manifests store) p) (newline p))))))
          (resp.write! +status-200+ '(("Content-Type" . "application/octet-stream")) payload)))

       ;; 3. /cas/manifests/<action-key>
       ((string-prefix? "/cas/manifests/" path)
        (let ((akey (substring path 15 (string-length path))))
          (if (not (cas-http-valid-key? akey))
            (begin
              (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
              (resp.write! +status-400+ '() (string->utf8 "invalid action key")))
            (cond
             ((string=? method "HEAD")
              (atomic-fxbox-fetch-add! heads-box 1 (memory-order relaxed))
              (if (cas-lookup-manifest store akey)
                (resp.write! +status-200+ '() '#u8())
                (resp.write! +status-404+ '() '#u8())))
             ((string=? method "GET")
              (atomic-fxbox-fetch-add! gets-box 1 (memory-order relaxed))
              (let ((man (cas-lookup-manifest store akey)))
                (if man
                  (let ((payload (string->utf8
                                  (call-with-output-string
                                   (lambda (p)
                                     (write (list +cas-http-manifest-magic+
                                                  (CasManifest-action-key man)
                                                  (CasManifest-outputs man)
                                                  (CasManifest-meta man))
                                            p)
                                     (newline p))))))
                    (resp.write! +status-200+
                                 '(("Content-Type" . "application/octet-stream"))
                                 payload))
                  (resp.write! +status-404+ '() '#u8()))))
             ((string=? method "PUT")
              (let* ((body (read-all-from-reader (Request-body req)))
                     (data (with-catch (lambda (_) #f)
                             (lambda () (call-with-input-string (utf8->string body) read)))))
                (if (not (and (pair? data)
                              (eq? (car data) +cas-http-manifest-magic+)
                              (fx= (length data) 4)
                              (string=? (cadr data) akey)))
                  (begin
                    (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
                    (resp.write! +status-400+ '() (string->utf8 "invalid manifest payload")))
;; inv_HttpServerNoDanglingManifest:
                  ;; Server verifies EVERY referenced blob exists BEFORE accepting manifest (412)!
                  (with-catch
                   (lambda (exn)
                     (cond
                      ((CasMissingBlobError? exn)
                       (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
                       (resp.write! +status-412+ '() (string->utf8 "missing referenced CAS blob")))
                      ((CasDigestMismatchError? exn)
                       (atomic-fxbox-fetch-add! rejects-box 1 (memory-order relaxed))
                       (resp.write! +status-400+ '() (string->utf8 "inline blob SHA-256 digest mismatch")))
                      (else (raise exn))))
                   (lambda ()
                     (cas-publish-manifest! store akey (caddr data) meta: (cadddr data))
                     (atomic-fxbox-fetch-add! puts-box 1 (memory-order relaxed))
                     (resp.write! +status-201+ '() '#u8()))))))
             (else
              (resp.write! +status-405+ '() '#u8()))))))

       (else
        (resp.write! +status-404+ '() '#u8())))))))

(def (start-cas-http-server! store-or-dir
                             host: (host "127.0.0.1")
                             port: (port 0)
                             auth-token: (auth-token #f)
                             write-token: (write-token #f))
  (let* ((store (if (CasStore? store-or-dir) store-or-dir (open-cas-store store-or-dir)))
         (eff-port (if (fx= port 0) (cas-http-pick-free-port host) port))
         (listen-addr (string-append "inet4:" host ":" (number->string eff-port)))
         (url (string-append "http://" host ":" (number->string eff-port)))
         (gets-box (make-atomic-fxbox 0))
         (puts-box (make-atomic-fxbox 0))
         (heads-box (make-atomic-fxbox 0))
         (rejects-box (make-atomic-fxbox 0))
         (handler (lambda (req resp)
                    (cas-http-handle-request! store auth-token write-token
                                              gets-box puts-box heads-box rejects-box req resp)))
         (sink (LogSink (cas-null-log-sink name: "cas-http" level: ERROR)))
         (srv (new-http-server
               (ServerConfig
                mux: (new-static-mux rest: "/cas" (new-closure-handler handler))
                log: sink
                listen: [listen-addr]
                request-timeout: (IOTimeout 30)
                response-timeout: (IOTimeout 60)))))
    (using (srv srv : Server)
      (srv.start!))
    (CasHttpServer store srv host eff-port url gets-box puts-box heads-box rejects-box)))

(def (stop-cas-http-server! (s :- CasHttpServer))
  (using (srv (CasHttpServer-server s) : Server)
    (srv.stop!)))

(def (cas-http-server-url (s :- CasHttpServer)) (CasHttpServer-url s))
(def (cas-http-server-port (s :- CasHttpServer)) (CasHttpServer-port s))
(def (cas-http-server-store (s :- CasHttpServer)) (CasHttpServer-store s))

(def (cas-http-server-stats (s :- CasHttpServer))
  (list url: (CasHttpServer-url s)
        gets: (atomic-fxbox-ref (CasHttpServer-gets-box s) (memory-order acquire))
        puts: (atomic-fxbox-ref (CasHttpServer-puts-box s) (memory-order acquire))
        heads: (atomic-fxbox-ref (CasHttpServer-heads-box s) (memory-order acquire))
        rejects: (atomic-fxbox-ref (CasHttpServer-rejects-box s) (memory-order acquire))
        cas: (cas-stats (CasHttpServer-store s))))
