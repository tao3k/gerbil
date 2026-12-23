;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0), Go's libraries (BSD) and tidwall/gjson (MIT):
;;; see NOTICE in this directory.
;;; Request bodies, as Coraza v3.8.1's body processors read them: urlencoded, multipart,
;;; JSON, XML and raw
;;;
;;; Each processor fills the transaction's variables as Coraza's does, with the Go libraries
;;; it relies on translated along: its query parser, tidwall/gjson's lenient reading of JSON,
;;; encoding/xml's decoder (not strict, HTML entities and auto-closing elements), and
;;; mime, mime/multipart, net/textproto and mime/quotedprintable for multipart bodies.
;;; Bodies, keys and values are octet strings. Where Go iterates a map (and so in no set
;;; order), the keys go in the order they were first seen.
;;;
;;; Not translated: Coraza writes each multipart file to a temporary file named in
;;; FILES_TMPNAMES; here no file is written and FILES_TMPNAMES stays empty.
(import ./collection
        ./transaction)
(export process-request-body!)

;; Fills the transaction's variables from a request body; #f, or Go's error message.
;; processor: the lowercased REQBODY_PROCESSOR; mime: the request's Content-Type
(def (process-request-body! (tx : transaction) (processor : :string) (body : :string)
                            mime: (mime "")
                            argument-limit: (argument-limit 1000)
                            depth-limit: (depth-limit 1024))
  => (:- (Maybe :string))
  (let (processor (lowercase processor))
    (cond ((equal? processor "urlencoded") (process-urlencoded tx body argument-limit))
          ((equal? processor "multipart") (process-multipart tx body mime))
          ((equal? processor "json") (process-json tx body depth-limit argument-limit))
          ((equal? processor "xml") (process-xml tx body))
          ((equal? processor "raw") (process-raw tx body))
          (else "invalid body processor"))))

;;; Octets
(def (octet s i) (char->integer (string-ref s i)))

