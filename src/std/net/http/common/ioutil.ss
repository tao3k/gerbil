;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP io utilities
(export #t)
(import :std/error
        :std/io
        :std/io/bio/types
        :std/io/bio/buffer
        :std/io/bio/macros
        :std/io/bio/input
        :std/io/bio/output
        :std/iter
        :std/net/url)

(def max-status-line-length 256)
(def max-request-line-length 1024)
(def max-headers-length 32768)

(defrule (@int char)
  (@eval (char->integer char)))

;; Immutable 256-slot RFC 9110 section 5.6.2 tchar classification table:
;;   0 = invalid tchar
;;   1 = digit or non-hyphen token symbol (!#$%&'*+.^_`|~)
;;   2 = uppercase ASCII letter (A-Z)
;;   3 = lowercase ASCII letter (a-z)
;;   4 = hyphen '-' (valid tchar; triggers title-case upcase on next header char)
(def +http-tchar-table+
  (let ((v (make-vector 256 0)))
    (for-each (lambda (b) (vector-set! v b 1))
              '(33 35 36 37 38 39 42 43 46 94 95 96 124 126))
    (let loop ((b 48))
      (when (fx<= b 57)
        (vector-set! v b 1)
        (loop (fx+ b 1))))
    (let loop ((b 65))
      (when (fx<= b 90)
        (vector-set! v b 2)
        (loop (fx+ b 1))))
    (let loop ((b 97))
      (when (fx<= b 122)
        (vector-set! v b 3)
        (loop (fx+ b 1))))
    (vector-set! v 45 4)
    v))

(def (consume-newline! (reader : BufferedReader))
  (consume-next-token! reader (@int #\return))
  (consume-next-token! reader (@int #\newline)))

(def (consume-next-token! (reader : BufferedReader) (token : :fixnum))
  (let (next (reader.read-u8))
    (when (eof-object? next)
      (raise-premature-end-of-input consume-next-token!))
    (unless (eq? next token)
      (raise-io-error consume-next-token! "unexpected token"
                      token: next expected: token))))

(defsyntax-case write-char->u8 ()
  ((_ writer char)
   (with-identifier (writer.write-u8 #'writer #'writer ".write-u8")
     #'(writer.write-u8 (@int char)))))

(defrule (write-newline! writer)
  (begin
    (write-char->u8 writer #\return)
    (write-char->u8 writer #\newline)))

(defrule (write-space! writer)
  (write-char->u8 writer #\space))

(defrule (write-colon! writer)
  (write-char->u8 writer #\:))

;; Validate all characters fit in a single wire octet (0..255) before writing
;; under (not safe) so >U+00FF codepoints can never truncate to CRLF bytes.
(def (%check-wire-octets! where (str :- :string) (start :- :fixnum) (end :- :fixnum) (forbid-crlf? :- :boolean))
  => :void
  (let ()
    (declare (not safe))
    (let loop ((i start))
      (when (##fx< i end)
        (let ((c (##char->integer (##string-ref str i))))
          (when (or (##fx> c 255)
                    (and forbid-crlf? (or (##fx= c 13) (##fx= c 10))))
            (raise-bad-argument where
                                (if forbid-crlf?
                                  "HTTP wire string (octets 0..255 without CR/LF)"
                                  "HTTP wire string (octets 0..255)")
                                str c))
          (loop (##fx+ i 1))))))
  (void))

;; Direct basic-output-buffer ASCII bulk writer (zero per-byte interface dispatch,
;; preserves cached socket buffer size by chunking across drains).
(def (%bio-write-ascii-slice! (bio :- basic-output-buffer)
                              (str :- :string)
                              (start :- :fixnum)
                              (end :- :fixnum))
  => :void
  (%check-wire-octets! write-string! str start end #f)
  (let ()
    (declare (not safe))
    (let outer ((i start))
      (when (fx< i end)
        (let* ((buf bio.buf)
               (buflen (##u8vector-length buf))
               (whi bio.whi)
               (avail (fx- buflen whi)))
          (if (fx> avail 0)
            (let* ((rem (fx- end i))
                   (take (if (fx< rem avail) rem avail))
                   (stop (fx+ i take)))
              (let inner ((si i) (di whi))
                (when (fx< si stop)
                  (##u8vector-set! buf di (##char->integer (##string-ref str si)))
                  (inner (fx+ si 1) (fx+ di 1))))
              (__bio-output-advance! bio (fx+ whi take))
              (outer stop))
            (begin
              (__bio-output-buffer-drain! bio buf whi)
              (outer i)))))))
  (void))

(def (%bio-write-u8! (bio :- basic-output-buffer) (byte :- :fixnum))
  => :void
  (let ()
    (declare (not safe))
    (let again ()
      (let* ((buf bio.buf)
             (whi bio.whi))
        (if (fx< whi (##u8vector-length buf))
          (begin
            (##u8vector-set! buf whi byte)
            (__bio-output-advance! bio (fx+ whi 1)))
          (begin
            (__bio-output-buffer-drain! bio buf whi)
            (again))))))
  (void))

(def (%bio-write-string! (bio :- basic-output-buffer) (str :- :string))
  => :void
  (%bio-write-ascii-slice! bio str 0 (string-length str)))

;; Validate RFC 9110 section 5.1 non-empty ASCII token field-name via +http-tchar-table+.
(def (%check-header-name! where (str :- :string))
  => :void
  (let ((end (string-length str)))
    (when (fx= end 0)
      (raise-bad-argument where "non-empty HTTP header name (RFC 9110 token)" str))
    (let ()
      (declare (not safe))
      (let loop ((i 0))
        (when (##fx< i end)
          (let ((c (##char->integer (##string-ref str i))))
            (when (or (##fx> c 255)
                      (##fx= (##vector-ref +http-tchar-table+ c) 0))
              (raise-bad-argument where "HTTP header name (RFC 9110 token)" str c))
            (loop (##fx+ i 1)))))))
  (void))

;; Validate RFC 9110 section 5.5 field-value / reason-phrase octets:
;; allows empty string, HTAB (0x09), SP (0x20), VCHAR (0x21..0x7e), obs-text (0x80..0xff);
;; rejects NUL, other CTLs (0x00..0x08, 0x0a..0x1f), DEL (0x7f), and >U+00FF.
(def (%check-header-value! where (str :- :string))
  => :void
  (let ((end (string-length str)))
    (let ()
      (declare (not safe))
      (let loop ((i 0))
        (when (##fx< i end)
          (let ((c (##char->integer (##string-ref str i))))
            (when (or (##fx> c 255)
                      (##fx= c 127)
                      (and (##fx< c 32) (##not (##fx= c 9))))
              (raise-bad-argument where "HTTP header value (octets without CTL/NUL/DEL)" str c))
            (loop (##fx+ i 1)))))))
  (void))

(def (%bio-write-header! (bio :- basic-output-buffer)
                         (head :- :string)
                         (value :- :string))
  => :void
  (let ((hlen (string-length head))
        (vlen (string-length value)))
    (%check-header-name! write-header! head)
    (%check-header-value! write-header! value)
    (let ()
      (declare (not safe))
      (let* ((total (fx+ hlen vlen 4))
             (buf bio.buf)
             (whi bio.whi))
        (if (fx<= (fx+ whi total) (##u8vector-length buf))
          (let ()
            (let loop-h ((i 0) (j whi))
              (when (fx< i hlen)
                (##u8vector-set! buf j (##char->integer (##string-ref head i)))
                (loop-h (fx+ i 1) (fx+ j 1))))
            (let ((j0 (fx+ whi hlen)))
              (##u8vector-set! buf j0 58)          ;; #\:
              (##u8vector-set! buf (fx+ j0 1) 32)  ;; #\space
              (let ((jv (fx+ j0 2)))
                (let loop-v ((i 0) (j jv))
                  (when (fx< i vlen)
                    (##u8vector-set! buf j (##char->integer (##string-ref value i)))
                    (loop-v (fx+ i 1) (fx+ j 1))))
                (let ((je (fx+ jv vlen)))
                  (##u8vector-set! buf je 13)          ;; #\return
                  (##u8vector-set! buf (fx+ je 1) 10)  ;; #\newline
                  (__bio-output-advance! bio (fx+ je 2))))))
          (begin
            (%bio-write-ascii-slice! bio head 0 hlen)
            (%bio-write-u8! bio 58)
            (%bio-write-u8! bio 32)
            (%bio-write-ascii-slice! bio value 0 vlen)
            (%bio-write-u8! bio 13)
            (%bio-write-u8! bio 10))))))
  (void))

(def (%check-request-line-token! where (str :- :string) (label :- :string) (allow-empty? :- :boolean := #f))
  => :void
  (let ((end (string-length str)))
    (when (and (not allow-empty?) (fx= end 0))
      (raise-bad-argument where label str))
    (let ()
      (declare (not safe))
      (let loop ((i 0))
        (when (##fx< i end)
          (let ((c (##char->integer (##string-ref str i))))
            (when (or (##fx< c 33) (##fx>= c 127))
              (raise-bad-argument where label str c))
            (loop (##fx+ i 1)))))))
  (void))

(def (write-string! (writer : BufferedWriter)
                    (str    : :string))
  => :void
  (if (is-output-buffer-instance? writer)
    (using (bio (&interface-instance-object writer) :- basic-output-buffer)
      (__check-buffer-open! write-string! bio)
      (%bio-write-string! bio str))
    (let ((len (string-length str)))
      (%check-wire-octets! write-string! str 0 len #f)
      (for (i (in-range 0 len))
        (let* ((char (##string-ref str i))
               (int  (##char->integer char)))
          (writer.write-u8 int)))))
  (void))

(def (write-request-line! (writer : BufferedWriter)
                          (url    : URL)
                          (method : :string)
                          (proto  : :string := "HTTP/1.1"))
  => :void
  (%check-request-line-token! write-request-line! method "HTTP request method (printable ASCII without SP/CTL)")
  (%check-request-line-token! write-request-line! url.path "HTTP request target path (printable ASCII without SP/CTL)")
  (when url.query
    (%check-request-line-token! write-request-line! url.query "HTTP request query (printable ASCII without SP/CTL)" #t))
  (%check-request-line-token! write-request-line! proto "HTTP request protocol (printable ASCII without SP/CTL)")
  (if (is-output-buffer-instance? writer)
    (using (bio (&interface-instance-object writer) :- basic-output-buffer)
      (__check-buffer-open! write-request-line! bio)
      (%bio-write-string! bio method)
      (%bio-write-u8! bio 32)
      (%bio-write-string! bio url.path)
      (when url.query
        (%bio-write-u8! bio 63)
        (%bio-write-string! bio url.query))
      (%bio-write-u8! bio 32)
      (%bio-write-string! bio proto)
      (%bio-write-u8! bio 13)
      (%bio-write-u8! bio 10))
    (begin
      (write-string! writer method)
      (write-space! writer)
      (write-string! writer url.path)
      (when url.query
        (writer.write-u8 (@int #\?))
        (write-string! writer url.query))
      (write-space! writer)
      (write-string! writer proto)
      (write-newline! writer)))
  (void))

;; Protocol errors are distinct from EOF, limits and transport failures.
(deferror-class (HTTPInputError IOError) ())
(deferror-class (MalformedRequestLine HTTPInputError) ())
(defraise/context (raise-malformed-request-line where message irritants ...)
  (MalformedRequestLine message irritants: [irritants ...]))

;; Pure read-only string hash table (zero gc-table lock/rehash mutation on reads).
(def standard-methods
  (let ((ht (make-hash-table-string size: 16)))
    (for-each (lambda (m) (hash-put! ht m #t))
              '("GET" "HEAD" "POST" "PUT" "DELETE"
                "CONNECT" "OPTIONS" "TRACE" "PATCH"))
    ht))

;; RFC 9112 section 3: token SP nonempty-target SP HTTP/DIGIT.DIGIT.
;; Version support is decided by the server after syntactic validation.
(def (read-request-line! (reader : BufferedReader)
                         (count  : :box))
  => :values ; method target proto
  (let* ((line (read-line! reader count))
         (len  (string-length line))
         (sp1  (string-index line #\space))
         (sp2  (and sp1 (fx> sp1 0)
                    (string-index line #\space (fx1+ sp1)))))
    (unless (and sp2
                 (fx> sp2 (fx1+ sp1))
                 (fx= (fx- len (fx1+ sp2)) 8)
                 (not (string-index line #\space (fx1+ sp2))))
      (raise-malformed-request-line read-request-line! "invalid request line" line))
    (let ((method (substring line 0 sp1))
          (target (substring line (fx1+ sp1) sp2))
          (proto  (substring line (fx1+ sp2) len)))
      (let ((method-length (string-length method))
            (target-length (string-length target)))
        (unless
            (and (or (hash-get standard-methods method)
                     (let ()
                       (declare (not safe))
                       (let loop ((i 0 :- :fixnum))
                         => :boolean
                         (or (fx= i method-length)
                             (let ((byte (##char->integer (##string-ref method i))))
                               (and (fx< byte 256)
                                    (fx> (##vector-ref +http-tchar-table+ byte) 0)
                                    (loop (fx1+ i))))))))
                 (let ()
                   (declare (not safe))
                   (let loop ((i 0 :- :fixnum))
                     => :boolean
                     (or (fx= i target-length)
                         (let ((byte (##char->integer (##string-ref target i))))
                           (and (fx< 32 byte 127)
                                (loop (fx1+ i)))))))
                 (string-prefix? "HTTP/" proto)
                 (char<=? #\0 (string-ref proto 5) #\9)
                 (char=? (string-ref proto 6) #\.)
                 (char<=? #\0 (string-ref proto 7) #\9))
          (raise-malformed-request-line read-request-line! "invalid request line" line))
        (values method target proto)))))

(def (write-status-line! (writer : BufferedWriter)
                         (proto  : :string)
                         (status : :fixnum)
                         (text   : :string))
  => :void
  (%check-request-line-token! write-status-line! proto "HTTP response protocol (printable ASCII without SP/CTL)")
  (unless (fx<= 100 status 999)
    (raise-bad-argument write-status-line! "HTTP status code (100..999)" status))
  (%check-header-value! write-status-line! text)
  (if (is-output-buffer-instance? writer)
    (using (bio (&interface-instance-object writer) :- basic-output-buffer)
      (__check-buffer-open! write-status-line! bio)
      (if (fx<= 100 status 999)
        (let ()
          (declare (not safe))
          (let* ((plen (##string-length proto))
                 (tlen (##string-length text))
                 (total (fx+ plen tlen 7))
                 (buf bio.buf)
                 (whi bio.whi))
            (if (fx<= (fx+ whi total) (##u8vector-length buf))
              (let ((d0 (fxquotient status 100))
                    (rem (fxmodulo status 100)))
                (let loop-p ((i 0) (j whi))
                  (when (fx< i plen)
                    (##u8vector-set! buf j (##char->integer (##string-ref proto i)))
                    (loop-p (fx+ i 1) (fx+ j 1))))
                (let ((j0 (fx+ whi plen)))
                  (##u8vector-set! buf j0 32)
                  (##u8vector-set! buf (fx+ j0 1) (fx+ 48 d0))
                  (##u8vector-set! buf (fx+ j0 2) (fx+ 48 (fxquotient rem 10)))
                  (##u8vector-set! buf (fx+ j0 3) (fx+ 48 (fxmodulo rem 10)))
                  (##u8vector-set! buf (fx+ j0 4) 32)
                  (let ((jt (fx+ j0 5)))
                    (let loop-t ((i 0) (j jt))
                      (when (fx< i tlen)
                        (##u8vector-set! buf j (##char->integer (##string-ref text i)))
                        (loop-t (fx+ i 1) (fx+ j 1))))
                    (let ((je (fx+ jt tlen)))
                      (##u8vector-set! buf je 13)
                      (##u8vector-set! buf (fx+ je 1) 10)
                      (__bio-output-advance! bio (fx+ je 2))))))
              (begin
                (%bio-write-ascii-slice! bio proto 0 plen)
                (%bio-write-u8! bio 32)
                (let ((d0 (fxquotient status 100))
                      (rem (fxmodulo status 100)))
                  (%bio-write-u8! bio (fx+ 48 d0))
                  (%bio-write-u8! bio (fx+ 48 (fxquotient rem 10)))
                  (%bio-write-u8! bio (fx+ 48 (fxmodulo rem 10))))
                (%bio-write-u8! bio 32)
                (%bio-write-ascii-slice! bio text 0 tlen)
                (%bio-write-u8! bio 13)
                (%bio-write-u8! bio 10)))))
        (begin
          (%bio-write-string! bio proto)
          (%bio-write-u8! bio 32)
          (%bio-write-string! bio (number->string status))
          (%bio-write-u8! bio 32)
          (%bio-write-string! bio text)
          (%bio-write-u8! bio 13)
          (%bio-write-u8! bio 10))))
    (begin
      (write-string! writer proto)
      (write-space! writer)
      (write-string! writer (number->string status))
      (write-space! writer)
      (write-string! writer text)
      (write-newline! writer)))
  (void))

;; RFC 9112 section 4: HTTP-version SP status-code [ SP [ reason-phrase ] ]
(def (read-status-line! (reader : BufferedReader)
                        (count  : :box))
  => :values
  (let* ((line (read-line! reader count))
         (len  (string-length line)))
    (unless (and (fx>= len 12)
                 (string-prefix? "HTTP/" line)
                 (char<=? #\0 (string-ref line 5) #\9)
                 (char=? (string-ref line 6) #\.)
                 (char<=? #\0 (string-ref line 7) #\9)
                 (char=? (string-ref line 8) #\space)
                 (or (fx= len 12)
                     (char=? (string-ref line 12) #\space)))
      (raise-io-error read-status-line! "malformed status line" line: line))
    (let ((d0 (fx- (char->integer (string-ref line 9)) 48))
          (d1 (fx- (char->integer (string-ref line 10)) 48))
          (d2 (fx- (char->integer (string-ref line 11)) 48)))
      (unless (and (fx<= 0 d0 9) (fx<= 0 d1 9) (fx<= 0 d2 9))
        (raise-io-error read-status-line! "invalid status code" line: line))
      (values (fx+ (fx* d0 100) (fx* d1 10) d2) line))))

;; Head line-ending syntax errors are distinct from EOF, limits and transport failures.
(deferror-class (MalformedLineEnding HTTPInputError) ())
(defraise/context (raise-malformed-line-ending where message irritants ...)
  (MalformedLineEnding message irritants: [irritants ...]))

;; A CR can end a head line only when followed by LF, even across reader fills.
(def (consume-line-feed! (reader : BufferedReader))
  => :void
  (let (next (reader.read-u8))
    (when (eof-object? next)
      (raise-premature-end-of-input consume-line-feed!))
    (unless (eq? next (@int #\newline))
      (raise-malformed-line-ending consume-line-feed! "expected LF after CR" next))))

;; Copy raw ISO-8859-1 bytes buf[start..end) directly into a newly allocated string.
(def (%u8slice->string (buf :- :u8vector) (start :- :fixnum) (end :- :fixnum))
  => :string
  (let ()
    (declare (not safe))
    (let* ((len (fx- end start))
           (s (##make-string len)))
      (let loop ((si start) (di 0))
        (when (fx< si end)
          (##string-set! s di (##integer->char (##u8vector-ref buf si)))
          (loop (fx+ si 1) (fx+ di 1))))
      s)))

;; Concatenate a reversed list of string chunks, copying exactly `out-len` chars.
(def (%concat-reversed-chunks (chunks :- :list) (out-len :- :fixnum))
  => :string
  (let ()
    (declare (not safe))
    (if (fx= out-len 0)
      ""
      (let ((out (##make-string out-len))
            (ordered (reverse! chunks)))
        (let outer ((rest ordered) (pos 0))
          (when (and (pair? rest) (fx< pos out-len))
            (let* ((chunk (:- (car rest) :string))
                   (clen (##string-length chunk))
                   (rem (fx- out-len pos))
                   (take (if (fx< clen rem) clen rem)))
              (let inner ((si 0) (di pos))
                (when (fx< si take)
                  (##string-set! out di (##string-ref chunk si))
                  (inner (fx+ si 1) (fx+ di 1))))
              (outer (cdr rest) (fx+ pos take)))))
        out))))

;; Copy and title-case canonicalize a validated header-name slice buf[start..end).
(def (%copy-canonical-header-name (buf :- :u8vector)
                                  (start :- :fixnum)
                                  (end :- :fixnum)
                                  (upcase? :- :boolean))
  => :values
  (let ()
    (declare (not safe))
    (let* ((len (fx- end start))
           (s (##make-string len)))
      (let loop ((si start) (di 0) (up? upcase?))
        (if (fx< si end)
          (let* ((b (##u8vector-ref buf si))
                 (cls (##vector-ref +http-tchar-table+ b)))
            (cond
             ((fx= cls 4) ;; #\-
              (##string-set! s di #\-)
              (loop (fx+ si 1) (fx+ di 1) #t))
             ((fx= cls 3) ;; a-z
              (##string-set! s di (##integer->char (if up? (fx- b 32) b)))
              (loop (fx+ si 1) (fx+ di 1) #f))
             ((fx= cls 2) ;; A-Z
              (##string-set! s di (##integer->char (if up? b (fx+ b 32))))
              (loop (fx+ si 1) (fx+ di 1) #f))
             (else
              (##string-set! s di (##integer->char b))
              (loop (fx+ si 1) (fx+ di 1) #f))))
          (values s up?))))))

(def (%bio-read-line! (bio :- basic-input-buffer)
                      (reader :- BufferedReader)
                      (count :- :box))
  => :string
  (let outer ((chunks [] :- :list) (total 0 :- :fixnum) (rem (:- (unbox count) :fixnum) :- :fixnum))
    => :string
    (let ((rlo bio.rlo)
          (rhi bio.rhi)
          (buf bio.buf))
      (if (fx= rlo rhi)
        (let ((got (__bio-input-buffer-fill! bio buf 0 0)))
          (if (fx> got 0)
            (outer chunks total rem)
            (begin
              (set! (box count) rem)
              (raise-premature-end-of-input read-status-line!))))
        (let scan ((i rlo :- :fixnum) (c rem :- :fixnum))
          => :string
          (if (fx< i rhi)
            (if (fx<= c 0)
              (begin
                (__bio-input-advance! bio (fx+ i 1) rhi)
                (set! (box count) c)
                (raise-io-error read-line! "maximum length exceeded"))
              (let ((b (let () (declare (not safe)) (##u8vector-ref buf i))))
                (cond
                 ((fx= b 13) ;; #\return
                  (let* ((last-str (%u8slice->string buf rlo i))
                         (res (if (null? chunks)
                                last-str
                                (%concat-reversed-chunks (cons last-str chunks)
                                                         (fx+ total (fx- i rlo))))))
                    (set! (box count) c)
                    (if (fx< (fx+ i 1) rhi)
                      (let ((lf (let () (declare (not safe)) (##u8vector-ref buf (fx+ i 1)))))
                        (__bio-input-advance! bio (fx+ i 2) rhi)
                        (unless (fx= lf 10)
                          (raise-malformed-line-ending consume-line-feed! "expected LF after CR" lf))
                        res)
                      (begin
                        (__bio-input-advance! bio (fx+ i 1) rhi)
                        (consume-line-feed! reader)
                        res))))
                 ((fx= b 10) ;; #\newline
                  (__bio-input-advance! bio (fx+ i 1) rhi)
                  (set! (box count) c)
                  (raise-malformed-line-ending read-line! "LF without CR"))
                 (else
                  (scan (fx+ i 1) (fx- c 1))))))
            ;; Line continues across next refill boundary.
            (let ((piece (%u8slice->string buf rlo rhi)))
              (__bio-input-consume! bio)
              (outer (cons piece chunks) (fx+ total (fx- rhi rlo)) c))))))))

(def (read-line! (reader : BufferedReader) (count : :box))
  => :string
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (__check-buffer-open! read-line! bio)
      (%bio-read-line! bio reader count))
    (let loop ((chars [] :- :list))
      => :string
      (let (next (reader.read-u8))
        (cond
         ((eof-object? next)
          (raise-premature-end-of-input read-status-line!))
         ((fx<= (unbox count) 0)
          (raise-io-error read-line! "maximum length exceeded"))
         ((eq? next (@int #\return))
          (consume-line-feed! reader)
          (list->string (reverse! chars)))
         ((eq? next (@int #\newline))
          (raise-malformed-line-ending read-line! "LF without CR"))
         (else
          (set! (box count)
            (fx1- (unbox count)))
          (loop (cons (integer->char next)
                      chars))))))))

(def (read-headers! (reader : BufferedReader) (count : :box))
  => :list
  (let loop ((result [] :- :list))
    => :list
    (let (next (read-header! reader count))
      (if next
        (loop (cons next result))
        (reverse! result)))))

;; Distinguish invalid field names from transport failures at the server's head boundary.
(deferror-class (MalformedHeaderName HTTPInputError) ())
(defraise/context (raise-malformed-header-name where message irritants ...)
  (MalformedHeaderName message irritants: [irritants ...]))

;; Invalid field-value octets are protocol errors, not reader failures.
(deferror-class (MalformedHeaderValue HTTPInputError) ())
(defraise/context (raise-malformed-header-value where message irritants ...)
  (MalformedHeaderValue message irritants: [irritants ...]))

;; Direct basic-input-buffer value scan: zero per-byte cons cells, trims leading
;; and trailing SP/HTAB across arbitrary refill boundaries while preserving exact
;; RFC 9110 section 5.5 validation and size-budget accounting.
(def (%bio-read-header-value! (bio :- basic-input-buffer)
                              (reader :- BufferedReader)
                              (count :- :box)
                              (rem :- :fixnum)
                              (pos :- :fixnum)
                              (rhi :- :fixnum)
                              (buf :- :u8vector))
  => :string
  (let outer ((val-chunks [] :- :list)
              (total-len 0 :- :fixnum)
              (trimmed-len 0 :- :fixnum)
              (seen-non-ows? #f :- :boolean)
              (c rem :- :fixnum)
              (cur-pos pos :- :fixnum)
              (cur-rhi rhi :- :fixnum)
              (cur-buf buf :- :u8vector))
    => :string
    (if (fx= cur-pos cur-rhi)
      (begin
        (__bio-input-consume! bio)
        (let* ((nbuf bio.buf)
               (got (__bio-input-buffer-fill! bio nbuf 0 0)))
          (if (fx> got 0)
            (outer val-chunks total-len trimmed-len seen-non-ows? c bio.rlo bio.rhi bio.buf)
            (begin
              (set! (box count) c)
              (raise-premature-end-of-input read-header!)))))
      (let scan ((j cur-pos :- :fixnum)
                 (c c :- :fixnum)
                 (vstart (if seen-non-ows? cur-pos -1) :- :fixnum)
                 (vend -1 :- :fixnum))
        => :string
        (if (fx< j cur-rhi)
          (if (fx<= c 0)
            (begin
              (__bio-input-advance! bio (fx+ j 1) cur-rhi)
              (set! (box count) c)
              (raise-io-error read-line! "maximum length exceeded"))
            (let ((b (let () (declare (not safe)) (##u8vector-ref cur-buf j))))
              (cond
               ((fx= b 13) ;; #\return
                (let ((val
                       (if (null? val-chunks)
                         (if (fx< vstart 0)
                           ""
                           (%u8slice->string cur-buf vstart vend))
                         (let* ((final-trimmed
                                 (if (fx>= vend 0)
                                   (fx+ total-len (fx- vend cur-pos))
                                   trimmed-len))
                                (final-chunks
                                 (if (fx>= vend 0)
                                   (cons (%u8slice->string cur-buf cur-pos vend) val-chunks)
                                   val-chunks)))
                           (%concat-reversed-chunks final-chunks final-trimmed)))))
                  (set! (box count) c)
                  (if (fx< (fx+ j 1) cur-rhi)
                    (let ((lf (let () (declare (not safe)) (##u8vector-ref cur-buf (fx+ j 1)))))
                      (__bio-input-advance! bio (fx+ j 2) cur-rhi)
                      (unless (fx= lf 10)
                        (raise-malformed-line-ending consume-line-feed! "expected LF after CR" lf))
                      val)
                    (begin
                      (__bio-input-advance! bio (fx+ j 1) cur-rhi)
                      (consume-line-feed! reader)
                      val))))
               ((fx= b 10) ;; #\newline
                (__bio-input-advance! bio (fx+ j 1) cur-rhi)
                (set! (box count) c)
                (raise-malformed-line-ending read-header! "LF without CR"))
               ((or (fx= b 32) (fx= b 9)) ;; SP or HTAB
                (scan (fx+ j 1) (fx- c 1) vstart vend))
               ((and (fx>= b 32) (not (fx= b 127)))
                (scan (fx+ j 1) (fx- c 1) (if (fx< vstart 0) j vstart) (fx+ j 1)))
               (else
                (__bio-input-advance! bio (fx+ j 1) cur-rhi)
                (set! (box count) (fx- c 1))
                (raise-malformed-header-value read-header! "invalid header value" b)))))
          ;; Value continues across refill boundary.
          (if (fx< vstart 0)
            ;; Entire chunk was leading OWS; discard and refill.
            (begin
              (__bio-input-consume! bio)
              (let* ((nbuf bio.buf)
                     (got (__bio-input-buffer-fill! bio nbuf 0 0)))
                (if (fx> got 0)
                  (outer val-chunks total-len trimmed-len #f c bio.rlo bio.rhi bio.buf)
                  (begin
                    (set! (box count) c)
                    (raise-premature-end-of-input read-header!)))))
            (let* ((piece (%u8slice->string cur-buf vstart cur-rhi))
                   (plen (fx- cur-rhi vstart))
                   (new-trimmed (if (fx>= vend 0)
                                  (fx+ total-len (fx- vend vstart))
                                  trimmed-len))
                   (new-total (fx+ total-len plen)))
              (__bio-input-consume! bio)
              (let* ((nbuf bio.buf)
                     (got (__bio-input-buffer-fill! bio nbuf 0 0)))
                (if (fx> got 0)
                  (outer (cons piece val-chunks) new-total new-trimmed #t c bio.rlo bio.rhi bio.buf)
                  (begin
                    (set! (box count) c)
                    (raise-premature-end-of-input read-header!)))))))))))

(def (%bio-read-header! (bio :- basic-input-buffer)
                        (reader :- BufferedReader)
                        (count :- :box))
  => (Maybe :pair)
  (let outer ((name-chunks [] :- :list)
              (name-total 0 :- :fixnum)
              (upcase? #t :- :boolean)
              (rem (:- (unbox count) :fixnum) :- :fixnum))
    => (Maybe :pair)
    (let ((rlo bio.rlo)
          (rhi bio.rhi)
          (buf bio.buf))
      (if (fx= rlo rhi)
        (let ((got (__bio-input-buffer-fill! bio buf 0 0)))
          (if (fx> got 0)
            (outer name-chunks name-total upcase? rem)
            (begin
              (set! (box count) rem)
              (raise-premature-end-of-input read-header!))))
        (let scan ((i rlo :- :fixnum) (c rem :- :fixnum))
          => (Maybe :pair)
          (if (fx< i rhi)
            (if (fx<= c 0)
              (begin
                (__bio-input-advance! bio (fx+ i 1) rhi)
                (set! (box count) c)
                (raise-io-error read-line! "maximum length exceeded"))
              (let ((b (let () (declare (not safe)) (##u8vector-ref buf i))))
                (cond
                 ((fx= b 58) ;; #\:
                  (let ((c1 (fx- c 1)))
                    (if (and (fx= i rlo) (null? name-chunks))
                      (begin
                        (__bio-input-advance! bio (fx+ i 1) rhi)
                        (set! (box count) c1)
                        (raise-malformed-header-name read-header! "empty header name"))
                      (let*-values
                          (((last-piece _up) (%copy-canonical-header-name buf rlo i upcase?))
                           ((key) (if (null? name-chunks)
                                    last-piece
                                    (%concat-reversed-chunks (cons last-piece name-chunks)
                                                             (fx+ name-total (fx- i rlo)))))
                           ((val) (%bio-read-header-value! bio reader count c1 (fx+ i 1) rhi buf)))
                        (cons key val)))))
                 ((fx= b 13) ;; #\return
                  (let ((c2 (fx- c 2)))
                    (set! (box count) c2)
                    (if (and (fx= i rlo) (null? name-chunks))
                      (if (fx< (fx+ i 1) rhi)
                        (let ((lf (let () (declare (not safe)) (##u8vector-ref buf (fx+ i 1)))))
                          (__bio-input-advance! bio (fx+ i 2) rhi)
                          (unless (fx= lf 10)
                            (raise-malformed-line-ending consume-line-feed! "expected LF after CR" lf))
                          #f)
                        (begin
                          (__bio-input-advance! bio (fx+ i 1) rhi)
                          (consume-line-feed! reader)
                          #f))
                      (begin
                        (__bio-input-advance! bio (fx+ i 1) rhi)
                        (raise-malformed-header-name read-header! "incomplete header name")))))
                 ((fx> (let () (declare (not safe)) (##vector-ref +http-tchar-table+ b)) 0)
                  (scan (fx+ i 1) (fx- c 1)))
                 (else
                  (__bio-input-advance! bio (fx+ i 1) rhi)
                  (set! (box count) c)
                  (raise-malformed-header-name read-header! "invalid header name" b)))))
            ;; Header name spans refill boundary.
            (let-values (((piece next-up?) (%copy-canonical-header-name buf rlo rhi upcase?)))
              (__bio-input-consume! bio)
              (outer (cons piece name-chunks) (fx+ name-total (fx- rhi rlo)) next-up? c))))))))

;; Preserve field order and occurrences; canonicalize names for shared client/server lookup.
;; Only leading/trailing SP and HTAB are optional whitespace (RFC 9110 section 5.5).
(def (read-header! (reader : BufferedReader)
                   (count  : :box))
  => (Maybe :pair)
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (__check-buffer-open! read-header! bio)
      (%bio-read-header! bio reader count))
    (let loop ((chars [] :- :list)
               (upcase? #t :- :boolean))
      => (Maybe :pair)
      (let (next (reader.read-u8))
        (cond
         ((eof-object? next)
          (raise-premature-end-of-input read-header!))
         ((fx<= (unbox count) 0)
          (raise-io-error read-line! "maximum length exceeded"))
         ((eq? next (@int #\return))
          (set! (box count)
            (fx- (unbox count) 2))
          (if (null? chars)
            (begin
              (consume-line-feed! reader)
              #f)
            (raise-malformed-header-name read-header! "incomplete header name")))
         ((eq? next (@int #\:))
          (set! (box count)
            (fx- (unbox count) 1))
          (if (null? chars)
            (raise-malformed-header-name read-header! "empty header name")
            (let* ((key (list->string (reverse! chars)))
                   (val
                    (let read-value ((chars [] :- :list) (content [] :- :list))
                      => :string
                      (let (next (reader.read-u8))
                        (cond
                         ((eof-object? next)
                          (raise-premature-end-of-input read-header!))
                         ((fx<= (unbox count) 0)
                          (raise-io-error read-line! "maximum length exceeded"))
                         ((eq? next (@int #\return))
                          (consume-line-feed! reader)
                          (list->string (reverse! content)))
                         ((eq? next (@int #\newline))
                          (raise-malformed-line-ending read-header! "LF without CR"))
                         (else
                          (set! (box count) (fx1- (unbox count)))
                          (cond
                           ((or (eq? next (@int #\space)) (eq? next (@int #\tab)))
                            ;; Skip leading whitespace; retain interior whitespace but
                            ;; keep the final value rooted at its last non-whitespace byte.
                            (read-value (if (null? chars) chars (cons (integer->char next) chars))
                                        content))
                           ((and (fx>= next 32) (not (fx= next 127)))
                            (let (chars (cons (integer->char next) chars))
                              (read-value chars chars)))
                           (else
                            (raise-malformed-header-value read-header! "invalid header value" next)))))))))
              (cons key val))))
         (else
          ;; RFC 9110 section 5.1: field-name is a nonempty ASCII token.
          (let ((cls (if (and (fx>= next 0) (fx< next 256))
                       (let () (declare (not safe)) (##vector-ref +http-tchar-table+ next))
                       0)))
            (when (fx= cls 0)
              (raise-malformed-header-name read-header! "invalid header name" next))
            (set! (box count)
              (fx- (unbox count) 1))
            (cond
             ((fx= cls 4)
              (loop (cons #\- chars) #t))
             ((and upcase? (fx= cls 3))
              (loop (cons (##integer->char (fx- next 32)) chars) #f))
             ((and (not upcase?) (fx= cls 2))
              (loop (cons (##integer->char (fx+ next 32)) chars) #f))
             (else
              (loop (cons (##integer->char next) chars) #f))))))))))

(def (write-headers! (writer : BufferedWriter) (headers : :list))
  => :void
  (if (is-output-buffer-instance? writer)
    (using (bio (&interface-instance-object writer) :- basic-output-buffer)
      (__check-buffer-open! write-headers! bio)
      (for ([k . v] (in-list headers))
        (%bio-write-header! bio (: k :string) (: v :string))))
    (for ([k . v] (in-list headers))
      (write-header! writer
                     (: k :string)
                     (: v :string))))
  (void))

(def (write-header! (writer : BufferedWriter)
                    (head   : :string)
                    (value  : :string))
  => :void
  (if (is-output-buffer-instance? writer)
    (using (bio (&interface-instance-object writer) :- basic-output-buffer)
      (__check-buffer-open! write-header! bio)
      (%bio-write-header! bio head value))
    (begin
      (%check-header-name! write-header! head)
      (%check-header-value! write-header! value)
      (write-string! writer head)
      (write-colon! writer)
      (write-space! writer)
      (write-string! writer value)
      (write-newline! writer)))
  (void))
