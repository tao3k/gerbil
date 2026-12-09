;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP client requests
(export (struct-out Request)
        Request-close
        Request-content
        http-request
        http-connect)
(import :std/build-config
        :std/error
        :std/io
        :std/net/ssl
        :std/net/uri
        :std/net/url
        :std/net/address
        ../common/ioutil
        ../common/chunked)
(cond-expand
  (config-have-zlib
   (import :std/encoding/zlib)))

(defclass Request
  ((url         :- URL)
   (method      :- :string)
   (history     :- :list)
   (status      :- :fixnum)
   (status-line :- :string)
   (headers     :- :list)
   (sock        :- StreamSocket)
   (reader      :- BufferedReader)
   (writer      :- BufferedWriter))
  final: #t
  transparent: #f
  print: (url method status))

;; http connect proxy
;; Maybe lambda (InetAddress) => StreamSocket
(def http-connect
  (make-parameter #f))

(def +max-content-length-digits+ 20)
(def +max-content-length+ #xffffffffffffffff)

(def (parse-response-content-length (value : :string))
  => :integer
  (let ((end (string-length value)))
    (when (fxzero? end)
      (raise-io-error http-request "empty Content-Length" value))
    (when (fx> end +max-content-length-digits+)
      (raise-io-error http-request "Content-Length exceeds maximum" value))
    (let loop ((i 0) (acc 0))
      (if (fx= i end)
        (begin
          (when (> acc +max-content-length+)
            (raise-io-error http-request "Content-Length exceeds maximum" value))
          acc)
        (let ((d (fx- (char->integer (string-ref value i)) 48)))
          (unless (fx<= 0 d 9)
            (raise-io-error http-request "invalid Content-Length" value))
          (loop (fx1+ i) (+ (* acc 10) d)))))))

(def (%header-values-ci (headers : :list) (name : :string))
  => :list
  (let loop ((rest headers) (acc []))
    (if (pair? rest)
      (let ((h (car rest)))
        (if (and (pair? h) (string? (car h)) (string-ci=? (car h) name))
          (loop (cdr rest) (cons (cdr h) acc))
          (loop (cdr rest) acc)))
      (reverse! acc))))

(def (%split-te-tokens (value : :string))
  => :list
  (let ((len (string-length value)))
    (def (skip-ows i)
      (let lp ((i i))
        (if (and (fx< i len)
                 (let ((c (string-ref value i)))
                   (or (char=? c #\space) (char=? c #\tab))))
          (lp (fx1+ i))
          i)))
    (def (trim-end start end)
      (let lp ((e end))
        (if (and (fx> e start)
                 (let ((c (string-ref value (fx1- e))))
                   (or (char=? c #\space) (char=? c #\tab))))
          (lp (fx1- e))
          e)))
    (let loop ((i 0) (acc []))
      (let* ((s (skip-ows i))
             (comma (let scan ((j s))
                      (cond
                       ((fx= j len) len)
                       ((char=? (string-ref value j) #\,) j)
                       (else (scan (fx1+ j))))))
             (e (trim-end s comma)))
        (when (fx= s e)
          (raise-io-error http-request "invalid Transfer-Encoding" value))
        (let ((tok (substring value s e)))
          (if (fx= comma len)
            (reverse! (cons tok acc))
            (loop (fx1+ comma) (cons tok acc))))))))

(def (%response-chunked? (te-vals : :list))
  => :boolean
  (if (null? te-vals)
    #f
    (let ((tokens (let lp ((rest te-vals) (acc []))
                    (if (pair? rest)
                      (lp (cdr rest) (append! acc (%split-te-tokens (car rest))))
                      acc))))
      (when (null? tokens)
        (raise-io-error http-request "empty Transfer-Encoding"))
      (cond
       ((and (null? (cdr tokens))
             (string-ci=? (car tokens) "chunked"))
        #t)
       (else
        (raise-io-error http-request "unsupported Transfer-Encoding" tokens))))))

(def (%response-content-length (cl-vals : :list))
  (if (null? cl-vals)
    #f
    (let ((first (parse-response-content-length (car cl-vals))))
      (for-each (lambda (v)
                  (unless (= (parse-response-content-length v) first)
                    (raise-io-error http-request "conflicting Content-Length headers" cl-vals)))
                (cdr cl-vals))
      first)))

(def (string-contains-ci? (haystack : :string) (needle : :string))
  => :boolean
  (let ((hlen (string-length haystack))
        (nlen (string-length needle)))
    (cond
     ((fx= nlen 0) #t)
     ((fx> nlen hlen) #f)
     (else
      (let ((limit (fx- hlen nlen)))
        (let outer ((i 0))
          (and (fx<= i limit)
               (or (let inner ((j 0))
                     (or (fx= j nlen)
                         (and (char-ci=? (string-ref haystack (fx+ i j))
                                         (string-ref needle j))
                              (inner (fx1+ j)))))
                   (outer (fx1+ i))))))))))

(def (same-origin? (a :- URL) (b :- URL))
  => :boolean
  (and (string-ci=? a.proto b.proto)
       (let ((aa a.address)
             (ba b.address))
         (if (and (DNSAddress? aa) (DNSAddress? ba))
           (using ((aa :- DNSAddress) (ba :- DNSAddress))
             (and (string-ci=? aa.host ba.host)
                  (fx= aa.port ba.port)))
           (equal? aa ba)))))

(def (strip-sensitive-headers (headers : :list))
  => :list
  (filter (lambda (h)
            (let ((k (car h)))
              (not (and (string? k)
                        (or (string-ci=? k "Authorization")
                            (string-ci=? k "Cookie")
                            (string-ci=? k "Proxy-Authorization")
                            (string-ci=? k "Host"))))))
          headers))

(def (strip-body-headers (headers : :list))
  => :list
  (filter (lambda (h)
            (let ((k (car h)))
              (not (and (string? k)
                        (or (string-ci=? k "Content-Length")
                            (string-ci=? k "Content-Type")
                            (string-ci=? k "Transfer-Encoding"))))))
          headers))

(def (http-request (url :  URL)
                   method:           (method   : :string)
                   headers:          (user-headers : :list)      ; AList [string . string]; user supplied headers
                   body:             (body     : :u8vector := '#u8()) ; request body
                   follow-redirects: (follow?  :  :boolean)  ; follow redirects?
                   redirect-history: (history  :  :list)     ; List URL; redirect history
                   max-redirects:    (max-redirects : :fixnum)
                   ssl-context:      (ssl-ctx :~ (lambda (x) (or (not x) (SSL_CTX? x))) :- :t := #f)) ; SSL context for https/wss
  => Request
  ;; first check for redirect loops
  (when (and follow? (member url history))
    (raise-io-error http-request "redirect loop" url: url history: history))
  ;; prepare the request
  (using (sock (__request-connect url ssl-ctx) : StreamSocket)
    (let ((writer #f)
          (reader #f)
          (active-reader #f)
          (handed-off? #f))
      (def (close-hop!)
        (when active-reader
          (let ((r active-reader))
            (set! active-reader #f)
            (set! reader #f)
            (ignore-errors (Closer-close r))))
        (when reader
          (let ((r reader))
            (set! reader #f)
            (ignore-errors (BufferedReader-close r))))
        (when writer
          (let ((w writer))
            (set! writer #f)
            (ignore-errors (BufferedWriter-close w))))
        (ignore-errors (sock.close)))
      (:- (unwind-protect
            (begin
              (set! writer (open-buffered-writer (sock.writer)))
              (set! reader (open-buffered-reader (sock.reader)))
              (set! active-reader reader)
              (using ((writer writer :- BufferedWriter)
                      (reader reader :- BufferedReader))
                ;; write request
                (write-request-line! writer url method)
                (__request-write-headers! writer url user-headers body)
                (write-newline! writer)
                (__request-write-body! writer body)
                (writer.flush)
                ;; Consume interim 1xx (except 101 Switching Protocols) before selecting
                ;; final response framing; cap interim heads to prevent infinite loops.
                (let-values (((status status-line headers)
                              (let read-head ((interim 0))
                                => :values
                                (let* (((values status status-line)
                                        (read-status-line! reader (box max-status-line-length)))
                                       (headers (read-headers! reader (box max-headers-length))))
                                  (if (and (fx>= status 100) (fx< status 200) (not (fx= status 101)))
                                    (if (fx>= interim 16)
                                      (raise-io-error http-request "too many interim 1xx responses" status: status)
                                      (read-head (fx1+ interim)))
                                    (values status status-line headers))))))
                  (if (and follow? (memv status '(301 302 303 307 308)))
                    (let (location (aget "Location" headers))
                      (unless location
                        (raise-io-error http-request "redirect without location"))
                      (unless (fxpositive? max-redirects)
                        (raise-io-error http-request "too many redirects"))
                      ;; Release this hop's buffers and socket before recursing,
                      ;; without allocating body framing or zlib inflate streams.
                      (close-hop!)
                      (set! handed-off? #t)
                      (using (next-url (URL-relative location url) :- URL)
                        (let* ((_ (unless (or (string-ci=? next-url.proto "http")
                                              (string-ci=? next-url.proto "https"))
                                    (raise-io-error http-request
                                                    "disallowed redirect protocol"
                                                    url: next-url)))
                               ;; RFC 9110 §15.4.2-4: 303 always and 301/302 on POST rewrite to GET without body.
                               (to-get? (or (fx= status 303)
                                            (and (or (fx= status 301) (fx= status 302))
                                                 (string-ci=? method "POST"))))
                               (next-body (if to-get? '#u8() body))
                               (same? (same-origin? url next-url))
                               (downgrade? (and (string-ci=? url.proto "https")
                                                (string-ci=? next-url.proto "http")))
                               (_ (when (and downgrade?
                                             (or (fx> (u8vector-length next-body) 0)
                                                 (%has-header-ci? user-headers "Authorization")
                                                 (%has-header-ci? user-headers "Cookie")
                                                 (%has-header-ci? user-headers "Proxy-Authorization")))
                                    (raise-io-error http-request
                                                    "refusing https-to-http redirect downgrade with credentials or body"
                                                    from: url to: next-url)))
                               (_ (when (and (not same?) (fx> (u8vector-length next-body) 0))
                                    (raise-io-error http-request
                                                    "refusing cross-origin redirect with non-empty request body"
                                                    from: url to: next-url)))
                               (base-headers
                                (if same?
                                  user-headers
                                  (strip-sensitive-headers user-headers)))
                               (next-headers
                                (if to-get?
                                  (strip-body-headers base-headers)
                                  base-headers)))
                          (http-request next-url
                                        method: (if to-get? "GET" method)
                                        headers: next-headers
                                        body: next-body
                                        follow-redirects: #t
                                        redirect-history: (cons url history)
                                        max-redirects: (fx1- max-redirects)
                                        ssl-context: ssl-ctx))))
                    (let* ((upgrade? (fx= status 101))
                           (no-body?
                            (or (string-ci=? method "HEAD")
                                (fx= status 204)
                                (fx= status 304)))
                           (skip-framing? (or no-body? upgrade?))
                           (te-vals
                            (if skip-framing? [] (%header-values-ci headers "Transfer-Encoding")))
                           (cl-vals
                            (if skip-framing? [] (%header-values-ci headers "Content-Length")))
                           (_ (when (and (pair? te-vals) (pair? cl-vals))
                                (raise-io-error http-request
                                                "conflicting Transfer-Encoding and Content-Length"
                                                headers: headers)))
                           (chunked? (%response-chunked? te-vals))
                           (content-length
                            (and (not chunked?) (%response-content-length cl-vals)))
                           (r
                            (cond
                             (no-body?
                              (reader.delimit 0))
                             (upgrade?
                              reader)
                             (chunked?
                              (let ((cr (open-chunked-reader reader)))
                                (set! active-reader cr)
                                cr))
                             (content-length
                              (reader.delimit content-length))
                             (else reader)))
                           (content-encoding
                            (and (not skip-framing?) (aget "Content-Encoding" headers)))
                           (r
                            (if content-encoding
                              (cond-expand
                                (config-have-zlib
                                 (if (or (string-contains-ci? content-encoding "gzip")
                                         (string-contains-ci? content-encoding "deflate"))
                                   (let ((zr (open-inflate-reader r)))
                                     (set! active-reader zr)
                                     zr)
                                   r))
                                (else r))
                              r))
                           ;; rewrap buffer (avoid redundant buffer if r is already a BufferedReader)
                           (wrapped-reader
                            (if (BufferedReader? r) r (open-buffered-reader r))))
                      (set! active-reader wrapped-reader)
                      (set! reader wrapped-reader)
                      (let ((req (Request
                                  url: url
                                  method: method
                                  history: history
                                  status: status
                                  status-line: status-line
                                  headers: headers
                                  sock: sock
                                  reader: wrapped-reader
                                  writer: writer)))
                        (set! handed-off? #t)
                        req))))))
            (unless handed-off?
              (close-hop!)))
          Request))))

(def (Request-close (req : Request))
  => :void
  (ignore-errors (req.reader.close))
  (ignore-errors (req.writer.close))
  (ignore-errors (req.sock.close)))

(def (Request-content (req : Request))
  => :u8vector
  (: (try
      (read-all-from-reader req.reader)
      (finally (Request-close req)))
     :u8vector))

(def (__request-connect (url :- URL) ssl-ctx)
  => StreamSocket
  (unless (member url.proto '("http" "https" "ws" "wss"))
    (raise-bad-argument http-request "unknown protocol" url))
  (let ((tls? (or (equal? url.proto "https") (equal? url.proto "wss"))))
    (cond
     ((http-connect)
      => (lambda ((proxy : :procedure))
           (using (sock (proxy (resolve->endpoint url.address))
                        : StreamSocket)
             (if tls?
               (let ((upgraded? #f))
                 (:- (unwind-protect
                       (let ((tls-sock (ssl-client-upgrade sock
                                                           context: (or ssl-ctx (default-client-ssl-context))
                                                           host: (resolve->host url.address))))
                         (set! upgraded? #t)
                         tls-sock)
                       (unless upgraded?
                         (ignore-errors (sock.close))))
                     StreamSocket))
               sock))))
     (tls?
      (ssl-connect url.address context: (or ssl-ctx (default-client-ssl-context))))
     (else
      (tcp-connect (resolve->endpoint url.address))))))

(def __std-headers
  `(("User-Agent" . "Mozilla/5.0 (compatible; gerbil/1.0)")
    ("Connection" . "close")
    ("Accept" . "*/*")
    ,(cond-expand
        (config-have-zlib
         '("Accept-Encoding" . "gzip, deflate, identity"))
        (else
         '("Accept-Encoding" . "identity")))))

(def (%has-header-ci? (headers : :list) (name : :string))
  => :boolean
  (let loop ((rest headers))
    (and (pair? rest)
         (let ((k (caar rest)))
           (or (and (string? k) (string-ci=? k name))
               (loop (cdr rest)))))))

(def (__request-write-headers! (writer :- BufferedWriter)
                               (url    :- URL)
                               (user   :- :list)
                               (body   :- :u8vector))
  => :void
  (let ((has-te? (%has-header-ci? user "Transfer-Encoding"))
        (cl-vals (%header-values-ci user "Content-Length"))
        (blen (u8vector-length body)))
    (when has-te?
      (raise-bad-argument http-request
                          "Transfer-Encoding header is not supported for raw u8vector request bodies"
                          user))
    (when (pair? cl-vals)
      (let ((cl (%response-content-length cl-vals)))
        (unless (and cl (= cl blen))
          (raise-bad-argument http-request
                              "Content-Length header does not match request body length"
                              cl blen))))
    (unless (%has-header-ci? user "Host")
      (write-header! writer "Host" url.host))
    (for-each
      (lambda (h)
        (unless (%has-header-ci? user (car h))
          (write-header! writer (car h) (cdr h))))
      __std-headers)
    (when (and (fx> blen 0) (null? cl-vals))
      (write-header! writer "Content-Length" (number->string blen)))
    (write-headers! writer user)))

(def (__request-write-body! (writer :- BufferedWriter)
                            (body   :- :u8vector))
  => :void
  (when (fx> (u8vector-length body) 0)
    (writer.write body)))
