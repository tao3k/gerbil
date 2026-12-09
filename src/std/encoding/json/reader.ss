;;; -*- Gerbil -*-
;;; © vyzo
;;; json reader
(import :std/error
        :std/io/interface
        :std/io/bio/api
        :std/io/bio/types
        :std/io/bio/macros
        :std/io/bio/input
        :std/list/walist
        :std/encoding/hex
        (only-in :std/text/parser/char-set
                 char-strict-whitespace?
                 codepoint-high-surrogate?
                 codepoint-low-surrogate?
                 codepoint-surrogate?
                 codepoint-surrogate-pair?
                 surrogates->char)
        (only-in :std/text/parser/ll1 ll1-skip-space*)
        ./env)
(export parse-json
        max-json-depth
        raise-invalid-json-token
        read-json-hash
        read-json-walist/string
        read-json-walist/symbol
        read-json-hash/symbol
        read-json-hash/string
        read-json-list
        read-json-string
        read-json-number)
(declare (not safe))

;; Maximum decimal digits guaranteed to fit in a signed fixnum on this host.
(def +json-max-fast-digits+
  (if (fixnum? 1000000000000000) 15 8))

;;; error helper
(defrule (raise-invalid-json-token where reader char)
  (if (eof-object? char)
    (raise-premature-end-of-input where "Incomplete JSON; EOF reached" reader)
    (raise-io-error where "Invalid JSON token" reader char)))

;;; direct-buffer ASCII fast-path helpers

(defrule (bio-read-char-fast reader)
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (let ((rlo bio.rlo)
            (rhi bio.rhi))
        (if (and (not bio.closed?) (fx< rlo rhi))
          (let ((b (u8vector-ref bio.buf rlo)))
            (if (fx< b #x80)
              (begin
                (__bio-input-advance! bio (fx+ rlo 1) rhi)
                (integer->char b))
              (BufferedReader-read-char-utf8 reader)))
          (BufferedReader-read-char-utf8 reader))))
    (BufferedReader-read-char-utf8 reader)))

(defrule (bio-peek-char-fast reader)
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (let ((rlo bio.rlo)
            (rhi bio.rhi))
        (if (and (not bio.closed?) (fx< rlo rhi))
          (let ((b (u8vector-ref bio.buf rlo)))
            (if (fx< b #x80)
              (integer->char b)
              (BufferedReader-peek-char-utf8 reader)))
          (BufferedReader-peek-char-utf8 reader))))
    (BufferedReader-peek-char-utf8 reader)))

;;; whitespace

(def (skip-whitespace (reader : BufferedReader))
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (if bio.closed?
        (ll1-skip-space* reader)
        (let ((buf bio.buf)
              (rhi bio.rhi))
          (let lp ((rlo bio.rlo))
            (if (fx< rlo rhi)
              (let ((b (u8vector-ref buf rlo)))
                (if (or (fx= b #x20) (fx= b #x09) (fx= b #x0a) (fx= b #x0d))
                  (lp (fx+ rlo 1))
                  (set! bio.rlo rlo)))
              (begin
                (__bio-input-consume! bio)
                (unless (memory-input-buffer? bio)
                  (ll1-skip-space* reader))))))))
    (ll1-skip-space* reader)))

;;; main dispatch (exported)

(def max-json-depth (make-parameter 512))
(def %json-depth (make-parameter 0))

