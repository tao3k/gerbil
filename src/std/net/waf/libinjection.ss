;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; libinjection's SQL injection and XSS detection, translated from libinjection-go v0.3.3 (BSD
;;; licence), which is what Coraza v3.8.1 uses for @detectSQLi and @detectXSS.
;;;
;;; The input is an octet string: a string whose characters are bytes (codes 0 to 255), as
;;; Go's strings are. The translation follows the Go source branch by branch, off-by-ones included,
;;; so that every input gets the same answer; where Go does something odd, so does this, and
;;; a comment says so.
;;;
;;; This translation is distributed under Gerbil's licences (LGPL or Apache 2.0), and keeps
;;; libinjection-go's notice, as its licence asks:
;;;
;;;   Copyright (c) 2022-Present, Coraza
;;;   All rights reserved.
;;;
;;;   Redistribution and use in source and binary forms, with or without modification,
;;;   are permitted provided that the following conditions are met:
;;;
;;;       * Redistributions of source code must retain the above copyright notice, this list of conditions
;;;         and the following disclaimer.
;;;       * Redistributions in binary form must reproduce the above copyright notice, this list of conditions
;;;         and the following disclaimer in the documentation and/or other materials provided with the distribution.
;;;       * Neither the name of Coraza, nor the names of its contributors may be used to endorse or promote products
;;;         derived from this software without specific prior written permission.
;;;
;;;   THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
;;;   "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
;;;   THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED.
;;;   IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT,
;;;   INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
;;;   (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
;;;   HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
;;;   OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE,
;;;   EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
;;;
;;; libinjection-go is itself a translation of libinjection (http://www.client9.com/projects/libinjection/),
;;; and is distributed under libinjection's licence.
(import :std/error
        ./libinjection-data)
(export sqli? xss?)

;;; Bytes

(definline (octet (s :- :string) (i :- :fixnum)) => :fixnum (char->integer (string-ref s i)))

;; Go's strings.IndexByte(s[start:end], b): an index from start, or -1
(def (index-byte (s :- :string) (start :- :fixnum) (end :- :fixnum) (b :- :fixnum))
  (let loop ((i start))
    (cond
     ((fx>= i end) -1)
     ((fx= (octet s i) b) (fx- i start))
     (else (loop (fx1+ i))))))

;; Go's strings.Index(s[start:end], pat): an index from start, or -1
(def (index-string (s :- :string) (start :- :fixnum) (end :- :fixnum) (pat :- :string))
  (let ((m (string-length pat)))
    (let loop ((i start))
      (cond
       ((fx> (fx+ i m) end) -1)
       ((let match ((j 0))
          (or (fx= j m)
              (and (eqv? (string-ref s (fx+ i j)) (string-ref pat j))
                   (match (fx1+ j)))))
        (fx- i start))
       (else (loop (fx1+ i)))))))

;; Go's strings.Contains(s[start:end], pat)
(def (contains? (s :- :string) (start :- :fixnum) (end :- :fixnum) (pat :- :string))
  (not (fx= (index-string s start end pat) -1)))

;; the length of the run at s[start:end] of bytes in accept, a string (Go's strLenSpn)
(def (span (s :- :string) (start :- :fixnum) (end :- :fixnum) (accept :- :string))
  (let loop ((i start))
    (if (and (fx< i end) (index-of-char accept (string-ref s i)))
      (loop (fx1+ i))
      (fx- i start))))

(def (index-of-char (accept :- :string) (c :- :char))
  (let ((n (string-length accept)))
    (let loop ((i 0))
      (cond
       ((fx= i n) #f)
       ((eqv? (string-ref accept i) c) #t)
       (else (loop (fx1+ i)))))))

;; the length of the run at s[start:end] of bytes NOT in table, a 256-entry vector of booleans
;; (Go's strLenCSpn)
(def (cspan (s :- :string) (start :- :fixnum) (end :- :fixnum) (table :- :vector))
  (let loop ((i start))
    (if (and (fx< i end) (not (vector-ref table (octet s i))))
      (loop (fx1+ i))
      (fx- i start))))

(def (byte-table (bytes :- :string) . codes)
  (let (table (make-vector 256 #f))
    (string-for-each (lambda (c) (vector-set! table (char->integer c) #t)) bytes)
    (for-each (lambda (code) (vector-set! table code #t)) codes)
    table))

;; ASCII a-z to A-Z, nothing else
(definline (ascii-upcase (c :- :fixnum))
  (if (fx<= 97 c 122) (fx- c 32) c))

;; Go's toUpperCmp: does s[start:start+len] (any case, ASCII only) equal expected (upper case)?
(def (upper-at= (expected :- :string) (s :- :string) (start :- :fixnum) (len :- :fixnum)) => :boolean
  (let ((n (string-length expected)))
    (and (fx= n len)
         (let loop ((i 0))
           (or (fx= i n)
               (and (fx= (ascii-upcase (octet s (fx+ start i))) (octet expected i))
                    (loop (fx1+ i))))))))

;; Go's strings.ToUpper, as far as a keyword lookup can tell: the keywords are all ASCII, so a
;; word upper-cased to anything else matches none and is #f. ToUpper decodes UTF-8, and only two
;; runes outside ASCII upper-case into it: U+0131 (dotless i, C4 B1) to I and U+017F (long s,
;; C5 BF) to S. Every other byte from 80 up, valid UTF-8 or not, leaves a non-ASCII byte.
(def (keyword-key (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let ((out (make-string (fx- end start))))
    (let loop ((i start) (o 0))
      (if (fx>= i end)
        (if (fx= o (string-length out)) out (substring out 0 o))
        (let ((c (octet s i)))
          (cond
           ((fx< c 128)
            (string-set! out o (integer->char (ascii-upcase c)))
            (loop (fx1+ i) (fx1+ o)))
           ((and (fx< (fx1+ i) end) (fx= c #xC4) (fx= (octet s (fx1+ i)) #xB1))
            (string-set! out o #\I)
            (loop (fx+ i 2) (fx1+ o)))
           ((and (fx< (fx1+ i) end) (fx= c #xC5) (fx= (octet s (fx1+ i)) #xBF))
            (string-set! out o #\S)
            (loop (fx+ i 2) (fx1+ o)))
           (else #f)))))))

;; the type of s[start:end] as a keyword (Go's searchKeyword), or 0 for none
(def (search-keyword (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let (key (keyword-key s start end))
    (or (and key (sql-keyword key)) 0)))

;;; SQL injection: token types, as Go's byte constants

(defconst t-none 0)
(defconst t-keyword 107)             ; k
(defconst t-union 85)                ; U
(defconst t-group 66)                ; B
(defconst t-expression 69)           ; E
(defconst t-sqltype 116)             ; t
(defconst t-function 102)            ; f
(defconst t-bareword 110)            ; n
(defconst t-number 49)               ; 1
(defconst t-variable 118)            ; v
(defconst t-string 115)              ; s
(defconst t-operator 111)            ; o
(defconst t-logic-operator 38)       ; &
(defconst t-comment 99)              ; c
(defconst t-collate 65)              ; A
(defconst t-left-paren 40)           ; (
(defconst t-right-paren 41)          ; )
(defconst t-left-brace 123)          ; {
(defconst t-right-brace 125)         ; }
(defconst t-dot 46)                  ; .
(defconst t-comma 44)                ; ,
(defconst t-colon 58)                ; :
(defconst t-semicolon 59)            ; ;
(defconst t-tsql 84)                 ; T
(defconst t-unknown 63)              ; ?
(defconst t-evil 88)                 ; X
(defconst t-fingerprint 70)          ; F
(defconst t-backslash 92)            ; \

(defconst b-single 39)               ; '
(defconst b-double 34)               ; "
(defconst b-tick 96)                 ; `

(defconst flag-quote-none 1)
(defconst flag-quote-single 2)
(defconst flag-quote-double 4)
(defconst flag-sql-ansi 8)
(defconst flag-sql-mysql 16)

(defconst max-tokens 5)
(defconst token-size 32)

;; is the fixnum x one of these constants? (memv on a [...] list conses the list each time)
(defrules in? ()
  ((_ x c ...) (let (v x) (or (fx= v c) ...))))

;;; Tokens

(defstruct token
  ((pos :- :fixnum) (len :- :fixnum) (count :- :fixnum) (cat :- :fixnum)
   (open :- :fixnum) (close :- :fixnum) (val :- :string) (vstart :- :fixnum))
  final: #t)

(def (new-token) (make-token 0 0 0 0 0 0 "" 0))

(def (token-clear! (t :- token))
  (set! (token-pos t) 0)
  (set! (token-len t) 0)
  (set! (token-count t) 0)
  (set! (token-cat t) 0)
  (set! (token-open t) 0)
  (set! (token-close t) 0)
  (set! (token-val t) "")
  (set! (token-vstart t) 0))

(def (token-copy! (to :- token) (from :- token))
  (set! (token-pos to) (token-pos from))
  (set! (token-len to) (token-len from))
  (set! (token-count to) (token-count from))
  (set! (token-cat to) (token-cat from))
  (set! (token-open to) (token-open from))
  (set! (token-close to) (token-close from))
  (set! (token-val to) (token-val from))
  (set! (token-vstart to) (token-vstart from)))

;; Go's assign: the value is value[vstart:], cut to 31 bytes; kept as a slice of value, not
;; copied
(def (assign! (t :- token) (cat :- :fixnum) (pos :- :fixnum) (len :- :fixnum) (value :- :string) (vstart :- :fixnum))
  (let (last (if (fx< len token-size) len (fx1- token-size)))
    (set! (token-cat t) cat)
    (set! (token-pos t) pos)
    (set! (token-len t) last)
    (set! (token-val t) value)
    (set! (token-vstart t) vstart)))

(definline (token-is? (t :- token) (cat :- :fixnum)) (fx= (token-cat t) cat))

;; the value's byte i, 0 past its end as in Go's fixed buffer
(definline (val-byte (t :- token) (i :- :fixnum)) => :fixnum
  (if (fx< i (token-len t)) (octet (token-val t) (fx+ (token-vstart t) i)) 0))

;; the value, as a string of its own
(def (token-text (t :- token)) => :string
  (let (start (token-vstart t))
    (substring (token-val t) start (fx+ start (token-len t)))))

;; Go's toUpperCmp on the value
(def (token-upper= (expected :- :string) (t :- token)) => :boolean
  (upper-at= expected (token-val t) (token-vstart t) (token-len t)))

(def (unary-op? (t :- token))
  (and (token-is? t t-operator)
       (case (token-len t)
         ((1) (and (memv (val-byte t 0) '(43 45 33 126)) #t))
         ((2) (and (fx= (val-byte t 0) 33) (fx= (val-byte t 1) 33)))
         ((3) (token-upper= "NOT" t))
         (else #f))))

(def (arithmetic-op? (t :- token))
  (and (token-is? t t-operator) (fx= (token-len t) 1)
       (and (memv (val-byte t 0) '(42 47 43 45 37)) #t)))

;; an odd number of backslashes ends s[start:end]
(def (backslash-escaped? (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let loop ((i (fx1- end)) (count 0))
    (if (and (fx>= i start) (fx= (octet s i) 92))
      (loop (fx1- i) (fx1+ count))
      (fx= (fxand count 1) 1))))

;; Go's strings.Index(s[start:], s[p:]): where the text from p to the end first occurs from
;; start on. It is p itself unless that text also occurs earlier.
(def (suffix-first-at (s :- :string) (start :- :fixnum) (p :- :fixnum))
  (let* ((n (string-length s)) (m (fx- n p)))
    (let loop ((q start))
      (if (let match ((j 0))
            (or (fx= j m)
                (and (eqv? (string-ref s (fx+ q j)) (string-ref s (fx+ p j)))
                     (match (fx1+ j)))))
        q
        (loop (fx1+ q))))))

;; Go's parseStringCore: a string from pos+offset to the delimiter, which a backslash or a
;; doubled delimiter escapes; offset 0 is a quote that the context only pretends is there
(def (parse-string-core! (t :- token) (s :- :string) (length :- :fixnum) (pos :- :fixnum) (offset :- :fixnum) (delim :- :fixnum))
  (let (start (fx+ pos offset))
    (set! (token-open t) (if (fx> offset 0) delim 0))
    (let loop ((p start))
      (let (index (index-byte s p (string-length s) delim))
        (if (fx= index -1)
          (begin
            (assign! t t-string start (fx- length start) s start)
            (set! (token-close t) 0)
            length)
          (let (p (fx+ p index))
            (cond
             ;; Go tests the text before the first occurrence of the rest of the input, which
             ;; is p unless that text repeats
             ((backslash-escaped? s start (suffix-first-at s start p))
              (loop (fx1+ p)))
             ((and (fx< (fx1+ p) (string-length s)) (fx= (octet s p) (octet s (fx1+ p))))
              (loop (fx+ p 2)))
             (else
              (assign! t t-string start (fx- p start) s start)
              (set! (token-close t) delim)
              (fx1+ p)))))))))

;;; The tokenizer's state

(defstruct lex
  ((input :- :string) (length :- :fixnum) (flags :- :fixnum) (pos :- :fixnum)
   (vec :- :vector) (current :- token) (fingerprint :- :string) (ddx :- :fixnum)
   (hash :- :fixnum) (folds :- :fixnum) (tokens :- :fixnum))
  final: #t)

(def (new-lex (input :- :string))
  (let (vec (make-vector 8 #f))
    (let loop ((i 0))
      (when (fx< i 8)
        (vector-set! vec i (new-token))
        (loop (fx1+ i))))
    (make-lex input (string-length input) (fxior flag-quote-none flag-sql-ansi) 0 vec
               (vector-ref vec 0) "" 0 0 0 0)))

(definline (tok (s :- lex) (i :- :fixnum)) => token (:- (vector-ref (lex-vec s) i) token))

;; Go's sqliInit on the same input: every token and count back to zero
(def (lex-reset! (s :- lex) (flags :- :fixnum))
  (let (vec (lex-vec s))
    (let loop ((i 0))
      (when (fx< i 8)
        (token-clear! (vector-ref vec i))
        (loop (fx1+ i))))
    (set! (lex-flags s) (if (fx= flags 0) (fxior flag-quote-none flag-sql-ansi) flags))
    (set! (lex-pos s) 0)
    (set! (lex-current s) (vector-ref vec 0))
    (set! (lex-fingerprint s) "")
    (set! (lex-ddx s) 0)
    (set! (lex-hash s) 0)
    (set! (lex-folds s) 0)
    (set! (lex-tokens s) 0)))

(definline (byte-at (s :- lex) (i :- :fixnum)) => :fixnum (octet (lex-input s) i))

(definline (flag? (s :- lex) (flag :- :fixnum)) (not (fx= 0 (fxand (lex-flags s) flag))))

;; assign the current token from the input at pos
(def (assign-input! (s :- lex) (cat :- :fixnum) (pos :- :fixnum) (len :- :fixnum))
  (assign! (lex-current s) cat pos len (lex-input s) pos))

(definline (white-byte? (c :- :fixnum))
  (or (fx= c 32) (fx<= 9 c 13) (fx= c #xA0) (fx= c 0)))

;;; The byte parsers: each reads a token at the state's pos and returns where the next begins

(def word-table (byte-table " []{}<>:\\?=@!#~+-*/&|^%(),';\"" 9 10 11 12 13 #xA0 0))
(def var-table (byte-table " <>:\\?=@!#~+-*/&|^%(),';'`\"" 9 10 11 12 13))

(def (parse-eol-comment (s :- lex))
  (let* ((pos (lex-pos s)) (n (lex-length s))
         (index (index-byte (lex-input s) pos n 10)))
    (if (fx= index -1)
      (begin (assign-input! s t-comment pos (fx- n pos)) n)
      (begin (assign-input! s t-comment pos index) (fx+ pos index 1)))))

(def digits-money "0123456789.,")
(def letters "abcdefghjiklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")

(def (string-token! (s :- lex) (start :- :fixnum) (len :- :fixnum) (open :- :fixnum) (close :- :fixnum))
  (let (t (lex-current s))
    (assign-input! s t-string start len)
    (set! (token-open t) open)
    (set! (token-close t) close)))

(def (dollar! (s :- lex) (pos :- :fixnum))
  (assign! (lex-current s) t-bareword pos 1 "$" 0)
  (fx1+ pos))

;; $ starts money ($1,000.00), a $$ string, a pgsql $tag$ string, or is a word
(def (parse-money (s :- lex))
  (let* ((input (lex-input s)) (pos (lex-pos s)) (n (lex-length s)))
    (if (fx= (fx1+ pos) n)
      (begin (dollar! s pos) n)
      (let (length (span input (fx1+ pos) n digits-money))
        (cond
         ((fx= length 0)
          (if (fx= (byte-at s (fx1+ pos)) 36)
            (let (index (index-string input (fx+ pos 2) n "$$"))
              (if (fx= index -1)
                (begin (string-token! s (fx+ pos 2) (fx- n (fx+ pos 2)) 36 0) n)
                (begin (string-token! s (fx+ pos 2) index 36 36) (fx+ pos 2 index 2))))
            (let (xlen (span input (fx1+ pos) n letters))
              (cond
               ((fx= xlen 0) (dollar! s pos))
               ((or (fx= (fx+ pos xlen 1) n) (not (fx= (byte-at s (fx+ pos xlen 1)) 36)))
                (dollar! s pos))
               (else
                (let* ((tag (substring input pos (fx+ pos xlen 2)))
                       (index (index-string input (fx+ pos xlen 2) n tag)))
                  (if (fx= index -1)
                    (begin
                      (string-token! s (fx+ pos xlen 2) (fx- n pos xlen 2) 36 0)
                      n)
                    (begin
                      (string-token! s (fx+ pos xlen 2) index 36 36)
                      (fx+ pos xlen 2 index xlen 2)))))))))
         ((and (fx= length 1) (fx= (byte-at s (fx1+ pos)) 46))
          (parse-word s))
         (else
          (assign-input! s t-number pos (fx1+ length))
          (fx+ pos length 1)))))))

(def (parse-other (s :- lex))
  (assign-input! s t-unknown (lex-pos s) 1)
  (fx1+ (lex-pos s)))

(def (parse-white (s :- lex))
  (fx1+ (lex-pos s)))

(def (parse-operator1 (s :- lex))
  (assign-input! s t-operator (lex-pos s) 1)
  (fx1+ (lex-pos s)))

;; the byte is its own token type: ( ) , ; { }
(def (parse-byte (s :- lex))
  (let (pos (lex-pos s))
    (assign-input! s (byte-at s pos) pos 1)
    (fx1+ pos)))

;; # is an operator in ANSI SQL, a comment to the end of the line in MySQL
(def (parse-hash (s :- lex))
  (set! (lex-hash s) (fx1+ (lex-hash s)))
  (if (flag? s flag-sql-mysql)
    (begin
      (set! (lex-hash s) (fx1+ (lex-hash s)))
      (parse-eol-comment s))
    (begin
      (assign! (lex-current s) t-operator (lex-pos s) 1 "#" 0)
      (fx1+ (lex-pos s)))))

;; --white and -- at the end are comments everywhere; --x is one in ANSI SQL, and two
;; operators in MySQL; - alone is an operator
(def (parse-dash (s :- lex))
  (let ((pos (lex-pos s)) (n (lex-length s)))
    (cond
     ((and (fx< (fx+ pos 2) n) (fx= (byte-at s (fx1+ pos)) 45) (white-byte? (byte-at s (fx+ pos 2))))
      (parse-eol-comment s))
     ((and (fx= (fx+ pos 2) n) (fx= (byte-at s (fx1+ pos)) 45))
      (parse-eol-comment s))
     ((and (fx< (fx1+ pos) n) (fx= (byte-at s (fx1+ pos)) 45) (flag? s flag-sql-ansi))
      (set! (lex-ddx s) (fx1+ (lex-ddx s)))
      (parse-eol-comment s))
     (else
      (assign! (lex-current s) t-operator pos 1 "-" 0)
      (fx1+ pos)))))

;; /* comment */, evil when another /* is inside it or it is MySQL's /*!
(def (parse-slash (s :- lex))
  (let* ((input (lex-input s)) (pos (lex-pos s)) (n (lex-length s)))
    (if (or (fx= (fx1+ pos) n) (not (fx= (byte-at s (fx1+ pos)) 42)))
      (parse-operator1 s)
      (let* ((index (index-string input (fx+ pos 2) n "*/"))
             (length (if (fx= index -1) (fx- n pos) (fx+ 2 index 2)))
             (cat (cond
                   ((and (not (fx= index -1))
                         (contains? input (fx+ pos 2) (fx+ pos 2 index 1) "/*"))
                    t-evil)
                   ((mysql-comment? s pos) t-evil)
                   (else t-comment))))
        (assign-input! s cat pos length)
        (fx+ pos length)))))

(def (mysql-comment? (s :- lex) (pos :- :fixnum))
  (and (fx< (fx+ pos 2) (lex-length s))
       (fx= (byte-at s (fx+ pos 2)) 33)))

;; \N is MySQL's NULL
(def (parse-backslash (s :- lex))
  (let ((pos (lex-pos s)))
    (if (and (fx< (fx1+ pos) (lex-length s)) (fx= (byte-at s (fx1+ pos)) 78))
      (begin (assign-input! s t-number pos 2) (fx+ pos 2))
      (begin (assign-input! s t-backslash pos 1) (fx1+ pos)))))

;; a two-byte operator, <=>, or a one-byte one
(def (parse-operator2 (s :- lex))
  (let ((pos (lex-pos s)) (n (lex-length s)))
    (cond
     ((fx>= (fx1+ pos) n) (parse-operator1 s))
     ((and (fx< (fx+ pos 2) n) (fx= (byte-at s pos) 60) (fx= (byte-at s (fx1+ pos)) 61)
           (fx= (byte-at s (fx+ pos 2)) 62))
      (assign-input! s t-operator pos 3)
      (fx+ pos 3))
     (else
      (let (ch (search-keyword (lex-input s) pos (fx+ pos 2)))
        (cond
         ((not (fx= ch 0))
          (assign-input! s ch pos 2)
          (fx+ pos 2))
         ((fx= (byte-at s pos) 58)
          (assign-input! s t-colon pos 1)
          (fx1+ pos))
         (else (parse-operator1 s))))))))

(def (parse-string (s :- lex))
  (let (pos (lex-pos s))
    (parse-string-core! (lex-current s) (lex-input s) (lex-length s) pos 1 (byte-at s pos))))

(def (parse-word (s :- lex))
  (let* ((input (lex-input s)) (pos (lex-pos s)) (n (lex-length s))
         (length (cspan input pos n word-table))
         (t (lex-current s)))
    (assign-input! s t-bareword pos length)
    ;; a keyword before a . or ` ends the word: SELECT.1, SELECT`column`
    (let loop ((i 0))
      (if (fx< i (token-len t))
        (let (delim (val-byte t i))
          (if (or (fx= delim 46) (fx= delim 96))
            (let (ch (search-keyword (token-val t) (token-vstart t) (fx+ (token-vstart t) i)))
              (if (and (not (fx= ch t-none)) (not (fx= ch t-bareword)))
                (begin
                  (token-clear! t)
                  (assign-input! s ch pos i)
                  (fx+ pos i))
                (loop (fx1+ i))))
            (loop (fx1+ i))))
        (begin
          (when (fx< length token-size)
            (let (ch (search-keyword (token-val t) (token-vstart t) (fx+ (token-vstart t) length)))
              (set! (token-cat t) (if (fx= ch 0) t-bareword ch))))
          (fx+ pos length))))))

;; @var, @@var, @`var`, @'var'
(def (parse-var (s :- lex))
  (let* ((n (lex-length s)) (t (lex-current s))
         (pos (fx1+ (lex-pos s)))
         (pos (if (and (fx< pos n) (fx= (byte-at s pos) 64))
                (begin (set! (token-count t) 2) (fx1+ pos))
                (begin (set! (token-count t) 1) pos))))
    (cond
     ((and (fx< pos n) (fx= (byte-at s pos) 96))
      (set! (lex-pos s) pos)
      (let (next (parse-tick s))
        (set! (token-cat t) t-variable)
        next))
     ((and (fx< pos n) (or (fx= (byte-at s pos) b-single) (fx= (byte-at s pos) b-double)))
      (set! (lex-pos s) pos)
      (let (next (parse-string s))
        (set! (token-cat t) t-variable)
        next))
     (else
      (let (length (cspan (lex-input s) pos n var-table))
        (assign-input! s t-variable pos length)
        (fx+ pos length))))))

(def (digit-at? (s :- lex) (pos :- :fixnum))
  (and (fx< pos (lex-length s)) (fx<= 48 (byte-at s pos) 57)))

(def hex-digits "0123456789ABCDEFabcdef")

(def (parse-number (s :- lex))
  (let* ((pos (lex-pos s)) (n (lex-length s))
         (digits (and (fx= (byte-at s pos) 48) (fx< (fx1+ pos) n)
                      (case (byte-at s (fx1+ pos))
                        ((88 120) hex-digits)
                        ((66 98) "01")
                        (else #f)))))
    (if digits
      (let (length (span (lex-input s) (fx+ pos 2) n digits))
        (if (fx= length 0)
          (begin (assign-input! s t-bareword pos 2) (fx+ pos 2))
          (begin (assign-input! s t-number pos (fx+ 2 length)) (fx+ pos 2 length))))
      (parse-decimal s pos n))))

(def (skip-digits (s :- lex) (pos :- :fixnum)) => :fixnum
  (if (digit-at? s pos) (skip-digits s (fx1+ pos)) pos))

(def (parse-decimal (s :- lex) (start :- :fixnum) (n :- :fixnum))
  (let* ((pos (skip-digits s start))
         (dot? (and (fx< pos n) (fx= (byte-at s pos) 46)))
         (pos (if dot? (skip-digits s (fx1+ pos)) pos)))
    (if (and dot? (fx= (fx- pos start) 1))
      ;; only the dot was read
      (begin (assign! (lex-current s) t-dot start 1 "." 0) pos)
      (let* ((e? (and (fx< pos n) (memv (byte-at s pos) '(69 101)) #t))
             (pos (if e? (fx1+ pos) pos))
             (pos (if (and e? (fx< pos n) (memv (byte-at s pos) '(43 45))) (fx1+ pos) pos))
             (end (if e? (skip-digits s pos) pos))
             (exp? (fx> end pos))
             (pos end)
             ;; Oracle's float and double suffixes: 1.2f, and 1fUNION as 1f UNION
             (pos (if (and (fx< pos n) (memv (byte-at s pos) '(100 68 102 70))
                           (or (fx= (fx1+ pos) n)
                               (white-byte? (byte-at s (fx1+ pos)))
                               (fx= (byte-at s (fx1+ pos)) 59)
                               (fx= (byte-at s (fx1+ pos)) 117)
                               (fx= (byte-at s (fx1+ pos)) 85)))
                    (fx1+ pos)
                    pos)))
        ;; 1.e and 1e+ with no exponent are no token at all, as MySQL ignores them
        (unless (and e? (not exp?))
          (assign-input! s t-number start (fx- pos start)))
        pos))))

;; a MySQL `name`, a bare word unless it names a function
(def (parse-tick (s :- lex))
  (let* ((t (lex-current s))
         (next (parse-string-core! t (lex-input s) (lex-length s) (lex-pos s) 1 b-tick))
         (ch (search-keyword (token-val t) (token-vstart t) (fx+ (token-vstart t) (token-len t)))))
    (set! (token-cat t) (if (fx= ch t-function) t-function t-bareword))
    next))

;; u&'unicode string'
(def (parse-ustring (s :- lex))
  (let ((pos (lex-pos s)))
    (if (and (fx< (fx+ pos 2) (lex-length s)) (fx= (byte-at s (fx1+ pos)) 38)
             (fx= (byte-at s (fx+ pos 2)) b-single))
      (let (t (lex-current s))
        (set! (lex-pos s) (fx+ pos 2))
        (let (next (parse-string s))
          (set! (token-open t) 117)
          (when (fx= (token-close t) b-single)
            (set! (token-close t) 117))
          next))
      (parse-word s))))

;; Go's string(ch) of a byte is the UTF-8 of that code point: two bytes from 80 up
(def (byte-as-utf8 (ch :- :fixnum))
  (if (fx< ch 128)
    (string (integer->char ch))
    (string (integer->char (fxior #xC0 (fxarithmetic-shift-right ch 6)))
            (integer->char (fxior #x80 (fxand ch #x3F))))))

;; Oracle's q'Xtext X' strings
(def (parse-qstring-core (s :- lex) (offset :- :fixnum))
  (let* ((input (lex-input s)) (n (lex-length s))
         (pos (fx+ (lex-pos s) offset)))
    (if (or (fx>= pos n) (not (memv (byte-at s pos) '(113 81)))
            (fx>= (fx+ pos 2) n) (not (fx= (byte-at s (fx1+ pos)) b-single))
            (fx< (byte-at s (fx+ pos 2)) 33))
      (parse-word s)
      (let* ((open (byte-at s (fx+ pos 2)))
             (ch (case open ((40) 41) ((91) 93) ((123) 125) ((60) 62) (else open)))
             ;; the closing pair; its length is taken as 2 below even when ch, from 80 up,
             ;; makes it 3 bytes, as in Go
             (index (index-string input (fx+ pos 3) n (string-append (byte-as-utf8 ch) "'"))))
        (if (fx= index -1)
          (begin (string-token! s (fx+ pos 3) (fx- n pos 3) 113 0) n)
          (begin (string-token! s (fx+ pos 3) index 113 113) (fx+ pos 3 index 2)))))))

(def (parse-qstring (s :- lex)) (parse-qstring-core s 0))

(def (parse-nqstring (s :- lex))
  (let ((pos (lex-pos s)))
    (if (and (fx< (fx+ pos 2) (lex-length s)) (fx= (byte-at s (fx1+ pos)) b-single))
      (parse-estring s)
      (parse-qstring-core s 1))))

;; x'hex' and b'binary' numbers
(def (parse-literal (s :- lex) (digits :- :string))
  (let ((pos (lex-pos s)) (n (lex-length s)))
    (if (or (fx>= (fx+ pos 2) n) (not (fx= (byte-at s (fx1+ pos)) b-single)))
      (parse-word s)
      (let (length (span (lex-input s) (fx+ pos 2) n digits))
        (if (or (fx>= (fx+ pos 2 length) n) (not (fx= (byte-at s (fx+ pos 2 length)) b-single)))
          (parse-word s)
          (begin
            (assign-input! s t-number pos (fx+ length 3))
            (fx+ pos 2 length 1)))))))

(def (parse-xstring (s :- lex)) (parse-literal s hex-digits))
(def (parse-bstring (s :- lex)) (parse-literal s "01"))

;; E'escaped string' (pgsql), N'national string' (MySQL)
(def (parse-estring (s :- lex))
  (let ((pos (lex-pos s)) (n (lex-length s)))
    (if (or (fx>= (fx+ pos 2) n) (not (fx= (byte-at s (fx1+ pos)) b-single)))
      (parse-word s)
      (parse-string-core! (lex-current s) (lex-input s) n pos 2 b-single))))

;; SQL Server's [bracket words]
(def (parse-bword (s :- lex))
  (let* ((pos (lex-pos s)) (n (lex-length s))
         (end (index-byte (lex-input s) pos n 93)))
    (if (fx= end -1)
      (begin (assign-input! s t-bareword pos (fx- n pos)) n)
      (begin (assign-input! s t-bareword pos (fx1+ end)) (fx+ pos end 1)))))

;; the parser for each first byte, as Go's buildByteParsers
(def byte-parsers
  (let (v (make-vector 256 parse-word))
    (def (set-range! from to f)
      (let loop ((i from))
        (when (fx<= i to)
          (vector-set! v i f)
          (loop (fx1+ i)))))
    (set-range! 0 32 parse-white)
    (vector-set! v 33 parse-operator2) (vector-set! v 34 parse-string)
    (vector-set! v 35 parse-hash) (vector-set! v 36 parse-money)
    (vector-set! v 37 parse-operator1) (vector-set! v 38 parse-operator2)
    (vector-set! v 39 parse-string) (vector-set! v 40 parse-byte) (vector-set! v 41 parse-byte)
    (vector-set! v 42 parse-operator2) (vector-set! v 43 parse-operator1)
    (vector-set! v 44 parse-byte) (vector-set! v 45 parse-dash) (vector-set! v 46 parse-number)
    (vector-set! v 47 parse-slash) (vector-set! v 58 parse-operator2)
    (vector-set! v 59 parse-byte) (vector-set! v 60 parse-operator2)
    (vector-set! v 61 parse-operator2) (vector-set! v 62 parse-operator2)
    (vector-set! v 63 parse-other) (vector-set! v 64 parse-var) (vector-set! v 66 parse-bstring)
    (vector-set! v 69 parse-estring) (vector-set! v 78 parse-nqstring)
    (vector-set! v 81 parse-qstring) (vector-set! v 85 parse-ustring)
    (vector-set! v 88 parse-xstring) (vector-set! v 91 parse-bword)
    (vector-set! v 92 parse-backslash) (vector-set! v 93 parse-other)
    (vector-set! v 94 parse-operator1) (vector-set! v 96 parse-tick)
    (vector-set! v 98 parse-bstring) (vector-set! v 101 parse-estring)
    (vector-set! v 110 parse-nqstring) (vector-set! v 113 parse-qstring)
    (vector-set! v 117 parse-ustring) (vector-set! v 120 parse-xstring)
    (vector-set! v 123 parse-byte) (vector-set! v 124 parse-operator2)
    (vector-set! v 125 parse-byte) (vector-set! v 126 parse-operator1)
    (vector-set! v 127 parse-white) (vector-set! v 160 parse-white)
    (set-range! 48 57 parse-number)
    v))

;; the next token into the current one; #f when the input is over
(def (tokenize! (s :- lex))
  (and (fx> (lex-length s) 0)
       (let (t (lex-current s))
         (token-clear! t)
         (if (and (fx= (lex-pos s) 0) (flag? s (fxior flag-quote-single flag-quote-double)))
           ;; in a quote's context the input starts as if after that quote
           (begin
             (set! (lex-pos s)
               (parse-string-core! t (lex-input s) (lex-length s) 0 0
                                   (if (flag? s flag-quote-single) b-single
                                       (if (flag? s flag-quote-double) b-double 0))))
             (set! (lex-tokens s) (fx1+ (lex-tokens s)))
             #t)
           (let loop ()
             (and (fx< (lex-pos s) (lex-length s))
                  (begin
                    (set! (lex-pos s) ((vector-ref byte-parsers (byte-at s (lex-pos s))) s))
                    (if (fx= (token-cat t) 0)
                      (loop)
                      (begin (set! (lex-tokens s) (fx1+ (lex-tokens s))) #t)))))))))

;;; Folding

(def merge-a-types [t-keyword t-bareword t-operator t-union t-function t-expression t-tsql t-sqltype])
(def merge-b-types [t-logic-operator merge-a-types ...])

;; two words that make a phrase, UNION ALL, become one token of the phrase's type
(def (merge! (a :- token) (b :- token))
  (and (memv (token-cat a) merge-a-types)
       (memv (token-cat b) merge-b-types)
       (fx<= (fx+ (token-len a) (token-len b) 1) token-size)
       (let* ((tmp (string-append (token-text a) " " (token-text b)))
              (ch (search-keyword tmp 0 (string-length tmp))))
         (and (not (fx= ch 0))
              (begin (assign! a ch (token-pos a) (string-length tmp) tmp 0) #t)))))

(def (cat-in? (t :- token) (cats :- :list)) (and (memv (token-cat t) cats) #t))

(def function-like-words
  ["USER_ID" "USER_NAME" "DATABASE" "PASSWORD" "USER" "CURRENT_USER" "CURRENT_DATE"
   "CURRENT_TIME" "CURRENT_TIMESTAMP" "LOCALTIME" "LOCALTIMESTAMP"])

(def (fold-five? (s :- lex))
  (def (c i) (token-cat (tok s i)))
  (or (and (fx= (c 0) t-number) (in? (c 1) t-operator t-comma) (fx= (c 2) t-left-paren)
           (fx= (c 3) t-number) (fx= (c 4) t-right-paren))
      (and (fx= (c 0) t-bareword) (fx= (c 1) t-operator) (fx= (c 2) t-left-paren)
           (in? (c 3) t-bareword t-number) (fx= (c 4) t-right-paren))
      (and (fx= (c 0) t-number) (fx= (c 1) t-right-paren) (fx= (c 2) t-comma)
           (fx= (c 3) t-left-paren) (fx= (c 4) t-number))
      (and (fx= (c 0) t-bareword) (fx= (c 1) t-right-paren) (fx= (c 2) t-operator)
           (fx= (c 3) t-left-paren) (fx= (c 4) t-bareword))))

;; Go's fold: tokenizes and folds up to five tokens into the token vector; the count
(def (fold! (s :- lex))
  (def pos 0)
  (def left 0)
  (def more #t)
  (def last-comment (new-token))
  (def (folded! k) (set! (lex-folds s) (fx+ (lex-folds s) k)))
  ;; read tokens until there are want of them from left, or the input is over
  (def (get-tokens! want)
    (let loop ()
      (when (and more (fx<= pos max-tokens) (fx< (fx- pos left) want))
        (set! (lex-current s) (tok s pos))
        (set! more (tokenize! s))
        (when more
          (if (token-is? (lex-current s) t-comment)
            (token-copy! last-comment (lex-current s))
            (begin (set! (token-cat last-comment) 0) (set! pos (fx1+ pos)))))
        (loop))))
  ;; the two-token folds: 'again to start over, 'on for the three-token ones, or a count to
  ;; return at once
  (def (fold-two)
    (let* ((a (tok s left)) (b (tok s (fx1+ left)))
           (ca (token-cat a)) (cb (token-cat b)))
      (cond
       ((and (fx= ca t-string) (fx= cb t-string))
        (set! pos (fx1- pos)) (folded! 1) 'again)
       ((and (fx= ca t-semicolon) (fx= cb t-semicolon))
        (set! pos (fx1- pos)) (folded! 1) 'again)
       ((and (or (fx= ca t-operator) (fx= ca t-logic-operator))
             (or (unary-op? b) (fx= cb t-sqltype)))
        (set! pos (fx1- pos)) (folded! 1) (set! left 0) 'again)
       ((and (fx= ca t-left-paren) (unary-op? b))
        (set! pos (fx1- pos)) (folded! 1)
        (when (fx> left 0) (set! left (fx1- left)))
        'again)
       ((merge! a b)
        (set! pos (fx1- pos)) (folded! 1)
        (when (fx> left 0) (set! left (fx1- left)))
        'again)
       ;; IF after a semicolon is Transact-SQL's statement, not the function
       ((and (fx= ca t-semicolon) (fx= cb t-function)
             (memv (val-byte b 0) '(73 105)) (memv (val-byte b 1) '(70 102)))
        (set! (token-cat b) t-tsql)
        'again)
       ((and (or (fx= ca t-bareword) (fx= ca t-variable)) (fx= cb t-left-paren)
             (ormap (lambda (w) (token-upper= w a)) function-like-words))
        (set! (token-cat a) t-function)
        'again)
       ((and (fx= ca t-keyword) (or (token-upper= "IN" a) (token-upper= "NOT IN" a)))
        (set! (token-cat a) (if (fx= cb t-left-paren) t-operator t-bareword))
        'again)
       ((and (fx= ca t-operator) (or (token-upper= "LIKE" a) (token-upper= "NOT LIKE" a)))
        (when (fx= cb t-left-paren)
          (set! (token-cat a) t-function))
        'on)
       ((and (fx= ca t-sqltype)
             (in? cb t-bareword t-number t-sqltype t-left-paren t-function t-variable t-string))
        (token-copy! a b)
        (set! pos (fx1- pos)) (folded! 1) (set! left 0)
        'again)
       ((and (fx= ca t-collate) (fx= cb t-bareword))
        ;; a collation's name with a _ in it is a type
        (unless (fx= (index-byte (token-val b) (token-vstart b) (fx+ (token-vstart b) (token-len b)) 95) -1)
          (set! (token-cat b) t-sqltype)
          (set! left 0))
        'on)
       ((fx= ca t-backslash)
        (if (arithmetic-op? b)
          (set! (token-cat a) t-number)
          (begin (token-copy! a b) (set! pos (fx1- pos)) (folded! 1)))
        (set! left 0)
        'again)
       ((and (fx= ca t-left-paren) (fx= cb t-left-paren))
        (set! pos (fx1- pos)) (set! left 0) (folded! 1) 'again)
       ((and (fx= ca t-right-paren) (fx= cb t-right-paren))
        (set! pos (fx1- pos)) (set! left 0) (folded! 1) 'again)
       ((and (fx= ca t-left-brace) (fx= cb t-bareword))
        (if (fx= (token-len b) 0)
          ;; MySQL's { `` is too odd to parse: evil
          (begin (set! (token-cat b) t-evil) (fx+ left 2))
          ;; ODBC's {foo expr}: drop the { foo
          (begin (set! left 0) (set! pos (fx- pos 2)) (folded! 2) 'again)))
       ((fx= cb t-right-brace)
        (set! pos (fx1- pos)) (set! left 0) (folded! 1) 'again)
       (else 'on))))
  ;; the three-token folds: #t to start over, #f to move on by one
  (def (fold-three)
    (let* ((a (tok s left)) (b (tok s (fx1+ left))) (c (tok s (fx+ left 2)))
           (ca (token-cat a)) (cb (token-cat b)) (cc (token-cat c)))
      (def (drop-two!) (set! pos (fx- pos 2)) (set! left 0) #t)
      (def (drop-b! k) (token-copy! b c) (set! pos (fx- pos k)) (set! left 0) #t)
      (cond
       ((and (fx= ca t-number) (fx= cb t-operator) (fx= cc t-number)) (drop-two!))
       ((and (fx= ca t-operator) (not (fx= cb t-left-paren)) (fx= cc t-operator)) (drop-two!))
       ((and (fx= ca t-logic-operator) (fx= cc t-logic-operator)) (drop-two!))
       ((and (fx= ca t-variable) (fx= cb t-operator)
             (in? cc t-variable t-number t-bareword))
        (drop-two!))
       ((and (in? ca t-bareword t-number) (fx= cb t-operator) (in? cc t-number t-bareword))
        (drop-two!))
       ((and (in? ca t-bareword t-number t-variable t-string) (fx= cb t-operator)
             (fx= (token-len b) 2) (fx= (val-byte b 0) 58) (fx= (val-byte b 1) 58) (fx= cc t-sqltype))
        (folded! 2)
        (drop-two!))
       ((and (in? ca t-bareword t-number t-string t-variable) (fx= cb t-comma)
             (in? cc t-number t-bareword t-string t-variable))
        (drop-two!))
       ;; SELECT + (, LIMIT + (: drop the unary operator
       ((and (in? ca t-expression t-group t-comma) (unary-op? b) (fx= cc t-left-paren))
        (drop-b! 1))
       ;; SELECT -1
       ((and (in? ca t-keyword t-expression t-group) (unary-op? b)
             (in? cc t-number t-bareword t-variable t-string t-function))
        (drop-b! 1))
       ;; , -1 is ,1, and backs up a token more: 1, -1 is 1
       ((and (fx= ca t-comma) (unary-op? b) (in? cc t-number t-bareword t-variable t-string))
        (drop-b! 3))
       ;; 1,-sin(1) is 1,sin(1)
       ((and (fx= ca t-comma) (unary-op? b) (fx= cc t-function))
        (drop-b! 1))
       ;; database.table
       ((and (fx= ca t-bareword) (fx= cb t-dot) (fx= cc t-bareword)) (drop-two!))
       ;; select . `foo` is select `foo`
       ((and (fx= ca t-expression) (fx= cb t-dot) (fx= cc t-bareword)) (drop-b! 1))
       ;; USER(foo) is no function: USER() is
       ((and (fx= ca t-function) (fx= cb t-left-paren) (not (fx= cc t-right-paren)))
        (when (token-upper= "USER" a)
          (set! (token-cat a) t-bareword))
        #f)
       (else #f))))
  ;; a comment that ended four tokens or fewer goes back on; a sixth token read to type
  ;; the fifth is dropped
  (def (finish)
    (when (and (fx< left max-tokens) (token-is? last-comment t-comment))
      (token-copy! (tok s left) last-comment)
      (set! left (fx1+ left)))
    (fxmin left max-tokens))
  ;; the first token that is not a comment, (, a type or a unary operator
  (set! (lex-current s) (tok s 0))
  (let skip ()
    (set! more (tokenize! s))
    (when (and more
               (let (t (lex-current s))
                 (or (token-is? t t-comment) (token-is? t t-left-paren)
                     (token-is? t t-sqltype) (unary-op? t))))
      (skip)))
  (if (not more)
    0
    (begin
      (set! pos 1)
      (let loop ()
        (when (and (fx>= pos max-tokens) (fold-five? s))
          (if (fx> pos max-tokens)
            (begin (token-copy! (tok s 1) (tok s max-tokens)) (set! left 1) (set! pos 2))
            (begin (set! pos 1) (set! left 0))))
        (if (or (not more) (fx>= left max-tokens))
          (begin (set! left pos) (finish))
          (begin
            (get-tokens! 2)
            (if (fx< (fx- pos left) 2)
              (begin (set! left pos) (loop))
              (let (r (fold-two))
                (cond
                 ((eq? r 'again) (loop))
                 ((fixnum? r) r)
                 (else
                  (get-tokens! 3)
                  (cond
                   ((fx< (fx- pos left) 3) (set! left pos) (loop))
                   ((fold-three) (loop))
                   (else (set! left (fx1+ left)) (loop)))))))))))))

;;; Fingerprints

;; Go's sqliFingerprint: the token types of the folded input, in the given context
(def (fingerprint! (s :- lex) (flags :- :fixnum))
  (lex-reset! s flags)
  (let* ((length (fold! s))
         (last (and (fx> length 2) (tok s (fx1- length)))))
    ;; PHP's magic backquote comment: an empty, unclosed `` ` `` at the end
    (when (and last (token-is? last t-bareword) (fx= (token-open last) b-tick)
               (fx= (token-len last) 0) (fx= (token-close last) 0))
      (set! (token-cat last) t-comment))
    (let ((buf (make-string length)))
      (let loop ((i 0))
        (cond
         ((fx= i length)
          (set! (lex-fingerprint s) buf))
         ((token-is? (tok s i) t-evil)
          ;; the input could not be parsed reliably
          (set! (lex-fingerprint s) "X")
          (set! (token-cat (tok s 0)) t-evil)
          (set! (token-val (tok s 0)) "X")
          (set! (token-vstart (tok s 0)) 0))
         (else
          (string-set! buf i (integer->char (token-cat (tok s i))))
          (loop (fx1+ i)))))
      (lex-fingerprint s))))

;; is the fingerprint one of SQL injection's?
(def (blacklisted? (s :- lex))
  (let* ((fp (lex-fingerprint s)) (n (string-length fp)))
    (and (fx>= n 1)
         (let (key (make-string (fx1+ n) #\0))
           (let loop ((i 0))
             (when (fx< i n)
               (string-set! key (fx1+ i) (integer->char (ascii-upcase (octet fp i))))
               (loop (fx1+ i))))
           (eqv? (sql-keyword key) t-fingerprint)))))

;; Go's notWhitelist: the checks that keep a blacklisted fingerprint from being a false alarm
(def (not-whitelisted? (s :- lex))
  (let* ((fp (lex-fingerprint s)) (n (string-length fp))
         (input (lex-input s))
         (t0 (tok s 0)) (t1 (tok s 1)) (t2 (tok s 2)))
    (cond
     ;; a trailing comment with sp_password in the input, which SQL Server's audit log hides
     ((and (fx> n 1) (fx= (octet fp (fx1- n)) t-comment)
           (contains? input 0 (string-length input) "sp_password"))
      #t)
     ((fx= n 2)
      (cond
       ;; 1U is SQL injection only when folding or comments were involved
       ((fx= (octet fp 1) t-union) (not (fx= (lex-tokens s) 2)))
       ;; a # comment: too many false alarms
       ((fx= (val-byte t1 0) 35) #f)
       ;; nc: only a /* comment counts
       ((and (token-is? t0 t-bareword) (token-is? t1 t-comment) (not (fx= (val-byte t1 0) 47)))
        #f)
       ((and (token-is? t0 t-number) (token-is? t1 t-comment) (not (fx= (val-byte t1 0) 47)))
        #t)
       ((and (token-is? t0 t-number) (token-is? t1 t-comment))
        (or (fx> (lex-tokens s) 2)
            ;; Go reads the input at the number's length, not its end
            (let (ch (octet input (token-len t0)))
              (or (fx<= ch 32)
                  (and (fx= ch 47) (fx= (octet input (fx1+ (token-len t0))) 42))
                  (and (fx= ch 45) (fx= (octet input (fx1+ (token-len t0))) 45))))))
       ;; text that ends -- foo, not --
       ((and (fx> (token-len t1) 2) (fx= (val-byte t1 0) 45)) #f)
       (else #t)))
     ((fx= n 3)
      (cond
       ((or (equal? fp "sos") (equal? fp "s&s"))
        ;; ...foo' + 'bar...: open at neither end, and the same quote between
        (and (fx= (token-open t0) 0) (fx= (token-close t2) 0)
             (fx= (token-close t0) (token-open t2))))
       ((and (member fp '("s&n" "n&1" "1&1" "1&v" "1&s")) (fx= (lex-tokens s) 3))
        #f)
       ;; a keyword but INTO OUTFILE or INTO DUMPFILE is safe
       ((and (token-is? t1 t-keyword)
             (or (fx< (token-len t1) 5) (not (upper-at= "INTO" (token-val t1) (token-vstart t1) 4))))
        #f)
       (else #t)))
     (else #t))))

(def (sqli-found? (s :- lex) (flags :- :fixnum))
  (fingerprint! s flags)
  (and (blacklisted? s) (not-whitelisted? s)))

(def (reparse-as-mysql? (s :- lex))
  (or (not (fx= (lex-ddx s) 0)) (not (fx= (lex-hash s) 0))))

;; Go's check: as is, then as if after a ' and after a ", each in ANSI SQL and MySQL
(def (check (s :- lex))
  (let ((input (lex-input s)) (n (lex-length s)))
    (and (fx> n 0)
         (or (sqli-found? s (fxior flag-quote-none flag-sql-ansi))
             (and (reparse-as-mysql? s)
                  (sqli-found? s (fxior flag-quote-none flag-sql-mysql)))
             (and (not (fx= (index-byte input 0 n b-single) -1))
                  (or (sqli-found? s (fxior flag-quote-single flag-sql-ansi))
                      (and (reparse-as-mysql? s)
                           (sqli-found? s (fxior flag-quote-single flag-sql-mysql)))))
             (and (not (fx= (index-byte input 0 n b-double) -1))
                  (sqli-found? s (fxior flag-quote-double flag-sql-mysql)))))))

;; an octet string's characters are bytes: anything above 255 is refused
(def (check-octets! (who : :symbol) (input : :string))
  => :void
  (let ((n (string-length input)))
    (let loop ((i 0))
      (when (fx< i n)
        (if (fx> (char->integer (string-ref input i)) 255)
          (raise-bad-argument who "an octet string: characters up to 255" i)
          (loop (fx1+ i)))))))

;; #f, or the fingerprint of the SQL injection found in an octet string
(def (sqli? (input : :string))
  => (Maybe :string)
  (check-octets! 'sqli? input)
  (and (fx> (string-length input) 0)
       (let (s (new-lex input))
         (and (check s) (lex-fingerprint s)))))

;;; XSS: an HTML5 tokenizer, as libinjection's, with the states as procedures

(defconst byte-eof -1)

(defconst h5-data-text 0)
(defconst h5-tag-name-open 1)
(defconst h5-tag-name-close 2)
(defconst h5-tag-name-self-close 3)
(defconst h5-tag-data 4)
(defconst h5-tag-close 5)
(defconst h5-attr-name 6)
(defconst h5-attr-value 7)
(defconst h5-tag-comment 8)
(defconst h5-doctype 9)

;; the token is s[start : start+len]
(defstruct h5
  ((s :- :string) (len :- :fixnum) (pos :- :fixnum) (close? :- :boolean)
   (state :- :procedure) (start :- :fixnum) (tlen :- :fixnum) (type :- :fixnum))
  final: #t)

(definline (h5-at (h :- h5) (i :- :fixnum)) => :fixnum (octet (h5-s h) i))

(def (token! (h :- h5) (start :- :fixnum) (len :- :fixnum) (type :- :fixnum))
  (set! (h5-start h) start)
  (set! (h5-tlen h) len)
  (set! (h5-type h) type))

(definline (h5-white? (c :- :fixnum))
  (or (fx= c 32) (fx<= 9 c 13)))

(def (skip-white (h :- h5))
  (let loop ()
    (if (fx< (h5-pos h) (h5-len h))
      (let (c (h5-at h (h5-pos h)))
        (if (or (fx= c 0) (fx= c 32) (fx<= 9 c 13))
          (begin (set! (h5-pos h) (fx1+ (h5-pos h))) (loop))
          c))
      byte-eof)))

(def (state-eof (h :- h5)) #f)

;; 12.2.4.44: a bogus comment, to the next >
(def (state-bogus-comment (h :- h5))
  (let* ((pos (h5-pos h)) (n (h5-len h))
         (index (index-byte (h5-s h) pos n 62)))
    (if (fx= index -1)
      (begin
        (token! h pos (fx- n pos) h5-tag-comment)
        (set! (h5-pos h) n)
        (set! (h5-state h) state-eof))
      (begin
        (token! h pos index h5-tag-comment)
        (set! (h5-pos h) (fx+ pos index 1))
        (set! (h5-state h) state-data)))
    #t))

;; 12.2.4.44 ALT: <% to %>. Go looks for the > at h.pos+index+1, where index counts from the
;; search's start, not from h.pos; so does this.
(def (state-bogus-comment2 (h :- h5))
  (let ((hp (h5-pos h)) (n (h5-len h)))
    (let loop ((pos hp))
      (let (index (index-byte (h5-s h) pos n 37))
        (cond
         ((or (fx= index -1) (fx>= (fx+ pos index 1) n))
          (token! h hp (fx- n hp) h5-tag-comment)
          (set! (h5-pos h) n)
          (set! (h5-state h) state-eof)
          #t)
         ((not (fx= (h5-at h (fx+ hp index 1)) 62))
          (loop (fx+ pos index 1)))
         (else
          (token! h hp index h5-tag-comment)
          (set! (h5-pos h) (fx+ pos index 2))
          (set! (h5-state h) state-data)
          #t))))))

;; 12.2.4.48 to 12.2.4.51: a comment ends at the end, at --> or at -!>, NULs between allowed
(def (state-comment (h :- h5))
  (let ((hp (h5-pos h)) (n (h5-len h)))
    (def (to-eof)
      (set! (h5-state h) state-eof)
      (token! h hp (fx- n hp) h5-tag-comment)
      #t)
    (let loop ((pos hp))
      (let (index (index-byte (h5-s h) pos n 45))
        (if (or (fx= index -1) (fx> (fx+ pos index 3) n))
          (to-eof)
          (let* ((at (fx+ pos index))
                 (offset (let skip ((o 1))
                           (if (and (fx< (fx+ at o) n) (fx= (h5-at h (fx+ at o)) 0))
                             (skip (fx1+ o))
                             o))))
            (if (fx= (fx+ at offset) n)
              (to-eof)
              (let (ch (h5-at h (fx+ at offset)))
                (if (not (or (fx= ch 45) (fx= ch 33)))
                  (loop (fx1+ at))
                  (let (offset (fx1+ offset))
                    (cond
                     ((fx= (fx+ at offset) n) (to-eof))
                     ((not (fx= (h5-at h (fx+ at offset)) 62)) (loop (fx1+ at)))
                     (else
                      (token! h hp (fx- at hp) h5-tag-comment)
                      (set! (h5-pos h) (fx+ at offset 1))
                      (set! (h5-state h) state-data)
                      #t))))))))))))

(def (state-cdata (h :- h5))
  (let ((hp (h5-pos h)) (n (h5-len h)))
    (let loop ((pos hp))
      (let (index (index-byte (h5-s h) pos n 93))
        (cond
         ((or (fx= index -1) (fx> (fx+ pos index 3) n))
          (set! (h5-state h) state-eof)
          (token! h hp (fx- n hp) h5-data-text)
          #t)
         ((and (fx= (h5-at h (fx+ pos index 1)) 93) (fx= (h5-at h (fx+ pos index 2)) 62))
          (set! (h5-state h) state-data)
          (token! h hp (fx- (fx+ pos index) hp) h5-data-text)
          (set! (h5-pos h) (fx+ pos index 3))
          #t)
         (else (loop (fx+ pos index 1))))))))

(def (state-doctype (h :- h5))
  (let* ((pos (h5-pos h)) (n (h5-len h))
         (index (index-byte (h5-s h) pos n 62)))
    (if (fx= index -1)
      (begin
        (set! (h5-state h) state-eof)
        (token! h pos (fx- n pos) h5-doctype))
      (begin
        (set! (h5-state h) state-data)
        (token! h pos index h5-doctype)
        (set! (h5-pos h) (fx+ pos index 1))))
    #t))

(definline (ascii-downcase (c :- :fixnum))
  (if (fx<= 65 c 90) (fx+ c 32) c))

;; does s[start:] begin with pat, ASCII letters in any case?
(def (prefix-fold? (s :- :string) (start :- :fixnum) (pat :- :string))
  (let ((m (string-length pat)))
    (let loop ((i 0))
      (or (fx= i m)
          (and (fx= (ascii-downcase (octet s (fx+ start i))) (ascii-downcase (octet pat i)))
               (loop (fx1+ i)))))))

(def (prefix? (s :- :string) (start :- :fixnum) (pat :- :string))
  (let ((m (string-length pat)))
    (let loop ((i 0))
      (or (fx= i m)
          (and (eqv? (string-ref s (fx+ start i)) (string-ref pat i))
               (loop (fx1+ i)))))))

(def (state-markup-declaration-open (h :- h5))
  (let* ((pos (h5-pos h)) (remaining (fx- (h5-len h) pos)) (s (h5-s h)))
    (cond
     ((and (fx>= remaining 7) (prefix-fold? s pos "doctype"))
      (state-doctype h))
     ((and (fx>= remaining 7) (prefix? s pos "[CDATA["))
      (set! (h5-pos h) (fx+ pos 7))
      (state-cdata h))
     ((and (fx>= remaining 2) (prefix? s pos "--"))
      (set! (h5-pos h) (fx+ pos 2))
      (state-comment h))
     (else (state-bogus-comment h)))))

(def (state-self-closing-start-tag (h :- h5))
  (let ((pos (h5-pos h)))
    (cond
     ((fx>= pos (h5-len h)) #f)
     ((fx= (h5-at h pos) 62)
      (token! h (fx1- pos) 2 h5-tag-name-self-close)
      (set! (h5-state h) state-data)
      (set! (h5-pos h) (fx1+ pos))
      #t)
     (else (state-before-attribute-name h)))))

(def (state-tag-name-close (h :- h5))
  (set! (h5-close? h) #f)
  (token! h (h5-pos h) 1 h5-tag-name-close)
  (set! (h5-pos h) (fx1+ (h5-pos h)))
  (set! (h5-state h) (if (fx< (h5-pos h) (h5-len h)) state-data state-eof))
  #t)

;; 12.2.4.10
(def (state-tag-name (h :- h5))
  (let ((hp (h5-pos h)) (n (h5-len h)))
    (let loop ((pos hp))
      (if (fx>= pos n)
        (begin
          (token! h hp (fx- n hp) h5-tag-name-open)
          (set! (h5-state h) state-eof)
          #t)
        (let (ch (h5-at h pos))
          (cond
           ;; NULs in a tag's name are allowed, as some old browsers ignore them
           ((fx= ch 0) (loop (fx1+ pos)))
           ((h5-white? ch)
            (token! h hp (fx- pos hp) h5-tag-name-open)
            (set! (h5-pos h) (fx1+ pos))
            (set! (h5-state h) state-before-attribute-name)
            #t)
           ((fx= ch 47)
            (token! h hp (fx- pos hp) h5-tag-name-open)
            (set! (h5-pos h) (fx1+ pos))
            (set! (h5-state h) state-self-closing-start-tag)
            #t)
           ((fx= ch 62)
            (if (h5-close? h)
              (begin
                (token! h hp (fx- pos hp) h5-tag-close)
                (set! (h5-pos h) (fx1+ pos))
                (set! (h5-close? h) #f)
                (set! (h5-state h) state-data))
              (begin
                (token! h hp (fx- pos hp) h5-tag-name-open)
                (set! (h5-pos h) pos)
                (set! (h5-state h) state-tag-name-close)))
            #t)
           (else (loop (fx1+ pos)))))))))

(definline (ascii-letter? (c :- :fixnum))
  (or (fx<= 97 c 122) (fx<= 65 c 90)))

;; 12.2.4.9
(def (state-end-tag-open (h :- h5))
  (if (fx>= (h5-pos h) (h5-len h))
    #f
    (let (ch (h5-at h (h5-pos h)))
      (cond
       ((fx= ch 62) (state-data h))
       ((ascii-letter? ch) (state-tag-name h))
       (else
        (set! (h5-close? h) #f)
        (state-bogus-comment h))))))

(def (state-tag-open (h :- h5))
  (let ((pos (h5-pos h)))
    (if (fx>= pos (h5-len h))
      #f
      (let (ch (h5-at h pos))
        (cond
         ((fx= ch 33) (set! (h5-pos h) (fx1+ pos)) (state-markup-declaration-open h))
         ((fx= ch 47)
          (set! (h5-pos h) (fx1+ pos))
          (set! (h5-close? h) #t)
          (state-end-tag-open h))
         ((fx= ch 63) (set! (h5-pos h) (fx1+ pos)) (state-bogus-comment h))
         ;; <% is no standard, but old IE and Safari take it for a comment
         ((fx= ch 37) (set! (h5-pos h) (fx1+ pos)) (state-bogus-comment2 h))
         ((ascii-letter? ch) (state-tag-name h))
         ;; IE ignores NULs
         ((fx= ch 0) (state-tag-name h))
         ((fx= pos 0) (state-data h))
         (else
          (token! h (fx1- pos) 1 h5-data-text)
          (set! (h5-state h) state-data)
          #t))))))

(def (state-data (h :- h5))
  (let* ((pos (h5-pos h)) (n (h5-len h))
         (index (index-byte (h5-s h) pos n 60)))
    (if (fx= index -1)
      (begin
        (token! h pos (fx- n pos) h5-data-text)
        (set! (h5-state h) state-eof)
        (not (fx= (h5-tlen h) 0)))
      (begin
        (token! h pos index h5-data-text)
        (set! (h5-pos h) (fx+ pos index 1))
        (set! (h5-state h) state-tag-open)
        (if (fx= (h5-tlen h) 0)
          (state-tag-open h)
          #t)))))

(def (state-attribute-value-no-quote (h :- h5))
  (let ((hp (h5-pos h)) (n (h5-len h)))
    (let loop ((pos hp))
      (if (fx>= pos n)
        (begin
          (set! (h5-state h) state-eof)
          (token! h hp (fx- n hp) h5-attr-value)
          #t)
        (let (ch (h5-at h pos))
          (cond
           ((h5-white? ch)
            (token! h hp (fx- pos hp) h5-attr-value)
            (set! (h5-pos h) (fx1+ pos))
            (set! (h5-state h) state-before-attribute-name)
            #t)
           ((fx= ch 62)
            (token! h hp (fx- pos hp) h5-attr-value)
            (set! (h5-pos h) pos)
            (set! (h5-state h) state-tag-name-close)
            #t)
           (else (loop (fx1+ pos)))))))))

;; 12.2.4.37
(def (state-before-attribute-value (h :- h5))
  (let (ch (skip-white h))
    (cond
     ((fx= ch byte-eof) (set! (h5-state h) state-eof) #f)
     ((fx= ch b-double) (state-attribute-value-double-quote h))
     ((fx= ch b-single) (state-attribute-value-single-quote h))
     ;; IE's backquote
     ((fx= ch b-tick) (state-attribute-value-back-quote h))
     (else (state-attribute-value-no-quote h)))))

(def (state-after-attribute-name (h :- h5))
  (let (ch (skip-white h))
    (cond
     ((fx= ch byte-eof) #f)
     ((fx= ch 47) (set! (h5-pos h) (fx1+ (h5-pos h))) (state-self-closing-start-tag h))
     ((fx= ch 61) (set! (h5-pos h) (fx1+ (h5-pos h))) (state-before-attribute-value h))
     ((fx= ch 62) (state-tag-name-close h))
     (else (state-attribute-name h)))))

(def (state-attribute-name (h :- h5))
  (let ((hp (h5-pos h)) (n (h5-len h)))
    (def (name! pos next state)
      (token! h hp (fx- pos hp) h5-attr-name)
      (set! (h5-state h) state)
      (set! (h5-pos h) next)
      #t)
    (let loop ((pos (fx1+ hp)))
      (if (fx>= pos n)
        (name! n n state-eof)
        (let (ch (h5-at h pos))
          (cond
           ((h5-white? ch) (name! pos (fx1+ pos) state-after-attribute-name))
           ((fx= ch 47) (name! pos (fx1+ pos) state-self-closing-start-tag))
           ((fx= ch 61) (name! pos (fx1+ pos) state-before-attribute-value))
           ((fx= ch 62) (name! pos pos state-tag-name-close))
           (else (loop (fx1+ pos)))))))))

;; loops over / rather than calling state-self-closing-start-tag, as Go does, which might
;; call back here
(def (state-before-attribute-name (h :- h5))
  (let loop ()
    (let (ch (skip-white h))
      (cond
       ((fx= ch byte-eof) #f)
       ((fx= ch 47)
        (set! (h5-pos h) (fx1+ (h5-pos h)))
        (if (and (fx< (h5-pos h) (h5-len h)) (not (fx= (h5-at h (h5-pos h)) 62)))
          (loop)
          (state-self-closing-start-tag h)))
       ((fx= ch 62)
        (set! (h5-state h) state-data)
        (token! h (h5-pos h) 1 h5-tag-name-close)
        (set! (h5-pos h) (fx1+ (h5-pos h)))
        #t)
       (else (state-attribute-name h))))))

;; 12.2.4.41
(def (state-after-attribute-value-quoted (h :- h5))
  (let ((pos (h5-pos h)))
    (if (fx>= pos (h5-len h))
      #f
      (let (ch (h5-at h pos))
        (cond
         ((h5-white? ch) (set! (h5-pos h) (fx1+ pos)) (state-before-attribute-name h))
         ((fx= ch 47) (set! (h5-pos h) (fx1+ pos)) (state-self-closing-start-tag h))
         ((fx= ch 62)
          (token! h pos 1 h5-tag-name-close)
          (set! (h5-pos h) (fx1+ pos))
          (set! (h5-state h) state-data)
          #t)
         (else (state-before-attribute-name h)))))))

;; a quoted value; at position 0 there is no quote to skip, as the context started inside it
(def (state-attribute-value-quote (h :- h5) (q :- :fixnum))
  (when (fx> (h5-pos h) 0)
    (set! (h5-pos h) (fx1+ (h5-pos h))))
  (let* ((pos (h5-pos h)) (n (h5-len h))
         (index (index-byte (h5-s h) pos n q)))
    (if (fx= index -1)
      (begin
        (token! h pos (fx- n pos) h5-attr-value)
        (set! (h5-state h) state-eof))
      (begin
        (token! h pos index h5-attr-value)
        (set! (h5-state h) state-after-attribute-value-quoted)
        (set! (h5-pos h) (fx+ pos index 1))))
    #t))

(def (state-attribute-value-single-quote (h :- h5)) (state-attribute-value-quote h b-single))
(def (state-attribute-value-double-quote (h :- h5)) (state-attribute-value-quote h b-double))
(def (state-attribute-value-back-quote (h :- h5)) (state-attribute-value-quote h b-tick))

;;; XSS: what is black

(defconst attr-none 0)
(defconst attr-black 1)
(defconst attr-url 2)
(defconst attr-style 3)
(defconst attr-indirect 4)

(def black-tags
  ["APPLET" "BASE" "COMMENT" "EMBED" "FRAME" "FRAMESET" "HANDLER" "IFRAME" "IMPORT" "ISINDEX"
   "LINK" "LISTENER" "META" "NOSCRIPT" "OBJECT" "SCRIPT" "STYLE" "VMLFRAME" "XML" "XSS"])

(def black-attrs
  (let (table (make-hash-table-string))
    (for-each (lambda (e) (hash-put! table (car e) (cdr e)))
              [(cons "ACTION" attr-url) (cons "ATTRIBUTENAME" attr-indirect)
               (cons "BY" attr-url) (cons "BACKGROUND" attr-url) (cons "DATAFORMATAS" attr-black)
               (cons "DATASRC" attr-black) (cons "DYNSRC" attr-url) (cons "FILTER" attr-style)
               (cons "FORMACTION" attr-url) (cons "FOLDER" attr-url) (cons "FROM" attr-url)
               (cons "HANDLER" attr-url) (cons "HREF" attr-url) (cons "LOWSRC" attr-url)
               (cons "POSTER" attr-url) (cons "SRC" attr-url) (cons "STYLE" attr-style)
               (cons "TO" attr-url) (cons "VALUES" attr-url) (cons "XLINK:HREF" attr-url)])
    table))

;; Go's upperRemoveNulls into a buffer of size bytes: s[start:end] upper-cased (ASCII) without
;; its NULs, and #f when that would be longer than size; counted first, so the string made is
;; the result's own size
(def (upper-no-nulls (s :- :string) (start :- :fixnum) (end :- :fixnum) (size :- :fixnum))
  (let (n (let count ((i start) (n 0))
            (cond
             ((fx= i end) n)
             ((fx= (octet s i) 0) (count (fx1+ i) n))
             (else (count (fx1+ i) (fx1+ n))))))
    (and (fx<= n size)
         (let (buf (make-string n))
           (let loop ((i start) (o 0))
             (cond
              ((fx= i end) buf)
              ((fx= (octet s i) 0) (loop (fx1+ i) o))
              (else
               (string-set! buf o (integer->char (ascii-upcase (octet s i))))
               (loop (fx1+ i) (fx1+ o)))))))))

(def (black-tag? (s :- :string) (start :- :fixnum) (len :- :fixnum))
  (and (fx>= len 3)
       (let (name (upper-no-nulls s start (fx+ start len) 64))
         (and name
              (or (and (member name black-tags) #t)
                  ;; anything SVG or XSL
                  (and (fx>= (string-length name) 3)
                       (or (prefix? name 0 "SVG") (prefix? name 0 "XSL"))))))))

(def (black-attr (s :- :string) (start :- :fixnum) (len :- :fixnum))
  (let (name (upper-no-nulls s start (fx+ start len) 64))
    (cond
     ((or (not name) (fx< (string-length name) 2)) attr-none)
     ((and (fx>= (string-length name) 5) (member name '("XMLNS" "XLINK"))) attr-black)
     ((and (fx>= (string-length name) 5) (prefix? name 0 "ON")
           (black-event? (substring name 2 (string-length name))))
      attr-black)
     (else (hash-ref black-attrs name attr-none)))))

(definline (hex-value (c :- :fixnum))
  (cond
   ((fx<= 48 c 57) (fx- c 48))
   ((fx<= 65 c 70) (fx- c 55))
   ((fx<= 97 c 102) (fx- c 87))
   (else 256)))

;; Go's htmlDecodeByteAt on s[pos:end]: the byte or code point there, an &#...; reference
;; decoded, and how many bytes it took
(def (html-decode-at (s :- :string) (pos :- :fixnum) (end :- :fixnum))
  (let ((length (fx- end pos)))
    (def (at i) (octet s (fx+ pos i)))
    (cond
     ((fx= length 0) (values byte-eof 0))
     ((or (not (fx= (at 0) 38)) (fx< length 2)) (values (at 0) 1))
     ((or (not (fx= (at 1) 35)) (fx< length 3)) (values 38 1))
     ((or (fx= (at 2) 120) (fx= (at 2) 88))
      (if (fx< length 4)
        (values 38 1)
        (let (ch (hex-value (at 3)))
          (if (fx= ch 256)
            (values 38 1)
            (let loop ((val ch) (i 4))
              (if (fx>= i length)
                (values val i)
                (let (c (at i))
                  (if (fx= c 59)
                    (values val (fx1+ i))
                    (let (d (hex-value c))
                      (if (fx= d 256)
                        (values val i)
                        (let (val (fx+ (fx* val 16) d))
                          (if (fx> val #x1000FF)
                            (values 38 1)
                            (loop val (fx1+ i))))))))))))))
     ((not (fx<= 48 (at 2) 57)) (values 38 1))
     (else
      (let loop ((val (fx- (at 2) 48)) (i 3))
        (if (fx>= i length)
          (values val i)
          (let (c (at i))
            (cond
             ((fx= c 59) (values val (fx1+ i)))
             ((not (fx<= 48 c 57)) (values val i))
             (else
              (let (val (fx+ (fx* val 10) (fx- c 48)))
                (if (fx> val #x1000FF)
                  (values 38 1)
                  (loop val (fx1+ i)))))))))))))

;; Go's htmlEncodeStartsWith: does s[start:end], HTML-decoded, begin with a (upper case)? It
;; skips leading control bytes and spaces, and NULs and newlines anywhere
(def (html-starts-with? (a :- :string) (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let ((m (string-length a)))
    (let loop ((pos start) (first #t) (ai 0))
      (if (fx<= (fx- end pos) 0)
        (fx>= ai m)
        (let-values (((cb consumed) (html-decode-at s pos end)))
          (let (pos (fx+ pos consumed))
            (cond
             ((and first (fx<= cb 32)) (loop pos #t ai))
             ((or (fx= cb 0) (fx= cb 10)) (loop pos #f ai))
             ((fx>= ai m) #t)
             ((not (fx= (fxand (ascii-upcase cb) 255) (octet a ai))) #f)
             (else (loop pos #f (fx1+ ai))))))))))

;; a value that starts with a dangerous URL scheme, after leading spaces, controls and bytes
;; from 127 up (Go trims runes; byte by byte it comes to the same)
(def (black-url? (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let (start (let skip ((i start))
                (if (and (fx< i end) (let (c (octet s i)) (or (fx<= c 32) (fx>= c 127))))
                  (skip (fx1+ i))
                  i)))
    (or (html-starts-with? "DATA" s start end)
        (html-starts-with? "VIEW-SOURCE" s start end)
        (html-starts-with? "VBSCRIPT" s start end)
        (html-starts-with? "JAVA" s start end))))

(def (attr-value-black? (h :- h5) (attr :- :fixnum))
  (let* ((s (h5-s h)) (start (h5-start h)) (end (fx+ start (h5-tlen h))))
    (cond
     ((fx= attr attr-black) #t)
     ((fx= attr attr-url) (black-url? s start end))
     ((fx= attr attr-style) #t)
     ;; an attribute's name given in a value
     ((fx= attr attr-indirect) (fx= (black-attr s start (h5-tlen h)) attr-black))
     (else #f))))

;; a comment with IE's ` ending, an IE conditional comment ([if), an XML declaration, or IE's
;; <?import and XML's <!ENTITY
(def (comment-black? (h :- h5))
  (let* ((s (h5-s h)) (start (h5-start h)) (len (h5-tlen h)) (end (fx+ start len)))
    (or (not (fx= (index-byte s start end 96) -1))
        (and (fx>= len 4)
             (let ((l1 (fxior (octet s (fx1+ start)) 32)) (l2 (fxior (octet s (fx+ start 2)) 32)))
               (or (and (fx= (octet s start) 91) (fx= l1 105) (fx= l2 102))
                   (and (fx= (fxior (octet s start) 32) 120) (fx= l1 109) (fx= l2 108)))))
        (and (fx> len 5)
             (let (word (upper-no-nulls-prefix s start end 6))
               (or (equal? word "IMPORT") (equal? word "ENTITY")))))))

;; the first size bytes of s[start:end], upper-cased without NULs (Go's upperRemoveNulls into
;; a buffer it fills, then cuts short)
(def (upper-no-nulls-prefix (s :- :string) (start :- :fixnum) (end :- :fixnum) (size :- :fixnum))
  (let ((buf (make-string size)))
    (let loop ((i start) (n 0))
      (cond
       ((or (fx= i end) (fx= n size)) (substring buf 0 n))
       ((fx= (octet s i) 0) (loop (fx1+ i) n))
       (else
        (string-set! buf n (integer->char (ascii-upcase (octet s i))))
        (loop (fx1+ i) (fx1+ n)))))))

;; Go's isXSS in one context: the tokens, each judged with the attribute before it; h is
;; started over at the input's beginning
(def (xss-in? (h :- h5) (state :- :procedure))
  (set! (h5-pos h) 0)
  (set! (h5-close? h) #f)
  (set! (h5-state h) state)
  (set! (h5-start h) 0)
  (set! (h5-tlen h) 0)
  (set! (h5-type h) 0)
  (let ()
    (let loop ((attr attr-none))
      (and ((h5-state h) h)
           (let* ((type (h5-type h))
                  (attr (if (fx= type h5-attr-value) attr attr-none))
                  (s (h5-s h)) (start (h5-start h)) (len (h5-tlen h)))
             (cond
              ((fx= type h5-doctype) #t)
              ((fx= type h5-tag-name-open)
               (or (black-tag? s start len) (loop attr)))
              ((fx= type h5-attr-name) (loop (black-attr s start len)))
              ((fx= type h5-attr-value)
               (or (attr-value-black? h attr) (loop attr-none)))
              ((fx= type h5-tag-comment)
               (or (comment-black? h) (loop attr)))
              (else (loop attr))))))))

;; #t if an octet string holds a cross-site script, in any of libinjection's five contexts:
;; the data context only when there is a <
(def (xss? (input : :string))
  => :boolean
  (check-octets! 'xss? input)
  (let (h (make-h5 input (string-length input) 0 #f state-eof 0 0 0))
    (or (and (not (fx= (index-byte input 0 (string-length input) 60) -1))
             (xss-in? h state-data))
        (xss-in? h state-before-attribute-name)
        (xss-in? h state-attribute-value-single-quote)
        (xss-in? h state-attribute-value-double-quote)
        (xss-in? h state-attribute-value-back-quote))))
