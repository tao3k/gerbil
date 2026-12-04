;;; -*- Gerbil -*-
;;; © vyzo
;;; json writer
(import :std/error
        :std/io/interface
        :std/serde/serialize
        :std/format
        :std/format/ioutil
        :std/list/walist
        :std/io/bio/api
        :std/io/bio/types
        :std/io/bio/macros
        :std/io/bio/output
        ./env)
(export write-json-object
        write-json-string
        write-json-number
        write-json-float
        write-json-list
        write-json-vector
        write-json-alist
        write-json-hash
        json-simple?
        json-key-string
        json-sort-alist)
(declare (not safe))

;; Host minimum signed fixnum (computed portably once at load time).
(def +json-min-fixnum+
  (let lp ((x -1))
    (let ((next (* x 2)))
      (if (fixnum? next)
        (lp next)
        x))))

;;;
;;; Key helpers
;;;

(def (json-key-string key)
  => :string
  (cond
   ((string? key)  key)
   ((symbol? key)  (symbol->string key))
   ((keyword? key) (keyword->string key))
   (else (raise-bad-argument json-key-string "string, symbol, or keyword" key))))

(def (json-sort-alist (lst : :list))
  (list-sort (lambda (a b) (string<? (json-key-string (car a)) (json-key-string (car b)))) lst))

;;;
;;; Direct-buffer low-overhead helpers
;;;

(defrule (write-ascii-byte! writer byte)
  (if (is-output-buffer-instance? writer)
    (using (bio (&interface-instance-object writer) :- basic-output-buffer)
      (if bio.closed?
        (BufferedWriter-write-u8 writer byte)
        (let ((whi bio.whi)
              (buf bio.buf))
          (if (fx< whi (u8vector-length buf))
            (begin
              (u8vector-set! buf whi byte)
              (set! bio.whi (fx+ whi 1))
              1)
            (let* ((buf (bio-output-reserve! bio 1))
                   (whi bio.whi))
              (u8vector-set! buf whi byte)
              (set! bio.whi (fx+ whi 1))
              1)))))
    (BufferedWriter-write-u8 writer byte)))

(def (bio-write-fixnum-decimal! (bio :- basic-output-buffer) (n :- :fixnum)) => :fixnum
  (__check-buffer-open! write-json-number bio)
  (if (fx= n 0)
    (let* ((buf (bio-output-reserve! bio 1))
           (whi bio.whi))
      (u8vector-set! buf whi 48)
      (set! bio.whi (fx+ whi 1))
      1)
    (let* ((neg? (fx< n 0))
           (val (if neg? (fx- n) n))
           (digits
            (let cnt ((x val) (d 1))
              (if (fx< x 10)
                d
                (cnt (fxquotient x 10) (fx+ d 1)))))
           (total (if neg? (fx+ digits 1) digits))
           (buf (bio-output-reserve! bio total))
           (whi bio.whi)
           (end (fx+ whi total)))
      (when neg?
        (u8vector-set! buf whi 45)) ; '-'
      (let fill ((x val) (pos (fx- end 1)))
        (let ((q (fxquotient x 10))
              (r (fxremainder x 10)))
          (u8vector-set! buf pos (fx+ 48 r))
          (when (fx> q 0)
            (fill q (fx- pos 1)))))
      (set! bio.whi end)
      total)))

;;;
;;; String escaping
;;;

