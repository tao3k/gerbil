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
        :std/string/misc
        :std/string/stringer
        ../common/ioutil
        ../common/chunked
        ./interface
        ./status)
(export new-request
        new-response-handler
        request-persistent?
        response-persistent?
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
(def (validate-request-host! (proto   : :string)
                             (headers : (AList :string :string)))
  => :void
  (let loop ((rest headers :- (AList :string :string))
             (seen? #f     :- :boolean))
    => :void
    (if (pair? rest)
      (if (equal? (caar rest) "Host")
        (if seen?
          (raise-malformed-host validate-request-host! "duplicate Host")
          (loop (cdr rest) #t))
        (loop (cdr rest) seen?))
      (when (and (string=? proto "HTTP/1.1") (not seen?))
        (raise-malformed-host validate-request-host! "missing Host")))))

;; Read canonicalized fields before URL/body construction. Only decimal digits
;; are accepted: comma lists are rejected, not repaired. Separate occurrences
;; must agree numerically; generic arithmetic preserves arbitrarily large values.
;; Returns #f when absent, otherwise an exact nonnegative integer.
(def (request-content-length (headers : (AList :string :string)))
  => (Maybe :integer)
  (def (parse-length (value : :string))
    => :integer
    (let (end (string-length value))
      (when (fxzero? end)
        (raise-malformed-content-length request-content-length "empty Content-Length"))
      (let loop ((index 0 :- :fixnum) (length 0 :- :integer))
        => :integer
        (if (fx= index end)
          length
          (let (digit (fx- (char->integer (string-ref value index)) 48))
            (unless (fx<= 0 digit 9)
              (raise-malformed-content-length request-content-length "nondecimal Content-Length"))
            (loop (fx1+ index) (+ (* length 10) digit)))))))
  (let loop ((rest headers :- (AList :string :string))
             (length #f    :? :integer))
    => (Maybe :integer)
    (if (pair? rest)
      (if (equal? (caar rest) "Content-Length")
        (let (next (parse-length (cdar rest)))
          (when (and length (not (= length next)))
            (raise-malformed-content-length request-content-length "inconsistent Content-Length"))
          (loop (cdr rest) next))
        (loop (cdr rest) length))
      length)))

;; Only a single chunked coding is supported. Conservatively reject all other
;; transfer-coding forms with 400/close, including lists and parameters. HTTP/1.0
;; forbids Transfer-Encoding; leave other versions to the existing 505 dispatch.
;; Headers are canonicalized and content-length has already been validated.
(def (request-chunked? (proto          : :string)
                       (headers        :- (AList :string :string))
                       (content-length :? :integer))
  => :boolean
  (let loop ((rest headers :- (AList :string :string))
             (chunked? #f  :- :boolean))
    => :boolean
    (if (pair? rest)
      (if (equal? (caar rest) "Transfer-Encoding")
        (begin
          (when (or content-length chunked? (string=? proto "HTTP/1.0")
                    (not (string-ci=? (cdar rest) "chunked")))
            (raise-malformed-request-framing request-chunked? "conflicting or unsupported request framing"))
          (loop (cdr rest) #t))
        (loop (cdr rest) chunked?))
      chunked?)))

(def (new-request (method  : :string)
                  (target  : :string)
                  (proto   : :string)
                  (headers : (AList :string :string))
                  (sock    : StreamSocket)
                  (reader  : BufferedReader)
                  (log     : Logger)
                  (chunked-over-length? : :boolean := #f))
  => Request
  (validate-request-host! proto headers)
  (let* ((headers (if (and chunked-over-length?
                           (aget "Transfer-Encoding" headers)
                           (aget "Content-Length" headers))
                    ;; the chunks frame the body; the Content-Length is dropped
                    (filter (lambda (field) (not (equal? (car field) "Content-Length"))) headers)
                    headers))
         (content-length (__request-content-length headers))
         (chunked? (request-chunked? proto headers content-length))
         (url
          ;; absolute-form (a proxy's request); origin-form starts with "/", whatever its
          ;; query holds ("/?u=http://x/")
          (if (and (not (string-prefix? "/" target)) (string-contains target "://"))
            (URL target)
            (URL-from-components
             (if (is-TLS? sock)
               "https"
               "http")
             (or (aget "Host" headers)
                 (to-string (InetAddress-net (sock.address))))
             target
             (sock.address))))
         (body-reader
          (cond
           (content-length
            (reader.delimit content-length))
           (chunked?
            (open-buffered-reader
             (open-chunked-reader reader)))
           (else
            (open-buffered-reader '#u8())))))
    (Request url proto method headers body-reader
             (sock.peer-address)
             log)))

(defstruct response-handler
  ((ctx              :- RequestContext)
   (acted            :- (Maybe :symbol))
   (proto            :- :string)
   (request-headers  :- (AList :string :string))
   (persistent?      :- :boolean)
   (head?            :- :boolean)
   (redirect         :- (Fn (URL (AList :string :string)) :void))
   (chunked          :- (Maybe Writer))
   (compressed       :- (Maybe Writer))
   (status           :- :fixnum))
  final: #t)

(def (new-response-handler (ctx      : RequestContext)
                           (url      : URL)
                           (headers  : (AList :string :string))
                           (redirect : (Fn (URL (AList :string :string)) :void))
                           (persistent? : :boolean := #f)
                           (head? : :boolean := #f))
  => ResponseHandler
  (ResponseHandler
   (response-handler ctx #f "HTTP/1.1" headers
                     persistent? head?
                     redirect #f #f 0)))

;; Connection options may be repeated or comma-separated. Close takes precedence.
(def (request-persistent? (proto   : :string)
                          (headers : (AList :string :string)))
  => :boolean
  (let loop ((rest headers) (keep? (string=? proto "HTTP/1.1") :- :boolean)) => :boolean
    (cond
     ((memf (lambda (field) (equal? (car field) "Connection")) rest)
      => (lambda (fields)
           (let ((value (cdar fields)) (tail (cdr fields)))
             (cond
              ((string-ci=? value "close") #f)
              ((string-ci=? value "keep-alive") (loop tail #t))
              (else
               (let (tokens (map (lambda (token) (string-downcase (string-trim token)))
                                 (string-split value #\,)))
                 (and (not (member "close" tokens))
                      (loop tail (or keep? (and (member "keep-alive" tokens) #t))))))))))
     (else keep?))))

;; Used by the connection loop after the application handler returns.
(interface ResponsePersistence
  (persistent?) => :boolean)

(implement ResponsePersistence response-handler
  (persistent?
   (lambda (self)
     (and self.persistent? (memq self.acted '(write! begin!)) #t))))

(defcall-interface-method ResponsePersistence persistent?
  (response-persistent? response)
  :- :boolean)

;; Application response headers bypass the request parser's name normalization.
(def (response-close-header? (field : (Pair :string :string)))
  => :boolean
  (let (name (car field))
    (or (string-ci=? name "Content-Length")
        (string-ci=? name "Transfer-Encoding")
        (and (string-ci=? name "Connection")
             (ormap (lambda (token)
                      (string-ci=? (string-trim token) "close"))
                    (string-split (cdr field) #\,))))))

(def (write-connection! (self    : response-handler)
                        (headers : (AList :string :string)))
  (when (and self.persistent?
             (ormap response-close-header? headers))
    (set! self.persistent? #f))
  (write-header! self.ctx.writer "Connection"
                 (if self.persistent? "keep-alive" "close")))

(def (response-handler-check-act! (self : response-handler) (how : :symbol))
  => :void
  (when self.acted
    (raise-io-error response-handler-act! "already acted on output"
                    acted: self.acted requested: how)))

(def (response-handler-act! (self : response-handler) (how : :symbol) (code : :fixnum))
  => :void
  (response-handler-check-act! self how)
  (set! self.acted how)
  (set! self.status code))

(def compress-threshold 4096)

;; ResponseHandler checks caller-supplied headers before the first write.
(implement ResponseHandler response-handler
  (write!
   (lambda (self status headers body)
     (response-handler-act! self 'write! status.code)
     (let* ((body-length (u8vector-length body))
            (compress-method
             (cond
              ((fx<= body-length compress-threshold)
               #f)
              ((aget "Accept-Encoding" self.request-headers)
               => (lambda (accept-encoding)
                    (cond
                     ((string-contains accept-encoding "gzip")
                      "gzip")
                     ((string-contains accept-encoding "deflate")
                      "deflate")
                     (else #f))))
              (else #f))))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-connection! self headers)
       (when (and (fxzero? body-length) (fx>= status.code 200)
                  (not (memv status.code '(204 304))))
         (write-header! self.ctx.writer "Content-Length" "0"))
       (when (fx> body-length 0)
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
                            (number->string (u8vector-length body)))
             (write-header! self.ctx.writer
                            "Content-Encoding"
                            "identity"))))
     (__write-headers! self.ctx.writer headers)
     (write-newline! self.ctx.writer)
     (when (and (not self.head?) (fx> body-length 0))
       (if compress-method
         (let* ((chunked
                 (open-chunked-writer self.ctx.writer (not self.persistent?)))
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
     (if self.persistent? (self.ctx.writer.flush) (self.ctx.writer.close)))))
  (begin!
   (lambda (self status headers)
     (response-handler-act! self 'begin! status.code)
     (let* ((accept-encoding
             (aget "Accept-Encoding" self.request-headers))
            (compress-method
             (and accept-encoding
                  (cond
                   ((string-contains accept-encoding "gzip")
                    "gzip")
                   ((string-contains accept-encoding "deflate")
                    "deflate")
                   (else #f)))))
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-connection! self headers)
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
       (__write-headers! self.ctx.writer headers)
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       (let* ((chunked
               (open-chunked-writer self.ctx.writer (not self.persistent?)))
              (compressed
               (cond
                ((equal? compress-method "gzip")
                 (open-deflate-gz-writer chunked flush: #t))
                ((equal? compress-method "deflate")
                 (open-deflate-writer chunked flush: #t))
                (else #f))))
         (set! self.chunked chunked)
         (set! self.compressed compressed)
         (open-buffered-writer
          (or compressed chunked))))))
  (redirect!
   (lambda (self url headers)
     (response-handler-check-act! self 'redirect!)
     (self.redirect url headers)))
  (upgrade!
   (lambda (self headers)
     (set! self.persistent? #f)
     (response-handler-act! self 'upgrade! 101)
     (using (status Switching-Protocols : Status)
       (write-status-line! self.ctx.writer self.proto status.code status.text)
       (write-header! self.ctx.writer "Connection" "upgrade")
       (__write-headers! self.ctx.writer headers)
       (write-newline! self.ctx.writer)
       (self.ctx.writer.flush)
       self.ctx)))
  (proxy!
   (lambda (self)
     (set! self.persistent? #f)
     self.ctx))
  (status
   (lambda (self) self.status)))

(implement Closer response-handler
  (close
   (lambda (self)
     (when self.compressed
       (self.compressed.close))
     (when self.chunked
       (self.chunked.close))
     (unless self.persistent? (self.ctx.writer.close)))))