(def (parse-json (reader : BufferedReader) (opt : JSONReadOptions))
  (skip-whitespace reader)
  (let (char (bio-read-char-fast reader))
    (if (eof-object? char)
      #!eof
      (case char
        ((#\{)
         (let ((d (fx+ (%json-depth) 1)))
           (when (fx> d (max-json-depth))
             (raise-io-error parse-json "JSON nesting depth exceeds limit" d))
           (parameterize ((%json-depth d))
             (read-json-hash reader opt))))
        ((#\[)
         (let ((d (fx+ (%json-depth) 1)))
           (when (fx> d (max-json-depth))
             (raise-io-error parse-json "JSON nesting depth exceeds limit" d))
           (parameterize ((%json-depth d))
             (read-json-list reader opt))))
        ((#\") (read-json-string reader))
        ((#\t) (read-json-true reader))
        ((#\f) (read-json-false reader))
        ((#\n) (read-json-null reader))
        ((#\- #\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)
         (read-json-number char reader))
        (else
         (raise-invalid-json-token parse-json reader char))))))

;;; hash/object reading

(def (read-json-hash (reader : BufferedReader) (opt : JSONReadOptions))
  (if opt.key-as-symbol
    (if opt.object-as-hash
      (read-json-hash/symbol reader opt)
      (read-json-walist/symbol reader opt))
    (if opt.object-as-hash
      (read-json-hash/string reader opt)
      (read-json-walist/string reader opt))))

;; string keys, walist result
(def (read-json-walist/string (reader : BufferedReader) (opt : JSONReadOptions))
  (let ((seen (make-hash-table-string))
        (lst []))
    (let lp ((first? #t))
      (let (key (read-json-hash-key/string reader first?))
        (when key
          ;; If you see a duplicate key, it's as likely an attack as a bug. #LangSec
          (if (hash-key? seen key)
            (raise-io-error read-json-walist/string "Duplicate hash key in JSON input" key)
            (let (val (parse-json reader opt))
              (hash-put! seen key #t)
              (set! lst (cons (cons key val) lst))
              (skip-whitespace reader)
              (let (char (bio-read-char-fast reader))
                (case char
                  ((#\,) (lp #f))
                  ((#\}) (void))
                  (else
                   (raise-invalid-json-token read-json-walist/string reader char)))))))))
    (walist (reverse! lst))))

;; symbol keys, walist result
(def (read-json-walist/symbol (reader : BufferedReader) (opt : JSONReadOptions))
  (let ((seen (make-hash-table-symbolic))
        (lst []))
    (let lp ((first? #t))
      (let (key (read-json-hash-key/symbol reader first?))
        (when key
          ;; If you see a duplicate key, it's as likely an attack as a bug. #LangSec
          (if (hash-key? seen key)
            (raise-io-error read-json-walist/symbol "Duplicate hash key in JSON input" key)
            (let (val (parse-json reader opt))
              (hash-put! seen key #t)
              (set! lst (cons (cons key val) lst))
              (skip-whitespace reader)
              (let (char (bio-read-char-fast reader))
                (case char
                  ((#\,) (lp #f))
                  ((#\}) (void))
                  (else
                   (raise-invalid-json-token read-json-walist/symbol reader char)))))))))
    (walistq (reverse! lst))))

;; symbol keys, hash-table result
(def (read-json-hash/symbol (reader : BufferedReader) (opt : JSONReadOptions))
  (let ((obj (make-hash-table-symbolic)))
    (let lp ((first? #t))
      (let (key (read-json-hash-key/symbol reader first?))
        (if key
          ;; If you see a duplicate key, it's as likely an attack as a bug. #LangSec
          (if (hash-key? obj key)
            (raise-io-error read-json-hash/symbol "Duplicate hash key in JSON input" key)
            (let (val (parse-json reader opt))
              (hash-put! obj key val)
              (skip-whitespace reader)
              (let (char (bio-read-char-fast reader))
                (case char
                  ((#\,) (lp #f))
                  ((#\}) (void))
                  (else
                   (raise-invalid-json-token read-json-hash/symbol reader char))))))
          (void))))
    obj))

;; string keys, hash-table result
(def (read-json-hash/string (reader : BufferedReader) (opt : JSONReadOptions))
  (let ((obj (make-hash-table-string)))
    (let lp ((first? #t))
      (let (key (read-json-hash-key/string reader first?))
        (if key
          ;; If you see a duplicate key, it's as likely an attack as a bug. #LangSec
          (if (hash-key? obj key)
            (raise-io-error read-json-hash/string "Duplicate hash key in JSON input" key)
            (let (val (parse-json reader opt))
              (hash-put! obj key val)
              (skip-whitespace reader)
              (let (char (bio-read-char-fast reader))
                (case char
                  ((#\,) (lp #f))
                  ((#\}) (void))
                  (else
                   (raise-invalid-json-token read-json-hash/string reader char))))))
          (void))))
    obj))

;;; hash key reading helpers

(def (read-json-hash-key/string (reader : BufferedReader) (allow-empty? #t))
  ;; returns #f for empty object (}) when allow-empty?, string key otherwise
  (skip-whitespace reader)
  (let (char (bio-read-char-fast reader))
    (case char
      ((#\")
       (let (key (read-json-string reader))
         (skip-whitespace reader)
         (let (colon (bio-read-char-fast reader))
           (unless (eqv? colon #\:)
             (raise-invalid-json-token read-json-hash-key/string reader colon))
           key)))
      ((#\})
       (if allow-empty?
         #f
         (raise-invalid-json-token read-json-hash-key/string reader char)))
      (else (raise-invalid-json-token read-json-hash-key/string reader char)))))

(def (read-json-hash-key/symbol (reader : BufferedReader) (allow-empty? #t))
  (alet (key (read-json-hash-key/string reader allow-empty?))
    (string->symbol key)))

;;; list/array reading

(def (read-json-list (reader : BufferedReader) (opt : JSONReadOptions))
  (let (root [#f])
    (let lp ((tl root) (first? #t))
      (skip-whitespace reader)
      (let (char (bio-peek-char-fast reader))
        (cond
         ((and first? (eqv? char #\]))
          (bio-read-char-fast reader)
          (if opt.array-as-vector '#() []))
         (else
          (let* ((obj (parse-json reader opt))
                 (tl* [obj]))
            (set! (cdr tl) tl*)
            (skip-whitespace reader)
            (let (sep (bio-read-char-fast reader))
              (case sep
                ((#\,) (lp tl* #f))
                ((#\])
                 (let (l (cdr root))
                   (if opt.array-as-vector
                     (list->vector l)
                     l)))
                (else (raise-invalid-json-token read-json-list reader sep)))))))))))

;;; string reading

;;; NB: JSON RFC 8259 and I-JSON RFC 7493 say strings MUST be UTF-8
;;; (though RFC 8259 allows an exception for JSON used as "part of a closed ecosystem"),
;;; but also say \uXXXX codes are UTF-16 — WTAF?
;;; (RFC 7493 also explicitly forbids surrogate code points outside
;;; a valid high- then low- surrogate pair.)
;;; We throw an error on invalid \u escape sequences, including invalid UTF-16 surrogate sequences.

(def (read-json-string-slow (reader : BufferedReader)) => :string
  (def (read-escape-char) => :char
    (:-
     (let (char (reader.read-char-utf8))
       (case char
         ((#\" #\\ #\/) char)
         ((#\n) #\newline)
         ((#\r) #\return)
         ((#\t) #\tab)
         ((#\b) #\backspace)
         ((#\f) #\page)
         ((#\u) (read-escape-unicode))
         (else
          (raise-invalid-json-token read-escape-char reader char))))
     :char))

  (def (read-escape-unicode) => :char
    (:-
     (let ((codepoint (read-escape-hex)))
       (cond
        ((not (codepoint-surrogate? codepoint))
         (integer->char codepoint))
        ((codepoint-low-surrogate? codepoint) ;; low surrogate forbidden in first position
         (raise-invalid-json-token read-escape-unicode reader codepoint))
        ((codepoint-high-surrogate? codepoint) ;; high surrogate, must be followed by low surrogate
         (defrule (expect x)
           (let (char (reader.read-char-utf8))
             (unless (eqv? char x)
               (raise-invalid-json-token read-escape-unicode reader char))))
         (expect #\\)
         (expect #\u)
         (let ((hi codepoint) (lo (read-escape-hex)))
           (unless (codepoint-surrogate-pair? hi lo)
             (raise-invalid-json-token read-escape-unicode reader lo))
           (surrogates->char hi lo)))))
     :char))

  ;; read 16-bit big-endian hex integer
  (def (read-escape-hex) => :fixnum
    ;; read 4 hex digits, accumulate MSB-first
    (let* ((h1 (read-hex)) (h2 (read-hex)) (h3 (read-hex)) (h4 (read-hex)))
      (fx+ (fxarithmetic-shift-left h1 12)
           (fxarithmetic-shift-left h2 8)
           (fxarithmetic-shift-left h3 4)
           h4)))

  (def (read-hex) => :fixnum
    (let ((char (reader.read-char-utf8)))
      (when (eof-object? char)
        (raise-invalid-json-token hex-value reader char))
      (let ((digit (unhex* char)))
        (if digit
          (:- digit :fixnum)
          (raise-invalid-json-token hex-value reader char)))))

  (let lp ((sbuf (make-string 32)) (cap 32) (len 0))
    (let (char (reader.read-char-utf8))
      (cond
       ((eqv? char #\")
        (if (fx= len cap)
          sbuf
          (substring sbuf 0 len)))
       ((eof-object? char)
        (raise-invalid-json-token read-json-string reader char))
       ((fx< (char->integer char) #x20)
        (raise-invalid-json-token read-json-string reader char))
       (else
        (let ((ch (if (eqv? char #\\) (read-escape-char) char)))
          (if (fx< len cap)
            (begin
              (string-set! sbuf len ch)
              (lp sbuf cap (fx+ len 1)))
            (let* ((new-cap (fx* cap 2))
                   (new-buf (make-string new-cap)))
              (substring-move! sbuf 0 len new-buf 0)
              (string-set! new-buf len ch)
              (lp new-buf new-cap (fx+ len 1))))))))))

(def (read-json-string (reader : BufferedReader)) => :string
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (if bio.closed?
        (read-json-string-slow reader)
        (let* ((buf bio.buf)
               (start bio.rlo)
               (rhi bio.rhi))
          (let scan ((i start))
            (if (fx< i rhi)
              (let ((b (u8vector-ref buf i)))
                (cond
                 ((fx= b #x22) ; closing "
                  (let* ((len (fx- i start))
                         (s (make-string len)))
                    (let cp ((src start) (dst 0))
                      (when (fx< dst len)
                        (string-set! s dst (integer->char (u8vector-ref buf src)))
                        (cp (fx+ src 1) (fx+ dst 1))))
                    (__bio-input-advance! bio (fx+ i 1) rhi)
                    s))
                 ((or (fx< b #x20) (fx= b #x5c) (fx>= b #x80))
                  (read-json-string-slow reader))
                 (else
                  (scan (fx+ i 1)))))
              (read-json-string-slow reader))))))
    (read-json-string-slow reader)))

;;; number reading

;; Strict RFC 8259 section 6 JSON number grammar validator:
;;   number = [ minus ] int [ frac ] [ exp ]
;;   int    = zero / ( digit1-9 *DIGIT )
;;   frac   = decimal-point 1*DIGIT
;;   exp    = e [ minus / plus ] 1*DIGIT
(def (valid-json-number-string? (str :- :string) (len :- :fixnum))
  => :boolean
  (defrule (digit? i)
    (let ((c (char->integer (##string-ref str i))))
      (and (fx>= c 48) (fx<= c 57))))
  (let ((i (if (and (fx> len 0) (eqv? (##string-ref str 0) #\-)) 1 0)))
    (and (fx< i len)
         (let ((c0 (char->integer (##string-ref str i))))
           (and (fx>= c0 48) (fx<= c0 57)
                (let* ((i (if (fx= c0 48)
                            (fx+ i 1)
                            (let int-lp ((j (fx+ i 1)))
                              (if (and (fx< j len) (digit? j)) (int-lp (fx+ j 1)) j))))
                       (i (if (and (fx< i len) (eqv? (##string-ref str i) #\.))
                            (let ((fstart (fx+ i 1)))
                              (if (and (fx< fstart len) (digit? fstart))
                                (let frac-lp ((j (fx+ fstart 1)))
                                  (if (and (fx< j len) (digit? j)) (frac-lp (fx+ j 1)) j))
                                -1))
                            i)))
                  (and (fx>= i 0)
                       (if (fx= i len)
                         #t
                         (let ((ec (##string-ref str i)))
                           (and (or (eqv? ec #\e) (eqv? ec #\E))
                                (let* ((j (fx+ i 1))
                                       (j (if (and (fx< j len)
                                                   (let ((sc (##string-ref str j)))
                                                     (or (eqv? sc #\+) (eqv? sc #\-))))
                                            (fx+ j 1)
                                            j)))
                                  (and (fx< j len) (digit? j)
                                       (let exp-lp ((k (fx+ j 1)))
                                         (if (fx< k len)
                                           (and (digit? k) (exp-lp (fx+ k 1)))
                                           #t))))))))))))))

(def (read-json-number-slow first-char (reader : BufferedReader))
  ;; read until a JSON terminal and validate strictly against RFC 8259 number grammar
  (let ((sbuf (make-string 16)))
    (string-set! sbuf 0 first-char)
    (let lp ((sbuf sbuf) (cap 16) (len 1))
      (let (char (reader.peek-char-utf8))
        (if (or (eof-object? char)
                (eqv? char #\,)
                (eqv? char #\])
                (eqv? char #\})
                (char-strict-whitespace? char))
          (let* ((str (if (fx= len cap) sbuf (substring sbuf 0 len)))
                 (num (and (valid-json-number-string? str len)
                           (string->number str))))
            (if (and num (finite? num))
              num
              (raise-io-error read-json-number "Invalid JSON number" reader str)))
          (let ((ch (reader.read-char-utf8)))
            (if (fx< len cap)
              (begin
                (string-set! sbuf len ch)
                (lp sbuf cap (fx+ len 1)))
              (let* ((new-cap (fx* cap 2))
                     (new-buf (make-string new-cap)))
                (substring-move! sbuf 0 len new-buf 0)
                (string-set! new-buf len ch)
                (lp new-buf new-cap (fx+ len 1))))))))))

(def (read-json-number first-char (reader : BufferedReader))
  (if (and (not (eqv? first-char #\0)) (is-input-buffer-instance? reader))
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (if bio.closed?
        (read-json-number-slow first-char reader)
        (let* ((buf bio.buf)
               (start bio.rlo)
               (rhi bio.rhi)
               (neg? (eqv? first-char #\-))
               (init-acc (if neg? 0 (fx- (char->integer first-char) 48)))
               (init-dig (if neg? 0 1))
               (max-dig +json-max-fast-digits+))
          (if (and neg? (fx< start rhi) (fx= (u8vector-ref buf start) 48))
            (read-json-number-slow first-char reader)
            (let lp ((i start) (acc init-acc) (dig init-dig))
              (if (fx< i rhi)
                (let ((b (u8vector-ref buf i)))
                  (cond
                   ((and (fx>= b 48) (fx<= b 57) (fx< dig max-dig))
                    (lp (fx+ i 1) (fx+ (fx* acc 10) (fx- b 48)) (fx+ dig 1)))
                   ((and (fx> dig 0)
                         (or (fx= b 44) (fx= b 93) (fx= b 125)
                             (fx= b 32) (fx= b 9) (fx= b 10) (fx= b 13)))
                    (__bio-input-advance! bio i rhi)
                    (if neg? (fx- acc) acc))
                   (else
                    (read-json-number-slow first-char reader))))
                (if (and (fx> dig 0) (memory-input-buffer? bio))
                  (begin
                    (__bio-input-consume! bio)
                    (if neg? (fx- acc) acc))
                  (read-json-number-slow first-char reader))))))))
    (read-json-number-slow first-char reader)))

;;; true / false / null

(def (read-json-true (reader : BufferedReader))
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (let* ((rlo bio.rlo)
             (rhi bio.rhi)
             (rlo+3 (fx+ rlo 3)))
        (if (and (not bio.closed?)
                 (fx<= rlo+3 rhi)
                 (fx= (u8vector-ref bio.buf rlo) #x72)          ; r
                 (fx= (u8vector-ref bio.buf (fx+ rlo 1)) #x75)  ; u
                 (fx= (u8vector-ref bio.buf (fx+ rlo 2)) #x65)) ; e
          (begin
            (__bio-input-advance! bio rlo+3 rhi)
            #t)
          (begin
            (skip-chars '(#\r #\u #\e) reader)
            #t))))
    (begin
      (skip-chars '(#\r #\u #\e) reader)
      #t)))

(def (read-json-false (reader : BufferedReader))
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (let* ((rlo bio.rlo)
             (rhi bio.rhi)
             (rlo+4 (fx+ rlo 4)))
        (if (and (not bio.closed?)
                 (fx<= rlo+4 rhi)
                 (fx= (u8vector-ref bio.buf rlo) #x61)          ; a
                 (fx= (u8vector-ref bio.buf (fx+ rlo 1)) #x6c)  ; l
                 (fx= (u8vector-ref bio.buf (fx+ rlo 2)) #x73)  ; s
                 (fx= (u8vector-ref bio.buf (fx+ rlo 3)) #x65)) ; e
          (begin
            (__bio-input-advance! bio rlo+4 rhi)
            #f)
          (begin
            (skip-chars '(#\a #\l #\s #\e) reader)
            #f))))
    (begin
      (skip-chars '(#\a #\l #\s #\e) reader)
      #f)))

(def (read-json-null (reader : BufferedReader))
  (if (is-input-buffer-instance? reader)
    (using (bio (&interface-instance-object reader) :- basic-input-buffer)
      (let* ((rlo bio.rlo)
             (rhi bio.rhi)
             (rlo+3 (fx+ rlo 3)))
        (if (and (not bio.closed?)
                 (fx<= rlo+3 rhi)
                 (fx= (u8vector-ref bio.buf rlo) #x75)          ; u
                 (fx= (u8vector-ref bio.buf (fx+ rlo 1)) #x6c)  ; l
                 (fx= (u8vector-ref bio.buf (fx+ rlo 2)) #x6c)) ; l
          (begin
            (__bio-input-advance! bio rlo+3 rhi)
            #!void)
          (begin
            (skip-chars '(#\u #\l #\l) reader)
            #!void))))
    (begin
      (skip-chars '(#\u #\l #\l) reader)
      #!void)))

(def (skip-chars chars (reader : BufferedReader))
  (let lp ((rest chars))
    (match rest
      ([char . rest]
       (let (next (reader.read-char-utf8))
         (unless (eqv? next char)
           (raise-invalid-json-token skip-chars reader next)))
       (lp rest))
      (else (void)))))
