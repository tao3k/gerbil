;;; -*- Gerbil -*-
;;; © vyzo
;;; websocket server interface
(import :std/io
        :std/net/http/server
        :std/crypto/digest
        :std/encoding/base64
        ./interface
        ./socket)
(export websocket-request-handler)

;; Creates an http server handler that handles ws/wss requests
;; - continue is a procedure that receives a newly accepted websocket to handle
;;   the request. When this process returns the handler closes the request.
;; - select-protocol is a procedure to select a protocol, if the client has specified
;;   a protocol list. It should accept a list of protocols and return either the
;;   selected protocol or #f if it cannot select a protocol, indicating that the
;;   connection should be closed. If unspecified, the first protocol the client
;;   offers is selected.
(def (websocket-request-handler (continue         : :procedure)
                                (select-protocol   : :procedure := default-select-protocol)
                                max-frame-size:    (max-frame-size : :fixnum := default-max-frame-size))
  => RequestHandler
  (new-closure-handler
   (lambda (req res)
     (websocket-handle-request req res continue select-protocol max-frame-size))))

;; default select-protocol: picks the first protocol the client offers
(def (default-select-protocol (protocols : :list)) => :t
  (car protocols))

(def (trim-ows (str :- :string))
  => :string
  (let* ((len (string-length str))
         (lo (let lp ((i 0))
               (if (and (fx< i len)
                        (let ((c (string-ref str i)))
                          (or (char=? c #\space) (char=? c #\tab))))
                 (lp (fx1+ i))
                 i)))
         (hi (let lp ((j len))
               (if (and (fx> j lo)
                        (let ((c (string-ref str (fx1- j))))
                          (or (char=? c #\space) (char=? c #\tab))))
                 (lp (fx1- j))
                 j))))
    (if (and (fx= lo 0) (fx= hi len))
      str
      (substring str lo hi))))

(def (split-header-tokens (str :- :string))
  => :list
  (let loop ((parts (string-split str #\,)) (acc []))
    (if (pair? parts)
      (let ((tok (trim-ows (car parts))))
        (loop (cdr parts) (if (string-empty? tok) acc (cons tok acc))))
      (reverse! acc))))

(def (websocket-handle-request (req              :- Request)
                               (res              :- ResponseHandler)
                               (continue         :- :procedure)
                               (select-protocol  :- :procedure)
                               (max-frame-size   :- :fixnum))
  (let/cc return
    (def (bad-request! message)
      (res.write! Bad-Request
                  [["Sec-Websocket-Version" . +websocket-version+]]
                  (string->utf8 message))
      (return (void)))

    (def (header-has-token? name expected)
      (ormap (lambda (hdr)
               (and (string-ci=? (car hdr) name)
                    (ormap (lambda (tok) (string-ci=? tok expected))
                           (split-header-tokens (cdr hdr)))))
             req.headers))

    (def (header-values name)
      (let loop ((rest req.headers) (acc []))
        (if (pair? rest)
          (let ((h (car rest)))
            (if (string-ci=? (car h) name)
              (loop (cdr rest) (cons (cdr h) acc))
              (loop (cdr rest) acc)))
          (reverse! acc))))

    (def (singleton-header name label)
      (let ((vals (header-values name)))
        (cond
         ((null? vals) #f)
         ((pair? (cdr vals))
          (bad-request! (string-append "duplicate " label " header")))
         (else (car vals)))))

    (unless (string=? req.proto "HTTP/1.1")
      (bad-request! "websocket upgrade requires HTTP/1.1"))
    (unless (string=? req.method "GET")
      (bad-request! "websocket upgrade requires GET"))
    (unless (header-has-token? "Upgrade" "websocket")
      (bad-request! "missing or invalid Upgrade header"))
    (unless (header-has-token? "Connection" "upgrade")
      (bad-request! "missing or invalid Connection header"))
    (let* ((version (singleton-header "Sec-Websocket-Version" "Sec-Websocket-Version"))
           (_ (unless (equal? version +websocket-version+)
                (bad-request! "unsupported websocket protocol version")))
           (nonce64 (singleton-header "Sec-Websocket-Key" "Sec-Websocket-Key"))
           (_ (unless (and (string? nonce64)
                           (eqv? (base64-decoded-length nonce64) 16))
                (bad-request! "missing or invalid websocket key")))
           (proto-headers (header-values "Sec-Websocket-Protocol"))
           (proto
            (and (pair? proto-headers)
                 (let ((protos (apply append (map split-header-tokens proto-headers))))
                   (if (null? protos)
                     (bad-request! "empty websocket protocol list")
                     (or (select-protocol protos)
                         (bad-request! "unsupported websocket protocol"))))))
           (auth
            (base64-encode
             (sha1 (string->utf8 (string-append nonce64 +websocket-magic+)))))
           (upgrade-headers
            (let (headers [["Upgrade" . "websocket"]
                           ["Sec-Websocket-Accept" . auth]])
              (when proto
                (set! headers (cons ["Sec-Websocket-Protocol" . proto] headers)))
              headers))
           (ctx (res.upgrade! upgrade-headers)))
      (using (ctx :- RequestContext)
        (continue
          (WebSocket (make-websocket ctx.sock ctx.reader ctx.writer
                                     #t    ; server socket
                                     proto
                                     max-frame-size)))))))
