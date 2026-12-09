;; html-parser.scm -- SSAX-like tree-folding html parser
;; Copyright (c) 2003-2014 Alex Shinn.  All rights reserved.
;; Copyright (c) 2023 Drew Crampsie <me at drewc dot ca>

;; CHANGELOG
;; 2023-12-30:

;; Use `current-html-void-tags` for bodyless:.

;; 2023-12-08:
;;
;;  Changed (##sys#char->utf8-string (integer->char name)))
;;  to (integer->utf8-string name)
;;
;;  Add % in front of sxml->html, html->sxml, make-html-parser,
;;  html-escape
;;
;;  Make a function that returns sxml valid for printing
;;
;;  Removed some comments. Have a look at the README.org 


;; BSD-style license: http://synthcode.com/license.txt

;; A permissive HTML parser supporting scalable streaming with a
;; folding interface.  This copies the interface of Oleg Kiselyov's
;; SSAX parser, as well as providing simple convenience utilities.  It
;; correctly handles all invalid HTML, inserting "virtual" starting
;; and closing tags as needed to maintain the proper tree structure
;; needed for the foldts down/up logic.  A major goal of this parser
;; is bug-for-bug compatibility with the way common web browsers parse
;; HTML.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; text parsing utils

(define (read-while pred . o)
  (let ((in (if (pair? o) (car o) (current-input-port))))
    (call-with-output-string
     (lambda (out)
       (let lp ()
         (let ((c (peek-char in)))
           (cond
            ((and (not (eof-object? c)) (pred c))
             (write-char (read-char in) out)
             (lp)))))))))

(define (read-until pred . o)
  (let ((in (if (pair? o) (car o) (current-input-port))))
    (call-with-output-string
     (lambda (out)
       (let lp ()
         (let ((c (peek-char in)))
           (cond
            ((not (or (eof-object? c) (pred c)))
             (write-char (read-char in) out)
             (lp)))))))))

;; Generates a KMP reader that works on ports, returning the text read
;; up until the search string (or the entire port if the search string
;; isn't found).  This is O(n) in the length of the string returned,
;; as opposed to the find-string-from-port? in SSAX which uses
;; backtracking for an O(nm) algorithm.  This is hard-coded to
;; case-insensitively match, since that's what we need for HTML.  A
;; more general utility would abstract the character matching
;; predicate and possibly provide a limit on the length of the string
;; read.
(define (make-string-reader/ci str)
  (let* ((len (string-length str))
         (vec (make-vector len 0)))
    (cond ((> len 0)
            (vector-set! vec 0 -1)
           (cond ((> len 1) (vector-set! vec 1 0)))))
    (let lp ((i 2) (j 0))
      (cond
       ((< i len)
        (let ((c (string-ref str i)))
          (cond
           ((char-ci=? (string-ref str (- i 1)) (string-ref str j))
            (vector-set! vec i (+ j 1))
            (lp (+ i 1) (+ j 1)))
           ((> j 0)
            (lp i (vector-ref vec j)))
           (else
            (vector-set! vec i 0)
            (lp (+ i 1) j)))))))
    (lambda o
      (let ((in (if (pair? o) (car o) (current-input-port))))
        (call-with-output-string
          (lambda (out)
            (let lp ((i 0))
              (cond
               ((< i len)
                (let ((c (peek-char in)))
                  (cond
                   ((eof-object? c)
                    (display (substring str 0 i) out))
                   ((char-ci=? c (string-ref str i))
                    (read-char in)
                    (lp (+ i 1)))
                   (else
                    (let* ((i2 (vector-ref vec i))
                           (i3 (if (= -1 i2) 0 i2)))
                      (if (> i i3) (display (substring str 0 (- i i3)) out) #f)
                      (if (= -1 i2) (write-char (read-char in) out) #f)
                      (lp i3))))))))))))))

(define (skip-whitespace . o)
  (let ((in (if (pair? o) (car o) (current-input-port))))
    (let lp ()
      (let ((c (peek-char in)))
        (if (and (char? c) (char-whitespace? c))
            (begin (read-char in) (lp)))))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; html-specific readers

(define (char-alphanumeric? c)
  (or (char-alphabetic? c) (char-numeric? c)))

(define (char-hex-numeric? c)
  (or (char-numeric? c)
      (memv (char-downcase c) '(#\a #\b #\c #\d #\e #\f))))

(define read-identifier (lambda x (apply read-while char-alphanumeric? x)))

(define read-integer (lambda x (apply read-while char-numeric? x)))

(define read-hex-integer (lambda x (apply read-while char-hex-numeric? x)))

(define (read-bounded-digits in pred base max-val)
  (let loop ((val 0) (count 0) (overflow? #f))
    (let ((c (peek-char in)))
      (if (and (char? c) (pred c))
        (begin
          (read-char in)
          (if overflow?
            (loop val (+ count 1) #t)
            (let* ((code (char->integer c))
                   (d (cond
                       ((and (>= code 48) (<= code 57)) (- code 48))
                       ((and (>= code 65) (<= code 70)) (- code 55))
                       (else (- code 87))))
                   (nxt (+ (* val base) d)))
              (if (> nxt max-val)
                (loop (+ max-val 1) (+ count 1) #t)
                (loop nxt (+ count 1) #f)))))
        (and (> count 0) val)))))

(define (read-entity in)
  (read-char in)
  (let ((c (peek-char in)))
    (cond
     ((eqv? c #\#)
      (read-char in)
      (let ((c2 (peek-char in)))
        (cond
         ((and (char? c2) (char-numeric? c2))
          (let ((num (read-bounded-digits in char-numeric? 10 #x10ffff)))
            (cond ((eqv? (peek-char in) #\;)
                   (read-char in)))
            (if (and num (<= num #x10ffff))
                (cons 'entity num)
                (cons 'text "&#"))))
         ((memv c2 '(#\x #\X))
          (read-char in)
          (let ((num (read-bounded-digits in char-hex-numeric? 16 #x10ffff)))
            (if num
                (begin
                  (cond ((eqv? (peek-char in) #\;)
                         (read-char in)))
                  (if (<= num #x10ffff)
                      (cons 'entity num)
                      (cons 'text (string-append "&#" (string c2)))))
                (cons 'text (string-append "&#" (string c2))))))
         (else
          (cons 'text "&#")))))
     ((and (char? c) (char-alphabetic? c))
      (let ((name (read-identifier in)))
        (cond ((eqv? (peek-char in) #\;)
               (read-char in)))
        (cons 'entity name)))
     (else
      (cons 'text "&")))))

(define (read-quoted in entities)
  (let ((terminator (read-char in)))
    (let lp ((res '()))
      (cond
       ((eof-object? (peek-char in))
        (reverse res))
       ((eqv? terminator (peek-char in))
        (read-char in)  ; discard terminator
        (reverse res))
       ((eqv? #\& (peek-char in))
        (let ((x (read-entity in)))
          (lp (cons (if (eq? 'entity (car x))
                        (or (get-entity entities (cdr x))
                            (if (number? (cdr x))
                                (string-append "&#" (number->string (cdr x)))
                                (string-append "&" (cdr x))))
                        (cdr x))
                    res))))
       (else
        (lp (cons (read-until (lambda (c) (or (eqv? #\& c) (eqv? terminator c))) in)
                  res)))))))

(define (read-pi in)
  (let ((tag (read-identifier in)))
    (skip-whitespace in)
    (list
     (if (equal? tag "") #f (string->symbol (string-downcase tag)))
     (list->string
      (reverse
       (let loop ((res '()))
         (let ((c (peek-char in)))
           (cond
            ((eof-object? c)
             (read-char in)
             res)
            ((eqv? c #\?)
             (read-char in)
             (let loop2 ((res res))
               (cond
                ((eof-object? (peek-char in))
                 (cons #\? res))
                ((eqv? #\> (peek-char in))
                 (read-char in)
                 res)
                ((eqv? #\? (peek-char in))
                 (read-char in)
                 (loop2 (cons c res)))
                (else
                 (loop (cons c res))))))
            (else
             (read-char in)
             (loop (cons c res)))))))))))

(define read-comment (make-string-reader/ci "-->"))

(define (tag-char? c)
  (and (char? c)
       (or (char-alphanumeric? c) (memv c '(#\- #\+ #\* #\_ #\:)))))

(define (read-attrs in entities)
  (let loop ((attrs '()))
    (skip-whitespace in)
    (let ((c (peek-char in)))
      (cond
       ((or (eof-object? c) (eqv? c #\>))
        (read-char in)
        (list #f (reverse attrs)))
       ((eqv? c #\/)
        (read-char in)
        (skip-whitespace in)
        (cond
         ((eqv? #\> (peek-char in))
          (read-char in)
          (list #t (reverse attrs)))
         (else
          (loop attrs))))
       ((eqv? c #\")
        (read-char in)
        (loop attrs))
       ((not (tag-char? c))
        (list #f (reverse attrs)))
       (else
        (let ((name (read-while tag-char? in)))
          (if (string=? name "")
              (loop attrs)
              (let ((name (string->symbol (string-downcase name))))
                (cond
                 ((eqv? (peek-char in) #\=)
                  (read-char in)
                  (let ((value (if (memv (peek-char in) '(#\" #\'))
                                   (string-concatenate
                                    (read-quoted in entities))
                                   (read-until
                                    (lambda (c)
                                      (or (char-whitespace? c)
                                          (memv c '(#\' #\" #\< #\>))))
                                    in))))
                    (loop (cons (list name value) attrs))))
                 (else
                  (loop (cons (list name) attrs))))))))))))

(define (read-start in entities)
  (let ((tag (string->symbol (string-downcase (read-while tag-char? in)))))
    (cons tag (read-attrs in entities))))

(define (read-end in)
  (let ((tag (read-while tag-char? in)))
    (cond
     ((equal? tag "")
      (read-until (lambda (c) (eqv? c #\>)) in)
      (read-char in)
      #f)
     (else
      ;; discard closing attrs
      (read-attrs in '())
      (string->symbol (string-downcase tag))))))

(define *max-decl-depth* 64)

(define (read-decl in entities . opt)
  (let ((depth (if (pair? opt) (car opt) 0)))
    (let loop ((res '()))
      (skip-whitespace in)
      (let ((c (peek-char in)))
        (cond
         ((eof-object? c)
          (reverse res))
         ((eqv? c #\")
          (loop (cons (read-quoted in entities) res)))
         ((eqv? c #\>)
          (read-char in)
          (reverse res))
         ((eqv? c #\<)
          (read-char in)
          (if (eqv? (peek-char in) #\!) (read-char in) #f)
          (if (< depth *max-decl-depth*)
            (loop (cons (read-decl in entities (+ depth 1)) res))
            (loop res)))
         ((tag-char? c)
          (loop (cons (string->symbol (read-while tag-char? in)) res)))
         (else
          (read-char in)
          (loop res)))))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; the parser

(define *default-entities*
  '(("amp" . "&") ("quot" . "\"") ("lt" . "<")
    ("gt" . ">")  ("apos" . "'")  ("nbsp" . " ")))

(define (get-entity entities name)
  (cond
   ((number? name) (integer->utf8-string name))
   ((and (string? name) (> (string-length name) 0)
         (not (char-alphabetic? (string-ref name 0)))
         (string->number name))
    => (lambda (n) (integer->utf8-string n)))
   ((assoc name entities) => cdr)
   (else #f)))

;; span's and div's can be used at any level
(define *tag-levels*
  '(html (head body) table (thead tbody) tr (th td) p (b i u s)))

(define *unnestables*
  '(p li td tr))

#;(define *bodyless*
  '(img hr br meta link))

#;(define *literals*
  '(script xmp))

(define *terminators*
  '(plaintext))

(define (tag-level tag-levels tag)
  (let lp ((ls tag-levels) (i 0))
    (if (null? ls)
        (+ i 1000)
        (if (if (pair? (car ls))
                (memq tag (car ls))
                (eq? tag (car ls)))
            i
            (lp (cdr ls) (+ i 1))))))

(define read-cdata (make-string-reader/ci "]]>"))

(define (read-html-token . o)
  (let ((in (if (pair? o) (car o) (current-input-port)))
        (entities (if (and (pair? o) (pair? (cdr o))) (cadr o) '())))
    (let ((c (peek-char in)))
      (if (eof-object? c)
          (cons 'eof c)
          (case c
            ((#\<)
             (read-char in)
             (case (peek-char in)
               ((#\!)
                (read-char in)
                (cond
                 ((eqv? #\[ (peek-char in))
                  (read-char in)
                  (let lp ((check '(#\C #\D #\A #\T #\A #\[))
                           (acc '(#\[ #\! #\<)))
                    (cond
                     ((null? check)
                      (cons 'text (read-cdata in)))
                     ((let ((c (peek-char in)))
                        (and (not (eof-object? c)) (char-ci=? c (car check))))
                      (lp (cdr check) (cons (read-char in) acc)))
                     (else
                      (cons 'text (list->string (reverse acc)))))))
                 ((and (eqv? #\- (peek-char in))
                       (begin (read-char in)
                              (eqv? #\- (peek-char in))))
                  (read-char in)
                  (cons 'comment (read-comment in)))
                 (else
                  (cons 'decl (read-decl in entities)))))
               ((#\?)
                (read-char in)
                (cons 'process (read-pi in)))
               ((#\/)
                (read-char in)
                (cons 'end (read-end in)))
               (else
                ;; start tags must immediately be followed by an
                ;; alphabetic charater, or we just treat the < as text
                (if (and (char? (peek-char in))
                         (char-alphabetic? (peek-char in)))
                    (let ((res (read-start in entities)))
                      (if (cadr res)
                          (cons 'start/end (cons (car res) (cddr res)))
                          (cons 'start (cons (car res) (cddr res)))))
                    (cons 'text "<")))))
            ((#\&)
             (read-entity in))
            (else
             (cons 'text
                   (read-until (lambda (c) (or (eqv? c #\<) (eqv? c #\&)))
                               in))))))))

(define (%key-ref ls key default)
  (cond ((memq key ls) => cadr) (else default)))

(define +default-html-void-tags+ (current-html-void-tags))
(define +default-html-raw-tags+ (current-html-raw-tags))

(define (%build-literal-readers tags)
  (map (lambda (x)
         (cons x (make-string-reader/ci
                  (string-append "</" (symbol->string x) ">"))))
       tags))

(define +default-html-raw-readers+
  (%build-literal-readers +default-html-raw-tags+))

(define (%noop-start t a s v) s)
(define (%noop-end t a p s v) s)
(define (%noop-text t s) s)
(define (%noop-decl t a s) s)
(define (%noop-process t s) s)
(define (%noop-comment t s) s)

(define (%make-html-parser-direct
         start-arg end-arg text-arg comment-arg decl-arg process-arg entity-arg
         entities tag-levels unnestables bodyless literal-tags terminators)
  (let* ((start (or start-arg %noop-start))
         (end (or end-arg %noop-end))
         (text (or text-arg %noop-text))
         (decl (or decl-arg %noop-decl))
         (process (or process-arg %noop-process))
         (comment (or comment-arg %noop-comment))
         (entities (or entities *default-entities*))
         (tag-levels (or tag-levels *tag-levels*))
         (unnestables (or unnestables *unnestables*))
         (bodyless (or bodyless (current-html-void-tags)))
         (raw-tag-names (or literal-tags (current-html-raw-tags)))
         (literals (if (eq? raw-tag-names +default-html-raw-tags+)
                     +default-html-raw-readers+
                     (%build-literal-readers raw-tag-names)))
         (terminators (or terminators *terminators*))
         (entity (or entity-arg
                     (lambda (t s)
                       (text (or (get-entity entities t)
                                 (string-append "&" t ";"))
                             s)))))
    (define (entity->string sxml seed out)
      (if (pair? sxml)
        (if (eq? 'entity (car sxml))
          (entity->string (entity (cdr sxml) seed) seed out)
          (for-each (lambda (x) (entity->string x seed out)) sxml))
        (display sxml out)))
    (define (fix-attrs ls seed)
      (if (null? ls)
        '()
        (let check ((rest ls))
          (cond
           ((null? rest) ls)
           ((and (pair? (cdar rest)) (pair? (cadar rest)))
            (map
              (lambda (x)
                (if (and (pair? (cdr x)) (pair? (cadr x)))
                  (list (car x)
                        (call-with-output-string
                          (lambda (out) (entity->string (cadr x) seed out))))
                  x))
              ls))
           (else (check (cdr rest)))))))
    (define (fix-decl ls seed)
      (map (lambda (x)
             (if (pair? x)
               (call-with-output-string
                (lambda (out) (entity->string x seed out)))
               x))
           ls))
    (define (run-parse seed src)
      (let ((in (if (string? src) (open-input-string src) src)))
          (let lp ((tok (read-html-token in entities))
                   (seed seed)
                   (seeds '())
                   (tags '()))
            (case (car tok)
              ((eof)			; close all open tags
               (let lp ((t tags) (s seeds) (seed seed))
		 (if (null? t)
                   seed
                   (lp (cdr t) (cdr s)
                       (end (caar t) (cadar t) (car s) seed 'eof)))))
              ((start/end)
               (let* ((tag (cadr tok))
                      (rest (cons (fix-attrs (caddr tok) seed) (cdddr tok)))
                      (tok (cons tag rest)))
		 (lp `(end . ,tag)
                     (start tag (car rest) seed #f)
                     (cons seed seeds)
                     (cons tok tags))))
              ((start)
               (let* ((tag (cadr tok))
                      (rest (cons (fix-attrs (caddr tok) seed) (cdddr tok)))
                      (tok (cons tag rest)))
		 (cond
                  ((memq tag terminators)
                   (lp `(text . ,(read-until (lambda (c) #f) in))
                       (start tag (car rest) seed #f)
                       (cons seed seeds)
                       (cons tok tags)))
                  ((assq tag literals)
                   => (lambda (lit)
			(let ((body ((cdr lit) in))
                              (seed2 (start tag (car rest) seed #f)))
                          (lp `(end . ,tag)
                              (if (equal? "" body) seed2 (text body seed2))
                              (cons seed seeds)
                              (cons tok tags)))))
                  ((html-void-tag? tag)
                   (lp `(end . ,tag)
                       (start tag (car rest) seed #f)
                       (cons seed seeds)
                       (cons tok tags)))
                  ((and (pair? tags) (eq? tag (caar tags))
			(memq tag unnestables))
                   ;; <p> ... <p> implies siblings, not nesting
                   (let ((seed2
                          (end tag (cadar tags) (car seeds) seed 'sibling)))
                     (lp (read-html-token in entities)
			 (start tag (car rest) seed #f)
			 (cons seed2 (cdr seeds))
			 (cons tok (cdr tags)))))
                  (else
                   (lp (read-html-token in entities)
                       (start tag (car rest) seed #f)
                       (cons seed seeds)
                       (cons tok tags))))))
              ((end)
               (cond
		((not (cdr tok)) ;; nameless closing tag
		 (lp (read-html-token in entities) seed seeds tags))
		((and (pair? tags) (eq? (cdr tok) (caar tags)))
		 (lp (read-html-token in entities)
                     (end (cdr tok) (fix-attrs (cadar tags) seed)
                          (car seeds) seed #f)
                     (cdr seeds)
                     (cdr tags)))
		(else
		 (let ((this-level (tag-level tag-levels (cdr tok)))
                       (expected-level
			(if (pair? tags)
                          (tag-level tag-levels (caar tags))
                          -1)))
                   (cond
                    ((< this-level expected-level)
                     ;; higher-level tag, forcefully close preceding tags
                     (lp tok
			 (end (caar tags) (fix-attrs (cadar tags) seed)
                              (car seeds) seed 'parent-closed)
			 (cdr seeds)
			 (cdr tags)))
                    ((and (= this-level expected-level) (pair? (cdr tags)))
                     ;; equal, interleave (close prec tag, close this,
                     ;; re-open prec)
                     ;; <b><i></b> => <b><i></i></b><i>
                     ;;                     ^^^^    ^^^
                     ;; XXXX handle backups > 1 here
                     (let* ((seed2 (end (caar tags) (cadar tags)
					(car seeds) seed 'interleave))
                            (seed3 (end (caadr tags) (cadadr tags)
					(cadr seeds) seed2 #f)))
                       (let ((tok2 (read-html-token in entities)))
			 (cond
                          ((and (eq? 'end (car tok2))
				(eq? (caar tags) (cdr tok2)))
                           ;; simple case where the closing tag
                           ;; immediately follows
                           (lp (read-html-token in entities) seed3
                               (cddr seeds) (cddr tags)))
                          (else
                           (lp tok2
                               (start (caar tags) (cadar tags) seed3
                                      'interleave)
                               (cons seed3 (cddr seeds))
                               (cons (car tags) (cddr tags))))))))
                    (else
                     ;; spurious end for a lower-level tag, add
                     ;; imaginary start
                     (let* ((seed2 (start (cdr tok) '() seed 'no-start))
                            (seed3 (end (cdr tok) '() seed seed2 #f)))
                       (lp (read-html-token in entities) seed3 seeds tags))))))))
              ((text)
               (lp (read-html-token in entities) (text (cdr tok) seed) seeds tags))
              ((entity)
               (lp (read-html-token in entities) (entity (cdr tok) seed) seeds tags))
              ((comment)
               (lp (read-html-token in entities) (comment (cdr tok) seed) seeds tags))
              ((decl)
               (lp (read-html-token in entities)
                   (if (pair? (cdr tok))
                     (decl (cadr tok) (fix-decl (cddr tok) seed) seed)
                     seed)
                   seeds tags))
              ((process)
               (lp (read-html-token in entities) (process (cdr tok) seed) seeds tags))
              (else
               (error "invalid token: " tok))))))
    (lambda (seed . o)
      (let ((src (if (pair? o) (car o) (current-input-port))))
        (if (and (eq? bodyless (current-html-void-tags))
                 (eq? raw-tag-names (current-html-raw-tags)))
          (run-parse seed src)
          (parameterize ((current-html-void-tags bodyless)
                         (current-html-raw-tags raw-tag-names))
            (run-parse seed src)))))))

(define (%make-html-parser . o)
  (%make-html-parser-direct
   (%key-ref o 'start: #f)
   (%key-ref o 'end: #f)
   (%key-ref o 'text: #f)
   (%key-ref o 'comment: #f)
   (%key-ref o 'decl: #f)
   (%key-ref o 'process: #f)
   (%key-ref o 'entity: #f)
   (%key-ref o 'entities: *default-entities*)
   (%key-ref o 'tag-levels: *tag-levels*)
   (%key-ref o 'unnestables: *unnestables*)
   (%key-ref o 'bodyless: (current-html-void-tags))
   (%key-ref o 'literals: (current-html-raw-tags))
   (%key-ref o 'terminators: *terminators*)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; simple conversions

(define (html-escape-attr str)
  (%html-escape str html-character-escapes))

(define (html-attr->string attr)
  (string-append
   (symbol->string (car attr)) "=\""
   (html-escape-attr (if (pair? (cdr attr)) (cadr attr) (cdr attr)))
   "\""))

(define (html-tag->string tag attrs)
  (let lp ((ls attrs) (res (list (symbol->string tag) "<")))
    (if (null? ls)
        (apply string-append (reverse (cons ">" res)))
        (lp (cdr ls) (cons (html-attr->string (car ls)) (cons " " res))))))

(define html-character-escapes
  '((#\< . "&lt;")
    (#\> . "&gt;")
    (#\& . "&amp;")
    (#\" . "&quot;")
    (#\' . "&#39;")))

(define (%html-default-escape-char c)
  (case c
    ((#\<) "&lt;")
    ((#\>) "&gt;")
    ((#\&) "&amp;")
    ((#\") "&quot;")
    ((#\') "&#39;")
    (else #f)))

(define (%html-display-escaped-from str start end out escape default?)
  (let lp ((from start) (to start))
    (if (>= to end)
      (when (< from to) (write-substring str from to out))
      (let ((rep (if default?
                   (%html-default-escape-char (string-ref str to))
                   (let ((p (assq (string-ref str to) escape)))
                     (and p (cdr p))))))
        (if rep
          (begin
            (when (< from to) (write-substring str from to out))
            (display rep out)
            (lp (+ to 1) (+ to 1)))
          (lp from (+ to 1)))))))

(define (html-display-escaped-string str out . escapes)
  (let* ((end (string-length str))
         (escape (if (null? escapes) html-character-escapes (car escapes)))
         (default? (eq? escape html-character-escapes)))
    (%html-display-escaped-from str 0 end out escape default?)))

(define (%html-escape str . escapes)
  (let* ((end (string-length str))
         (escape (if (null? escapes) html-character-escapes (car escapes)))
         (default? (eq? escape html-character-escapes)))
    (let scan ((i 0))
      (cond
       ((>= i end) str)
       ((if default?
          (%html-default-escape-char (string-ref str i))
          (assq (string-ref str i) escape))
        (call-with-output-string
          (lambda (out)
            (when (> i 0) (write-substring str 0 i out))
            (%html-display-escaped-from str i end out escape default?))))
       (else (scan (+ i 1)))))))

(define (sxml-display-as-html sxml . o)
  (let ((out (if (pair? o) (car o) (current-output-port))))
    (write-sxml sxml port: out xml?: #f)))


(define (%sxml->html sxml . o)
  (call-with-output-string
    (lambda (out) (sxml-display-as-html sxml out))))

;; Thread the per-call output port through `seed` so the immutable default
;; parser can be reused safely across concurrent threads.
(define (%html-strip-text text out)
  (display text out)
  out)

(define +default-html-strip-parser+
  (%make-html-parser-direct
   %noop-start %noop-end %html-strip-text
   %noop-comment %noop-decl %noop-process
   #f *default-entities* *tag-levels* *unnestables*
   +default-html-void-tags+ +default-html-raw-tags+ *terminators*))

;; just strips tags, no whitespace handling or formatting
(define (html-strip . o)
  (call-with-output-string
   (lambda (out)
     (let* ((void-tags (current-html-void-tags))
            (raw-tags (current-html-raw-tags))
            (parse (if (and (eq? void-tags +default-html-void-tags+)
                            (eq? raw-tags +default-html-raw-tags+))
                     +default-html-strip-parser+
                     (%make-html-parser-direct
                      %noop-start %noop-end %html-strip-text
                      %noop-comment %noop-decl %noop-process
                      #f *default-entities* *tag-levels* *unnestables*
                      void-tags raw-tags *terminators*))))
       (if (pair? o)
         (parse out (car o))
         (parse out))))))

;)
