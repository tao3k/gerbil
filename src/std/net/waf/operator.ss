;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0): see NOTICE in this directory.
;;; The firewall's operators (@rx, @pm, @eq...), as Coraza v3.8.1 does them
;;;
;;; `compile-operator` turns an operator's name and argument into a procedure of a transaction
;;; and an octet string, true when it matches. Negation (!@) is the rule's work.
(import :std/error
        :std/misc/ports
        :std/text/rx
        :std/net/address/parser
        ./collection
        ./transaction
        ./libinjection)
(export compile-operator operator-names
        utf8-valid? matches-arbitrary-bytes?)

;; the procedure for an operator; `directory` is where relative files are found
(def (compile-operator (name : :string) (argument : :string) directory: (directory "."))
  => (:- :procedure)
  (let (make (hash-get operators (string-downcase name)))
    (unless make
      (raise-bad-argument compile-operator "a known operator" name))
    (make argument directory)))

(def (operator-names) => :list (hash-keys operators))

;;; Octets
(def (octet (s :- :string) (i :- :fixnum)) => :fixnum (char->integer (string-ref s i)))

;; Go's utf8.Valid, for an octet string
(def (utf8-valid? (s : :string)) => :boolean
  (let ((n (string-length s)))
    (def (tail? i) (and (fx< i n) (fx= (fxand (octet s i) #xC0) #x80)))
    (let loop ((i 0))
      (if (fx= i n)
        #t
        (let (b (octet s i))
          (cond
           ((fx< b #x80) (loop (fx+ i 1)))
           ((fx< b #xC2) #f)
           ((fx< b #xE0) (and (tail? (fx+ i 1)) (loop (fx+ i 2))))
           ((fx< b #xF0)
            (and (tail? (fx+ i 1)) (tail? (fx+ i 2))
                 (let (b1 (octet s (fx+ i 1)))
                   (cond ((fx= b #xE0) (fx>= b1 #xA0))
                         ((fx= b #xED) (fx< b1 #xA0))
                         (else #t)))
                 (loop (fx+ i 3))))
           ((fx< b #xF5)
            (and (tail? (fx+ i 1)) (tail? (fx+ i 2)) (tail? (fx+ i 3))
                 (let (b1 (octet s (fx+ i 1)))
                   (cond ((fx= b #xF0) (fx>= b1 #x90))
                         ((fx= b #xF4) (fx< b1 #x90))
                         (else #t)))
                 (loop (fx+ i 4))))
           (else #f)))))))

;; a pattern's text as its UTF-8 bytes, in an octet string
(def (text->octets (s : :string))
  (let* ((bytes (string->utf8 s)) (n (u8vector-length bytes)) (out (make-string n)))
    (let loop ((i 0))
      (if (fx< i n)
        (begin (string-set! out i (integer->char (u8vector-ref bytes i))) (loop (fx+ i 1)))
        out))))

(def (hex-digit c)
  (cond ((char<=? #\0 c #\9) (fx- (char->integer c) 48))
        ((char<=? #\a c #\f) (fx- (char->integer c) 87))
        ((char<=? #\A c #\F) (fx- (char->integer c) 55))
        (else #f)))

;; Coraza's matchesArbitraryBytes: the pattern's \xNN and \x{NN} escapes, decoded, aren't
;; valid UTF-8, so it must match bytes
(def (matches-arbitrary-bytes? (pattern : :string))
  => :boolean
  (let* ((expr (text->octets pattern))
         (n (string-length expr))
         (out (open-output-string)))
    (let loop ((i 0))
      (if (fx< i n)
        (let (c (string-ref expr i))
          (cond
           ((not (eqv? c #\\)) (write-char c out) (loop (fx+ i 1)))
           ((fx>= (fx+ i 3) n) (write-string (substring expr i n) out) (loop n))
           ((not (eqv? (string-ref expr (fx+ i 1)) #\x)) (write-char c out) (loop (fx+ i 1)))
           (else
            (let* ((close (and (fx>= (fx- n i) 6) (eqv? (string-ref expr (fx+ i 2)) #\{)
                               (let find ((j (fx+ i 3)))
                                 (cond ((fx= j n) #f)
                                       ((eqv? (string-ref expr j) #\}) j)
                                       (else (find (fx+ j 1)))))))
                   (digits (if close (fx+ i 3) (fx+ i 2)))
                   (advance (if close (fx- close i) 3))
                   (h1 (and (fx< digits n) (hex-digit (string-ref expr digits))))
                   (h2 (and (fx< (fx+ digits 1) (if close close n))
                            (hex-digit (string-ref expr (fx+ digits 1))))))
              (if (and h1 h2)
                (begin (write-char (integer->char (fx+ (fx* h1 16) h2)) out)
                       (loop (fx+ i advance 1)))
                (begin (write-char c out) (loop (fx+ i 1))))))))
        (not (utf8-valid? (get-output-string out)))))))

;;; @rx
(def (make-rx pattern directory)
  (let* ((data (string-append "(?sm)" pattern))
         (re (if (matches-arbitrary-bytes? data)
               (compile-rx (text->octets pattern) bytes: #t)
               (compile-rx data))))
    (lambda ((tx :- transaction) (value :- :string))
      (if tx.capture?
        (let (m (rx-match-octets re value))
          (and m
               (let loop ((i 0))
                 (when (and (fx< i 9) (fx< (fx* 2 i) (vector-length m)))
                   (let ((start (vector-ref m (fx* 2 i)))
                         (end (vector-ref m (fx+ (fx* 2 i) 1))))
                     (capture-field! tx i (if (and start (fx>= start 0))
                                            (substring value start end)
                                            ""))
                     (loop (fx+ i 1)))))
               #t))
        (rx-match-octets? re value)))))

;;; @pm and @pmFromFile: leftmost-longest, ASCII letters in any case
;; A trie: node * 256 + byte -> node; the words' ends in a table
(defstruct trie
  ((edges      :- :t)          ; a Gambit table, eq? on fixnums
   (ends       :- :t)          ; the same, node -> #t
   (size       :- :fixnum)
   (min-length :- :t))         ; #f before the first word
  final: #t)

(def (ascii-lower (b :- :fixnum)) => :fixnum
  (if (fx<= 65 b 90) (fx+ b 32) b))

(def (build-trie words)
  (let ((t (trie (make-table test: eq?) (make-table test: eq?) 1 #f)))
    (for-each
      (lambda (w)
        (let* ((w (text->octets w)) (n (string-length w)))
          (trie-min-length-set! t (if (trie-min-length t) (min n (trie-min-length t)) n))
          (let loop ((i 0) (node 0))
            (if (fx= i n)
              (table-set! (trie-ends t) node #t)
              (let* ((key (fx+ (fx* node 256) (ascii-lower (octet w i))))
                     (next (table-ref (trie-edges t) key #f)))
                (if next
                  (loop (fx+ i 1) next)
                  (let (new (trie-size t))
                    (trie-size-set! t (fx+ new 1))
                    (table-set! (trie-edges t) key new)
                    (loop (fx+ i 1) new))))))))
      words)
    t))

;; the end of the longest word starting at i, or #f
(def (trie-longest (t :- trie) (s :- :string) (i :- :fixnum))
  (let ((edges t.edges) (ends t.ends) (n (string-length s)))
    (let loop ((j i) (node 0) (best (and (table-ref ends 0 #f) i)))
      (if (fx= j n)
        best
        (let (next (table-ref edges (fx+ (fx* node 256) (ascii-lower (octet s j))) #f))
          (if next
            (loop (fx+ j 1) next (if (table-ref ends next #f) (fx+ j 1) best))
            best))))))

(def (make-pm-words words)
  (let* ((t (build-trie words))
         (min-length (or (trie-min-length t) 0)))
    (lambda ((tx :- transaction) (value :- :string))
      (and (fx>= (string-length value) min-length)
           (let ((n (string-length value)) (capture? tx.capture?))
             (let loop ((i 0) (found 0))
               (cond
                ((fx= i n) (fx> found 0))
                ((trie-longest t value i)
                 => (lambda (end)
                      (if (not capture?)
                        #t
                        (begin
                          (capture-field! tx found (substring value i end))
                          (if (fx= (fx+ found 1) 10)
                            #t
                            (loop (if (fx= end i) (fx+ i 1) end) (fx+ found 1)))))))
                (else (loop (fx+ i 1) found)))))))))

(def (split-spaces (s : :string))
  (let loop ((i 0) (start 0) (out []))
    (cond ((fx= i (string-length s)) (reverse (cons (substring s start i) out)))
          ((eqv? (string-ref s i) #\space)
           (loop (fx+ i 1) (fx+ i 1) (cons (substring s start i) out)))
          (else (loop (fx+ i 1) start out)))))

(def (make-pm argument directory)
  (make-pm-words (split-spaces (string-downcase argument))))

(def (trim-spaces (s : :string))
  (let* ((n (string-length s))
         (start (let loop ((i 0))
                  (if (and (fx< i n) (char-whitespace? (string-ref s i))) (loop (fx+ i 1)) i)))
         (end (let loop ((i n))
                (if (and (fx> i start) (char-whitespace? (string-ref s (fx- i 1))))
                  (loop (fx- i 1)) i))))
    (substring s start end)))

(def (make-pm-from-file argument directory)
  (let* ((file (if (and (fx> (string-length argument) 0) (eqv? (string-ref argument 0) #\/))
                 argument
                 (path-expand argument directory)))
         (lines (filter (lambda (l) (and (not (equal? l ""))
                                         (not (eqv? (string-ref l 0) #\#))))
                        (map trim-spaces (read-file-lines file)))))
    (make-pm-words (map string-downcase lines))))

;;; Numbers and strings
;; Go's strconv.Atoi's number (0 when it isn't one); up to 18 digits read as a fixnum
(def (number-of (s :- :string))
  (let* ((n (string-length s))
         (sign (and (fx> n 0) (let (c (string-ref s 0)) (or (eqv? c #\-) (eqv? c #\+)))))
         (start (if sign 1 0)))
    (if (and (fx> n start) (fx<= (fx- n start) 18))
      (let loop ((i start) (value 0))
        (if (fx= i n)
          (if (eqv? (string-ref s 0) #\-) (fx- 0 value) value)
          (let (d (fx- (octet s i) 48))
            (if (and (fx>= d 0) (fx<= d 9))
              (loop (fx+ i 1) (fx+ (fx* value 10) d))
              0))))
      (let-values (((n ok?) (go-atoi s))) n))))

(def (make-compare compare)
  (lambda (argument directory)
    (let (m (compile-macro (text->octets argument)))
      (if (string? m)
        (let (limit (number-of m))
          (lambda (tx (value :- :string)) (compare (number-of value) limit)))
        (lambda (tx (value :- :string))
          (compare (number-of value) (number-of (expand-macro tx m))))))))

(def (make-string-test test)
  (lambda (argument directory)
    (let (m (compile-macro (text->octets argument)))
      (if (string? m)
        (lambda (tx value) (test value m))
        (lambda (tx value) (test value (expand-macro tx m)))))))

;; `part` is in `s` at `i`
(def (string-at? (s :- :string) (i :- :fixnum) (part :- :string)) => :boolean
  (let (k (string-length part))
    (let loop ((j 0))
      (or (fx= j k)
          (and (eqv? (string-ref s (fx+ i j)) (string-ref part j)) (loop (fx+ j 1)))))))

(def (string-contains? (s : :string) (part : :string))
  (let ((n (string-length s)) (k (string-length part)))
    (let loop ((i 0))
      (cond ((fx> (fx+ i k) n) #f)
            ((string-at? s i part) #t)
            (else (loop (fx+ i 1)))))))

(def (prefix? (s : :string) (prefix : :string))
  (and (fx<= (string-length prefix) (string-length s))
       (string-at? s 0 prefix)))

(def (suffix? (s : :string) (suffix : :string))
  (let ((n (string-length s)) (k (string-length suffix)))
    (and (fx<= k n) (string-at? s (fx- n k) suffix))))

;;; Validation
(def (make-validate-byte-range argument directory)
  (if (equal? argument "")
    (lambda (tx value) #t)
    (let (valid (make-vector 256 #f))
      (for-each
        (lambda (range)
          (let* ((range (trim-spaces range))
                 (dash (let loop ((i 0))
                         (cond ((fx= i (string-length range)) #f)
                               ((eqv? (string-ref range i) #\-) i)
                               (else (loop (fx+ i 1))))))
                 (byte (lambda (s)
                         (let-values (((n ok?) (go-atoi s)))
                           (unless (and ok? (<= 0 n 255))
                             (raise-bad-argument compile-operator "a byte" s))
                           n)))
                 (low (byte (if dash (substring range 0 dash) range)))
                 (high (if dash (byte (substring range (fx+ dash 1) (string-length range))) low)))
            (let loop ((i low))
              (when (fx<= i high) (vector-set! valid i #t) (loop (fx+ i 1))))))
        (let split ((s argument) (out []))
          (let (comma (let loop ((i 0))
                        (cond ((fx= i (string-length s)) #f)
                              ((eqv? (string-ref s i) #\,) i)
                              (else (loop (fx+ i 1))))))
            (if comma
              (split (substring s (fx+ comma 1) (string-length s))
                     (cons (substring s 0 comma) out))
              (reverse (cons s out))))))
      (lambda (tx (value :- :string))
        (let ((n (string-length value)))
          (let loop ((i 0))
            (cond ((fx= i n) #f)
                  ((vector-ref valid (octet value i)) (loop (fx+ i 1)))
                  (else #t))))))))

(def (hex-octet? (s :- :string) (i :- :fixnum)) => :boolean (and (hex-digit (string-ref s i)) #t))

(def (make-validate-url-encoding argument directory)
  (lambda (tx (value :- :string))
    (let ((n (string-length value)))
      (let loop ((i 0))
        (cond ((fx= i n) #f)
              ((not (eqv? (string-ref value i) #\%)) (loop (fx+ i 1)))
              ((fx>= (fx+ i 2) n) #t)
              ((and (hex-octet? value (fx+ i 1)) (hex-octet? value (fx+ i 2)))
               (loop (fx+ i 3)))
              (else #t))))))

(def (make-validate-utf8 argument directory)
  (lambda (tx value) (not (utf8-valid? value))))

;;; @ipMatch
;; an address as 4 bytes (IPv4, or IPv4 in IPv6) or 16; #f if it isn't one
(def (parse-ip (s : :string))
  (with-catch
   (lambda (e) #f)
   (lambda ()
     (if (string-contains? s ":")
       (let (bytes (parse-ip6-address s))
         (if (let loop ((i 0))
               (cond ((fx= i 10) (and (fx= (u8vector-ref bytes 10) 255)
                                      (fx= (u8vector-ref bytes 11) 255)))
                     ((fx= (u8vector-ref bytes i) 0) (loop (fx+ i 1)))
                     (else #f)))
           (subu8vector bytes 12 16)
           bytes))
       (parse-ip4-address s)))))

(def (in-network? address network (bits : :fixnum))
  (and (fx= (u8vector-length address) (u8vector-length network))
       (let loop ((i 0) (bits bits))
         (cond ((fx<= bits 0) #t)
               ((fx>= bits 8)
                (and (fx= (u8vector-ref address i) (u8vector-ref network i))
                     (loop (fx+ i 1) (fx- bits 8))))
               (else
                (let (mask (fxand 255 (fxarithmetic-shift-left 255 (fx- 8 bits))))
                  (fx= (fxand mask (u8vector-ref address i))
                       (fxand mask (u8vector-ref network i)))))))))

(def (make-ip-match argument directory)
  (let (networks
        (filter-map
         (lambda (part)
           (let* ((part (trim-spaces part))
                  (slash (let loop ((i 0))
                           (cond ((fx= i (string-length part)) #f)
                                 ((eqv? (string-ref part i) #\/) i)
                                 (else (loop (fx+ i 1))))))
                  (ip (and (not (equal? part ""))
                           (parse-ip (if slash (substring part 0 slash) part))))
                  (bits (cond ((not ip) #f)
                              (slash (string->number
                                      (substring part (fx+ slash 1) (string-length part))))
                              (else (fx* 8 (u8vector-length ip))))))
             (and ip bits (cons ip bits))))
         (let split ((s argument) (out []))
           (let (comma (let loop ((i 0))
                         (cond ((fx= i (string-length s)) #f)
                               ((eqv? (string-ref s i) #\,) i)
                               (else (loop (fx+ i 1))))))
             (if comma
               (split (substring s (fx+ comma 1) (string-length s))
                      (cons (substring s 0 comma) out))
               (reverse (cons s out)))))))
    (lambda (tx value)
      (let (address (parse-ip value))
        (and address
             (ormap (lambda (n) (in-network? address (car n) (cdr n))) networks))))))

(def (filter-map f lst)
  (let loop ((lst lst) (out []))
    (if (null? lst)
      (reverse out)
      (let (x (f (car lst))) (loop (cdr lst) (if x (cons x out) out))))))

;;; libinjection
(def (make-detect-sqli argument directory)
  (lambda (tx value)
    (let (fingerprint (sqli? value))
      (and fingerprint
           (begin (capture-field! tx 0 fingerprint) #t)))))

(def (make-detect-xss argument directory)
  (lambda (tx value) (and (xss? value) #t)))

;;; The table
(def operators
  (let (h (make-hash-table))
    (for-each
      (lambda (entry) (hash-put! h (string-downcase (car entry)) (cdr entry)))
      [(cons "rx" make-rx)
       (cons "pm" make-pm)
       (cons "pmFromFile" make-pm-from-file)
       (cons "pmf" make-pm-from-file)
       (cons "eq" (make-compare =))
       (cons "ge" (make-compare >=))
       (cons "gt" (make-compare >))
       (cons "le" (make-compare <=))
       (cons "lt" (make-compare <))
       (cons "streq" (make-string-test string=?))
       (cons "contains" (make-string-test string-contains?))
       (cons "within" (make-string-test (lambda (value data) (string-contains? data value))))
       (cons "beginsWith" (make-string-test prefix?))
       (cons "endsWith" (make-string-test suffix?))
       (cons "validateByteRange" make-validate-byte-range)
       (cons "validateUrlEncoding" make-validate-url-encoding)
       (cons "validateUtf8Encoding" make-validate-utf8)
       (cons "ipMatch" make-ip-match)
       (cons "unconditionalMatch" (lambda (argument directory) (lambda (tx value) #t)))
       (cons "noMatch" (lambda (argument directory) (lambda (tx value) #f)))
       (cons "detectSQLi" make-detect-sqli)
       (cons "detectXSS" make-detect-xss)])
    h))
