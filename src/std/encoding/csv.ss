;;; -*- Gerbil -*-
;;;; CSV support, ported from Common Lisp's fare-csv
;;; © fare at tunes.org
;;
;; CSV is intrinsically an underspecified lossy format,
;; and even popular PC applications lose heavily
;; (i.e. no quoting convention at all, not even a pascal-like one)
;; when text fields contain the quote character. Ouch.
;;
;; This spec seems to explain popular usage, is refered by docs below.
;; http://www.creativyst.com/Doc/Articles/CSV/CSV01.htm
;;
;; This one says about the same:
;; http://edoceo.com/utilitas/csv-file-format
;;
;; There's now an RFC that tries to standardize CSV:
;; http://www.rfc-editor.org/rfc/rfc4180.txt
;;
;; Here's what Perl hackers think CSV is:
;; http://search.cpan.org/~hmbrand/Text-CSV_XS-0.59/CSV_XS.pm
;;
;;        (read-csv source)            ; all lines from any source
;;        (read-csv-line source)       ; one line from any source
;;        (write-csv writer lines)     ; all lines to any sink
;;        (write-csv-line writer fields) ; one line to any sink
;;
;; source/sink accepts anything with-buffered-reader/writer accepts:
;;   BufferedReader/Writer, port, u8vector, string (as content), #f (memory), etc.

(export
  current-csv-options csv-options make-csv-options
  csv-options-separator csv-options-separator-set!
  csv-options-quote csv-options-quote-set!
  csv-options-unquoted-quotequote? csv-options-unquoted-quotequote?-set!
  csv-options-loose-quote? csv-options-loose-quote?-set!
  csv-options-allow-binary? csv-options-allow-binary?-set!
  csv-options-eol csv-options-eol-set!
  csv-options-accept-lf? csv-options-accept-lf?-set!
  csv-options-accept-cr? csv-options-accept-cr?-set!
  csv-options-accept-crlf? csv-options-accept-crlf?-set!
  csv-options-skip-whitespace? csv-options-skip-whitespace?-set!
  creativyst-csv-options rfc4180-csv-options strict-rfc4180-csv-options
  call-with-creativyst-csv-syntax call-with-rfc4180-csv-syntax call-with-strict-rfc4180-csv-syntax
  with-creativyst-csv-syntax with-rfc4180-csv-syntax with-strict-rfc4180-csv-syntax
  read-csv-line read-csv write-csv-line write-csv
  )

(import
  :std/error
  :std/assert
  :std/interface
  :std/io
  :std/io/bio/types
  :std/io/bio/input
  :std/io/bio/macros
  :std/list/list
  :std/list/list-builder
  :std/string/misc)

;;; constants
(def +line-endings+
  [+cr+ +lf+ +crlf+])

(def +strict-line-endings+
  [+crlf+ +lf+])