(def (index-char (s : :string) (c : :char) (start : :fixnum) (end #f))
  (let (end (or end (string-length s)))
    (let loop ((i start))
      (cond ((fx>= i end) #f)
            ((eqv? (string-ref s i) c) i)
            (else (loop (fx+ i 1)))))))

;; where pat is found in s from start, or #f
(def (search (s : :string) (pat : :string) (start : :fixnum))
  (let* ((n (string-length s)) (m (string-length pat)) (last (fx- n m)))
    (if (fx= m 0)
      (and (fx<= start n) start)
      (let (c (string-ref pat 0))
        (let loop ((i start))
          (cond ((fx> i last) #f)
                ((and (eqv? (string-ref s i) c) (prefix-at? s pat i)) i)
                (else (loop (fx+ i 1)))))))))

(def (prefix-at? (s : :string) (pre : :string) (i : :fixnum))
  (let ((m (string-length pre)))
    (and (fx<= (fx+ i m) (string-length s))
         (let loop ((j 0))
           (or (fx= j m)
               (and (eqv? (string-ref s (fx+ i j)) (string-ref pre j))
                    (loop (fx+ j 1))))))))

(def (has-prefix? s pre) (prefix-at? s pre 0))

(def (has-suffix? (s : :string) (suf : :string))
  (let ((n (string-length s)) (m (string-length suf)))
    (and (fx>= n m) (prefix-at? s suf (fx- n m)))))

(def (string-tail s i) (substring s i (string-length s)))

(def (hex-value c)
  (cond ((and (fx>= c 48) (fx<= c 57)) (fx- c 48))
        ((and (fx>= c 97) (fx<= c 102)) (fx- c 87))
        ((and (fx>= c 65) (fx<= c 70)) (fx- c 55))
        (else #f)))

(def hex-digits "0123456789abcdef")

(def (hex2 b)
  (string (string-ref hex-digits (fxarithmetic-shift-right b 4))
          (string-ref hex-digits (fxand b 15))))

(def (write-byte* b port) (write-char (integer->char b) port))

;;; UTF-8, as Go's unicode/utf8
(def (cont? b) (fx= (fxand b #xC0) #x80))

;; the rune at i and its size; an invalid byte is U+FFFD of size 1
(def (decode-rune (s : :string) (i : :fixnum) (end #f))
  (let* ((end (or end (string-length s))) (n (fx- end i)))
    (if (fx<= n 0)
      (values #xFFFD 0)
      (let (b0 (octet s i))
        (define (at k) (octet s (fx+ i k)))
        (cond
         ((fx< b0 #x80) (values b0 1))
         ((fx< b0 #xC2) (values #xFFFD 1))
         ((fx< b0 #xE0)
          (if (and (fx>= n 2) (cont? (at 1)))
            (values (fxior (fxarithmetic-shift-left (fxand b0 #x1F) 6) (fxand (at 1) #x3F)) 2)
            (values #xFFFD 1)))
         ((fx< b0 #xF0)
          (let ((lo (if (fx= b0 #xE0) #xA0 #x80)) (hi (if (fx= b0 #xED) #x9F #xBF)))
            (if (and (fx>= n 3) (fx<= lo (at 1) hi) (cont? (at 2)))
              (values (fxior (fxarithmetic-shift-left (fxand b0 #x0F) 12)
                             (fxarithmetic-shift-left (fxand (at 1) #x3F) 6)
                             (fxand (at 2) #x3F))
                      3)
              (values #xFFFD 1))))
         ((fx< b0 #xF5)
          (let ((lo (if (fx= b0 #xF0) #x90 #x80)) (hi (if (fx= b0 #xF4) #x8F #xBF)))
            (if (and (fx>= n 4) (fx<= lo (at 1) hi) (cont? (at 2)) (cont? (at 3)))
              (values (fxior (fxarithmetic-shift-left (fxand b0 #x07) 18)
                             (fxarithmetic-shift-left (fxand (at 1) #x3F) 12)
                             (fxarithmetic-shift-left (fxand (at 2) #x3F) 6)
                             (fxand (at 3) #x3F))
                      4)
              (values #xFFFD 1))))
         (else (values #xFFFD 1)))))))

;; Go's utf8.DecodeLastRune on s[0:end]
(def (decode-last-rune (s : :string) (end : :fixnum))
  (let (b (octet s (fx- end 1)))
    (if (fx< b #x80)
      (values b 1)
      (let* ((lim (fxmax 0 (fx- end 4)))
             (start (let loop ((st (fx- end 2)))
                      (cond ((fx< st lim) st)
                            ((not (cont? (octet s st))) st)
                            (else (loop (fx- st 1))))))
             (start (fxmax start 0)))
        (let-values (((r size) (decode-rune s start end)))
          (if (fx= (fx+ start size) end) (values r size) (values #xFFFD 1)))))))

;; a rune's UTF-8, written to a port; surrogates and runes out of range are U+FFFD
(def (write-rune r port)
  (let (r (if (or (fx< r 0) (fx> r #x10FFFF) (fx<= #xD800 r #xDFFF)) #xFFFD r))
    (cond ((fx< r #x80) (write-byte* r port))
          ((fx< r #x800)
           (write-byte* (fxior #xC0 (fxarithmetic-shift-right r 6)) port)
           (write-byte* (fxior #x80 (fxand r #x3F)) port))
          ((fx< r #x10000)
           (write-byte* (fxior #xE0 (fxarithmetic-shift-right r 12)) port)
           (write-byte* (fxior #x80 (fxand (fxarithmetic-shift-right r 6) #x3F)) port)
           (write-byte* (fxior #x80 (fxand r #x3F)) port))
          (else
           (write-byte* (fxior #xF0 (fxarithmetic-shift-right r 18)) port)
           (write-byte* (fxior #x80 (fxand (fxarithmetic-shift-right r 12) #x3F)) port)
           (write-byte* (fxior #x80 (fxand (fxarithmetic-shift-right r 6) #x3F)) port)
           (write-byte* (fxior #x80 (fxand r #x3F)) port)))))

(def (rune->octets r)
  (let (p (open-output-string)) (write-rune r p) (get-output-string p)))

;; unicode.IsSpace
(def (unicode-space? r)
  (or (fx<= 9 r 13) (fx= r 32) (fx= r #x85) (fx= r #xA0) (fx= r #x1680)
      (fx<= #x2000 r #x200A) (fx= r #x2028) (fx= r #x2029) (fx= r #x202F)
      (fx= r #x205F) (fx= r #x3000)))

;; strings.TrimLeftFunc(s, unicode.IsSpace)
(def (trim-left-space (s : :string))
  (let ((n (string-length s)))
    (let loop ((i 0))
      (if (fx>= i n)
        ""
        (let-values (((r size) (decode-rune s i)))
          (if (and (unicode-space? r) (not (and (fx= r #xFFFD) (fx= size 1))))
            (loop (fx+ i size))
            (if (fx= i 0) s (string-tail s i))))))))

;; strings.TrimSpace
(def (trim-space (s : :string))
  (let* ((s (trim-left-space s)))
    (let loop ((end (string-length s)))
      (if (fx= end 0)
        ""
        (let-values (((r size) (decode-last-rune s end)))
          (if (unicode-space? r)
            (loop (fx- end size))
            (if (fx= end (string-length s)) s (substring s 0 end))))))))

;; strings.EqualFold, for the ASCII words it is used with here (ſ and the Kelvin sign
;; fold to s and k, as in Go)
(def (fold-rune r)
  (cond ((fx<= 65 r 90) (fx+ r 32))
        ((fx= r #x17F) 115)
        ((fx= r #x212A) 107)
        (else r)))

(def (equal-fold? (a : :string) (b : :string))
  (let ((na (string-length a)) (nb (string-length b)))
    (let loop ((i 0) (j 0))
      (cond ((and (fx= i na) (fx= j nb)) #t)
            ((or (fx= i na) (fx= j nb)) #f)
            (else
             (let*-values (((ra sa) (decode-rune a i)) ((rb sb) (decode-rune b j)))
               (and (fx= (fold-rune ra) (fold-rune rb))
                    (loop (fx+ i sa) (fx+ j sb)))))))))

;; strconv.IsPrint, close enough for error messages
(def (printable? r)
  (cond ((fx< r #x80) (fx<= #x20 r #x7E))
        ((fx<= r #xA0) #f)
        ((fx= r #xAD) #f)
        ((fx= r #x1680) #f)
        ((fx<= #x2000 r #x200F) #f)
        ((fx<= #x2028 r #x202F) #f)
        ((fx<= #x205F r #x206F) #f)
        ((fx= r #x3000) #f)
        ((fx<= #xE000 r #xF8FF) #f)
        ((fx= r #xFEFF) #f)
        ((fx<= #xFFF9 r #xFFFB) #f)
        (else #t)))

;; strconv.Quote: Go's %q
(def (go-quote (s : :string))
  (let ((n (string-length s)) (p (open-output-string)))
    (write-byte* 34 p)
    (let loop ((i 0))
      (when (fx< i n)
        (let-values (((r size) (decode-rune s i)))
          (cond
           ((and (fx= r #xFFFD) (fx= size 1))
            (display "\\x" p) (display (hex2 (octet s i)) p))
           ((or (fx= r 34) (fx= r 92)) (write-byte* 92 p) (write-char (integer->char r) p))
           ((printable? r) (display (substring s i (fx+ i size)) p))
           ((fx= r 7) (display "\\a" p))
           ((fx= r 8) (display "\\b" p))
           ((fx= r 12) (display "\\f" p))
           ((fx= r 10) (display "\\n" p))
           ((fx= r 13) (display "\\r" p))
           ((fx= r 9) (display "\\t" p))
           ((fx= r 11) (display "\\v" p))
           ((or (fx< r 32) (fx= r 127)) (display "\\x" p) (display (hex2 r) p))
           ((fx< r #x10000)
            (display "\\u" p) (display (hex-padded r 4) p))
           (else (display "\\U" p) (display (hex-padded r 8) p)))
          (loop (fx+ i size)))))
    (write-byte* 34 p)
    (get-output-string p)))

(def (hex-padded n width (upper? #f))
  (let* ((h (number->string n 16))
         (h (if upper? (string-upcase h) h)))
    (if (fx< (string-length h) width)
      (string-append (make-string (fx- width (string-length h)) #\0) h)
      h)))

;;; Raw
(def (process-raw tx body)
  (tx-single-set! tx "REQUEST_BODY" body)
  (tx-single-set! tx "REQUEST_BODY_LENGTH" (number->string (string-length body)))
  #f)

;;; urlencoded: Coraza's url.ParseQuery
(def (query-unescape (s : :string))
  (let ((n (string-length s)) (p (open-output-string)))
    (let loop ((i 0))
      (if (fx>= i n)
        (get-output-string p)
        (let (c (octet s i))
          (cond
           ((fx= c 43) (write-char #\space p) (loop (fx+ i 1)))
           ((and (fx= c 37) (fx< (fx+ i 2) n)
                 (hex-value (octet s (fx+ i 1))) (hex-value (octet s (fx+ i 2))))
            (write-byte* (fx+ (fx* 16 (hex-value (octet s (fx+ i 1))))
                              (hex-value (octet s (fx+ i 2))))
                         p)
            (loop (fx+ i 3)))
           (else (write-byte* c p) (loop (fx+ i 1)))))))))

;; the keys in their first order, a table of their values (newest first), and whether the
;; limit cut it short
(def (parse-query (q : :string) (sep : :char) (limit : :fixnum))
  (let ((table (make-hash-table)) (n (string-length q)))
    (let loop ((start 0) (order []) (total 0))
      (if (fx>= start n)
        (values (reverse order) table #f)
        (let* ((j (or (index-char q sep start) n))
               (pair (substring q start j)))
          (cond
           ((fx= (string-length pair) 0) (loop (fx+ j 1) order total))
           ((and (fx> limit 0) (fx>= total limit)) (values (reverse order) table #t))
           (else
            (let* ((eq (index-char pair #\= 0))
                   (k (query-unescape (if eq (substring pair 0 eq) pair)))
                   (v (query-unescape (if eq (string-tail pair (fx+ eq 1)) "")))
                   (old (hash-ref table k #f)))
              (hash-put! table k (cons v (or old [])))
              (loop (fx+ j 1) (if old order (cons k order)) (fx+ total 1))))))))))

(def (process-urlencoded tx body limit)
  (let-values (((keys table truncated?) (parse-query body #\& limit)))
    (let (args (tx-map tx "ARGS_POST"))
      (for-each (lambda (k) (cmap-set! args k (reverse (hash-ref table k)))) keys))
    (when truncated? (tx-single-set! tx "ARGUMENTS_LIMIT_REACHED" "1"))
    (process-raw tx body)))

;;; JSON: tidwall/gjson v1.18.0, as Coraza flattens it
;; A result is #f (none) or #(type raw str), type one of json string number true false null

;; is the quote at i escaped by the backslashes before it (counted down to lowest)?
(def (quote-escaped? (json : :string) (i : :fixnum) (lowest : :fixnum))
  (and (fx= (octet json (fx- i 1)) 92)
       (let loop ((j (fx- i 2)) (n 0))
         (if (and (fx>= j lowest) (fx= (octet json j) 92))
           (loop (fx- j 1) (fx+ n 1))
           (even? n)))))

;; i is just after the opening quote: the index after the string, its raw text, whether
;; it has escapes, and whether it ended
(def (gj-parse-string (json : :string) (i : :fixnum))
  (let ((n (string-length json)) (s i))
    (let loop ((i i))
      (if (fx>= i n)
        (values i (substring json (fx- s 1) n) #f #f)
        (let (c (octet json i))
          (cond
           ((fx> c 92) (loop (fx+ i 1)))
           ((fx= c 34) (values (fx+ i 1) (substring json (fx- s 1) (fx+ i 1)) #f #t))
           ((fx= c 92)
            (let esc ((i (fx+ i 1)))
              (if (fx>= i n)
                (values i (substring json (fx- s 1) n) #f #f)
                (let (c (octet json i))
                  (if (and (fx= c 34) (not (quote-escaped? json i 1)))
                    (values (fx+ i 1) (substring json (fx- s 1) (fx+ i 1)) #t #t)
                    (esc (fx+ i 1)))))))
           (else (loop (fx+ i 1)))))))))

(def (gj-parse-number (json : :string) (i : :fixnum))
  (let ((n (string-length json)) (s i))
    (let loop ((i (fx+ i 1)))
      (cond ((fx>= i n) (values i (substring json s n)))
            ((let (c (octet json i)) (or (fx<= c 32) (fx= c 44) (fx= c 93) (fx= c 125)))
             (values i (substring json s i)))
            (else (loop (fx+ i 1)))))))

(def (gj-parse-literal (json : :string) (i : :fixnum))
  (let ((n (string-length json)) (s i))
    (let loop ((i (fx+ i 1)))
      (cond ((fx>= i n) (values i (substring json s n)))
            ((let (c (octet json i)) (or (fx< c 97) (fx> c 122))) (values i (substring json s i)))
            (else (loop (fx+ i 1)))))))

;; strconv.ParseUint(s[i:i+4], 16), 0 when it isn't hex
(def (gj-runeit (json : :string) (i : :fixnum))
  (let loop ((k 0) (v 0))
    (if (fx= k 4)
      v
      (let (h (hex-value (octet json (fx+ i k))))
        (if h (loop (fx+ k 1) (fx+ (fx* v 16) h)) 0)))))

(def (gj-unescape (json : :string))
  (let ((n (string-length json)) (p (open-output-string)))
    (let loop ((i 0))
      (if (fx>= i n)
        (get-output-string p)
        (let (c (octet json i))
          (cond
           ((fx< c 32) (get-output-string p))
           ((not (fx= c 92)) (write-byte* c p) (loop (fx+ i 1)))
           ((fx>= (fx+ i 1) n) (get-output-string p))
           (else
            (let* ((i (fx+ i 1)) (e (octet json i)))
              (case e
                ((92) (write-byte* 92 p) (loop (fx+ i 1)))
                ((47) (write-char #\/ p) (loop (fx+ i 1)))
                ((98) (write-byte* 8 p) (loop (fx+ i 1)))
                ((102) (write-byte* 12 p) (loop (fx+ i 1)))
                ((110) (write-byte* 10 p) (loop (fx+ i 1)))
                ((114) (write-byte* 13 p) (loop (fx+ i 1)))
                ((116) (write-byte* 9 p) (loop (fx+ i 1)))
                ((34) (write-byte* 34 p) (loop (fx+ i 1)))
                ((117)
                 (if (fx> (fx+ i 5) n)
                   (get-output-string p)
                   (let* ((r (gj-runeit json (fx+ i 1))) (i (fx+ i 5)))
                     (if (and (fx<= #xD800 r #xDFFF)
                              (fx>= (fx- n i) 6)
                              (fx= (octet json i) 92) (fx= (octet json (fx+ i 1)) 117))
                       (let (r2 (gj-runeit json (fx+ i 2)))
                         (write-rune (if (and (fx< r #xDC00) (fx<= #xDC00 r2 #xDFFF))
                                       (fx+ #x10000
                                            (fxior (fxarithmetic-shift-left (fx- r #xD800) 10)
                                                   (fx- r2 #xDC00)))
                                       #xFFFD)
                                     p)
                         (loop (fx+ i 6)))
                       (begin (write-rune r p) (loop i))))))
                (else (get-output-string p)))))))))))

;; the end of a string in a squashed value: the index of its closing quote, or n
(def (squash-string-end (json : :string) (start : :fixnum))
  (let ((n (string-length json)))
    (let loop ((i start))
      (cond ((fx>= i n) n)
            ((and (fx= (octet json i) 34) (not (quote-escaped? json i start))) i)
            (else (loop (fx+ i 1)))))))

;; i is at an opening { [ or (: the index after its match, and its raw text
(def (gj-parse-squash (json : :string) (i : :fixnum))
  (let ((n (string-length json)) (s i))
    (let loop ((i (fx+ i 1)) (depth 1))
      (if (fx>= i n)
        (values i (substring json s n))
        (let (c (octet json i))
          (cond
           ((fx= c 34) (loop (fx+ (squash-string-end json (fx+ i 1)) 1) depth))
           ((or (fx= c 123) (fx= c 40) (fx= c 91)) (loop (fx+ i 1) (fx+ depth 1)))
           ((or (fx= c 125) (fx= c 41) (fx= c 93))
            (if (fx= depth 1)
              (values (fx+ i 1) (substring json s (fx+ i 1)))
              (loop (fx+ i 1) (fx- depth 1))))
           (else (loop (fx+ i 1) depth))))))))

(def (string-result raw vesc?)
  (let (inner (substring raw 1 (fx- (string-length raw) 1)))
    (vector 'string raw (if vesc? (gj-unescape inner) inner))))

(def (number-start? c)
  (or (fx= c 43) (fx= c 45) (fx<= 48 c 57) (fx= c 105) (fx= c 73) (fx= c 78)))

;; the index after a value, the value, and whether there was one
(def (gj-parse-any (json : :string) (i : :fixnum))
  (let ((n (string-length json)))
    (let loop ((i i))
      (if (fx>= i n)
        (values i #f #f)
        (let (c (octet json i))
          (cond
           ((or (fx= c 123) (fx= c 91))
            (let-values (((i raw) (gj-parse-squash json i)))
              (values i (vector 'json raw #f) #t)))
           ((fx<= c 32) (loop (fx+ i 1)))
           ((fx= c 34)
            (let-values (((i raw vesc ok) (gj-parse-string json (fx+ i 1))))
              (if ok (values i (string-result raw vesc) #t) (values i #f #f))))
           ((or (number-start? c)
                (and (fx= c 110) (fx< (fx+ i 1) n) (not (fx= (octet json (fx+ i 1)) 117))))
            (let-values (((i raw) (gj-parse-number json i)))
              (values i (vector 'number raw #f) #t)))
           ((or (fx= c 110) (fx= c 116) (fx= c 102))
            (let-values (((i raw) (gj-parse-literal json i)))
              (values i (vector (case c ((116) 'true) ((102) 'false) (else 'null)) raw #f) #t)))
           (else (loop (fx+ i 1)))))))))

;; tonum, tolit, tostr: Parse's readings of a top-level value
(def (gj-tonum (json : :string))
  (let ((n (string-length json)))
    (let loop ((i 1))
      (cond ((fx>= i n) json)
            ((let (c (octet json i))
               (or (fx<= c 32) (fx= c 44) (fx= c 93) (fx= c 125)))
             (substring json 0 i))
            (else (loop (fx+ i 1)))))))

(def (gj-tolit (json : :string))
  (let ((n (string-length json)))
    (let loop ((i 1))
      (cond ((fx>= i n) json)
            ((let (c (octet json i)) (or (fx< c 97) (fx> c 122))) (substring json 0 i))
            (else (loop (fx+ i 1)))))))

(def (gj-tostr (json : :string))
  (let ((n (string-length json)))
    (let loop ((i 1))
      (if (fx>= i n)
        (values json (string-tail json 1))
        (let (c (octet json i))
          (cond
           ((fx> c 92) (loop (fx+ i 1)))
           ((fx= c 34) (values (substring json 0 (fx+ i 1)) (substring json 1 i)))
           ((fx= c 92)
            (let esc ((i (fx+ i 1)))
              (cond
               ((fx>= i n) (values json (gj-unescape (string-tail json 1))))
               ((and (fx= (octet json i) 34) (not (quote-escaped? json i 1)))
                (values (substring json 0 (fx+ i 1)) (gj-unescape (substring json 1 i))))
               (else (esc (fx+ i 1))))))
           (else (loop (fx+ i 1)))))))))

(def (gj-parse (json : :string))
  (let ((n (string-length json)))
    (let loop ((i 0))
      (if (fx>= i n)
        #f
        (let (c (octet json i))
          (cond
           ((or (fx= c 123) (fx= c 91)) (vector 'json (string-tail json i) #f))
           ((fx<= c 32) (loop (fx+ i 1)))
           ((or (number-start? c)
                (and (fx= c 110) (fx< (fx+ i 1) n) (not (fx= (octet json (fx+ i 1)) 117))))
            (vector 'number (gj-tonum (string-tail json i)) #f))
           ((fx= c 110) (vector 'null (gj-tolit (string-tail json i)) #f))
           ((fx= c 116) (vector 'true (gj-tolit (string-tail json i)) #f))
           ((fx= c 102) (vector 'false (gj-tolit (string-tail json i)) #f))
           ((fx= c 34)
            (let-values (((raw str) (gj-tostr (string-tail json i))))
              (vector 'string raw str)))
           (else #f)))))))

;; Result.ForEach: iter gets each key (a string, or an index) and value, and says whether
;; to go on
(def (gj-for-each r iter)
  (cond
   ((not r) (void))
   ((not (eq? (vector-ref r 0) 'json)) (iter 0 r))
   (else
    (let* ((json (vector-ref r 1)) (n (string-length json)))
      (let find ((i 0))
        (when (fx< i n)
          (let (c (octet json i))
            (cond ((fx= c 123) (gj-each json (fx+ i 1) #t iter))
                  ((fx= c 91) (gj-each json (fx+ i 1) #f iter))
                  ((fx> c 32) (void))
                  (else (find (fx+ i 1)))))))))))

(def (gj-each (json : :string) (i : :fixnum) obj? iter)
  (let ((n (string-length json)))
    (define (value-at i key next)
      (let skip ((i i))
        (if (and (fx< i n)
                 (let (c (octet json i)) (or (fx<= c 32) (fx= c 44) (fx= c 58))))
          (skip (fx+ i 1))
          (let-values (((i value ok) (gj-parse-any json i)))
            (when (and ok (iter key value))
              (next (fx+ i 1)))))))
    (let loop ((i i) (num -1))
      (when (fx< i n)
        (if obj?
          (if (not (fx= (octet json i) 34))
            (loop (fx+ i 1) num)
            (let-values (((i raw vesc ok) (gj-parse-string json (fx+ i 1))))
              (when ok
                (value-at i (vector-ref (string-result raw vesc) 2)
                          (lambda (i) (loop i num))))))
          (let (num (fx+ num 1))
            (value-at i num (lambda (i) (loop i num)))))))))

;; gjson.Valid
(def (json-space? c) (or (fx= c 32) (fx= c 9) (fx= c 10) (fx= c 13)))

(def (valid-json? (data : :string))
  (let ((n (string-length data)))
    (define (at i) (octet data i))
    (define (valid-payload i)
      (cond ((fx>= i n) #f)
            ((json-space? (at i)) (valid-payload (fx+ i 1)))
            (else
             (let-values (((i ok) (valid-any i)))
               (and ok
                    (let tail ((i i))
                      (cond ((fx>= i n) #t)
                            ((json-space? (at i)) (tail (fx+ i 1)))
                            (else #f))))))))
    (define (valid-any i)
      (if (fx>= i n)
        (values i #f)
        (let (c (at i))
          (cond ((json-space? c) (valid-any (fx+ i 1)))
                ((fx= c 123) (valid-object (fx+ i 1)))
                ((fx= c 91) (valid-array (fx+ i 1)))
                ((fx= c 34) (valid-string (fx+ i 1)))
                ((or (fx= c 45) (fx<= 48 c 57)) (valid-number (fx+ i 1)))
                ((fx= c 116) (valid-word i "true"))
                ((fx= c 102) (valid-word i "false"))
                ((fx= c 110) (valid-word i "null"))
                (else (values i #f))))))
    (define (valid-word i word)
      (let (m (string-length word))
        (if (and (fx<= (fx+ i m) n) (prefix-at? data word i))
          (values (fx+ i m) #t)
          (values (fx+ i 1) #f))))
    (define (valid-object i)
      (cond ((fx>= i n) (values i #f))
            ((json-space? (at i)) (valid-object (fx+ i 1)))
            ((fx= (at i) 125) (values (fx+ i 1) #t))
            ((fx= (at i) 34) (valid-members i))
            (else (values i #f))))
    ;; i is at a key's opening quote
    (define (valid-members i)
      (let*-values (((i ok) (valid-string (fx+ i 1))))
        (if (not ok) (values i #f)
          (let-values (((i ok) (valid-colon i)))
            (if (not ok) (values i #f)
              (let-values (((i ok) (valid-any i)))
                (if (not ok) (values i #f)
                  (let-values (((i ok) (valid-comma i 125)))
                    (cond ((not ok) (values i #f))
                          ((fx= (at i) 125) (values (fx+ i 1) #t))
                          (else
                           (let next ((i (fx+ i 1)))
                             (cond ((fx>= i n) (values i #f))
                                   ((json-space? (at i)) (next (fx+ i 1)))
                                   ((fx= (at i) 34) (valid-members i))
                                   (else (values i #f))))))))))))))
    (define (valid-colon i)
      (cond ((fx>= i n) (values i #f))
            ((json-space? (at i)) (valid-colon (fx+ i 1)))
            ((fx= (at i) 58) (values (fx+ i 1) #t))
            (else (values i #f))))
    (define (valid-comma i end)
      (cond ((fx>= i n) (values i #f))
            ((json-space? (at i)) (valid-comma (fx+ i 1) end))
            ((or (fx= (at i) 44) (fx= (at i) end)) (values i #t))
            (else (values i #f))))
    (define (valid-array i)
      (cond ((fx>= i n) (values i #f))
            ((json-space? (at i)) (valid-array (fx+ i 1)))
            ((fx= (at i) 93) (values (fx+ i 1) #t))
            (else
             (let elems ((i i))
               (if (fx>= i n)
                 (values i #f)
                 (let-values (((i ok) (valid-any i)))
                   (if (not ok) (values i #f)
                     (let-values (((i ok) (valid-comma i 93)))
                       (cond ((not ok) (values i #f))
                             ((fx= (at i) 93) (values (fx+ i 1) #t))
                             (else (elems (fx+ i 1))))))))))))
    (define (valid-string i)
      (cond ((fx>= i n) (values i #f))
            ((fx< (at i) 32) (values i #f))
            ((fx= (at i) 92)
             (let (i (fx+ i 1))
               (cond ((fx= i n) (values i #f))
                     ((memv (at i) '(34 92 47 98 102 110 114 116)) (valid-string (fx+ i 1)))
                     ((fx= (at i) 117)
                      (let hex ((j 0) (i i))
                        (if (fx= j 4)
                          (valid-string (fx+ i 1))
                          (let (i (fx+ i 1))
                            (if (and (fx< i n) (hex-value (at i)))
                              (hex (fx+ j 1) i)
                              (values i #f))))))
                     (else (values i #f)))))
            ((fx= (at i) 34) (values (fx+ i 1) #t))
            (else (valid-string (fx+ i 1)))))
    (define (digits i)
      (if (and (fx< i n) (fx<= 48 (at i) 57)) (digits (fx+ i 1)) i))
    (define (valid-number i)
      (let (i (fx- i 1))
        (define (int-part i)
          (if (fx= i n)
            (values i #f)
            (frac (if (fx= (at i) 48) (fx+ i 1) (digits i)))))
        (define (frac i)
          (cond ((fx= i n) (values i #t))
                ((fx= (at i) 46)
                 (let (i (fx+ i 1))
                   (cond ((fx= i n) (values i #f))
                         ((not (fx<= 48 (at i) 57)) (values i #f))
                         (else (expo (digits (fx+ i 1)))))))
                (else (expo i))))
        (define (expo i)
          (cond ((fx= i n) (values i #t))
                ((or (fx= (at i) 101) (fx= (at i) 69))
                 (let (i (fx+ i 1))
                   (if (fx= i n)
                     (values i #f)
                     (let (i (if (or (fx= (at i) 43) (fx= (at i) 45)) (fx+ i 1) i))
                       (cond ((fx= i n) (values i #f))
                             ((not (fx<= 48 (at i) 57)) (values i #f))
                             (else (values (digits (fx+ i 1)) #t)))))))
                (else (values i #t))))
        (if (fx= (at i) 45)
          (let (i (fx+ i 1))
            (cond ((fx= i n) (values i #f))
                  ((not (fx<= 48 (at i) 57)) (values i #f))
                  (else (int-part i))))
          (int-part i))))
    (valid-payload 0)))

(def (json-nesting-exceeds? (s : :string) (limit : :fixnum))
  (let ((n (string-length s)))
    (let loop ((i 0) (depth 0) (in-string? #f) (escaped? #f))
      (if (fx>= i n)
        #f
        (let (c (octet s i))
          (cond
           (in-string?
            (cond (escaped? (loop (fx+ i 1) depth #t #f))
                  ((fx= c 92) (loop (fx+ i 1) depth #t #t))
                  ((fx= c 34) (loop (fx+ i 1) depth #f #f))
                  (else (loop (fx+ i 1) depth #t #f))))
           ((fx= c 34) (loop (fx+ i 1) depth #t #f))
           ((or (fx= c 123) (fx= c 91))
            (or (fx> (fx+ depth 1) limit) (loop (fx+ i 1) (fx+ depth 1) #f #f)))
           ((or (fx= c 125) (fx= c 93)) (loop (fx+ i 1) (fx- depth 1) #f #f))
           (else (loop (fx+ i 1) depth #f #f))))))))

(def max-recursion-message "max recursion reached while reading json object")

;; readJSON: the keys in their first order, their values (newest first), whether the
;; argument limit cut it short, and #f or the error
(def (read-json (s : :string) (max-recursion : :fixnum) (limit : :fixnum))
  (let ((table (make-hash-table)) (order [])
        (budget (fxmax (fx* (string-length s) 8) 4096))
        (used 0) (args 0) (lens 0))
    (define (add! k v)
      (let (old (hash-ref table k #f))
        (unless old (set! order (cons k order)))
        (hash-put! table k (cons v (or old [])))))
    (define (limited? n) (and (fx> limit 0) (fx>= n limit)))
    (define (read-items r obj-key max-recursion)
      (cond
       ((limited? args) (values #t #f))
       ((fx<= max-recursion 0) (values #f max-recursion-message))
       (else
        (let ((array-len 0) (truncated? #f) (err #f))
          (gj-for-each
           r
           (lambda (key value)
             (if (limited? args)
               (begin (set! truncated? #t) #f)
               (let (k (string-append obj-key "."
                                      (if (string? key)
                                        key
                                        (begin (set! array-len (fx+ array-len 1))
                                               (number->string key)))))
                 (case (vector-ref value 0)
                   ((json)
                    (let-values (((t e) (read-items value k (fx- max-recursion 1))))
                      (set! truncated? (or truncated? t))
                      (set! err e)
                      (not e)))
                   (else
                    (let (v (case (vector-ref value 0)
                              ((string) (vector-ref value 2))
                              ((null) "")
                              (else (vector-ref value 1))))
                      (if (fx> (fx+ used (string-length k) (string-length v)) budget)
                        (begin (set! err 'budget) #f)
                        (begin
                          (add! k v)
                          (set! used (fx+ used (string-length k) (string-length v)))
                          (set! args (fx+ args 1))
                          #t)))))))))
          (when (and (fx> array-len 0) (not truncated?) (not err))
            (if (limited? lens)
              (set! truncated? #t)
              (let (len (number->string array-len))
                (if (fx> (fx+ used (string-length obj-key) (string-length len)) budget)
                  (set! err 'budget)
                  (begin
                    (add! obj-key len)
                    (set! used (fx+ used (string-length obj-key) (string-length len)))
                    (set! lens (fx+ lens 1)))))))
          (values truncated? err)))))
    (let-values (((truncated? err) (read-items (gj-parse s) "json" max-recursion)))
      (values (reverse order) table truncated?
              (cond
               ((eq? err 'budget)
                (string-append "flattened form exceeds the " (number->string budget)
                               " byte budget for a " (number->string (string-length s))
                               " byte body"))
               (err err)
               ((json-nesting-exceeds? s max-recursion) max-recursion-message)
               ((not (valid-json? s)) "invalid JSON")
               (else #f))))))

(def (process-json tx body depth-limit limit)
  (let-values (((keys table truncated? err) (read-json body depth-limit limit)))
    (let (args (tx-map tx "ARGS_POST"))
      (for-each (lambda (k)
                  (for-each (lambda (v) (cmap-add! args k v)) (reverse (hash-ref table k))))
                keys))
    (when truncated? (tx-single-set! tx "ARGUMENTS_LIMIT_REACHED" "1"))
    (or err
        (begin (cmap-set! (tx-map tx "TX") "json_request_body" [body]) #f))))

;;; XML: encoding/xml's Decoder, not strict, with HTMLAutoClose and HTMLEntity

;; a growing octet string
(defstruct sbuf (str len) final: #t)

(def (new-sbuf) (make-sbuf (make-string 64) 0))

(def (sbuf-put! (b : sbuf) (byte : :fixnum))
  (let ((s (sbuf-str b)) (n (sbuf-len b)))
    (when (fx= n (string-length s))
      (let (new (make-string (fx* 2 (string-length s))))
        (substring-move! s 0 n new 0)
        (sbuf-str-set! b new)))
    (string-set! (sbuf-str b) n (integer->char byte))
    (sbuf-len-set! b (fx+ n 1))))

(def (sbuf-put-string! b (s : :string))
  (let loop ((i 0))
    (when (fx< i (string-length s))
      (sbuf-put! b (octet s i))
      (loop (fx+ i 1)))))

(def (sbuf-string (b : sbuf) (start : :fixnum) (end : :fixnum))
  (substring (sbuf-str b) start end))

(def (sbuf-contents (b : sbuf)) (sbuf-string b 0 (sbuf-len b)))

;; XML names: encoding/xml's first and second tables (lo hi stride ...)
(def xml-first
  #(#x3A #x3A 1 #x41 #x5A 1 #x5F #x5F 1 #x61 #x7A 1 #xC0 #xD6 1 #xD8 #xF6 1 #xF8 #xFF 1 #x100
    #x131 1 #x134 #x13E 1 #x141 #x148 1 #x14A #x17E 1 #x180 #x1C3 1 #x1CD #x1F0 1 #x1F4 #x1F5
    1 #x1FA #x217 1 #x250 #x2A8 1 #x2BB #x2C1 1 #x386 #x386 1 #x388 #x38A 1 #x38C #x38C 1
    #x38E #x3A1 1 #x3A3 #x3CE 1 #x3D0 #x3D6 1 #x3DA #x3E0 2 #x3E2 #x3F3 1 #x401 #x40C 1 #x40E
    #x44F 1 #x451 #x45C 1 #x45E #x481 1 #x490 #x4C4 1 #x4C7 #x4C8 1 #x4CB #x4CC 1 #x4D0 #x4EB
    1 #x4EE #x4F5 1 #x4F8 #x4F9 1 #x531 #x556 1 #x559 #x559 1 #x561 #x586 1 #x5D0 #x5EA 1
    #x5F0 #x5F2 1 #x621 #x63A 1 #x641 #x64A 1 #x671 #x6B7 1 #x6BA #x6BE 1 #x6C0 #x6CE 1 #x6D0
    #x6D3 1 #x6D5 #x6D5 1 #x6E5 #x6E6 1 #x905 #x939 1 #x93D #x93D 1 #x958 #x961 1 #x985 #x98C
    1 #x98F #x990 1 #x993 #x9A8 1 #x9AA #x9B0 1 #x9B2 #x9B2 1 #x9B6 #x9B9 1 #x9DC #x9DD 1
    #x9DF #x9E1 1 #x9F0 #x9F1 1 #xA05 #xA0A 1 #xA0F #xA10 1 #xA13 #xA28 1 #xA2A #xA30 1 #xA32
    #xA33 1 #xA35 #xA36 1 #xA38 #xA39 1 #xA59 #xA5C 1 #xA5E #xA5E 1 #xA72 #xA74 1 #xA85 #xA8B
    1 #xA8D #xA8D 1 #xA8F #xA91 1 #xA93 #xAA8 1 #xAAA #xAB0 1 #xAB2 #xAB3 1 #xAB5 #xAB9 1
    #xABD #xAE0 35 #xB05 #xB0C 1 #xB0F #xB10 1 #xB13 #xB28 1 #xB2A #xB30 1 #xB32 #xB33 1 #xB36
    #xB39 1 #xB3D #xB3D 1 #xB5C #xB5D 1 #xB5F #xB61 1 #xB85 #xB8A 1 #xB8E #xB90 1 #xB92 #xB95
    1 #xB99 #xB9A 1 #xB9C #xB9C 1 #xB9E #xB9F 1 #xBA3 #xBA4 1 #xBA8 #xBAA 1 #xBAE #xBB5 1
    #xBB7 #xBB9 1 #xC05 #xC0C 1 #xC0E #xC10 1 #xC12 #xC28 1 #xC2A #xC33 1 #xC35 #xC39 1 #xC60
    #xC61 1 #xC85 #xC8C 1 #xC8E #xC90 1 #xC92 #xCA8 1 #xCAA #xCB3 1 #xCB5 #xCB9 1 #xCDE #xCDE
    1 #xCE0 #xCE1 1 #xD05 #xD0C 1 #xD0E #xD10 1 #xD12 #xD28 1 #xD2A #xD39 1 #xD60 #xD61 1
    #xE01 #xE2E 1 #xE30 #xE30 1 #xE32 #xE33 1 #xE40 #xE45 1 #xE81 #xE82 1 #xE84 #xE84 1 #xE87
    #xE88 1 #xE8A #xE8D 3 #xE94 #xE97 1 #xE99 #xE9F 1 #xEA1 #xEA3 1 #xEA5 #xEA7 2 #xEAA #xEAB
    1 #xEAD #xEAE 1 #xEB0 #xEB0 1 #xEB2 #xEB3 1 #xEBD #xEBD 1 #xEC0 #xEC4 1 #xF40 #xF47 1
    #xF49 #xF69 1 #x10A0 #x10C5 1 #x10D0 #x10F6 1 #x1100 #x1100 1 #x1102 #x1103 1 #x1105
    #x1107 1 #x1109 #x1109 1 #x110B #x110C 1 #x110E #x1112 1 #x113C #x1140 2 #x114C #x1150 2
    #x1154 #x1155 1 #x1159 #x1159 1 #x115F #x1161 1 #x1163 #x1169 2 #x116D #x116E 1 #x1172
    #x1173 1 #x1175 #x119E 41 #x11A8 #x11AB 3 #x11AE #x11AF 1 #x11B7 #x11B8 1 #x11BA #x11BA 1
    #x11BC #x11C2 1 #x11EB #x11F0 5 #x11F9 #x11F9 1 #x1E00 #x1E9B 1 #x1EA0 #x1EF9 1 #x1F00
    #x1F15 1 #x1F18 #x1F1D 1 #x1F20 #x1F45 1 #x1F48 #x1F4D 1 #x1F50 #x1F57 1 #x1F59 #x1F5B 2
    #x1F5D #x1F5D 1 #x1F5F #x1F7D 1 #x1F80 #x1FB4 1 #x1FB6 #x1FBC 1 #x1FBE #x1FBE 1 #x1FC2
    #x1FC4 1 #x1FC6 #x1FCC 1 #x1FD0 #x1FD3 1 #x1FD6 #x1FDB 1 #x1FE0 #x1FEC 1 #x1FF2 #x1FF4 1
    #x1FF6 #x1FFC 1 #x2126 #x2126 1 #x212A #x212B 1 #x212E #x212E 1 #x2180 #x2182 1 #x3007
    #x3007 1 #x3021 #x3029 1 #x3041 #x3094 1 #x30A1 #x30FA 1 #x3105 #x312C 1 #x4E00 #x9FA5 1
    #xAC00 #xD7A3 1))

(def xml-second
  #(#x2D #x2E 1 #x30 #x39 1 #xB7 #xB7 1 #x2D0 #x2D1 1 #x300 #x345 1 #x360 #x361 1 #x387 #x387
    1 #x483 #x486 1 #x591 #x5A1 1 #x5A3 #x5B9 1 #x5BB #x5BD 1 #x5BF #x5BF 1 #x5C1 #x5C2 1
    #x5C4 #x640 124 #x64B #x652 1 #x660 #x669 1 #x670 #x670 1 #x6D6 #x6DC 1 #x6DD #x6DF 1
    #x6E0 #x6E4 1 #x6E7 #x6E8 1 #x6EA #x6ED 1 #x6F0 #x6F9 1 #x901 #x903 1 #x93C #x93C 1 #x93E
    #x94C 1 #x94D #x94D 1 #x951 #x954 1 #x962 #x963 1 #x966 #x96F 1 #x981 #x983 1 #x9BC #x9BC
    1 #x9BE #x9BF 1 #x9C0 #x9C4 1 #x9C7 #x9C8 1 #x9CB #x9CD 1 #x9D7 #x9D7 1 #x9E2 #x9E3 1
    #x9E6 #x9EF 1 #xA02 #xA3C 58 #xA3E #xA3F 1 #xA40 #xA42 1 #xA47 #xA48 1 #xA4B #xA4D 1 #xA66
    #xA6F 1 #xA70 #xA71 1 #xA81 #xA83 1 #xABC #xABC 1 #xABE #xAC5 1 #xAC7 #xAC9 1 #xACB #xACD
    1 #xAE6 #xAEF 1 #xB01 #xB03 1 #xB3C #xB3C 1 #xB3E #xB43 1 #xB47 #xB48 1 #xB4B #xB4D 1
    #xB56 #xB57 1 #xB66 #xB6F 1 #xB82 #xB83 1 #xBBE #xBC2 1 #xBC6 #xBC8 1 #xBCA #xBCD 1 #xBD7
    #xBD7 1 #xBE7 #xBEF 1 #xC01 #xC03 1 #xC3E #xC44 1 #xC46 #xC48 1 #xC4A #xC4D 1 #xC55 #xC56
    1 #xC66 #xC6F 1 #xC82 #xC83 1 #xCBE #xCC4 1 #xCC6 #xCC8 1 #xCCA #xCCD 1 #xCD5 #xCD6 1
    #xCE6 #xCEF 1 #xD02 #xD03 1 #xD3E #xD43 1 #xD46 #xD48 1 #xD4A #xD4D 1 #xD57 #xD57 1 #xD66
    #xD6F 1 #xE31 #xE31 1 #xE34 #xE3A 1 #xE46 #xE46 1 #xE47 #xE4E 1 #xE50 #xE59 1 #xEB1 #xEB1
    1 #xEB4 #xEB9 1 #xEBB #xEBC 1 #xEC6 #xEC6 1 #xEC8 #xECD 1 #xED0 #xED9 1 #xF18 #xF19 1
    #xF20 #xF29 1 #xF35 #xF39 2 #xF3E #xF3F 1 #xF71 #xF84 1 #xF86 #xF8B 1 #xF90 #xF95 1 #xF97
    #xF97 1 #xF99 #xFAD 1 #xFB1 #xFB7 1 #xFB9 #xFB9 1 #x20D0 #x20DC 1 #x20E1 #x3005 3876
    #x302A #x302F 1 #x3031 #x3035 1 #x3099 #x309A 1 #x309D #x309E 1 #x30FC #x30FE 1))

(def (in-table? (table : :vector) (r : :fixnum))
  (let ((n (vector-length table)))
    (let loop ((i 0))
      (and (fx< i n)
           (let ((lo (vector-ref table i)) (hi (vector-ref table (fx+ i 1)))
                 (stride (vector-ref table (fx+ i 2))))
             (cond ((fx< r lo) #f)
                   ((fx<= r hi) (fx= 0 (fxmodulo (fx- r lo) stride)))
                   (else (loop (fx+ i 3)))))))))

(def (xml-name? (s : :string))
  (let ((n (string-length s)))
    (and (fx> n 0)
         (let-values (((r size) (decode-rune s 0)))
           (and (not (and (fx= r #xFFFD) (fx= size 1)))
                (in-table? xml-first r)
                (let loop ((i size))
                  (or (fx>= i n)
                      (let-values (((r size) (decode-rune s i)))
                        (and (not (and (fx= r #xFFFD) (fx= size 1)))
                             (or (in-table? xml-first r) (in-table? xml-second r))
                             (loop (fx+ i size)))))))))))

(def (name-byte? b)
  (or (fx<= 65 b 90) (fx<= 97 b 122) (fx<= 48 b 57)
      (fx= b 95) (fx= b 58) (fx= b 46) (fx= b 45)))

(def html-entities
  (let (h (make-hash-table))
    (for-each (lambda (e) (hash-put! h (car e) (rune->octets (cdr e))))
              '(("nbsp" . #xA0) ("iexcl" . #xA1) ("cent" . #xA2) ("pound" . #xA3) ("curren" . #xA4) ("yen"
                . #xA5) ("brvbar" . #xA6) ("sect" . #xA7) ("uml" . #xA8) ("copy" . #xA9) ("ordf" . #xAA)
                ("laquo" . #xAB) ("not" . #xAC) ("shy" . #xAD) ("reg" . #xAE) ("macr" . #xAF) ("deg" .
                #xB0) ("plusmn" . #xB1) ("sup2" . #xB2) ("sup3" . #xB3) ("acute" . #xB4) ("micro" . #xB5)
                ("para" . #xB6) ("middot" . #xB7) ("cedil" . #xB8) ("sup1" . #xB9) ("ordm" . #xBA)
                ("raquo" . #xBB) ("frac14" . #xBC) ("frac12" . #xBD) ("frac34" . #xBE) ("iquest" . #xBF)
                ("Agrave" . #xC0) ("Aacute" . #xC1) ("Acirc" . #xC2) ("Atilde" . #xC3) ("Auml" . #xC4)
                ("Aring" . #xC5) ("AElig" . #xC6) ("Ccedil" . #xC7) ("Egrave" . #xC8) ("Eacute" . #xC9)
                ("Ecirc" . #xCA) ("Euml" . #xCB) ("Igrave" . #xCC) ("Iacute" . #xCD) ("Icirc" . #xCE)
                ("Iuml" . #xCF) ("ETH" . #xD0) ("Ntilde" . #xD1) ("Ograve" . #xD2) ("Oacute" . #xD3)
                ("Ocirc" . #xD4) ("Otilde" . #xD5) ("Ouml" . #xD6) ("times" . #xD7) ("Oslash" . #xD8)
                ("Ugrave" . #xD9) ("Uacute" . #xDA) ("Ucirc" . #xDB) ("Uuml" . #xDC) ("Yacute" . #xDD)
                ("THORN" . #xDE) ("szlig" . #xDF) ("agrave" . #xE0) ("aacute" . #xE1) ("acirc" . #xE2)
                ("atilde" . #xE3) ("auml" . #xE4) ("aring" . #xE5) ("aelig" . #xE6) ("ccedil" . #xE7)
                ("egrave" . #xE8) ("eacute" . #xE9) ("ecirc" . #xEA) ("euml" . #xEB) ("igrave" . #xEC)
                ("iacute" . #xED) ("icirc" . #xEE) ("iuml" . #xEF) ("eth" . #xF0) ("ntilde" . #xF1)
                ("ograve" . #xF2) ("oacute" . #xF3) ("ocirc" . #xF4) ("otilde" . #xF5) ("ouml" . #xF6)
                ("divide" . #xF7) ("oslash" . #xF8) ("ugrave" . #xF9) ("uacute" . #xFA) ("ucirc" . #xFB)
                ("uuml" . #xFC) ("yacute" . #xFD) ("thorn" . #xFE) ("yuml" . #xFF) ("fnof" . #x192)
                ("Alpha" . #x391) ("Beta" . #x392) ("Gamma" . #x393) ("Delta" . #x394) ("Epsilon" . #x395)
                ("Zeta" . #x396) ("Eta" . #x397) ("Theta" . #x398) ("Iota" . #x399) ("Kappa" . #x39A)
                ("Lambda" . #x39B) ("Mu" . #x39C) ("Nu" . #x39D) ("Xi" . #x39E) ("Omicron" . #x39F) ("Pi"
                . #x3A0) ("Rho" . #x3A1) ("Sigma" . #x3A3) ("Tau" . #x3A4) ("Upsilon" . #x3A5) ("Phi" .
                #x3A6) ("Chi" . #x3A7) ("Psi" . #x3A8) ("Omega" . #x3A9) ("alpha" . #x3B1) ("beta" .
                #x3B2) ("gamma" . #x3B3) ("delta" . #x3B4) ("epsilon" . #x3B5) ("zeta" . #x3B6) ("eta" .
                #x3B7) ("theta" . #x3B8) ("iota" . #x3B9) ("kappa" . #x3BA) ("lambda" . #x3BB) ("mu" .
                #x3BC) ("nu" . #x3BD) ("xi" . #x3BE) ("omicron" . #x3BF) ("pi" . #x3C0) ("rho" . #x3C1)
                ("sigmaf" . #x3C2) ("sigma" . #x3C3) ("tau" . #x3C4) ("upsilon" . #x3C5) ("phi" . #x3C6)
                ("chi" . #x3C7) ("psi" . #x3C8) ("omega" . #x3C9) ("thetasym" . #x3D1) ("upsih" . #x3D2)
                ("piv" . #x3D6) ("bull" . #x2022) ("hellip" . #x2026) ("prime" . #x2032) ("Prime" .
                #x2033) ("oline" . #x203E) ("frasl" . #x2044) ("weierp" . #x2118) ("image" . #x2111)
                ("real" . #x211C) ("trade" . #x2122) ("alefsym" . #x2135) ("larr" . #x2190) ("uarr" .
                #x2191) ("rarr" . #x2192) ("darr" . #x2193) ("harr" . #x2194) ("crarr" . #x21B5) ("lArr" .
                #x21D0) ("uArr" . #x21D1) ("rArr" . #x21D2) ("dArr" . #x21D3) ("hArr" . #x21D4) ("forall"
                . #x2200) ("part" . #x2202) ("exist" . #x2203) ("empty" . #x2205) ("nabla" . #x2207)
                ("isin" . #x2208) ("notin" . #x2209) ("ni" . #x220B) ("prod" . #x220F) ("sum" . #x2211)
                ("minus" . #x2212) ("lowast" . #x2217) ("radic" . #x221A) ("prop" . #x221D) ("infin" .
                #x221E) ("ang" . #x2220) ("and" . #x2227) ("or" . #x2228) ("cap" . #x2229) ("cup" .
                #x222A) ("int" . #x222B) ("there4" . #x2234) ("sim" . #x223C) ("cong" . #x2245) ("asymp" .
                #x2248) ("ne" . #x2260) ("equiv" . #x2261) ("le" . #x2264) ("ge" . #x2265) ("sub" .
                #x2282) ("sup" . #x2283) ("nsub" . #x2284) ("sube" . #x2286) ("supe" . #x2287) ("oplus" .
                #x2295) ("otimes" . #x2297) ("perp" . #x22A5) ("sdot" . #x22C5) ("lceil" . #x2308)
                ("rceil" . #x2309) ("lfloor" . #x230A) ("rfloor" . #x230B) ("lang" . #x2329) ("rang" .
                #x232A) ("loz" . #x25CA) ("spades" . #x2660) ("clubs" . #x2663) ("hearts" . #x2665)
                ("diams" . #x2666) ("quot" . #x22) ("amp" . #x26) ("lt" . #x3C) ("gt" . #x3E) ("OElig" .
                #x152) ("oelig" . #x153) ("Scaron" . #x160) ("scaron" . #x161) ("Yuml" . #x178) ("circ" .
                #x2C6) ("tilde" . #x2DC) ("ensp" . #x2002) ("emsp" . #x2003) ("thinsp" . #x2009) ("zwnj" .
                #x200C) ("zwj" . #x200D) ("lrm" . #x200E) ("rlm" . #x200F) ("ndash" . #x2013) ("mdash" .
                #x2014) ("lsquo" . #x2018) ("rsquo" . #x2019) ("sbquo" . #x201A) ("ldquo" . #x201C)
                ("rdquo" . #x201D) ("bdquo" . #x201E) ("dagger" . #x2020) ("Dagger" . #x2021) ("permil" .
                #x2030) ("lsaquo" . #x2039) ("rsaquo" . #x203A) ("euro" . #x20AC)))
    (for-each (lambda (e) (hash-put! h (car e) (cdr e)))
              '(("lt" . "<") ("gt" . ">") ("amp" . "&") ("apos" . "'") ("quot" . "\"")))
    h))

(def html-auto-close
  '("basefont" "br" "area" "link" "img" "param" "hr" "input" "col" "frame" "isindex"
    "base" "meta"))

(def (in-character-range? r)
  (or (fx= r 9) (fx= r 10) (fx= r 13)
      (fx<= #x20 r #xD7FF) (fx<= #xE000 r #xFFFD) (fx<= #x10000 r #x10FFFF)))

;; xml.SyntaxError, and other errors
(defstruct xml-error (syntax? message line) final: #t)

(def (xml-error-text (e : xml-error))
  (if (xml-error-syntax? e)
    (string-append "XML syntax error on line " (number->string (xml-error-line e)) ": "
                   (xml-error-message e))
    (xml-error-message e)))

(def (unexpected-eof? e)
  (and (xml-error? e) (xml-error-syntax? e) (equal? (xml-error-message e) "unexpected EOF")))

;; procInst: a parameter of <?xml ...?>
(def (proc-inst-param param (s : :string))
  (let* ((param (string-append param "=")) (lenp (string-length param)) (n (string-length s)))
    (let loop ((i 0))
      (if (fx>= i n)
        ""
        (let (k (search s param i))
          (if (or (not k) (fx>= (fx+ lenp (fx- k i)) (fx- n i)))
            ""
            (let ((c (octet s (fx+ k lenp))) (i (fx+ k lenp 1)))
              (if (or (fx= c 39) (fx= c 34))
                (let (j (index-char s (integer->char c) i))
                  (if j (substring s i j) ""))
                (loop i)))))))))

;; the attribute values and the trimmed character data of an XML body, or an error message
(def (read-xml (s : :string))
  (let ((n (string-length s)) (pos 0) (next-byte -1) (err #f) (line 1)
        (buf (new-sbuf)) (stk []) (need-close? #f) (to-close #f) (next-token #f))
    (define (syntax-error! msg) (set! err (make-xml-error #t msg line)) #f)
    (define (getc)
      (cond (err #f)
            ((fx>= next-byte 0)
             (let (b next-byte)
               (set! next-byte -1)
               (when (fx= b 10) (set! line (fx+ line 1)))
               b))
            ((fx>= pos n) (set! err 'eof) #f)
            (else
             (let (b (octet s pos))
               (set! pos (fx+ pos 1))
               (when (fx= b 10) (set! line (fx+ line 1)))
               b))))
    (define (mustgetc)
      (or (getc)
          (begin (when (eq? err 'eof) (syntax-error! "unexpected EOF")) #f)))
    (define (ungetc b)
      (when (fx= b 10) (set! line (fx- line 1)))
      (set! next-byte b))
    (define (space)
      (let (b (getc))
        (when b
          (if (or (fx= b 32) (fx= b 13) (fx= b 10) (fx= b 9))
            (space)
            (ungetc b)))))
    (define (read-name)
      (let (b (mustgetc))
        (cond ((not b) #f)
              ((and (fx< b 128) (not (name-byte? b))) (ungetc b) #f)
              (else
               (sbuf-put! buf b)
               (let loop ()
                 (let (b (mustgetc))
                   (cond ((not b) #f)
                         ((and (fx< b 128) (not (name-byte? b))) (ungetc b) #t)
                         (else (sbuf-put! buf b) (loop)))))))))
    (define (name)
      (sbuf-len-set! buf 0)
      (and (read-name)
           (let (b (sbuf-contents buf))
             (if (xml-name? b) b (syntax-error! (string-append "invalid XML name: " b))))))
    ;; (space . local), or #f
    (define (nsname)
      (let (s (name))
        (and s
             (let* ((colon (index-char s #\: 0))
                    (colon2 (and colon (index-char s #\: (fx+ colon 1)))))
               (cond (colon2 #f)
                     ((or (not colon) (fx= colon 0) (fx= colon (fx- (string-length s) 1)))
                      (cons "" s))
                     (else (cons (substring s 0 colon) (string-tail s (fx+ colon 1)))))))))
    ;; after &: #t to go on, #f on an error
    (define (entity)
      (let ((before (sbuf-len buf)))
        (sbuf-put! buf 38)
        (let (b (mustgetc))
          (cond
           ((not b) #f)
           ((fx= b 35)
            (sbuf-put! buf 35)
            (let* ((b (mustgetc))
                   (base (if (eqv? b 120) 16 10))
                   (b (if (eqv? b 120) (begin (sbuf-put! buf 120) (mustgetc)) b)))
              (and b
                   (let ((start (sbuf-len buf)))
                     (let digits ((b b))
                       (if (or (fx<= 48 b 57)
                               (and (fx= base 16) (or (fx<= 97 b 102) (fx<= 65 b 70))))
                         (begin (sbuf-put! buf b)
                                (let (b (mustgetc)) (and b (digits b))))
                         (begin
                           (if (not (fx= b 59))
                             (ungetc b)
                             (let (text (sbuf-string buf start (sbuf-len buf)))
                               (sbuf-put! buf 59)
                               (let (v (and (fx> (string-length text) 0)
                                            (string->number text base)))
                                 (when (and v (<= v #x10FFFF))
                                   (sbuf-len-set! buf before)
                                   (sbuf-put-string! buf (rune->octets v))))))
                           #t)))))))
           (else
            (ungetc b)
            (if (and (not (read-name)) err)
              #f
              (let (b (mustgetc))
                (and b
                     (begin
                       (if (not (fx= b 59))
                         (ungetc b)
                         (let (name (sbuf-string buf (fx+ before 1) (sbuf-len buf)))
                           (sbuf-put! buf 59)
                           (when (xml-name? name)
                             (let (text (hash-get html-entities name))
                               (when text
                                 (sbuf-len-set! buf before)
                                 (sbuf-put-string! buf text))))))
                       #t)))))))))
    ;; character data, an attribute's value (quote is its quote) or CDATA; #f on an error
    (define (text q cdata?)
      (sbuf-len-set! buf 0)
      (let (trunc
            (let input ((b0 0) (b1 0))
              (let (b (getc))
                (cond
                 ((not b)
                  (if cdata?
                    (begin (when (eq? err 'eof)
                             (syntax-error! "unexpected EOF in CDATA section"))
                           #f)
                    0))
                 ((and (fx< q 0) (fx= b0 93) (fx= b1 93) (fx= b 62))
                  (if cdata? 2 (syntax-error! "unescaped ]]> not in CDATA section")))
                 ((and (fx= b 60) (not cdata?))
                  (if (fx>= q 0)
                    (syntax-error! "unescaped < inside quoted string")
                    (begin (ungetc 60) 0)))
                 ((and (fx>= q 0) (fx= b q)) 0)
                 ((and (fx= b 38) (not cdata?))
                  (and (entity) (input 0 0)))
                 (else
                  (cond ((fx= b 13) (sbuf-put! buf 10))
                        ((and (fx= b1 13) (fx= b 10)) (void))
                        (else (sbuf-put! buf b)))
                  (input b1 b))))))
        (and trunc
             (let (data (sbuf-string buf 0 (fx- (sbuf-len buf) trunc)))
               (let check ((i 0))
                 (if (fx>= i (string-length data))
                   data
                   (let-values (((r size) (decode-rune data i)))
                     (cond ((and (fx= r #xFFFD) (fx= size 1)) (syntax-error! "invalid UTF-8"))
                           ((not (in-character-range? r))
                            (syntax-error! (string-append "illegal character code U+"
                                                          (hex-padded r 4 #t))))
                           (else (check (fx+ i size)))))))))))
    (define (attrval)
      (let (b (mustgetc))
        (cond
         ((not b) #f)
         ((or (fx= b 34) (fx= b 39)) (text b #f))
         (else
          (ungetc b)
          (sbuf-len-set! buf 0)
          (let loop ()
            (let (b (mustgetc))
              (cond ((not b) #f)
                    ((or (fx<= 97 b 122) (fx<= 65 b 90) (fx<= 48 b 57)
                         (fx= b 95) (fx= b 58) (fx= b 45))
                     (sbuf-put! buf b) (loop))
                    (else (ungetc b) (sbuf-contents buf)))))))))
    (define (end-tag)
      (let (nm (nsname))
        (if (not nm)
          (begin (unless err (syntax-error! "expected element name after </")) #f)
          (begin
            (space)
            (let (b (mustgetc))
              (cond ((not b) #f)
                    ((not (fx= b 62))
                     (syntax-error! (string-append "invalid characters between </" (cdr nm)
                                                   " and >")))
                    (else (list 'end nm))))))))
    (define (proc-inst)
      (let (target (name))
        (if (not target)
          (begin (unless err (syntax-error! "expected target name after <?")) #f)
          (begin
            (space)
            (sbuf-len-set! buf 0)
            (let loop ((b0 0))
              (let (b (mustgetc))
                (cond
                 ((not b) #f)
                 (else
                  (sbuf-put! buf b)
                  (if (and (fx= b0 63) (fx= b 62))
                    (let (content (sbuf-string buf 0 (fx- (sbuf-len buf) 2)))
                      (if (equal? target "xml") (xml-decl content) (list 'procinst)))
                    (loop b))))))))))
    (define (xml-decl content)
      (let ((ver (proc-inst-param "version" content))
            (enc (proc-inst-param "encoding" content)))
        (cond
         ((and (not (equal? ver "")) (not (equal? ver "1.0")))
          (set! err (make-xml-error #f (string-append "xml: unsupported version " (go-quote ver)
                                                      "; only version 1.0 is supported")
                                    line))
          #f)
         ((and (not (equal? enc "")) (not (equal-fold? enc "utf-8")))
          (set! err (make-xml-error #f (string-append "xml: encoding " (go-quote enc)
                                                      " declared but Decoder.CharsetReader is nil")
                                    line))
          #f)
         (else (list 'procinst)))))
    (define (comment)
      (let (b (mustgetc))
        (cond
         ((not b) #f)
         ((not (fx= b 45)) (syntax-error! "invalid sequence <!- not part of <!--"))
         (else
          (let loop ((b0 0) (b1 0))
            (let (b (mustgetc))
              (cond ((not b) #f)
                    ((and (fx= b0 45) (fx= b1 45))
                     (if (fx= b 62)
                       (list 'comment)
                       (syntax-error! "invalid sequence \"--\" not allowed in comments")))
                    (else (loop b1 b)))))))))
    (define (cdata)
      (let loop ((i 0))
        (if (fx< i 6)
          (let (b (mustgetc))
            (cond ((not b) #f)
                  ((not (fx= b (char->integer (string-ref "CDATA[" i))))
                   (syntax-error! "invalid <![ sequence"))
                  (else (loop (fx+ i 1)))))
          (let (data (text -1 #t))
            (and data (list 'chardata data))))))
    (define (directive)
      (let loop ((inquote 0) (depth 0))
        (let (b (mustgetc))
          (cond ((not b) #f)
                ((and (fx= inquote 0) (fx= b 62) (fx= depth 0)) (list 'directive))
                (else (directive-byte b inquote depth loop))))))
    (define (directive-byte b inquote depth k)
      (cond
       ((fx= b inquote) (k 0 depth))
       ((not (fx= inquote 0)) (k inquote depth))
       ((or (fx= b 39) (fx= b 34)) (k b depth))
       ((fx= b 62) (k inquote (fx- depth 1)))
       ((fx= b 60)
        (let try ((i 0))
          (if (fx< i 3)
            (let (b (mustgetc))
              (cond ((not b) #f)
                    ((not (fx= b (char->integer (string-ref "!--" i))))
                     (directive-byte b inquote (fx+ depth 1) k))
                    (else (try (fx+ i 1)))))
            (let skip ((b0 0) (b1 0))
              (let (b (mustgetc))
                (cond ((not b) #f)
                      ((and (fx= b0 45) (fx= b1 45) (fx= b 62)) (k inquote depth))
                      (else (skip b1 b))))))))
       (else (k inquote depth))))
    (define (start-tag)
      (let (nm (nsname))
        (if (not nm)
          (begin (unless err (syntax-error! "expected element name after <")) #f)
          (let loop ((attrs []))
            (space)
            (let (b (mustgetc))
              (cond
               ((not b) #f)
               ((fx= b 47)
                (let (b (mustgetc))
                  (cond ((not b) #f)
                        ((not (fx= b 62)) (syntax-error! "expected /> in element"))
                        (else (set! need-close? #t) (set! to-close nm)
                              (list 'start nm (reverse attrs))))))
               ((fx= b 62) (list 'start nm (reverse attrs)))
               (else
                (ungetc b)
                (let (an (nsname))
                  (if (not an)
                    (begin (unless err (syntax-error! "expected attribute name in element")) #f)
                    (begin
                      (space)
                      (let (b (mustgetc))
                        (cond
                         ((not b) #f)
                         ((not (fx= b 61)) (ungetc b) (loop (cons (cdr an) attrs)))
                         (else
                          (space)
                          (let (v (attrval))
                            (and v (loop (cons v attrs)))))))))))))))))
    (define (raw-token)
      (cond
       (err #f)
       (need-close? (set! need-close? #f) (list 'end to-close))
       (else
        (let (b (getc))
          (cond
           ((not b) #f)
           ((not (fx= b 60))
            (ungetc b)
            (let (data (text -1 #f)) (and data (list 'chardata data))))
           (else
            (let (b (mustgetc))
              (cond ((not b) #f)
                    ((fx= b 47) (end-tag))
                    ((fx= b 63) (proc-inst))
                    ((fx= b 33)
                     (let (b (mustgetc))
                       (cond ((not b) #f)
                             ((fx= b 45) (comment))
                             ((fx= b 91) (cdata))
                             (else (directive)))))
                    (else (ungetc b) (start-tag))))))))))
    ;; Decoder.Token: a token and #f, or #f and the error ('eof at the end)
    (define (token)
      (let (t (if next-token
                (let (t next-token) (set! next-token #f) t)
                (raw-token)))
        (if (not t)
          (values #f (if (and (eq? err 'eof) (pair? stk))
                       (make-xml-error #t "unexpected EOF" line)
                       err))
          (let (t (auto-close t))
            (case (car t)
              ((start) (set! stk (cons (cadr t) stk)) (values t #f))
              ((end) (pop-element t))
              (else (values t #f)))))))
    (define (auto-close t)
      (if (and (pair? stk)
               (let (top (cdr (car stk)))
                 (and (find-fold top html-auto-close)
                      (not (and (eq? (car t) 'end) (equal-fold? (cdr (cadr t)) top))))))
        (begin (set! next-token t) (list 'end (car stk)))
        t))
    (define (pop-element t)
      (let (nm (cadr t))
        (if (null? stk)
          (values #f (make-xml-error #t (string-append "unexpected end element </" (cdr nm) ">")
                                     line))
          (let (top (car stk))
            (set! stk (cdr stk))
            (cond
             ((not (equal? (cdr top) (cdr nm)))
              (set! need-close? #t)
              (set! to-close nm)
              (values (list 'end top) #f))
             ((not (equal? (car top) (car nm)))
              (values #f (make-xml-error
                          #t (string-append "element <" (cdr top) "> in space " (car top)
                                            " closed by </" (cdr nm) "> in space "
                                            (if (equal? (car nm) "") "\"\"" (car nm)))
                          line)))
             (else (values t #f)))))))
    (let loop ((attrs []) (content []))
      (let-values (((t e) (token)))
        (cond
         ((and e (not (eq? e 'eof)) (not (unexpected-eof? e)))
          (values #f #f (xml-error-text e)))
         ((not t) (values (reverse attrs) (reverse content) #f))
         ((eq? (car t) 'start) (loop (append (reverse (caddr t)) attrs) content))
         ((eq? (car t) 'chardata)
          (let (c (trim-space (cadr t)))
            (loop attrs (if (equal? c "") content (cons c content)))))
         (else (loop attrs content)))))))

(def (find-fold s lst)
  (and (pair? lst) (or (equal-fold? (car lst) s) (find-fold s (cdr lst)))))

(def (process-xml tx body)
  (let-values (((attrs content err) (read-xml body)))
    (or err
        (let (xml (tx-map tx "REQUEST_XML"))
          (cmap-set! xml "//@*" attrs)
          (cmap-set! xml "/*" content)
          #f))))

;;; Media types: Go's mime.ParseMediaType and internal/mediatype

(def (token-char? c)
  (or (fx<= 48 c 57) (fx<= 97 c 122) (fx<= 65 c 90)
      (memv c '(33 35 36 37 38 39 42 43 45 46 94 95 96 123 124 125 126))))

(def (tspecial? c)
  (memv c '(40 41 60 62 64 44 59 58 92 34 47 91 93 63 61)))

;; the token at the start of v, and the rest
(def (consume-token (v : :string))
  (let ((n (string-length v)))
    (let loop ((i 0))
      (cond ((fx>= i n) (values v ""))
            ((token-char? (octet v i)) (loop (fx+ i 1)))
            (else (values (substring v 0 i) (string-tail v i)))))))

(def (consume-value (v : :string))
  (let ((n (string-length v)))
    (cond
     ((fx= n 0) (values "" ""))
     ((not (fx= (octet v 0) 34)) (consume-token v))
     (else
      (let loop ((i 1) (escaped #f))
        (if (fx>= i n)
          (values "" v)
          (let (r (octet v i))
            (cond
             ((fx= r 34)
              (values (if escaped (get-output-string escaped) (substring v 1 i))
                      (string-tail v (fx+ i 1))))
             ((and (fx= r 92) (fx< (fx+ i 1) n) (tspecial? (octet v (fx+ i 1))))
              (let (p (or escaped
                          (let (p (open-output-string)) (display (substring v 1 i) p) p)))
                (write-byte* (octet v (fx+ i 1)) p)
                (loop (fx+ i 2) p)))
             ((or (fx= r 13) (fx= r 10)) (values "" v))
             (else
              (when escaped (write-byte* r escaped))
              (loop (fx+ i 1) escaped))))))))))

(def (consume-media-param (v : :string))
  (let (rest (trim-left-space v))
    (if (not (has-prefix? rest ";"))
      (values "" "" v)
      (let-values (((param rest) (consume-token (trim-left-space (string-tail rest 1)))))
        (let ((param (lowercase param)) (rest (trim-left-space rest)))
          (if (or (equal? param "") (not (has-prefix? rest "=")))
            (values "" "" v)
            (let (rest (trim-left-space (string-tail rest 1)))
              (let-values (((value rest2) (consume-value rest)))
                (if (and (equal? value "") (equal? rest2 rest))
                  (values "" "" v)
                  (values param value rest2))))))))))

(def invalid-media-parameter "mime: invalid media parameter")

;; NextParam: a key, its value, the rest, and #f or an error
(def (next-param (params : :string))
  (let (v (trim-left-space params))
    (if (equal? v "")
      (values "" "" "" #f)
      (let-values (((key value rest) (consume-media-param v)))
        (cond ((not (equal? key "")) (values key value rest #f))
              ((equal? (trim-space rest) ";") (values "" "" "" #f))
              (else (values "" "" "" invalid-media-parameter)))))))

(def (check-media-type (s : :string))
  (let-values (((typ rest) (consume-token s)))
    (cond ((equal? typ "") "mime: no media type")
          ((equal? rest "") #f)
          ((not (has-prefix? rest "/")) "mime: expected slash after first token")
          (else
           (let-values (((sub rest) (consume-token (string-tail rest 1))))
             (cond ((equal? sub "") "mime: expected token after slash")
                   ((not (equal? rest "")) "mime: unexpected content after media subtype")
                   (else #f)))))))

;; mediatype.Parse: the media type, the parameters' text, and #f or an error
(def (media-type-parse (v : :string))
  (let* ((semi (index-char v #\; 0))
         (mt (trim-space (lowercase (if semi (substring v 0 semi) v))))
         (e (check-media-type mt)))
    (if e (values "" "" e) (values mt (if semi (string-tail v semi) "") #f))))

(def (percent-hex-unescape (s : :string))
  (let ((n (string-length s)))
    (let check ((i 0))
      (cond
       ((fx>= i n)
        (let (p (open-output-string))
          (let loop ((i 0))
            (cond ((fx>= i n) (get-output-string p))
                  ((fx= (octet s i) 37)
                   (write-byte* (fx+ (fx* 16 (hex-value (octet s (fx+ i 1))))
                                     (hex-value (octet s (fx+ i 2))))
                                p)
                   (loop (fx+ i 3)))
                  (else (write-byte* (octet s i) p) (loop (fx+ i 1)))))))
       ((not (fx= (octet s i) 37)) (check (fx+ i 1)))
       ((and (fx< (fx+ i 2) n) (hex-value (octet s (fx+ i 1))) (hex-value (octet s (fx+ i 2))))
        (check (fx+ i 3)))
       (else #f)))))

;; DecodeExtValue: charset'language'value, decoded for us-ascii and utf-8; #f otherwise
(def (decode-ext-value (v : :string))
  (let* ((q1 (index-char v #\' 0))
         (q2 (and q1 (index-char v #\' (fx+ q1 1)))))
    (and q2
         (member (lowercase (substring v 0 q1)) '("us-ascii" "utf-8"))
         (percent-hex-unescape (string-tail v (fx+ q2 1))))))

;; mime.ParseMediaType: the media type, a table of the parameters, and #f or an error
(def (parse-media-type (v : :string))
  (let-values (((mt rest e) (media-type-parse v)))
    (if e
      (values "" #f e)
      (let ((params (make-hash-table)) (continuation (make-hash-table)))
        (let loop ((v rest))
          (let-values (((key value rest e) (next-param v)))
            (cond
             (e (values mt #f e))
             ((equal? key "")
              (hash-for-each (lambda (base pieces) (stitch! params base pieces)) continuation)
              (values mt params #f))
             (else
              (let* ((star (index-char key #\* 0))
                     (pmap (if star
                             (let (base (substring key 0 star))
                               (or (hash-get continuation base)
                                   (let (h (make-hash-table))
                                     (hash-put! continuation base h)
                                     h)))
                             params))
                     (old (hash-get pmap key)))
                (if (and old (not (equal? old value)))
                  (values "" #f "mime: duplicate parameter name")
                  (begin (hash-put! pmap key value) (loop rest))))))))))))

(def (stitch! params base pieces)
  (let (single (hash-get pieces (string-append base "*")))
    (if single
      (let (dec (decode-ext-value single))
        (when dec (hash-put! params base dec)))
      (let ((p (open-output-string)))
        (let loop ((k 0) (valid? #f))
          (let* ((simple (string-append base "*" (number->string k)))
                 (sv (hash-get pieces simple)))
            (if sv
              (begin (display sv p) (loop (fx+ k 1) #t))
              (let (ev (hash-get pieces (string-append simple "*")))
                (if ev
                  (begin
                    (display (or (if (fx= k 0) (decode-ext-value ev) (percent-hex-unescape ev)) "")
                             p)
                    (loop (fx+ k 1) #t))
                  (when valid? (hash-put! params base (get-output-string p))))))))))))

;; Part.FormName: the name of a form-data Content-Disposition, "" if anything is wrong
(def (form-name (cd : :string))
  (let-values (((d rest e) (media-type-parse cd)))
    (if e
      ""
      (let loop ((v rest) (name #f) (filename #f) (filename-ext #f))
        (let-values (((key value rest e) (next-param v)))
          (cond
           (e "")
           ((equal? key "") (if (and name (equal? d "form-data")) name ""))
           ((equal? key "name")
            (if (and name (not (equal? name value))) "" (loop rest value filename filename-ext)))
           ((equal? key "filename")
            (if (and filename (not (equal? filename value)))
              ""
              (loop rest name value filename-ext)))
           ((equal? key "filename*")
            (if (and filename-ext (not (equal? filename-ext value)))
              ""
              (loop rest name filename value)))
           (else (loop rest name filename filename-ext))))))))

;;; Coraza's reading of a part's filename (multipart.go: originFileName)

;; the parameters of a Content-Disposition, split on the semicolons outside quotes
(def (param-segments (s : :string))
  (let ((n (string-length s)))
    (let loop ((i 0) (start 0) (in-quotes? #f) (segs []))
      (if (fx>= i n)
        (reverse (cons (substring s start n) segs))
        (let (c (octet s i))
          (cond ((and (fx= c 92) in-quotes?) (loop (fx+ i 2) start #t segs))
                ((fx= c 34) (loop (fx+ i 1) start (not in-quotes?) segs))
                ((and (fx= c 59) (not in-quotes?))
                 (loop (fx+ i 1) (fx+ i 1) #f (cons (substring s start i) segs)))
                (else (loop (fx+ i 1) start in-quotes? segs))))))))

;; strings.Cut on =: the key and value, or #f
(def (cut-eq (seg : :string))
  (let (i (index-char seg #\= 0))
    (and i (cons (substring seg 0 i) (string-tail seg (fx+ i 1))))))

(def (find-param (s : :string) (key : :string))
  (let loop ((segs (param-segments s)))
    (and (pair? segs)
         (let (kv (cut-eq (car segs)))
           (if (and kv (equal-fold? (trim-space (car kv)) key))
             (trim-space (cdr kv))
             (loop (cdr segs)))))))

(def (has-filename-continuation? (s : :string))
  (let loop ((segs (param-segments s)))
    (and (pair? segs)
         (or (let (kv (cut-eq (car segs)))
               (and kv
                    (let* ((key (trim-space (car kv)))
                           (key (if (has-suffix? key "*")
                                  (substring key 0 (fx- (string-length key) 1))
                                  key))
                           (key (lowercase key)))
                      (and (has-prefix? key "filename*")
                           (let (digits (string-tail key 9))
                             (and (fx> (string-length digits) 0)
                                  (let all ((i 0))
                                    (or (fx= i (string-length digits))
                                        (and (fx<= 48 (octet digits i) 57)
                                             (all (fx+ i 1)))))))))))
             (loop (cdr segs))))))

(def (has-duplicate-param? (s : :string))
  (let ((seen (make-hash-table)))
    (let loop ((segs (param-segments s)))
      (and (pair? segs)
           (let (kv (cut-eq (car segs)))
             (if (not kv)
               (loop (cdr segs))
               (let (key (lowercase (trim-space (car kv))))
                 (or (hash-key? seen key)
                     (begin (hash-put! seen key #t) (loop (cdr segs)))))))))))

;; a quoted-string unquoted, and whether it was one
(def (unquote-if-quoted (s : :string))
  (let ((n (string-length s)))
    (if (or (fx< n 2) (not (fx= (octet s 0) 34)) (not (fx= (octet s (fx- n 1)) 34)))
      (values s #f)
      (let ((inner (substring s 1 (fx- n 1))) (p (open-output-string)))
        (let loop ((i 0))
          (if (fx>= i (string-length inner))
            (values (get-output-string p) #t)
            (let (i (if (and (fx= (octet inner i) 92) (fx< (fx+ i 1) (string-length inner)))
                      (fx+ i 1)
                      i))
              (write-byte* (octet inner i) p)
              (loop (fx+ i 1)))))))))

(def (unquoted s) (let-values (((u q?) (unquote-if-quoted s))) u))

;; %XX decoded, other % left as they are: the text and whether there was such a %
(def (percent-decode-lenient (s : :string))
  (if (not (index-char s #\% 0))
    (values s #f)
    (let ((n (string-length s)) (p (open-output-string)))
      (let loop ((i 0) (invalid? #f))
        (if (fx>= i n)
          (values (get-output-string p) invalid?)
          (let (c (octet s i))
            (if (and (fx= c 37) (fx< (fx+ i 2) n)
                     (hex-value (octet s (fx+ i 1))) (hex-value (octet s (fx+ i 2))))
              (begin
                (write-byte* (fx+ (fx* 16 (hex-value (octet s (fx+ i 1))))
                                  (hex-value (octet s (fx+ i 2))))
                             p)
                (loop (fx+ i 3) invalid?))
              (begin (write-byte* c p) (loop (fx+ i 1) (or invalid? (fx= c 37)))))))))))

;; strings.SplitN(s, "'", 3)
(def (split-quote3 (s : :string))
  (let* ((a (index-char s #\' 0))
         (b (and a (index-char s #\' (fx+ a 1)))))
    (cond ((not a) [s])
          ((not b) [(substring s 0 a) (string-tail s (fx+ a 1))])
          (else [(substring s 0 a) (substring s (fx+ a 1) b) (string-tail s (fx+ b 1))]))))

(defstruct fields (filename alt charset language extended? malformed? duplicate? bad-quoting?)
  final: #t)

(def (origin-file-name (cd : :string))
  (let (f (make-fields "" "" "" "" #f #f #f #f))
    (let-values (((mt params e) (parse-media-type cd)))
      (cond
       (e (unless (equal? cd "")
            (fields-malformed?-set! f #t)
            (fields-duplicate?-set! f (has-duplicate-param? cd)))
          f)
       (else
        (let ((plain (or (hash-get params "filename") ""))
              (raw (find-param cd "filename*")))
          (fields-filename-set! f plain)
          (cond
           ((not raw)
            (when (has-filename-continuation? cd)
              (fields-malformed?-set! f #t)
              (let (rp (find-param cd "filename"))
                (when rp
                  (let (rp (unquoted rp))
                    (fields-filename-set! f rp)
                    (when (and (not (equal? plain "")) (not (equal? plain rp)))
                      (fields-alt-set! f plain))))))
            f)
           (else
            (when (has-filename-continuation? cd) (fields-malformed?-set! f #t))
            (let-values (((u quoted?) (unquote-if-quoted raw)))
              (when quoted? (fields-bad-quoting?-set! f #t))
              (let (parts (split-quote3 (if quoted? u raw)))
                (if (not (fx= (length parts) 3))
                  (begin (fields-malformed?-set! f #t) f)
                  (let-values (((filename invalid?) (percent-decode-lenient (caddr parts))))
                    (fields-filename-set! f filename)
                    (fields-charset-set! f (car parts))
                    (fields-language-set! f (cadr parts))
                    (fields-extended?-set! f #t)
                    (let (rp (find-param cd "filename"))
                      (when rp
                        (let (rp (unquoted rp))
                          (when (and (not (equal? rp "")) (not (equal? rp filename)))
                            (fields-alt-set! f rp)))))
                    (when invalid? (fields-malformed?-set! f #t))
                    f))))))))))))

;;; Multipart: mime/multipart's Reader over the whole body, as Coraza drives it

(def max-mime-header-size (fxarithmetic-shift-left 10 20))
(def max-mime-headers 10000)
(def peek-buffer-size 4096)

(def (header-field-byte? c)
  (or (fx<= 48 c 57) (fx<= 97 c 122) (fx<= 65 c 90)
      (memv c '(33 35 36 37 38 39 42 43 45 46 94 95 96 124 126))))

(def (header-value-byte? c)
  (or (fx= c 9) (fx<= 32 c 126) (fx>= c 128)))

;; textproto's canonicalMIMEHeaderKey: the key and whether it is valid
(def (canonical-key (k : :string))
  (let ((n (string-length k)))
    (if (fx= n 0)
      (values "" #f)
      (let scan ((i 0) (no-canon? #f))
        (cond
         ((fx< i n)
          (let (c (octet k i))
            (cond ((header-field-byte? c) (scan (fx+ i 1) no-canon?))
                  ((fx= c 32) (scan (fx+ i 1) #t))
                  (else (values k #f)))))
         (no-canon? (values k #t))
         (else
          (let ((out (make-string n)))
            (let loop ((i 0) (upper? #t))
              (if (fx= i n)
                (values out #t)
                (let* ((c (octet k i))
                       (c (cond ((and upper? (fx<= 97 c 122)) (fx- c 32))
                                ((and (not upper?) (fx<= 65 c 90)) (fx+ c 32))
                                (else c))))
                  (string-set! out i (integer->char c))
                  (loop (fx+ i 1) (fx= c 45))))))))))))

(def (trim-sp-tab (s : :string))
  (let* ((n (string-length s))
         (start (let loop ((i 0))
                  (if (and (fx< i n) (memv (octet s i) '(32 9))) (loop (fx+ i 1)) i)))
         (end (let loop ((i n))
                (if (and (fx> i start) (memv (octet s (fx- i 1)) '(32 9))) (loop (fx- i 1)) i))))
    (substring s start end)))

(def (trim-left-sp-tab (s : :string))
  (let loop ((i 0))
    (if (and (fx< i (string-length s)) (memv (octet s i) '(32 9)))
      (loop (fx+ i 1))
      (string-tail s i))))

;; mime/quotedprintable over a part's data, which ended with end-err ('eof or
;; 'unexpected-eof): the decoded data, and #f, 'unexpected-eof or an error message
(def (qp-decode (raw : :string) end-err)
  (let ((n (string-length raw)) (out (open-output-string)))
    (define (done err) (values (get-output-string out) err))
    (define (error-of e)
      (case e ((eof) #f) ((full) "bufio: buffer full") (else e)))
    (let next-line ((pos 0))
      (let* ((nl (index-char raw #\newline pos (fxmin n (fx+ pos peek-buffer-size))))
             (end (cond (nl (fx+ nl 1)) ((fx>= (fx- n pos) peek-buffer-size) (fx+ pos peek-buffer-size)) (else n)))
             (rerr (cond (nl #f) ((fx>= (fx- n pos) peek-buffer-size) 'full) (else end-err)))
             (whole (substring raw pos end))
             (has-lf? (has-suffix? whole "\n"))
             (has-cr? (has-suffix? whole "\r\n"))
             (tend (let loop ((i (string-length whole)))
                     (if (and (fx> i 0) (memv (octet whole (fx- i 1)) '(10 13 32 9)))
                       (loop (fx- i 1))
                       i)))
             (line (substring whole 0 tend)))
        (cond
         ((has-suffix? line "=")
          (let ((right (trim-left-sp-tab (string-tail whole tend)))
                (line (substring line 0 (fx- (string-length line) 1))))
            (unless (or (has-prefix? right "\n") (has-prefix? right "\r\n")
                        (and (equal? right "") (fx> (string-length line) 0) (eq? rerr 'eof)))
              (set! rerr (string-append "quotedprintable: invalid bytes after =: "
                                        (go-quote right))))
            (set! whole line)))
         (has-lf? (set! whole (string-append line (if has-cr? "\r\n" "\n"))))
         (else (set! whole line)))
        (let ((line whole) (m (string-length whole)))
          (let loop ((i 0))
            (if (fx>= i m)
              (if rerr (done (error-of rerr)) (next-line end))
              (let (b (octet line i))
                (cond
                 ((fx= b 61)
                  (let (h (cond ((fx< (fx- m i) 3) 'unexpected-eof)
                                ((not (hex-value (octet line (fx+ i 1))))
                                 (string-append "quotedprintable: invalid hex byte 0x"
                                                (hex2 (octet line (fx+ i 1)))))
                                ((not (hex-value (octet line (fx+ i 2))))
                                 (string-append "quotedprintable: invalid hex byte 0x"
                                                (hex2 (octet line (fx+ i 2)))))
                                (else (fx+ (fx* 16 (hex-value (octet line (fx+ i 1))))
                                           (hex-value (octet line (fx+ i 2)))))))
                    (cond ((fixnum? h) (write-byte* h out) (loop (fx+ i 3)))
                          ((and (fx>= (fx- m i) 2)
                                (not (memv (octet line (fx+ i 1)) '(13 10))))
                           (write-byte* 61 out) (loop (fx+ i 1)))
                          (else (done h)))))
                 ((or (fx= b 9) (fx= b 13) (fx= b 10) (fx>= b #x80))
                  (write-byte* b out) (loop (fx+ i 1)))
                 ((or (fx< b 32) (fx> b 126))
                  (done (string-append "quotedprintable: invalid unescaped byte 0x" (hex2 b)
                                       " in body")))
                 (else (write-byte* b out) (loop (fx+ i 1))))))))))))

;; a multipart error: its message, and whether it wraps io.EOF
(defstruct mp-error (message eof?) final: #t)

(def (process-multipart tx body mime)
  (let-values (((mt params e) (parse-media-type mime)))
    (cond
     (e (tx-single-set! tx "MULTIPART_STRICT_ERROR" "1") e)
     ((not (has-prefix? mt "multipart/")) "not a multipart body")
     (else (read-multipart tx body (or (hash-get params "boundary") ""))))))

(def (read-multipart tx (body : :string) (boundary : :string))
  (let* ((n (string-length body)) (pos 0) (parts-read 0)
         (nl "\r\n")
         (nl-dash (string-append "\r\n--" boundary))
         (dash (string-append "--" boundary))
         (dash-dash (string-append "--" boundary "--"))
         (inbound? (equal? (tx-single tx "INBOUND_DATA_ERROR") "1")))
    (define (strict!) (tx-single-set! tx "MULTIPART_STRICT_ERROR" "1"))
    (define (flag-unexpected-eof!) (unless inbound? (strict!)))
    ;; bufio's ReadSlice('\n'): the line, and #f, 'eof or 'full
    (define (read-slice)
      (let* ((limit (fxmin n (fx+ pos peek-buffer-size)))
             (i (index-char body #\newline pos limit)))
        (cond (i (let (line (substring body pos (fx+ i 1))) (set! pos (fx+ i 1)) (values line #f)))
              ((fx>= (fx- n pos) peek-buffer-size)
               (let (line (substring body pos limit)) (set! pos limit) (values line 'full)))
              (else (let (line (string-tail body pos)) (set! pos n) (values line 'eof))))))
    (define (rest-after line pre)
      (trim-left-sp-tab (string-tail line (string-length pre))))
    (define (final-boundary? line)
      (and (has-prefix? line dash-dash)
           (let (rest (rest-after line dash-dash))
             (or (equal? rest "") (equal? rest nl)))))
    (define (boundary-line? line)
      (and (has-prefix? line dash)
           (let (rest (rest-after line dash))
             (when (and (fx= parts-read 0) (equal? rest "\n"))
               (set! nl "\n")
               (set! nl-dash (string-append "\n--" boundary)))
             (equal? rest nl))))
    ;; textproto: a line without its \n or \r\n, and #f, 'eof or 'too-large
    (define (read-line lim)
      (if (fx>= pos n)
        (values #f 'eof)
        (let* ((i (index-char body #\newline pos))
               (end (or i n))
               (stop (if (and i (fx> end pos) (fx= (octet body (fx- end 1)) 13)) (fx- end 1) end)))
          (if (and (>= lim 0) (> (fx- stop pos) lim))
            (values #f 'too-large)
            (let (line (substring body pos stop))
              (set! pos (if i (fx+ i 1) n))
              (values line #f))))))
    (define (skip-space)
      (let loop ((k 0))
        (if (and (fx< pos n) (memv (octet body pos) '(32 9)))
          (begin (set! pos (fx+ pos 1)) (loop (fx+ k 1)))
          k)))
    (define (read-continued lim)
      (let-values (((line e) (read-line lim)))
        (cond
         (e (values "" e))
         ((equal? line "") (values "" #f))
         ((not (index-char line #\: 0))
          (values "" (make-mp-error (string-append "malformed MIME header: missing colon: "
                                                   (go-quote line))
                                    #f)))
         (else
          (let* ((acc (trim-sp-tab line))
                 (lim (- (if (< lim 0) (expt 2 62) lim) (string-length acc))))
            (let loop ((acc acc))
              (if (fx> (skip-space) 0)
                (let (acc (string-append acc " "))
                  (if (>= (string-length acc) lim)
                    (values "" 'too-large)
                    (let-values (((l e) (read-line (- lim (string-length acc)))))
                      (if e (values "" e) (loop (string-append acc (trim-sp-tab l)))))))
                (values acc #f))))))))
    (define (too-large) (make-mp-error "multipart: message too large" #f))
    (define (header-error e)
      (case e ((eof) 'eof) ((too-large) (too-large)) (else e)))
    ;; readMIMEHeader: the headers, ((key value ...) ...) in their first order, and #f or
    ;; an error
    (define (read-header)
      (if (and (fx< pos n) (memv (octet body pos) '(32 9)))
        (let-values (((line e) (read-line 80)))
          (values #f (if e
                       (header-error e)
                       (make-mp-error (string-append "malformed MIME header initial line: "
                                                     (go-quote line))
                                      #f))))
        (let ((table (make-hash-table)))
          (let loop ((order []) (max-memory max-mime-header-size) (max-headers max-mime-headers))
            (let-values (((kv e) (read-continued max-memory)))
              (if (equal? kv "")
                (if e
                  (values #f (header-error e))
                  (values (map (lambda (k) (cons k (reverse (hash-ref table k)))) (reverse order))
                          #f))
                (let* ((colon (index-char kv #\: 0))
                       (k (substring kv 0 colon))
                       (v (string-tail kv (fx+ colon 1)))
                       (malformed (make-mp-error (string-append "malformed MIME header line: "
                                                                (go-quote kv))
                                                 #f)))
                  (let-values (((key ok?) (canonical-key k)))
                    (cond
                     ((not ok?) (values #f malformed))
                     ((let check ((i 0))
                        (and (fx< i (string-length v))
                             (or (not (header-value-byte? (octet v i))) (check (fx+ i 1)))))
                      ;; Go has canonicalized the key in place by now, and kv shares it
                      (values #f (make-mp-error (string-append "malformed MIME header line: "
                                                               (go-quote (string-append key ":" v)))
                                                #f)))
                     ((fx< (fx- max-headers 1) 0) (values #f (too-large)))
                     (else
                      (let* ((value (trim-left-sp-tab v))
                             (old (hash-get table key))
                             (max-memory (- max-memory
                                            (if old 0 (+ (string-length key) 200))
                                            (string-length value))))
                        (if (< max-memory 0)
                          (values #f (too-large))
                          (begin
                            (hash-put! table key (cons value (or old [])))
                            (loop (if old order (cons key order)) max-memory
                                  (fx- max-headers 1)))))))))))))))
    ;; NextPart: the part's headers, or #f and 'eof or an error
    (define (next-part)
      (if (equal? dash "--")
        (values #f (make-mp-error "multipart: boundary is empty" #f))
        (let loop ((expect-new? #f))
          (let-values (((line e) (read-slice)))
            (cond
             ((and (eq? e 'eof) (final-boundary? line)) (values #f 'eof))
             (e (values #f (make-mp-error (string-append "multipart: NextPart: "
                                                         (if (eq? e 'eof) "EOF" "bufio: buffer full"))
                                          (eq? e 'eof))))
             ((boundary-line? line)
              (set! parts-read (fx+ parts-read 1))
              (read-header))
             ((final-boundary? line) (values #f 'eof))
             (expect-new?
              (values #f (make-mp-error (string-append "multipart: expecting a new Part; got line "
                                                       (go-quote line))
                                        #f)))
             ((fx= parts-read 0) (loop #f))
             ((equal? line nl) (loop #t))
             (else
              (values #f (make-mp-error (string-append "multipart: unexpected line in Next(): "
                                                       (go-quote line))
                                        #f))))))))
    ;; matchAfterPrefix, with all of the body at hand: is the delimiter at i a boundary?
    (define (boundary-at? i prefix)
      (let (j (fx+ i (string-length prefix)))
        (or (fx= j n)
            (let (c (octet body j))
              (or (memv c '(32 9 13 10))
                  (and (fx= c 45) (fx< (fx+ j 1) n) (fx= (octet body (fx+ j 1)) 45)))))))
    ;; is all of the body from i the start of s?
    (define (rest-prefix-of? s i)
      (and (fx<= (fx- n i) (string-length s))
           (prefix-at? s (string-tail body i) 0)))
    ;; the end of the part's data from pos, and 'eof or 'unexpected-eof
    (define (scan-part)
      (let (start pos)
        (define (scan p)
          (let (i (search body nl-dash p))
            (cond
             ((and i (boundary-at? i nl-dash)) (values i 'eof))
             (i (scan (fx+ i (string-length nl-dash))))
             (else
              (let (j (let back ((k (fx- n 1)))
                        (cond ((fx< k p) #f)
                              ((eqv? (string-ref body k) (string-ref nl-dash 0)) k)
                              (else (back (fx- k 1))))))
                (cond ((rest-prefix-of? nl-dash p) (values p 'unexpected-eof))
                      ((and j (rest-prefix-of? nl-dash j)) (values j 'unexpected-eof))
                      (else (values n 'unexpected-eof))))))))
        (cond
         ((prefix-at? body dash start)
          (if (boundary-at? start dash)
            (values start 'eof)
            (scan (fx+ start (string-length dash)))))
         ((rest-prefix-of? dash start) (values start 'unexpected-eof))
         (else (scan start)))))
    ;; the part's data, and #f, 'unexpected-eof or an error message
    (define (read-part qp?)
      (let ((start pos))
        (let-values (((end err) (scan-part)))
          (set! pos end)
          (let (raw (substring body start end))
            (if qp?
              (qp-decode raw err)
              (values raw (if (eq? err 'eof) #f err)))))))
    (define (header-get header key)
      (let (e (assoc key header))
        (if (and e (pair? (cdr e))) (cadr e) "")))
    (let ((files (tx-map tx "FILES")) (sizes (tx-map tx "FILES_SIZES"))
          (post (tx-map tx "ARGS_POST")) (names (tx-map tx "FILES_NAMES"))
          (part-headers (tx-map tx "MULTIPART_PART_HEADERS"))
          (mp-filename (tx-map tx "MULTIPART_FILENAME"))
          (mp-charset (tx-map tx "MULTIPART_FILENAME_CHARSET"))
          (mp-language (tx-map tx "MULTIPART_FILENAME_LANGUAGE"))
          (mp-name (tx-map tx "MULTIPART_NAME")))
      (let loop ((total 0))
        (let-values (((header e) (next-part)))
          (cond
           ((eq? e 'eof) #f)
           ((and (mp-error? e) (mp-error-eof? e) inbound?) #f)
           (e (strict!) (mp-error-message e))
           (else
            (let* ((qp? (equal-fold? (header-get header "Content-Transfer-Encoding")
                                     "quoted-printable"))
                   (header (if qp?
                             (filter (lambda (h) (not (equal? (car h) "Content-Transfer-Encoding")))
                                     header)
                             header))
                   (cd (header-get header "Content-Disposition"))
                   (part-name (form-name cd))
                   (duplicate-header? #f))
              (for-each (lambda (h)
                          (when (pair? (cddr h)) (set! duplicate-header? #t))
                          (for-each (lambda (v)
                                      (cmap-add! part-headers part-name
                                                 (string-append (car h) ": " v)))
                                    (cdr h)))
                        header)
              (let (f (origin-file-name cd))
                (when (or duplicate-header? (fields-duplicate? f))
                  (tx-single-set! tx "MULTIPART_DUPLICATE_PART_HEADER" "1"))
                (when (fields-bad-quoting? f)
                  (tx-single-set! tx "MULTIPART_INVALID_QUOTING" "1"))
                (when (or duplicate-header? (fields-duplicate? f) (fields-malformed? f)
                          (fields-bad-quoting? f))
                  (strict!))
                (cmap-add! mp-name part-name part-name)
                (unless (equal? (fields-filename f) "")
                  (cmap-add! mp-filename part-name (fields-filename f)))
                (unless (equal? (fields-alt f) "")
                  (cmap-add! mp-filename part-name (fields-alt f)))
                (when (fields-extended? f)
                  (cmap-add! mp-charset part-name (fields-charset f))
                  (cmap-add! mp-language part-name (fields-language f)))
                (let* ((filename (if (equal? (fields-filename f) "")
                                   (fields-alt f)
                                   (fields-filename f))))
                  (let-values (((data err) (read-part qp?)))
                    (cond
                     ((and err (not (eq? err 'unexpected-eof))) (strict!) err)
                     (else
                      (when err (flag-unexpected-eof!))
                      (let (total (+ total (string-length data)))
                        (if (equal? filename "")
                          (cmap-add! post part-name data)
                          (let (size (number->string (string-length data)))
                            (cmap-add! files "" filename)
                            (cmap-set-index! sizes filename 0 size)
                            (let (alt (fields-alt f))
                              (unless (or (equal? alt "") (equal? alt filename))
                                (cmap-add! files "" alt)
                                (cmap-set-index! sizes alt 0 size)))
                            (cmap-add! names "" part-name)))
                        (tx-single-set! tx "FILES_COMBINED_SIZE" (number->string total))
                        (if err #f (loop total))))))))))))))))

