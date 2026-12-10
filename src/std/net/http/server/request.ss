;;; -*- Gerbil -*-
;;; © vyzo
;;; http server implementation
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/buffer
        :std/log
        :std/net/url
        :std/net/ssl
        :std/net/address
        :std/encoding/zlib
        :std/string/stringer
        :std/time/timeout
        ../common/ioutil
        ../common/chunked
        ./interface
        ./status)
(export new-request
        new-response-handler
        response-handler-acted?
        validate-request-host!
        request-content-length
        (struct-out MalformedHost)
        (struct-out MalformedContentLength)
        (struct-out MalformedRequestFraming))

(deferror-class (MalformedHost HTTPInputError) ())
(defraise/context (raise-malformed-host where message irritants ...)
  (MalformedHost message irritants: [irritants ...]))
(deferror-class (MalformedContentLength HTTPInputError) ())
(defraise/context (raise-malformed-content-length where message irritants ...)
  (MalformedContentLength message irritants: [irritants ...]))
(deferror-class (MalformedRequestFraming HTTPInputError) ())
(defraise/context (raise-malformed-request-framing where message irritants ...)
  (MalformedRequestFraming message irritants: [irritants ...]))

;; Headers come from read-headers!, which canonicalizes names and retains
;; occurrences. Validate before URL construction, body setup or mux dispatch.
(def (%valid-host-header-value? (v :- :string))
  => :boolean
  (let ((len (string-length v)))
    ;; Empty Host header is intentionally accepted (e.g. HTTP/1.1 without authority).
    (let loop ((i 0 :- :fixnum))
      (if (fx< i len)
        (let ((c (##char->integer (##string-ref v i))))
          (if (or (fx<= c 32) (fx>= c 127)
                  (fx= c 47) ; #\/
                  (fx= c 92) ; #\\
                  (fx= c 63) ; #\?
                  (fx= c 35) ; #\#
                  (fx= c 64)) ; #\@
            #f
            (loop (fx+ i 1))))
        #t))))

(def (validate-request-host! (proto   : :string)
                             (headers : :list))
  => :void
  (let loop ((rest headers :- :list) (seen? #f :- :boolean))
    => :void
    (if (pair? rest)
      (let ((k (caar rest)))
        (if (and (string? k) (string=? k "Host"))
          (if seen?
            (raise-malformed-host validate-request-host! "duplicate Host")
            (let ((v (cdar rest)))
              (unless (and (string? v) (%valid-host-header-value? v))
                (raise-malformed-host validate-request-host! "invalid Host header value" v))
              (loop (cdr rest) #t)))
          (loop (cdr rest) seen?)))
      (when (and (string=? proto "HTTP/1.1") (not seen?))
        (raise-malformed-host validate-request-host! "missing Host")))))

;; Read canonicalized fields before URL/body construction. Only decimal digits
;; are accepted: comma lists are rejected, not repaired. Separate occurrences
;; must agree numerically; generic arithmetic preserves arbitrarily large values.
;; Returns #f when absent, otherwise an exact nonnegative integer.
(def (request-content-length (headers : :list))
  => (Maybe :integer)
  (def (parse-length (value : :string))
    => :integer
    (let (end (string-length value))
      (when (fxzero? end)
        (raise-malformed-content-length request-content-length "empty Content-Length"))
      (if (fx<= end 15)
        ;; Up to 15 decimal digits (<= 10^15 - 1 < 2^50) stays strictly within fixnum range.
        (let loop ((index 0 :- :fixnum) (length 0 :- :fixnum))
          => :fixnum
          (if (fx= index end)
            length
            (let (digit (fx- (char->integer (string-ref value index)) 48))
              (unless (fx<= 0 digit 9)
                (raise-malformed-content-length request-content-length "nondecimal Content-Length"))
              (loop (fx1+ index) (fx+ (fx* length 10) digit)))))
        (begin
          (let loop ((index 0 :- :fixnum))
            (when (fx< index end)
              (let (digit (fx- (char->integer (string-ref value index)) 48))
                (unless (fx<= 0 digit 9)
                  (raise-malformed-content-length request-content-length "nondecimal Content-Length"))
                (loop (fx1+ index)))))
          (string->number value 10)))))
  (let loop ((rest headers :- :list) (length #f :? :integer))
    => (Maybe :integer)
    (if (pair? rest)
      (let ((k (caar rest)))
        (if (and (string? k) (string=? k "Content-Length"))
          (let (next (parse-length (cdar rest)))
            (when (and length (not (= length next)))
              (raise-malformed-content-length request-content-length "inconsistent Content-Length"))
            (loop (cdr rest) next))
          (loop (cdr rest) length)))
      length)))

;; Only a single chunked coding is supported. Conservatively reject all other
;; transfer-coding forms with 400/close, including lists and parameters. HTTP/1.0
;; forbids Transfer-Encoding; leave other versions to the existing 505 dispatch.
;; Headers are canonicalized and content-length has already been validated.
(def (request-chunked? (proto          : :string)
                      (headers        : :list)
                      (content-length :? :integer))
  => :boolean
  (let loop ((rest headers :- :list) (chunked? #f :- :boolean))
    => :boolean
    (if (pair? rest)
      (let ((k (caar rest)))
        (if (and (string? k) (string=? k "Transfer-Encoding"))
          (begin
            (when (or content-length chunked? (string=? proto "HTTP/1.0")
                      (not (string-ci=? (cdar rest) "chunked")))
              (raise-malformed-request-framing request-chunked? "conflicting or unsupported request framing"))
            (loop (cdr rest) #t))
          (loop (cdr rest) chunked?)))
      chunked?)))

(def %empty-u8vector '#u8())
(def %close-response-headers '(("Connection" . "close")))

;; RFC 9112 section 3.2.2: absolute-form starts with an RFC 3986 scheme
;; (`ALPHA *( ALPHA / DIGIT / "+" / "-" / "." ) "://"`) at index 0.
;; Origin-form targets such as `/login?next=https://example.com` are NOT absolute-form.
(def (%absolute-form-target? (target :- :string))
  => :boolean
  (let ((len (string-length target)))
    (and (fx>= len 4)
         (let ((c0 (char->integer (string-ref target 0))))
           (and (or (fx<= 65 c0 90) (fx<= 97 c0 122))
                (let loop ((i 1))
                  (and (fx< i len)
                       (let ((c (char->integer (string-ref target i))))
                         (cond
                          ((fx= c 58) ; #\:
                           (and (fx<= (fx+ i 3) len)
                                (char=? (string-ref target (fx+ i 1)) #\/)
                                (char=? (string-ref target (fx+ i 2)) #\/)))
                          ((or (fx<= 65 c 90) (fx<= 97 c 122) (fx<= 48 c 57)
                               (fx= c 43) (fx= c 45) (fx= c 46))
                           (loop (fx+ i 1)))
                          (else #f))))))))))

(def (new-request (method : :string)
                  (target : :string)
                  (proto  : :string)
                  (headers : :list)
                  (sock    : StreamSocket)
                  (reader  : BufferedReader)
                  (log     : Logger))
  => Request
  (let* ((content-length (request-content-length headers))
         (chunked? (request-chunked? proto headers content-length))
         (url
          (if (%absolute-form-target? target)
            (with-catch
             (lambda (e)
               (if (HTTPInputError? e)
                 (raise e)
                 (raise-malformed-request-line new-request "invalid absolute request target" target)))
             (lambda () (URL target)))
            (let ((local-addr (sock.address)))
              (URL-from-components
               (if (is-TLS? sock)
                 "https"
                 "http")
               (or (aget "Host" headers)
                   (to-string (InetAddress-net local-addr)))
               target
               local-addr))))
         (body-reader
          (cond
           (content-length
            ;; Zero-copy delimiter over the already-buffered connection reader
            ;; (avoids borrowing a redundant 32KB buffer-cache buffer per request).
            (reader.delimit content-length))
           (chunked?
            (open-buffered-reader
             (open-chunked-reader reader)))
           (else
            (open-memory-buffered-reader %empty-u8vector #f)))))
    (Request url proto method headers body-reader
             (sock.peer-address)
             log)))

(defstruct response-handler
  ((ctx              :- RequestContext)
   (acted            :- :symbol)
   (proto            :- :string)
   (method           :- :string)
   (request-headers  :- :list)
   (response-headers :- :list)
   (redirect         :- :procedure)
   (chunked          :- Writer)
   (compressed       :- Writer)
   (buffered         :- BufferedWriter))
  final: #t)

(def (new-response-handler (ctx      : RequestContext)
                           (url      : URL)
                           (headers  : :list)
                           (redirect : :procedure)
                           (method   : :string := "GET"))
  => ResponseHandler
  (ResponseHandler
   (response-handler ctx #f "HTTP/1.1" method headers
                     %close-response-headers
                     redirect #f #f #f)))

(def (response-handler-acted? (res : ResponseHandler))
  => :boolean
  (let ((obj (&interface-instance-object res)))
    (and (response-handler? obj)
         (using (self obj :- response-handler)
           (and self.acted #t)))))

(def (response-handler-check-act! (self : response-handler) (how : :symbol))
  => :void
  (when self.acted
    (raise-io-error response-handler-act! "already acted on output"
                    acted: self.acted requested: how)))

(def (response-handler-act! (self : response-handler) (how : :symbol))
  => :void
  (response-handler-check-act! self how)
  (set! self.acted how))

(def compress-threshold 4096)

(def (%bodiless-status-code? (code :- :fixnum))
  => :boolean
  (or (and (fx>= code 100) (fx< code 200))
      (fx= code 204)
      (fx= code 304)))

(def (%filter-managed-headers headers strip-framing? strip-encoding?)
  (let loop ((rest headers) (acc []))
    (if (pair? rest)
      (let* ((hdr (car rest))
             (name (car hdr)))
        (if (or (string-ci=? name "Connection")
                (and strip-framing?
                     (or (string-ci=? name "Transfer-Encoding")
                         (string-ci=? name "Content-Length")))
                (and strip-encoding?
                     (string-ci=? name "Content-Encoding")))
          (loop (cdr rest) acc)
          (loop (cdr rest) (cons hdr acc))))
      (reverse! acc))))

(def (%trim-ows (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let lp1 ((i start))
    (if (and (fx< i end)
             (let ((c (##string-ref s i))) (or (eq? c #\space) (eq? c #\tab))))
      (lp1 (fx+ i 1))
      (let lp2 ((j end))
        (if (and (fx> j i)
                 (let ((c (##string-ref s (fx- j 1)))) (or (eq? c #\space) (eq? c #\tab))))
          (lp2 (fx- j 1))
          (substring s i j))))))

;; RFC 9110 §12.5.3 case-insensitive Accept-Encoding selector respecting q=0.
(def (%select-accept-encoding headers)
  (let ((best #f)
        (best-q 0.0))
    (for-each
     (lambda (hdr)
       (when (and (string? (car hdr)) (string-ci=? (car hdr) "Accept-Encoding")
                  (string? (cdr hdr)))
         (let* ((val (cdr hdr))
                (len (string-length val)))
           (let part-loop ((pos 0))
             (when (fx<= pos len)
               (let* ((comma (let sc ((k pos))
                               (cond
                                ((fx>= k len) len)
                                ((eq? (##string-ref val k) #\,) k)
                                (else (sc (fx+ k 1))))))
                      (semi (let ss ((k pos))
                              (cond
                               ((fx>= k comma) #f)
                               ((eq? (##string-ref val k) #\;) k)
                               (else (ss (fx+ k 1))))))
                      (coding (%trim-ows val pos (or semi comma)))
                      (q (if (not semi)
                           1.0
                           (let ((pstr (%trim-ows val (fx+ semi 1) comma)))
                             (let ((eqi (string-index pstr #\=)))
                               (if (and eqi (string-ci=? (%trim-ows pstr 0 eqi) "q"))
                                 (let* ((qraw (%trim-ows pstr (fx+ eqi 1) (string-length pstr)))
                                        (qn (string->number qraw)))
                                   (if (and (real? qn) (>= qn 0) (<= qn 1))
                                     (exact->inexact qn)
                                     -1.0))
                                 1.0))))))
                 (when (> q 0.0)
                   (cond
                    ((string-ci=? coding "gzip")
                     (when (or (not best) (> q best-q) (and (= q best-q) (not (equal? best "gzip"))))
                       (set! best "gzip")
                       (set! best-q q)))
                    ((string-ci=? coding "deflate")
                     (when (or (not best) (> q best-q))
                       (set! best "deflate")
                       (set! best-q q)))))
                 (when (fx< comma len)
                   (part-loop (fx+ comma 1)))))))))
     headers)
    best))

(implement ResponseHandler response-handler
  (write!
   (lambda (self status headers body)
     (response-handler-act! self 'write!)
     (let* ((bodiless? (%bodiless-status-code? status.code))
            (head? (string-ci=? self.method "HEAD"))
            (body-length (if bodiless? 0 (u8vector-length body)))
            (compress-method
             (if (or bodiless? head? (fx<= body-length compress-threshold))
               #f
               (%select-accept-encoding self.request-headers)))
            (has-body? (fx> body-length 0))
            (filtered-headers (%filter-managed-headers headers (or bodiless? has-body?) has-body?)))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-headers! self.ctx.writer self.response-headers)
       (when has-body?
         (if compress-method
           (begin
             (write-header! self.ctx.writer
                            "Transfer-Encoding"
                            "chunked")
             (write-header! self.ctx.writer
                            "Content-Encoding"
                            compress-method))
           (begin
             (write-header! self.ctx.writer
                            "Content-Length"
                            (number->string body-length))
             (write-header! self.ctx.writer
                            "Content-Encoding"
                            "identity"))))
       (write-headers! self.ctx.writer filtered-headers)
       (write-newline! self.ctx.writer)
       (when (and has-body? (not head?))
         (if compress-method
           (let* ((chunked
                   (open-chunked-writer self.ctx.writer))
                  (compressed
                   (if (equal? compress-method "gzip")
                     (open-deflate-gz-writer chunked)
                     (open-deflate-writer chunked))))
             (unwind-protect
               (Writer-write compressed body)
               (unwind-protect
                 (Closer-close compressed)
                 (Closer-close chunked))))
           (self.ctx.writer.write body)))
       (self.ctx.writer.close))))
  (begin!
   (lambda (self status headers)
     (when (%bodiless-status-code? status.code)
       (raise-bad-argument response-handler "bodiless HTTP status cannot use chunked streaming" status.code))
     (response-handler-act! self 'begin!)
     (let* ((compress-method (%select-accept-encoding self.request-headers))
            (filtered-headers (%filter-managed-headers headers #t #t)))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-headers! self.ctx.writer self.response-headers)
       (write-header! self.ctx.writer
                      "Transfer-Encoding"
                      "chunked")
       (if compress-method
         (write-header! self.ctx.writer
                        "Content-Encoding"
                        compress-method)
         (write-header! self.ctx.writer
                        "Content-Encoding"
                        "identity"))
       (write-headers! self.ctx.writer filtered-headers)
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       (let ((chunked (open-chunked-writer self.ctx.writer)))
         (set! self.chunked chunked)
         (let ((compressed
                (cond
                 ((equal? compress-method "gzip")
                  (open-deflate-gz-writer chunked flush: #t))
                 ((equal? compress-method "deflate")
                  (open-deflate-writer chunked flush: #t))
                 (else #f))))
           (set! self.compressed compressed)
           (let ((bw (open-buffered-writer (or compressed chunked))))
             (set! self.buffered bw)
             bw))))))
  (redirect!
   (lambda (self url headers)
     (response-handler-check-act! self 'redirect!)
     (self.redirect url headers)))
  (upgrade!
   (lambda (self headers)
     (response-handler-act! self 'upgrade!)
     (using (status Switching-Protocols : Status)
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-header! self.ctx.writer "Connection" "upgrade")
       (write-headers! self.ctx.writer (%filter-managed-headers headers #f #f))
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       ;; Clear per-request HTTP deadlines so upgraded connections (WebSocket)
       ;; do not expire after request-timeout / response-timeout.
       (self.ctx.sock.set-input-timeout! !NoTimeout)
       (self.ctx.sock.set-output-timeout! !NoTimeout)
       self.ctx)))
  (proxy!
   (lambda (self)
     (response-handler-act! self 'proxy!)
     (self.ctx.sock.set-input-timeout! !NoTimeout)
     (self.ctx.sock.set-output-timeout! !NoTimeout)
     self.ctx)))

(implement Closer response-handler
  (close
   (lambda (self)
     ;; Close outermost buffered wrapper first so unflushed bytes flush and its
     ;; buffer-cache buffer is returned even if the handler returned without closing it.
     (unwind-protect
       (when self.buffered
         (using (bw self.buffered :- BufferedWriter)
           (set! self.buffered #f)
           (bw.close)))
       (unwind-protect
         (when self.compressed
           (using (c self.compressed :- Writer)
             (set! self.compressed #f)
             (c.close)))
         (unwind-protect
           (when self.chunked
             (using (ch self.chunked :- Writer)
               (set! self.chunked #f)
               (ch.close)))
           (self.ctx.writer.close)))))))