; -----------------------------------------------------------------------------
;;; Parameters
(defstruct csv-options
  (separator ;; char ;; Separator between CSV fields, usually #\, as in the name; sometimes #\tab.
   quote ;; char ;; delimiter of string data; pascal-like quoted as double itself in a string.
   unquoted-quotequote? ;; bool ;; does a pair of quotes represent a quote outside of quotes?
                                ;; M$, RFC says no, csv.3tcl says yes
   loose-quote? ;; bool ;; can quotes appear anywhere in a field?
   allow-binary? ;; bool ;; do we accept non-ascii data?
   eol ;; string ;; what eol value do we output?
   accept-lf? ;; bool ;; is lf valid line-ending on input?
   accept-cr? ;; bool ;; is cr valid line-ending on input?
   accept-crlf? ;; bool ;; is crlf valid line-ending on input?
   skip-whitespace?) ;; bool ;; shall we skip unquoted whitespace around separators?
  transparent: #t)

(def rfc4180-csv-options
  (make-csv-options #\, #\" #f #f #t +lf+ #t #f #t #f))
(def strict-rfc4180-csv-options
  (make-csv-options #\, #\" #f #f #f +crlf+ #f #f #t #f))
(def creativyst-csv-options
  (make-csv-options #\, #\" #f #f #t +crlf+ #t #t #t #t))

(def current-csv-options (make-parameter creativyst-csv-options))

(def (call-with-rfc4180-csv-syntax thunk)
  (parameterize ((current-csv-options rfc4180-csv-options)) (thunk)))
(defrule (with-rfc4180-csv-syntax () body ...)
  (call-with-rfc4180-csv-syntax (lambda () body ...)))

(def (call-with-strict-rfc4180-csv-syntax thunk)
  (parameterize ((current-csv-options strict-rfc4180-csv-options)) (thunk)))
(defrule (with-strict-rfc4180-csv-syntax () body ...)
  (call-with-strict-rfc4180-csv-syntax (lambda () body ...)))

(def (call-with-creativyst-csv-syntax thunk)
  (parameterize ((current-csv-options creativyst-csv-options)) (thunk)))
(defrule (with-creativyst-csv-syntax () body ...)
  (call-with-creativyst-csv-syntax (lambda () body ...)))

(def (valid-eol? x)
  (member x +line-endings+))

;;; Non-hygienic helper macros for concise access to the ambient csv-options binding.
;;; These work correctly when def/opt, {v}, and w/opt are used directly in source —
;;; not when wrapped by other macros (which would give each call site different marks).

;; (def/opt (f args...) body...) → def with (csv-options (current-csv-options)) appended.
(defrule (def/opt (f args ...) body ...)
  (with-id ((csv-options f "csv-options"))
    (def (f args ... (csv-options (current-csv-options)))
      body ...)))

;; {field} → (csv-options-field csv-options) inside a def/opt body.
(defrule {v}
  (with-id ((csv-options v "csv-options")
             (accessor    v "csv-options-" v))
    (accessor csv-options)))

;; (w/opt f args...) → (f args... csv-options) inside a def/opt body.
(defrule (w/opt f args ...)
  (with-id ((csv-options f "csv-options"))
    (f args ... csv-options)))

(def/opt (validate-csv-options)
  (assert! (char? {separator}))
  (assert! (char? {quote}))
  (assert! (not (equal? {separator} {quote})))
  (assert! (boolean? {unquoted-quotequote?}))
  (assert! (boolean? {loose-quote?}))
  (assert! (boolean? {allow-binary?}))
  (assert! (valid-eol? {eol}))
  (assert! (not (member (string-ref {eol} 0) [{separator} {quote}])))
  (assert! (boolean? {accept-lf?}))
  (assert! (boolean? {accept-cr?}))
  (assert! (boolean? {accept-crlf?}))
  (assert! (or {accept-cr?} {accept-lf?} {accept-crlf?}))
  (let (delimiters [{separator} {quote}])
    (when (or {accept-cr?} {accept-crlf?})
      (assert! (not (memv #\return delimiters))))
    (when (or {accept-lf?} {accept-crlf?})
      (assert! (not (memv #\newline delimiters)))))
  (assert! (boolean? {skip-whitespace?})))

; -----------------------------------------------------------------------------
;;; The parser

(def (char-ascii-text? c)
  (let ((i (char->integer c)))
    (or (<= #x20 i #x7E) (= i 10) (= i 13))))

(def (accept pred (reader :- BufferedReader))
  (let (c (reader.peek-char-utf8))
    (and (not (eof-object? c)) (pred c) (reader.read-char-utf8))))

(def (accept= c (reader :- BufferedReader))
  (and (eqv? c (reader.peek-char-utf8)) (reader.read-char-utf8)))

(def (accept-eof (reader :- BufferedReader))
  (eof-object? (reader.peek-char-utf8)))

(def/opt (char-csv-space? c)
  (and (or (eqv? c #\space) (eqv? c #\tab))
       (not (eqv? c {separator})) (not (eqv? c {quote}))))

;; Fast direct-buffer CSV parser for basic-input-buffer with ASCII separator & quote.
;; Eliminates per-line open-output-string ports, per-char UTF-8 interface dispatch,
;; and per-char whitespace list builders while preserving exact csv-options semantics.
(defstruct csv-scratch
  ((buf        :- :u8vector)
   (len        :- :fixnum)
   (non-ws-len :- :fixnum)
   (ascii?     :- :boolean))
  final: #t)

(def (make-csv-scratch*)
  (make-csv-scratch (make-u8vector 256) 0 0 #t))

(defrule (%csv-scratch-reset! sc)
  (begin
    (set! (csv-scratch-len sc) 0)
    (set! (csv-scratch-non-ws-len sc) 0)
    (set! (csv-scratch-ascii? sc) #t)))

(def (%csv-scratch-grow! (sc :- csv-scratch) (need :- :fixnum))
  (let* ((old sc.buf)
         (cap (u8vector-length old))
         (init (let ((d (##fx+? cap cap)))
                 (if d (fxmax 256 d) need)))
         (new-cap (let lp ((c init))
                    (if (fx>= c need)
                      c
                      (let ((d (##fx+? c c)))
                        (if d (lp d) need)))))
         (nbuf (make-u8vector new-cap)))
    (when (fx> sc.len 0)
      (subu8vector-move! old 0 sc.len nbuf 0))
    (set! sc.buf nbuf)
    nbuf))

(def (%csv-scratch-push-byte! (sc :- csv-scratch) (b :- :fixnum) (ws? :- :boolean))
  (let* ((len sc.len)
         (need (fx+ len 1))
         (buf (if (fx<= need (u8vector-length sc.buf))
                sc.buf
                (%csv-scratch-grow! sc need))))
    (u8vector-set! buf len b)
    (set! sc.len need)
    (unless ws?
      (set! sc.non-ws-len need))
    (when (fx>= b 128)
      (set! sc.ascii? #f))))

(def (%csv-scratch-push-slice! (sc :- csv-scratch)
                               (src :- :u8vector)
                               (lo :- :fixnum)
                               (hi :- :fixnum)
                               (ascii? :- :boolean)
                               (last-non-ws :- :fixnum))
  (let ((n (fx- hi lo)))
    (when (fx> n 0)
      (let* ((len sc.len)
             (need (fx+ len n))
             (buf (if (fx<= need (u8vector-length sc.buf))
                    sc.buf
                    (%csv-scratch-grow! sc need))))
        (subu8vector-move! src lo hi buf len)
        (set! sc.len need)
        (when (fx> last-non-ws lo)
          (set! sc.non-ws-len (fx+ len (fx- last-non-ws lo))))
        (unless ascii?
          (set! sc.ascii? #f))))))

(def (%csv-bytes->string (buf :- :u8vector) (lo :- :fixnum) (hi :- :fixnum) (ascii? :- :boolean))
  => :string
  (let ((n (fx- hi lo)))
    (cond
     ((fx<= n 0) "")
     (ascii?
      (let ((out (make-string n)))
        (let ()
          (declare (not safe))
          (let lp ((i 0))
            (when (##fx< i n)
              (##string-set! out i (##integer->char (##u8vector-ref buf (##fx+ lo i))))
              (lp (##fx+ i 1)))))
        out))
     (else
      (utf8->string buf lo hi)))))

(def (%csv-fast-eligible? reader opts)
  (and (is-input-buffer-instance? reader)
       (fx< (char->integer (csv-options-separator opts)) 128)
       (fx< (char->integer (csv-options-quote opts)) 128)))

(def (read-csv-record-fast (reader :- BufferedReader)
                           (bio :- basic-input-buffer)
                           (sc  :- csv-scratch)
                           (opts :- csv-options))
  (let* ((sep-b        (char->integer (csv-options-separator opts)))
         (quote-b      (char->integer (csv-options-quote opts)))
         (uqq?         (csv-options-unquoted-quotequote? opts))
         (loose-q?     (csv-options-loose-quote? opts))
         (allow-bin?   (csv-options-allow-binary? opts))
         (accept-lf?   (csv-options-accept-lf? opts))
         (accept-cr?   (csv-options-accept-cr? opts))
         (accept-crlf? (csv-options-accept-crlf? opts))
         (skip-ws?     (csv-options-skip-whitespace? opts))
         (fields       '()))

    (defrule (%ws-byte? b)
      (and (or (fx= b 32) (fx= b 9))
           (not (fx= b sep-b))
           (not (fx= b quote-b))))

    (defrule (%ascii-text-byte? b)
      (or (and (fx>= b #x20) (fx<= b #x7e))
          (fx= b 10)
          (fx= b 13)))

    (def (ensure-byte!)
      (if (fx< bio.rlo bio.rhi)
        #t
        (not (eof-object? (BufferedReader-peek-u8 reader)))))

    (def (peek-byte)
      (if (ensure-byte!)
        (u8vector-ref bio.buf bio.rlo)
        -1))

    (def (advance-one!)
      (__bio-input-advance! bio (fx+ bio.rlo 1) bio.rhi))

    (def (skip-spaces!)
      (let lp ()
        (when (ensure-byte!)
          (let ((buf bio.buf)
                (rhi bio.rhi))
            (let inner ((i bio.rlo))
              (if (fx< i rhi)
                (if (%ws-byte? (u8vector-ref buf i))
                  (inner (fx+ i 1))
                  (__bio-input-advance! bio i rhi))
                (begin
                  (__bio-input-advance! bio rhi rhi)
                  (lp))))))))

    ;; Returns #t if an EOL was consumed, #f if current byte is not an EOL.
    (def (try-eol!)
      (let ((b (peek-byte)))
        (cond
         ((fx= b 10)
          (cond
           (accept-lf?
            (advance-one!)
            #t)
           ((and accept-crlf? (not accept-cr?))
            (raise-io-error accept-eol "Linefeed without Carriage-Return!"))
           (else #f)))
         ((and (fx= b 13) (or accept-cr? accept-crlf?))
          (advance-one!)
          (let ((b2 (peek-byte)))
            (cond
             ((and accept-crlf? (fx= b2 10))
              (advance-one!)
              #t)
             (accept-cr? #t)
             (else
              (raise-io-error accept-eol "Carriage-Return without Linefeed!")))))
         (else #f))))

    (def (finish-unquoted!)
      (let ((end (if skip-ws? sc.non-ws-len sc.len)))
        (set! fields (cons (%csv-bytes->string sc.buf 0 end sc.ascii?) fields))))

    (def (accept-fields)
      (when skip-ws? (skip-spaces!))
      (if (and (null? fields)
               (or (try-eol!) (not (ensure-byte!))))
        (reverse! fields)
        (accept-field-start)))

    (def (accept-field-start)
      (let ((b (peek-byte)))
        (cond
         ((fx= b sep-b)
          (advance-one!)
          (set! fields (cons "" fields))
          (accept-fields))
         ((fx= b quote-b)
          (advance-one!)
          (%csv-scratch-reset! sc)
          (if (and uqq? (fx= (peek-byte) quote-b))
            (begin
              (advance-one!)
              (unless (or allow-bin? (%ascii-text-byte? quote-b))
                (raise-io-error read-csv-line "binary data not allowed" (integer->char quote-b)))
              (%csv-scratch-push-byte! sc quote-b #f)
              (accept-field-unquoted))
            (accept-field-quoted)))
         (else
          (%csv-scratch-reset! sc)
          (accept-field-unquoted)))))

    (def (accept-field-quoted)
      (if (not (ensure-byte!))
        (raise-io-error read-csv-line "unexpected eof in quotes")
        (let* ((buf bio.buf)
               (lo  bio.rlo)
               (rhi bio.rhi))
          (let scan ((i lo) (hi-bits 0))
            (if (fx< i rhi)
              (let ((b (u8vector-ref buf i)))
                (cond
                 ((fx= b quote-b)
                  (let ((next-i (fx+ i 1)))
                    ;; Fast zero-scratch path: closing quote and following byte are both in buf
                    (if (and (fx= sc.len 0)
                             (not loose-q?)
                             (fx< next-i rhi)
                             (not (fx= (u8vector-ref buf next-i) quote-b)))
                      (let ((field (%csv-bytes->string buf lo i (fx< hi-bits 128))))
                        (__bio-input-advance! bio next-i rhi)
                        (set! fields (cons field fields))
                        (end-of-field))
                      (begin
                        (%csv-scratch-push-slice! sc buf lo i (fx< hi-bits 128) i)
                        (__bio-input-advance! bio next-i rhi)
                        (cond
                         ((fx= (peek-byte) quote-b)
                          (advance-one!)
                          (unless (or allow-bin? (%ascii-text-byte? quote-b))
                            (raise-io-error read-csv-line "binary data not allowed" (integer->char quote-b)))
                          (%csv-scratch-push-byte! sc quote-b #f)
                          (accept-field-quoted))
                         (loose-q?
                          (set! sc.non-ws-len sc.len)
                          (accept-field-unquoted))
                         (else
                          (set! fields (cons (%csv-bytes->string sc.buf 0 sc.len sc.ascii?) fields))
                          (end-of-field)))))))
                 ((and (not allow-bin?) (not (%ascii-text-byte? b)))
                  (raise-io-error read-csv-line "binary data not allowed" (integer->char b)))
                 (else
                  (scan (fx+ i 1) (fxior hi-bits b)))))
              ;; Reached end of current buffer chunk inside quoted field
              (begin
                (%csv-scratch-push-slice! sc buf lo rhi (fx< hi-bits 128) rhi)
                (__bio-input-advance! bio rhi rhi)
                (accept-field-quoted)))))))

    (def (accept-field-unquoted)
      (if (not (ensure-byte!))
        (begin
          (finish-unquoted!)
          (reverse! fields))
        (let* ((buf bio.buf)
               (lo  bio.rlo)
               (rhi bio.rhi))
          ;; Tight inner scan over contiguous bytes in bio.buf
          (let scan ((i lo) (hi-bits 0) (non-ws lo))
            (if (fx< i rhi)
              (let ((b (u8vector-ref buf i)))
                (cond
                 ((fx= b sep-b)
                  (__bio-input-advance! bio (fx+ i 1) rhi)
                  (if (fx= sc.len 0)
                    (let ((fend (if skip-ws? non-ws i)))
                      (set! fields (cons (%csv-bytes->string buf lo fend (fx< hi-bits 128)) fields)))
                    (begin
                      (%csv-scratch-push-slice! sc buf lo i (fx< hi-bits 128) non-ws)
                      (finish-unquoted!)))
                  (accept-fields))
                 ((or (fx= b 10) (fx= b 13))
                  ;; If CR sits at the final byte of buf, try-eol! may refill buf to peek LF;
                  ;; spill [lo..i) to scratch BEFORE advancing so buf cannot be overwritten.
                  (when (and (fx= b 13) (fx= (fx+ i 1) rhi) (fx> i lo))
                    (%csv-scratch-push-slice! sc buf lo i (fx< hi-bits 128) non-ws))
                  (let ((was-empty? (fx= sc.len 0)))
                    (__bio-input-advance! bio i rhi)
                    (if (try-eol!)
                      (begin
                        (if was-empty?
                          (let ((fend (if skip-ws? non-ws i)))
                            (set! fields (cons (%csv-bytes->string buf lo fend (fx< hi-bits 128)) fields)))
                          (begin
                            (when (not (and (fx= b 13) (fx= (fx+ i 1) rhi)))
                              (%csv-scratch-push-slice! sc buf lo i (fx< hi-bits 128) non-ws))
                            (finish-unquoted!)))
                        (reverse! fields))
                      ;; CR or LF is NOT an EOL in this dialect; include it as field content
                      (begin
                        (when (not (and (fx= b 13) (fx= (fx+ i 1) rhi)))
                          (%csv-scratch-push-slice! sc buf lo i (fx< hi-bits 128) non-ws))
                        (advance-one!)
                        (%csv-scratch-push-byte! sc b #f)
                        (accept-field-unquoted)))))
                 ((fx= b quote-b)
                  (%csv-scratch-push-slice! sc buf lo i (fx< hi-bits 128) non-ws)
                  (__bio-input-advance! bio (fx+ i 1) rhi)
                  (cond
                   ((and uqq? (fx= (peek-byte) quote-b))
                    (advance-one!)
                    (unless (or allow-bin? (%ascii-text-byte? quote-b))
                      (raise-io-error read-csv-line "binary data not allowed" (integer->char quote-b)))
                    (%csv-scratch-push-byte! sc quote-b #f)
                    (accept-field-unquoted))
                   (loose-q?
                    (accept-field-quoted))
                   (else
                    (raise-io-error read-csv-line "unexpected quote in middle of field"))))
                 ((and (not allow-bin?) (not (%ascii-text-byte? b)))
                  (raise-io-error read-csv-line "binary data not allowed" (integer->char b)))
                 (else
                  (let ((next-i (fx+ i 1)))
                    (scan next-i
                          (fxior hi-bits b)
                          (if (and skip-ws? (%ws-byte? b)) non-ws next-i))))))
              ;; Reached end of buffer chunk: spill to scratch and continue
              (begin
                (%csv-scratch-push-slice! sc buf lo rhi (fx< hi-bits 128) non-ws)
                (__bio-input-advance! bio rhi rhi)
                (accept-field-unquoted)))))))

    (def (end-of-field)
      (when skip-ws? (skip-spaces!))
      (cond
       ((or (try-eol!) (not (ensure-byte!)))
        (reverse! fields))
       ((fx= (peek-byte) sep-b)
        (advance-one!)
        (accept-fields))
       (else
        (raise-io-error read-csv-line "end of field expected"))))

    (accept-fields)))

;; Read one line from SOURCE in CSV format, using the current syntax parameters.
;; SOURCE is anything with-buffered-reader accepts.
;; Return a list of strings, one for each field in the line.
;; Entries are read as strings;
;; it is up to you to interpret the strings as whatever you want.
(def/opt (read-csv-line source)
  (w/opt validate-csv-options)
  (with-buffered-reader (reader source)
    (if (%csv-fast-eligible? reader csv-options)
      (read-csv-record-fast reader
                            (&interface-instance-object reader)
                            (make-csv-scratch*)
                            csv-options)
      (w/opt read-csv-record reader))))

(def/opt (read-csv-record source)
  (with-buffered-reader (reader source)
    (def ss (open-output-string))
    (def fields '())
    (def (accept-eol (reader :- BufferedReader))
      (or (and (eqv? (reader.peek-char-utf8) #\newline)
               (cond ({accept-lf?} (reader.read-char-utf8) #t)
                     ((and {accept-crlf?} (not {accept-cr?}))
                      (raise-io-error accept-eol "Linefeed without Carriage-Return!"))
                     (else #f)))
          (and (or {accept-cr?} {accept-crlf?})
               (and (accept= #\return reader)
                    (or (and {accept-crlf?} (accept= #\newline reader))
                        {accept-cr?}
                        (raise-io-error accept-eol "Carriage-Return without Linefeed!"))))))
    (def (accept-space reader)
      (accept (lambda (c) (w/opt char-csv-space? c)) reader))
    (def (accept-spaces reader)
      (with-list-builder (c) (let loop () (let ((x (accept-space reader))) (when x (c x) (loop))))))
    (def (accept-fields)
      (when {skip-whitespace?} (accept-spaces reader))
      (if (and (null? fields) (or (accept-eol reader) (accept-eof reader)))
        (done)
        (accept-field-start)))
    (def (accept-field-start)
      (cond
       ((accept= {separator} reader)
        (add "") (accept-fields))
       ((accept= {quote} reader)
        (cond
         ((and {unquoted-quotequote?} (accept= {quote} reader))
          (add-char {quote})
          (accept-field-unquoted))
         (else
          (accept-field-quoted))))
       (else
        (accept-field-unquoted))))
    (def (accept-field-quoted)
      (cond
       ((accept-eof reader)
        (raise-io-error read-csv-line "unexpected eof in quotes"))
       ((accept= {quote} reader)
        (cond
         ((accept= {quote} reader)
          (quoted-field-char {quote}))
         ({loose-quote?}
          (accept-field-unquoted))
         (else
          (add (current-string))
          (end-of-field))))
       (else
        (quoted-field-char (reader.read-char-utf8)))))
    (def (quoted-field-char c)
      (add-char c)
      (accept-field-quoted))
    (def (accept-field-unquoted)
      (if {skip-whitespace?}
        (let ((spaces (accept-spaces reader)))
          (cond
           ((accept= {separator} reader)
            (add (current-string))
            (accept-fields))
           ((or (accept-eol reader) (accept-eof reader))
            (add (current-string))
            (done))
           (else
            (for-each add-char spaces)
            (accept-field-unquoted-no-skip))))
        (accept-field-unquoted-no-skip)))
    (def (accept-field-unquoted-no-skip)
      (cond
       ((accept= {separator} reader)
        (add (current-string))
        (accept-fields))
       ((or (accept-eol reader) (accept-eof reader))
        (add (current-string))
        (done))
       ((accept= {quote} reader)
        (cond
         ((and {unquoted-quotequote?} (accept= {quote} reader))
          (add-char {quote}) (accept-field-unquoted))
         ({loose-quote?}
          (accept-field-quoted))
         (else
          (raise-io-error read-csv-line "unexpected quote in middle of field"))))
       (else
        (add-char (reader.read-char-utf8))
        (accept-field-unquoted))))
    (def (end-of-field)
      (when {skip-whitespace?} (accept-spaces reader))
      (cond
       ((or (accept-eol reader) (accept-eof reader))
        (done))
       ((accept= {separator} reader)
        (accept-fields))
       (else
        (raise-io-error read-csv-line "end of field expected"))))
    (def (add x)
      (push! x fields))
    (def (add-char c)
      (unless (or {allow-binary?} (char-ascii-text? c))
        (raise-io-error read-csv-line "binary data not allowed" c))
      (write-char c ss))
    (def (current-string)
      (get-output-string ss))
    (def (done)
      (reverse! fields))
    (accept-fields)))

;; Read all lines from SOURCE in CSV format, using the current syntax parameters.
;; SOURCE is anything with-buffered-reader accepts.
;; Return a list of list of strings, one entry per line, one string per field.
;; with-buffered-reader passes an already-open BufferedReader through without re-allocating,
;; so (w/opt read-csv-record reader) below incurs no extra allocation.
(def/opt (read-csv source)
  (w/opt validate-csv-options)
  (with-buffered-reader (reader source)
    (if (%csv-fast-eligible? reader csv-options)
      (using (bio (&interface-instance-object reader) :- basic-input-buffer)
        (let ((sc (make-csv-scratch*)))
          (let lp ((acc '()))
            (if (or (fx< bio.rlo bio.rhi)
                    (not (eof-object? (BufferedReader-peek-u8 reader))))
              (lp (cons (read-csv-record-fast reader bio sc csv-options) acc))
              (reverse! acc)))))
      (call-with-list-builder
        (lambda (c _)
          (until (accept-eof reader)
            (c (w/opt read-csv-record reader))))))))

; -----------------------------------------------------------------------------
;;; The writer

(def/opt (char-needs-quoting? x)
  (or (eqv? x {quote})
      (eqv? x {separator})
      (eqv? x #\newline)
      (eqv? x #\return)
      (not (char-ascii-text? x))))

(def/opt (string-needs-quoting? x)
  (and (not (string-null? x))
       (or (w/opt char-csv-space? (string-ref x 0))
           (w/opt char-csv-space? (string-ref x (1- (string-length x))))
           (string-any (lambda (c) (w/opt char-needs-quoting? c)) x))
       #t))

;; Write one line of FIELDS to WRITER in CSV format, using the current syntax parameters.
;; WRITER is anything with-buffered-writer accepts.
(def/opt (write-csv-line writer fields)
  (w/opt validate-csv-options)
  (with-buffered-writer (wr writer)
    (w/opt write-csv-record wr fields)))

(def/opt (write-csv-record (wr :- BufferedWriter) fields)
  (let loop ((fields fields) (first? #t))
    (match fields
      ([first . rest]
       (w/opt write-csv-field wr first (and first? (null? rest)))
       (unless (null? rest)
         (wr.write-char-utf8 {separator}))
       (loop rest #f))
      ([] (wr.write-string-utf8 {eol})))))

;; Write all LINES to WRITER in CSV format, using the current syntax parameters.
;; WRITER is anything with-buffered-writer accepts.
(def/opt (write-csv writer lines)
  (w/opt validate-csv-options)
  (with-buffered-writer (wr writer)
    (for-each (lambda (fields) (w/opt write-csv-record wr fields)) lines)))

(def/opt (write-csv-field (writer :- BufferedWriter) field singleton?)
  (def text
    (match field
      ((? not) "")
      ((? number?) (number->string field))
      ((? string?) field)
      ((? symbol?) (symbol->string field))
      (else (error "invalid CSV field" field))))
  (let* ((len (string-length text))
         (sep {separator})
         (quo {quote})
         (allow-bin? {allow-binary?}))
    (if (fx= len 0)
      (when singleton?
        (when {unquoted-quotequote?}
          (raise-io-error write-csv-line "singleton empty field has no spelling in this CSV syntax"))
        (w/opt write-quoted-string writer text))
      ;; Single-pass scan validating binary constraint and checking quote requirement.
      (let* ((first-c (string-ref text 0))
             (last-c  (string-ref text (fx- len 1)))
             (edge-ws? (or (and (or (eqv? first-c #\space) (eqv? first-c #\tab))
                                (not (eqv? first-c sep)) (not (eqv? first-c quo)))
                           (and (or (eqv? last-c #\space) (eqv? last-c #\tab))
                                (not (eqv? last-c sep)) (not (eqv? last-c quo))))))
        (let scan ((i 0) (needs-q? edge-ws?))
          (if (fx< i len)
            (let* ((c (string-ref text i))
                   (ci (char->integer c))
                   (ascii-ok? (or (and (fx>= ci #x20) (fx<= ci #x7e))
                                  (fx= ci 10) (fx= ci 13))))
              (unless (or allow-bin? ascii-ok?)
                (raise-io-error write-csv-line "binary data not allowed" text))
              (scan (fx+ i 1)
                    (or needs-q?
                        (eqv? c quo)
                        (eqv? c sep)
                        (eqv? c #\newline)
                        (eqv? c #\return)
                        (not ascii-ok?))))
            (cond
             ((and {unquoted-quotequote?} (char=? first-c quo))
              ;; The reader consumes initial quote pairs before it can enter a quoted field.
              (if (and {loose-quote?} (not (string-every quo text)))
                (w/opt write-quoted-string writer text)
                (begin
                  (when (or (string-any sep text)
                            (and {skip-whitespace?}
                                 (w/opt char-csv-space? last-c))
                            (and (string-any #\return text) (or {accept-cr?} {accept-crlf?}))
                            (and (string-any #\newline text)
                                 (or {accept-lf?} (and {accept-crlf?} (not {accept-cr?})))))
                    (raise-io-error write-csv-line "field has no spelling in this CSV syntax" text))
                  (w/opt write-escaped-string writer text))))
             (needs-q? (w/opt write-quoted-string writer text))
             (else (writer.write-string-utf8 text)))))))))

(def/opt (write-escaped-string (writer :- BufferedWriter) (str : :string))
  (let ((len (string-length str))
        (quo {quote}))
    (let loop ((run-start 0) (i 0))
      (if (fx< i len)
        (if (char=? (string-ref str i) quo)
          (begin
            (when (fx> i run-start)
              (writer.write-string-utf8 str run-start i))
            (writer.write-char-utf8 quo)
            (writer.write-char-utf8 quo)
            (let ((next (fx+ i 1)))
              (loop next next)))
          (loop run-start (fx+ i 1)))
        (when (fx> len run-start)
          (writer.write-string-utf8 str run-start len))))))

(def/opt (write-quoted-string (writer :- BufferedWriter) string)
  (writer.write-char-utf8 {quote})
  (w/opt write-escaped-string writer string)
  (writer.write-char-utf8 {quote}))
