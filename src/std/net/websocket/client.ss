;;; -*- Gerbil -*-
;;; © vyzo
;;; websocket client interface
(import :std/error
        :std/io
        :std/net/url
        :std/net/ssl
        :std/net/http/client
        :std/crypto/random
        :std/crypto/digest
        :std/encoding/base64
        ./interface
        ./socket)
(export websocket-connect)

(def (websocket-connect (url              : :t)
                        redirect:         (redirect          : :boolean := #f)
                        headers:          (headers           : :list := [])
                        ssl-context:      (ssl-context       :~ (lambda (x) (or (not x) (SSL_CTX? x))) :- :t := #f)
                        protocol:         (proto             :~ (lambda (p) (or (not p) (string? p))) :- :t       := #f)
                        max-frame-size:   (max-frame-size    : :fixnum := default-max-frame-size))
  => WebSocket
  (let* ((nonce (random-bytes 16))
         (nonce64 (base64-encode nonce))
         (headers [["Upgrade" . "websocket"]
                   ["Connection" . "Upgrade"]
                   ["Sec-Websocket-Key" . nonce64]
                   ["Sec-Websocket-Version" . +websocket-version+]
                   (if proto [["Sec-Websocket-Protocol" . proto]] []) ...
                   (or headers []) ...])
         (req (http-get url
                        headers: headers
                        follow-redirects: redirect
                        ssl-context: ssl-context)))
    (try
     (let (status (Request-status req))
       (unless (fx= status 101)
         (let* ((err-limit 16384)
                (buf (make-u8vector err-limit))
                (rd (Request-reader req))
                (n (with-catch (lambda (_) 0)
                     (lambda () (BufferedReader-read rd buf 0 err-limit 0)))))
           (Request-close req)
           (raise-io-error websocket-connect
                           "Unexpected server response"
                           url status (utf8->string buf 0 n)))))

     (let* ((rheaders (Request-headers req))
            (proto-vals (header-values-ci rheaders "Sec-Websocket-Protocol"))
            (accept-vals (header-values-ci rheaders "Sec-Websocket-Accept"))
            (_ (when (and (pair? proto-vals) (pair? (cdr proto-vals)))
                 (raise-io-error websocket-connect
                                 "bad server response; duplicate Sec-Websocket-Protocol"
                                 url proto-vals)))
            (_ (when (not (and (pair? accept-vals) (null? (cdr accept-vals))))
                 (raise-io-error websocket-connect
                                 "bad server response; missing or duplicate Sec-Websocket-Accept"
                                 url accept-vals)))
            (Sec-Websocket-Protocol (and (pair? proto-vals) (car proto-vals)))
            (accept64 (car accept-vals))
            (verify64 (base64-encode
                       (sha1 (string->utf8
                              (string-append nonce64 +websocket-magic+))))))
       (websocket-verify-headers! url rheaders)
       (unless (equal? accept64 verify64)
         (raise-io-error websocket-connect
                         "bad server response; nonce verification failure"
                         url nonce64 accept64 verify64))

       (when Sec-Websocket-Protocol
         (unless proto
           (raise-io-error websocket-connect
                           "bad server response; unrequested protocol"
                           url Sec-Websocket-Protocol))
         (let ((rproto (trim-ows Sec-Websocket-Protocol))
               (uprotos (map trim-ows (string-split proto #\,))))
           (unless (member rproto uprotos)
             (raise-io-error websocket-connect
                             "bad server response; unexpected protocol"
                             url Sec-Websocket-Protocol))))

       (WebSocket (make-websocket (Request-sock req)
                                  (Request-reader req)
                                  (Request-writer req)
                                  #f    ; client socket
                                  Sec-Websocket-Protocol
                                  max-frame-size)))

     (catch (e)
       (Request-close req)
       (raise e)))))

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

(def (header-has-token? (hdr : :string) (expected : :string))
  => :boolean
  (let loop ((parts (string-split hdr #\,)))
    (and (pair? parts)
         (or (string-ci=? (trim-ows (car parts)) expected)
             (loop (cdr parts))))))

(def (header-values-ci (headers : :list) (name : :string))
  => :list
  (let loop ((rest headers) (acc []))
    (if (pair? rest)
      (let ((h (car rest)))
        (if (and (pair? h) (string? (car h)) (string-ci=? (car h) name))
          (loop (cdr rest) (cons (cdr h) acc))
          (loop (cdr rest) acc)))
      (reverse! acc))))

(def (websocket-verify-headers! (url      : :t)
                                (rheaders : :list))
  => :void
  (let ((conns (header-values-ci rheaders "Connection"))
        (upgrades (header-values-ci rheaders "Upgrade"))
        (versions (header-values-ci rheaders "Sec-Websocket-Version")))
    (unless (ormap (lambda (v) (and (string? v) (header-has-token? v "upgrade"))) conns)
      (raise-io-error websocket-connect
                      "bad server response; no connection upgrade"
                      url conns))
    (unless (ormap (lambda (v) (and (string? v) (header-has-token? v "websocket"))) upgrades)
      (raise-io-error websocket-connect
                      "bad server response; no websocket upgrade"
                      url upgrades))
    (when (pair? versions)
      (raise-io-error websocket-connect
                      "bad server response; unsupported websocket version"
                      versions))))