;;; escape callback for write-string/escape (generic non-basic-output-buffer fallback):
;;; given an ASCII codepoint *between 0 and 127*, writes the escape and returns :fixnum,
;;; or returns #f (normal character, no escape needed)
(def (json-string-escape (writer :- BufferedWriter) (u8 :- :fixnum))
  (defrules escape ()
    ((_ last) last)
    ((_ (byte escape-byte) more ...)
     (if (fx= u8 byte)
       (do-write (wr 0)
         (writer.write-backslash)
         (writer.write-u8 escape-byte)
         wr)
       (escape more ...)))
    ((_ byte more ...) (escape (byte byte) more ...)))
  (if (fx<= #x20 u8 #x7e) ;; graphical ASCII characters
    (escape
     #x22 ; "
     #x5c ; \
     #f)
    (escape ;; non-graphical ASCII characters, ordering escape cases by expected frequency
     (#x0a #x6e) ; line feed \n
     (#x0d #x72) ; carriage return \r
     (#x09 #x74) ; tab \t
     (#x0c #x66) ; form feed \f
     (#x08 #x62) ; backspace \b
     (let ((hi (arithmetic-shift u8 -4))
           (lo (bitwise-and u8 #xf)))
       (def (hex (n :- :fixnum))
         (fx+ n (if (fx< n 10) #x30 #x37)))
       (do-write (wr 0)
         (writer.write-backslash)
         (writer.write-u8 (@eval (char->integer #\u)))
         (writer.write-u8 (@eval (char->integer #\0)))
         (writer.write-u8 (@eval (char->integer #\0)))
         (writer.write-u8 (hex hi))
         (writer.write-u8 (hex lo)))))))

;;;
;;; String writer
;;;

;; Direct register-hoisted JSON string writer for `basic-output-buffer`
;; (memory, sink, and string-port buffers). Eliminates closure dispatch and
;; per-character interface calls while preserving exact RFC 8259 escaping.
(def (bio-write-json-string (bio :- basic-output-buffer) (str :- :string)) => :fixnum
  (__check-buffer-open! write-json-string bio)
  (let* ((len (string-length str))
         (buf (bio-output-reserve! bio 1))
         (buflen (u8vector-length buf))
         (whi bio.whi))
    (u8vector-set! buf whi #x22) ; opening "
    (set! whi (fx+ whi 1))
    (let lp ((i 0) (buf buf) (buflen buflen) (whi whi) (wr 1))
      (if (fx< i len)
        (let ((c (char->integer (##string-ref str i))))
          (cond
           ;; Fast unescaped graphical ASCII (majority of JSON strings & keys)
           ((and (fx>= c #x20) (fx<= c #x7e) (not (fx= c #x22)) (not (fx= c #x5c)))
            (if (fx< whi buflen)
              (begin
                (u8vector-set! buf whi c)
                (lp (fx+ i 1) buf buflen (fx+ whi 1) (fx+ wr 1)))
              (begin
                (__bio-output-advance! bio whi)
                (let* ((nbuf (bio-output-reserve! bio 1))
                       (nlen (u8vector-length nbuf))
                       (nwhi bio.whi))
                  (u8vector-set! nbuf nwhi c)
                  (lp (fx+ i 1) nbuf nlen (fx+ nwhi 1) (fx+ wr 1))))))
           ;; Escaped ASCII (<= 6 bytes) or UTF-8 multibyte (<= 4 bytes)
           (else
            (let-values (((buf buflen whi)
                          (if (fx<= (fx+ whi 6) buflen)
                            (values buf buflen whi)
                            (begin
                              (__bio-output-advance! bio whi)
                              (let ((nbuf (bio-output-reserve! bio 6)))
                                (values nbuf (u8vector-length nbuf) bio.whi))))))
              (cond
               ((fx= c #x22) ; \"
                (u8vector-set! buf whi #x5c)
                (u8vector-set! buf (fx+ whi 1) #x22)
                (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
               ((fx= c #x5c) ; \\
                (u8vector-set! buf whi #x5c)
                (u8vector-set! buf (fx+ whi 1) #x5c)
                (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
               ((fx<= c #x7f) ; C0 control or DEL (0x7f)
                (cond
                 ((fx= c #x0a)
                  (u8vector-set! buf whi #x5c)
                  (u8vector-set! buf (fx+ whi 1) #x6e)
                  (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
                 ((fx= c #x0d)
                  (u8vector-set! buf whi #x5c)
                  (u8vector-set! buf (fx+ whi 1) #x72)
                  (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
                 ((fx= c #x09)
                  (u8vector-set! buf whi #x5c)
                  (u8vector-set! buf (fx+ whi 1) #x74)
                  (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
                 ((fx= c #x0c)
                  (u8vector-set! buf whi #x5c)
                  (u8vector-set! buf (fx+ whi 1) #x66)
                  (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
                 ((fx= c #x08)
                  (u8vector-set! buf whi #x5c)
                  (u8vector-set! buf (fx+ whi 1) #x62)
                  (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
                 (else
                  (let ((hi (fxarithmetic-shift-right c 4))
                        (lo (fxand c #x0f)))
                    (u8vector-set! buf whi #x5c)
                    (u8vector-set! buf (fx+ whi 1) #x75) ; u
                    (u8vector-set! buf (fx+ whi 2) #x30) ; 0
                    (u8vector-set! buf (fx+ whi 3) #x30) ; 0
                    (u8vector-set! buf (fx+ whi 4) (fx+ hi (if (fx< hi 10) #x30 #x37)))
                    (u8vector-set! buf (fx+ whi 5) (fx+ lo (if (fx< lo 10) #x30 #x37)))
                    (lp (fx+ i 1) buf buflen (fx+ whi 6) (fx+ wr 6))))))
               ((fx<= c #x7ff)
                (u8vector-set! buf whi (fxior #xc0 (fxarithmetic-shift-right c 6)))
                (u8vector-set! buf (fx+ whi 1) (fxior #x80 (fxand c #x3f)))
                (lp (fx+ i 1) buf buflen (fx+ whi 2) (fx+ wr 2)))
               ((fx<= c #xffff)
                (u8vector-set! buf whi (fxior #xe0 (fxarithmetic-shift-right c 12)))
                (u8vector-set! buf (fx+ whi 1) (fxior #x80 (fxand (fxarithmetic-shift-right c 6) #x3f)))
                (u8vector-set! buf (fx+ whi 2) (fxior #x80 (fxand c #x3f)))
                (lp (fx+ i 1) buf buflen (fx+ whi 3) (fx+ wr 3)))
               (else
                (u8vector-set! buf whi (fxior #xf0 (fxarithmetic-shift-right c 18)))
                (u8vector-set! buf (fx+ whi 1) (fxior #x80 (fxand (fxarithmetic-shift-right c 12) #x3f)))
                (u8vector-set! buf (fx+ whi 2) (fxior #x80 (fxand (fxarithmetic-shift-right c 6) #x3f)))
                (u8vector-set! buf (fx+ whi 3) (fxior #x80 (fxand c #x3f)))
                (lp (fx+ i 1) buf buflen (fx+ whi 4) (fx+ wr 4))))))))
        ;; closing "
        (if (fx< whi buflen)
          (begin
            (u8vector-set! buf whi #x22)
            (__bio-output-advance! bio (fx+ whi 1))
            (fx+ wr 1))
          (begin
            (__bio-output-advance! bio whi)
            (let* ((nbuf (bio-output-reserve! bio 1))
                   (nwhi bio.whi))
              (u8vector-set! nbuf nwhi #x22)
              (__bio-output-advance! bio (fx+ nwhi 1))
              (fx+ wr 1))))))))

(def (write-json-string (writer : BufferedWriter) (str : :string)) => :fixnum
  (if (is-output-buffer-instance? writer)
    (bio-write-json-string (&interface-instance-object writer) str)
    (do-write (wr 0)
      (writer.write-squote)
      (writer.write-string/escape str json-string-escape)
      (writer.write-squote)
      wr)))

;;;
;;; Number writer
;;;

(def (write-json-number (writer : BufferedWriter) obj) => :fixnum
  (cond
   ((fixnum? obj)
    (if (and (is-output-buffer-instance? writer)
             (not (fx= obj +json-min-fixnum+)))
      (bio-write-fixnum-decimal! (&interface-instance-object writer) obj)
      (writer.write-fixnum-decimal obj)))
   ((and (flonum? obj) (##flfinite? obj))
    (write-json-float writer (inexact obj)))
   ((and (exact? obj) (integer? obj))  ; bignum
    (writer.write-string-utf8 (number->string obj)))
   ((rational? obj)
    (write-json-number writer (inexact obj)))
   (else
    (raise-bad-argument write-json-number "writable JSON number" obj))))

(def (write-json-float (writer : BufferedWriter)
                       (obj :~ (? (and flonum? finite?)) :- :flonum)) => :fixnum
  (let ((s (number->string obj)))
    (cond
     ((string-prefix? "-." s)
      (do-write (wr 0)
        (writer.write-string-utf8 "-0")
        (writer.write-string-utf8 (substring s 1 (string-length s)))
        wr))
     ((string-prefix? "." s)
      (do-write (wr 0)
        (writer.write-string-utf8 "0")
        (writer.write-string-utf8 s)
        wr))
     ((string-suffix? "." s)
      (do-write (wr 0)
        (writer.write-string-utf8 s)
        (writer.write-string-utf8 "0")
        wr))
     ((or (string-index s #\e) (string-index s #\.))
      (writer.write-string-utf8 s))
     (else
      (do-write (wr 0)
        (writer.write-string-utf8 s)
        (writer.write-string-utf8 ".0")
        wr)))))

;;;
;;; Compact container writers
;;;

(def (write-json-list (writer : BufferedWriter) lst (ctx : JSONWriteContext)) => :fixnum
  (do-write (wr 0)
    (write-ascii-byte! writer #x5b) ; [
    (let lp ((rest lst) (wr wr))
      (cond
       ((pair? rest)
        (let ((obj (car rest))
              (tail (cdr rest)))
          (unless (or (null? tail) (pair? tail))
            (raise-bad-argument write-json-list "proper list" lst))
          (do-write (wr wr)
            (write-json-object writer obj ctx)
            (if (null? tail) 0 (write-ascii-byte! writer #x2c))
            (lp tail wr))))
       ((null? rest) wr)
       (else
        (raise-bad-argument write-json-list "proper list" lst))))
    (write-ascii-byte! writer #x5d) ; ]
    wr))

(def (write-json-vector (writer : BufferedWriter) v (ctx : JSONWriteContext)) => :fixnum
  (let (len (vector-length v))
    (do-write (wr 0)
      (write-ascii-byte! writer #x5b) ; [
      (let lp ((i 0) (wr wr))
        (if (fx< i len)
          (do-write (wr wr)
            (write-json-object writer (vector-ref v i) ctx)
            (if (fx< (fx+ i 1) len) (write-ascii-byte! writer #x2c) 0)
            (lp (fx+ i 1) wr))
          wr))
      (write-ascii-byte! writer #x5d) ; ]
      wr)))

(def (write-json-alist (writer : BufferedWriter) lst (ctx : JSONWriteContext)) => :fixnum
  (unless (list? lst)
    (raise-bad-argument write-json-alist "proper alist" lst))
  (let (lst (if ctx.opt.sort-keys (json-sort-alist lst) lst))
    (do-write (wr 0)
      (write-ascii-byte! writer #x7b) ; {
      (let lp ((rest lst) (wr wr))
        (match rest
          ([[key . val] . rest]
           (do-write (wr wr)
             (write-json-string writer (json-key-string key))
             (write-ascii-byte! writer #x3a) ; :
             (write-json-object writer val ctx)
             (if (null? rest) 0 (write-ascii-byte! writer #x2c))
             (lp rest wr)))
          ([] wr)
          (else
           (raise-bad-argument write-json-alist "proper alist" lst))))
      (write-ascii-byte! writer #x7d) ; }
      wr)))

;; Zero-list compact hash-table writer (used when `pretty` and `sort-keys` are #f).
(def (write-json-hash (writer : BufferedWriter) obj (ctx : JSONWriteContext)) => :fixnum
  (let ((wr (write-ascii-byte! writer #x7b)) ; {
        (first? #t))
    (hash-for-each
      (lambda (key val)
        (if first?
          (set! first? #f)
          (set! wr (fx+ wr (write-ascii-byte! writer #x2c)))) ; ,
        (set! wr (fx+ wr (write-json-string writer (json-key-string key))))
        (set! wr (fx+ wr (write-ascii-byte! writer #x3a))) ; :
        (set! wr (fx+ wr (write-json-object writer val ctx))))
      obj)
    (fx+ wr (write-ascii-byte! writer #x7d)))) ; }

;;;
;;; Main dispatch
;;;

(def (write-json-object (writer : BufferedWriter) obj (ctx : JSONWriteContext)) => :fixnum
  (cond
   ((number? obj)
    (write-json-number writer obj))
   ((string? obj)
    (write-json-string writer obj))
   ((symbol? obj)
    (write-json-string writer (symbol->string obj)))
   ((keyword? obj)
    (write-json-string writer (keyword->string obj)))
   ((pair? obj)
    (if ctx.opt.pretty
      (write-json-list/pretty writer obj ctx)
      (write-json-list writer obj ctx)))
   ((null? obj)
    (do-write (wr 0)
      (write-ascii-byte! writer #x5b)
      (write-ascii-byte! writer #x5d)
      wr))
   ((vector? obj)
    (if (and ctx.opt.pretty (fx> (vector-length obj) 0))
      (write-json-vector/pretty writer obj ctx)
      (write-json-vector writer obj ctx)))
   ((hash-table? obj)
    (if (or ctx.opt.pretty ctx.opt.sort-keys)
      (let (lst (hash->list obj))
        (if (and ctx.opt.pretty (not (null? lst)))
          (write-json-alist/pretty writer lst ctx)
          (write-json-alist writer lst ctx)))
      (write-json-hash writer obj ctx)))
   ((AList? obj)
    (let (lst (walist->list obj))
      (if (and ctx.opt.pretty (not (null? lst)))
        (write-json-alist/pretty writer lst ctx)
        (write-json-alist writer lst ctx))))
   ((eq? #t obj)
    (writer.write-string-utf8 "true"))
   ((eq? #f obj)
    (writer.write-string-utf8 "false"))
   ((void? obj)
    (writer.write-string-utf8 "null"))
   ((method-ref obj ':write-json)
    => (cut <> obj writer ctx))
   ((method-ref obj ':json)
    => (lambda (m) (write-json-object writer (m obj) ctx)))
   (else
    (raise-bad-argument write-json-object "JSONable" obj))))

;;;
;;; Pretty-print helpers
;;;

;;; write a newline followed by n spaces
(def (write-nl-indent (writer : BufferedWriter) (n :- :fixnum)) => :fixnum
  (do-write (wr 0)
    (writer.write-newline)
    (writer.write-spaces n)
    wr))

;;; is this value "simple" (written inline without newlines)?
(def (json-simple? obj)
  (not (or (pair? obj)
           (and (vector? obj) (fx> (vector-length obj) 0))
           (and (hash-table? obj) (not (zero? (hash-length obj))))
           (and (AList? obj) (not (null? (walist->list obj)))))))

;;;
;;; Pretty-print container writers
;;;

;;; write `[elem1, ..., elemN]` with indentation
(def (write-json-list/pretty (writer : BufferedWriter) lst (ctx : JSONWriteContext)) => :fixnum
  (let* ((old-ind ctx.ind)
         (new-ind (fx+ old-ind ctx.opt.indent))
         (standard? (eq? ctx.opt.pretty 'standard)))
    (set! ctx.ind new-ind)
    (:- (unwind-protect
          (do-write (wr 0)
            (writer.write-lbracket)
            (if standard? (write-nl-indent writer new-ind) 0)
            (let lp ((rest lst) (wr wr))
              (cond
               ((pair? rest)
                (let ((obj (car rest))
                      (tail (cdr rest)))
                  (unless (or (null? tail) (pair? tail))
                    (raise-bad-argument write-json-list/pretty "proper list" lst))
                  (do-write (wr wr)
                    (write-json-object writer obj ctx)
                    (if (null? tail)
                      (begin
                        (set! ctx.ind old-ind)
                        (if standard? (write-nl-indent writer old-ind) 0))
                      (do-write (wr 0)
                        (writer.write-coma)
                        (write-nl-indent writer new-ind)
                        wr))
                    (lp tail wr))))
               ((null? rest) wr)
               (else
                (raise-bad-argument write-json-list/pretty "proper list" lst))))
            (writer.write-rbracket)
            wr)
          (set! ctx.ind old-ind))
        :fixnum)))

;;; write `[elem1, ..., elemN]` (vector) with indentation
(def (write-json-vector/pretty (writer : BufferedWriter) v (ctx : JSONWriteContext)) => :fixnum
  (let* ((len (vector-length v))
         (old-ind ctx.ind)
         (new-ind (fx+ old-ind ctx.opt.indent))
         (standard? (eq? ctx.opt.pretty 'standard)))
    (set! ctx.ind new-ind)
    (:- (unwind-protect
          (do-write (wr 0)
            (writer.write-lbracket)
            (if standard? (write-nl-indent writer new-ind) 0)
            (let lp ((i 0) (wr wr))
              (if (fx< i len)
                (do-write (wr wr)
                  (write-json-object writer (vector-ref v i) ctx)
                  (if (fx= (fx+ i 1) len)
                    (begin
                      (set! ctx.ind old-ind)
                      (if standard? (write-nl-indent writer old-ind) 0))
                    (do-write (wr 0)
                      (writer.write-coma)
                      (write-nl-indent writer new-ind)
                      wr))
                  (lp (fx+ i 1) wr))
                wr))
            (writer.write-rbracket)
            wr)
          (set! ctx.ind old-ind))
        :fixnum)))

;;; write `{"key": val, ...}` with indentation
(def (write-json-alist/pretty (writer : BufferedWriter) lst (ctx : JSONWriteContext)) => :fixnum
  (unless (list? lst)
    (raise-bad-argument write-json-alist/pretty "proper alist" lst))
  (let* ((lst (if ctx.opt.sort-keys (json-sort-alist lst) lst))
         (old-ind ctx.ind)
         (new-ind (fx+ old-ind ctx.opt.indent))
         (standard? (eq? ctx.opt.pretty 'standard)))
    (set! ctx.ind new-ind)
    (:- (unwind-protect
          (do-write (wr 0)
            (writer.write-lbrace)
            (if standard? (write-nl-indent writer new-ind) 0)
            (let lp ((rest lst) (wr wr))
              (match rest
                ([[key . val] . rest]
                 (do-write (wr wr)
                   ;; write key
                   (write-json-string writer (json-key-string key))
                   (writer.write-colon)
                   ;; in standard mode: always space; in lisp mode: space for simple, newline for complex
                   (if (or standard? (json-simple? val))
                     (writer.write-space)
                     (write-nl-indent writer (fx+ new-ind 1)))
                   ;; write value (ctx.ind is new-ind)
                   (write-json-object writer val ctx)
                   ;; separator or closing
                   (if (null? rest)
                     (begin
                       (set! ctx.ind old-ind)
                       (if standard? (write-nl-indent writer old-ind) 0))
                     (do-write (wr 0)
                       (writer.write-coma)
                       (write-nl-indent writer new-ind)
                       wr))
                   (lp rest wr)))
                ([] wr)
                (else
                 (raise-bad-argument write-json-alist/pretty "proper alist" lst))))
            (writer.write-rbrace)
            wr)
          (set! ctx.ind old-ind))
        :fixnum)))
