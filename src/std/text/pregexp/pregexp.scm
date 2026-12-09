;pregexp.scm
;Portable regular expressions for Scheme
;Dorai Sitaram
;http://www.ccs.neu.edu/~dorai
;dorai AT ccs DOT neu DOT edu
;Oct 2, 1999

;; Modifications by vyzo:
;;  use a parameter for *pregexp-space-sensitive?*
;;  check fixnum args and range  in pregexp-match-positions
;;  use error with args
;;  use gerbil error classes

(define *pregexp-version* 20050502) ;last change

(define *pregexp-comment-char* #\;)

(define *pregexp-nul-char-int*
  ;can't assume #\nul maps to 0 because of Scsh
  (- (char->integer #\a) 97))

(define *pregexp-return-char*
  ;can't use #\return because it isn't R5RS
  (integer->char
    (+ 13 *pregexp-nul-char-int*)))

(define *pregexp-tab-char*
  ;can't use #\tab because it isn't R5RS
  (integer->char
    (+ 9 *pregexp-nul-char-int*)))

;; vyzo: this is not thread-safe, use a parameter with identifier-rules
#;(define *pregexp-space-sensitive?* #t)

(define pregexp-space-sensitive?
  (make-parameter #t))

(define-syntax *pregexp-space-sensitive?*
  (identifier-rules (set!)
    ((set! _ val)
     (pregexp-space-sensitive? val))
    (id
     (identifier? #'id)
     (pregexp-space-sensitive?))))

;; vyzo: all string-refs are ranged (added check in pregexp-match-positions)
;;       so we can make the refs unsafe, barring bugs in dorai's code...
(define-syntax string-ref
  (syntax-rules ()
    ((_ s x) (##string-ref s x))))

(define pregexp-reverse!
  ;the useful reverse! isn't R5RS
  (lambda (s)
    (let loop ((s s) (r '()))
      (if (null? s) r
          (let ((d (cdr s)))
            (set-cdr! s r)
            (loop d s))))))


;; vyzo: pregexp-error -> BUG
(defrule (pregexp-error where irritants ...)
  (BUG where "pregexp internal error" irritants ...))

(define pregexp-read-pattern
  (lambda (s i n)
    (if (>= i n)
        (list
          (list ':or (list ':seq)) i)
        (let loop ((branches '()) (i i))
          (if (or (>= i n)
                  (char=? (string-ref s i) #\)))
              (list (cons ':or (pregexp-reverse! branches)) i)
              (let ((vv (pregexp-read-branch
                          s
                          (if (char=? (string-ref s i) #\|) (+ i 1) i) n)))
                (loop (cons (car vv) branches) (cadr vv))))))))

(define pregexp-read-branch
  (lambda (s i n)
    (let loop ((pieces '()) (i i))
      (cond ((>= i n)
             (list (cons ':seq (pregexp-reverse! pieces)) i))
            ((let ((c (string-ref s i)))
               (or (char=? c #\|)
                   (char=? c #\))))
             (list (cons ':seq (pregexp-reverse! pieces)) i))
            (else (let ((vv (pregexp-read-piece s i n)))
                    (loop (cons (car vv) pieces) (cadr vv))))))))

(define pregexp-read-piece
  (lambda (s i n)
    (let ((c (string-ref s i)))
      (case c
        ((#\^) (list ':bos (+ i 1)))
        ((#\$) (list ':eos (+ i 1)))
        ((#\.) (pregexp-wrap-quantifier-if-any
                 (list ':any (+ i 1)) s n))
        ((#\[) (let ((i+1 (+ i 1)))
                 (pregexp-wrap-quantifier-if-any
                   (case (and (< i+1 n) (string-ref s i+1))
                     ((#\^)
                      (let ((vv (pregexp-read-char-list s (+ i 2) n)))
                        (list (list ':neg-char (car vv)) (cadr vv))))
                     (else (pregexp-read-char-list s i+1 n)))
                   s n)))
        ((#\()
         (pregexp-wrap-quantifier-if-any
           (pregexp-read-subpattern s (+ i 1) n) s n))
        ((#\\ )
         (pregexp-wrap-quantifier-if-any
           (cond ((pregexp-read-escaped-number s i n) =>
                  (lambda (num-i)
                    (list (list ':backref (car num-i)) (cadr num-i))))
                 ((pregexp-read-escaped-char s i n) =>
                  (lambda (char-i)
                    (list (car char-i) (cadr char-i))))
                 (else (pregexp-error 'pregexp-read-piece 'backslash)))
           s n))
        (else
          (if (or *pregexp-space-sensitive?*
                  (and (not (char-whitespace? c))
                       (not (char=? c *pregexp-comment-char*))))
              (pregexp-wrap-quantifier-if-any
                (list c (+ i 1)) s n)
              (let loop ((i i) (in-comment? #f))
                (if (>= i n) (list ':empty i)
                    (let ((c (string-ref s i)))
                      (cond (in-comment?
                              (loop (+ i 1)
                                (not (char=? c #\newline))))
                            ((char-whitespace? c)
                             (loop (+ i 1) #f))
                            ((char=? c *pregexp-comment-char*)
                             (loop (+ i 1) #t))
                            (else (list ':empty i))))))))))))

(define pregexp-read-escaped-number
  (lambda (s i n)
    ; s[i] = \
    (and (< (+ i 1) n) ;must have at least something following \
         (let ((c (string-ref s (+ i 1))))
           (and (char-numeric? c)
                (let loop ((i (+ i 2)) (r (list c)))
                  (if (>= i n)
                      (let ((num (string->number
                                   (list->string (pregexp-reverse! r)))))
                        (if (fixnum? num)
                            (list num i)
                            (pregexp-error 'pregexp-read-escaped-number)))
                      (let ((c (string-ref s i)))
                        (if (char-numeric? c)
                            (loop (+ i 1) (cons c r))
                            (let ((num (string->number
                                         (list->string (pregexp-reverse! r)))))
                              (if (fixnum? num)
                                  (list num i)
                                  (pregexp-error 'pregexp-read-escaped-number))))))))))))

(define pregexp-read-escaped-char
  (lambda (s i n)
    ; s[i] = \
    (and (< (+ i 1) n)
         (let ((c (string-ref s (+ i 1))))
           (case c
             ((#\b) (list ':wbdry (+ i 2)))
             ((#\B) (list ':not-wbdry (+ i 2)))
             ((#\d) (list ':digit (+ i 2)))
             ((#\D) (list '(:neg-char :digit) (+ i 2)))
             ((#\n) (list #\newline (+ i 2)))
             ((#\r) (list *pregexp-return-char* (+ i 2)))
             ((#\s) (list ':space (+ i 2)))
             ((#\S) (list '(:neg-char :space) (+ i 2)))
             ((#\t) (list *pregexp-tab-char* (+ i 2)))
             ((#\w) (list ':word (+ i 2)))
             ((#\W) (list '(:neg-char :word) (+ i 2)))
             (else (list c (+ i 2))))))))

(define pregexp-read-posix-char-class
  (lambda (s i n)
    ; lbrack, colon already read
    (let ((neg? #f))
      (let loop ((i i) (r (list #\:)))
        (if (>= i n)
            (pregexp-error 'pregexp-read-posix-char-class)
            (let ((c (string-ref s i)))
              (cond ((char=? c #\^)
                     (set! neg? #t)
                     (loop (+ i 1) r))
                    ((char-alphabetic? c)
                     (loop (+ i 1) (cons c r)))
                    ((char=? c #\:)
                     (if (or (>= (+ i 1) n)
                             (not (char=? (string-ref s (+ i 1)) #\])))
                         (pregexp-error 'pregexp-read-posix-char-class)
                         (let ((posix-class
                                 (string->symbol
                                   (list->string (pregexp-reverse! r)))))
                           (list (if neg? (list ':neg-char posix-class)
                                     posix-class)
                             (+ i 2)))))
                    (else
                      (pregexp-error 'pregexp-read-posix-char-class)))))))))

(define pregexp-read-cluster-type
  (lambda (s i n)
    ; s[i-1] = left-paren
    (when (>= i n)
      (pregexp-error 'pregexp-read-cluster-type))
    (let ((c (string-ref s i)))
      (case c
        ((#\?)
         (let ((i (+ i 1)))
           (when (>= i n)
             (pregexp-error 'pregexp-read-cluster-type))
           (case (string-ref s i)
             ((#\:) (list '() (+ i 1)))
             ((#\=) (list '(:lookahead) (+ i 1)))
             ((#\!) (list '(:neg-lookahead) (+ i 1)))
             ((#\>) (list '(:no-backtrack) (+ i 1)))
             ((#\<)
              (when (>= (+ i 1) n)
                (pregexp-error 'pregexp-read-cluster-type))
              (list (case (string-ref s (+ i 1))
                      ((#\=) '(:lookbehind))
                      ((#\!) '(:neg-lookbehind))
                      (else (pregexp-error 'pregexp-read-cluster-type)))
                (+ i 2)))
             (else (let loop ((i i) (r '()) (inv? #f))
                     (when (>= i n)
                       (pregexp-error 'pregexp-read-cluster-type))
                     (let ((c (string-ref s i)))
                       (case c
                         ((#\-) (loop (+ i 1) r #t))
                         ((#\i) (loop (+ i 1)
                                  (cons (if inv? ':case-sensitive
                                            ':case-insensitive) r) #f))
                         ((#\x)
                          (set! *pregexp-space-sensitive?* inv?)
                          (loop (+ i 1) r #f))
                         ((#\:) (list r (+ i 1)))
                         (else (pregexp-error
                                'pregexp-read-cluster-type)))))))))
        (else (list '(:sub) i))))))

(define pregexp-read-subpattern
  (lambda (s i n)
    (let* ((remember-space-sensitive? *pregexp-space-sensitive?*)
           (ctyp-i (pregexp-read-cluster-type s i n))
           (ctyp (car ctyp-i))
           (i (cadr ctyp-i))
           (vv (pregexp-read-pattern s i n)))
      (set! *pregexp-space-sensitive?* remember-space-sensitive?)
      (let ((vv-re (car vv))
            (vv-i (cadr vv)))
        (if (and (< vv-i n)
                 (char=? (string-ref s vv-i)
                   #\)))
            (list
              (let loop ((ctyp ctyp) (re vv-re))
                (if (null? ctyp) re
                    (loop (cdr ctyp)
                      (list (car ctyp) re))))
              (+ vv-i 1))
            (pregexp-error 'pregexp-read-subpattern))))))

(define pregexp-wrap-quantifier-if-any
  (lambda (vv s n)
    (let ((re (car vv)))
      (let loop ((i (cadr vv)))
        (if (>= i n) vv
            (let ((c (string-ref s i)))
              (if (and (char-whitespace? c) (not *pregexp-space-sensitive?*))
                  (loop (+ i 1))
                  (case c
                    ((#\* #\+ #\? #\{)
                     (let* ((new-re (list ':between 'minimal?
                                      'at-least 'at-most re))
                            (new-vv (list new-re 'next-i)))
                       (case c
                         ((#\*) (set-car! (cddr new-re) 0)
                          (set-car! (cdddr new-re) #f))
                         ((#\+) (set-car! (cddr new-re) 1)
                          (set-car! (cdddr new-re) #f))
                         ((#\?) (set-car! (cddr new-re) 0)
                          (set-car! (cdddr new-re) 1))
                         ((#\{) (let ((pq (pregexp-read-nums s (+ i 1) n)))
                                  (if (not pq)
                                      (pregexp-error
                                        'pregexp-wrap-quantifier-if-any
                                        'left-brace-must-be-followed-by-number))
                                  (set-car! (cddr new-re) (car pq))
                                  (set-car! (cdddr new-re) (cadr pq))
                                  (set! i (caddr pq)))))
                       (let loop ((i (+ i 1)))
                         (if (>= i n)
                             (begin (set-car! (cdr new-re) #f)
                               (set-car! (cdr new-vv) i))
                             (let ((c (string-ref s i)))
                               (cond ((and (char-whitespace? c)
                                           (not *pregexp-space-sensitive?*))
                                      (loop (+ i 1)))
                                     ((char=? c #\?)
                                      (set-car! (cdr new-re) #t)
                                      (set-car! (cdr new-vv) (+ i 1)))
                                     (else (set-car! (cdr new-re) #f)
                                       (set-car! (cdr new-vv) i))))))
                       new-vv))
                    (else vv)))))))))

;

(define pregexp-read-nums
  (lambda (s i n)
    ; s[i-1] = {
    ; returns (p q k) where s[k] = }
    (let loop ((p '()) (q '()) (k i) (reading 1))
      (if (>= k n) (pregexp-error 'pregexp-read-nums))
      (let ((c (string-ref s k)))
        (cond ((char-numeric? c)
               (if (= reading 1)
                   (loop (cons c p) q (+ k 1) 1)
                   (loop p (cons c q) (+ k 1) 2)))
              ((and (char-whitespace? c) (not *pregexp-space-sensitive?*))
               (loop p q (+ k 1) reading))
              ((and (char=? c #\,) (= reading 1))
               (loop p q (+ k 1) 2))
              ((char=? c #\})
               (let ((p (string->number (list->string (pregexp-reverse! p))))
                     (q (string->number (list->string (pregexp-reverse! q)))))
                 (when (or (and p (not (fixnum? p)))
                           (and q (not (fixnum? q))))
                   (pregexp-error 'pregexp-read-nums))
                 (cond ((and (not p) (= reading 1)) (list 0 #f k))
                       ((= reading 1) (list p p k))
                       (else
                        (let ((p0 (or p 0)))
                          (when (and q (> p0 q))
                            (pregexp-error 'pregexp-read-nums))
                          (list p0 q k))))))
              (else #f))))))

(define pregexp-invert-char-list
  (lambda (vv)
    (set-car! (car vv) ':none-of-chars)
    vv))

;

(define pregexp-read-char-list
  (lambda (s i n)
    (let loop ((r '()) (i i))
      (if (>= i n)
          (pregexp-error 'pregexp-read-char-list
                         'character-class-ended-too-soon)
          (let ((c (string-ref s i)))
            (case c
              ((#\]) (if (null? r)
                         (loop (cons c r) (+ i 1))
                         (list (cons ':one-of-chars (pregexp-reverse! r))
                               (+ i 1))))
              ((#\\ )
               (let ((char-i (pregexp-read-escaped-char s i n)))
                 (if char-i (loop (cons (car char-i) r) (cadr char-i))
                     (pregexp-error 'pregexp-read-char-list 'backslash))))
              ((#\-) (if (or (null? r)
                             (let ((i+1 (+ i 1)))
                               (and (< i+1 n)
                                    (char=? (string-ref s i+1) #\]))))
                         (loop (cons c r) (+ i 1))
                         (let ((c-prev (car r)))
                           (if (char? c-prev)
                               (if (< (+ i 1) n)
                                   (loop (cons (list ':char-range c-prev
                                                     (string-ref s (+ i 1))) (cdr r))
                                         (+ i 2))
                                   (pregexp-error 'pregexp-read-char-list
                                                  'character-class-ended-too-soon))
                               (loop (cons c r) (+ i 1))))))
              ((#\[) (if (and (< (+ i 1) n) (char=? (string-ref s (+ i 1)) #\:))
                         (let ((posix-char-class-i
                                 (pregexp-read-posix-char-class s (+ i 2) n)))
                           (loop (cons (car posix-char-class-i) r)
                                 (cadr posix-char-class-i)))
                         (loop (cons c r) (+ i 1))))
              (else (loop (cons c r) (+ i 1)))))))))


;

(define pregexp-string-match
  (lambda (s1 s i n sk fk)
    (let ((n1 (string-length s1)))
      (if (> n1 n) (fk)
          (let loop ((j 0) (k i))
            (cond ((>= j n1) (sk k))
                  ((>= k n) (fk))
                  ((char=? (string-ref s1 j) (string-ref s k))
                   (loop (+ j 1) (+ k 1)))
                  (else (fk))))))))

(define pregexp-char-word?
  (lambda (c)
    ;too restrictive for Scheme but this
    ;is what \w is in most regexp notations
    (or (char-alphabetic? c)
        (char-numeric? c)
        (char=? c #\_))))

(define pregexp-at-word-boundary?
  (lambda (s i n)
    (or (= i 0) (>= i n)
        (let ((c/i (string-ref s i))
              (c/i-1 (string-ref s (- i 1))))
          (let ((c/i/w? (pregexp-check-if-in-char-class?
                          c/i ':word))
                (c/i-1/w? (pregexp-check-if-in-char-class?
                            c/i-1 ':word)))
            (or (and c/i/w? (not c/i-1/w?))
                (and (not c/i/w?) c/i-1/w?)))))))

(define pregexp-check-if-in-char-class?
  (lambda (c char-class)
    (case char-class
      ((:any) (not (char=? c #\newline)))
      ;
      ((:alnum) (or (char-alphabetic? c) (char-numeric? c)))
      ((:alpha) (char-alphabetic? c))
      ((:ascii) (< (char->integer c) 128))
      ((:blank) (or (char=? c #\space) (char=? c *pregexp-tab-char*)))
      ((:cntrl) (< (char->integer c) 32))
      ((:digit) (char-numeric? c))
      ((:graph) (and (>= (char->integer c) 32)
                     (not (char-whitespace? c))))
      ((:lower) (char-lower-case? c))
      ((:print) (>= (char->integer c) 32))
      ((:punct) (and (>= (char->integer c) 32)
                     (not (char-whitespace? c))
                     (not (char-alphabetic? c))
                     (not (char-numeric? c))))
      ((:space) (char-whitespace? c))
      ((:upper) (char-upper-case? c))
      ((:word) (or (char-alphabetic? c)
                   (char-numeric? c)
                   (char=? c #\_)))
      ((:xdigit) (or (char-numeric? c)
                     (char-ci=? c #\a) (char-ci=? c #\b)
                     (char-ci=? c #\c) (char-ci=? c #\d)
                     (char-ci=? c #\e) (char-ci=? c #\f)))
      (else (pregexp-error 'pregexp-check-if-in-char-class?)))))

(define pregexp-list-ref
  (lambda (s i)
    ;like list-ref but returns #f if index is
    ;out of bounds
    (let loop ((s s) (k 0))
      (cond ((null? s) #f)
            ((= k i) (car s))
            (else (loop (cdr s) (+ k 1)))))))

;re is a compiled regexp.  It's a list that can't be
;nil.  pregexp-match-positions-aux returns a 2-elt list whose
;car is the string-index following the matched
;portion and whose cadr contains the submatches.
;The proc returns false if there's no match.

;Am spelling loop- as loup- because these shouldn't
;be translated into CL loops by scm2cl (although
;they are tail-recursive in Scheme)

(define pregexp-make-backref-list
  (lambda (re)
    (let sub ((re re))
      (if (pair? re)
          (let ((car-re (car re))
                (sub-cdr-re (sub (cdr re))))
            (if (eqv? car-re ':sub)
                (cons (cons re #f) sub-cdr-re)
                (append (sub car-re) sub-cdr-re)))
          '()))))

(define pregexp-reset-backrefs!
  (lambda (backrefs)
    (let lp ((br backrefs))
      (when (pair? br)
        (set-cdr! (car br) #f)
        (lp (cdr br))))))

(define pregexp-has-backref?
  (lambda (re)
    (and (pair? re)
         (or (eqv? (car re) ':backref)
             (pregexp-has-backref? (car re))
             (pregexp-has-backref? (cdr re))))))

(define pregexp-anchored-bos?
  (lambda (re)
    (and (pair? re)
         (case (car re)
           ((:bos) #t)
           ((:sub :case-sensitive :case-insensitive :no-backtrack)
            (pregexp-anchored-bos? (cadr re)))
           ((:seq)
            (and (pair? (cdr re))
                 (or (eqv? (cadr re) ':bos)
                     (pregexp-anchored-bos? (cadr re)))))
           ((:or)
            (and (pair? (cdr re))
                 (let lp ((alts (cdr re)))
                   (or (null? alts)
                       (and (pregexp-anchored-bos? (car alts))
                            (lp (cdr alts)))))))
           (else #f)))))

(define pregexp-match-positions-aux-fast
  (lambda (re s sn start n i backrefs has-backref?)
    (let ((identity (lambda (x) x))
          (case-sensitive? #t)
          (bounded-depth 0)
          (lookbehind-depth 0)
          (bt-steps 0)
          (fail-memo #f))
      (define memo-key
        (lambda (idx)
          (+ (* idx 2) (if case-sensitive? 1 0))))
      (define memo-failed?
        (lambda (node idx)
          (and fail-memo
               (let ((tab (hash-get fail-memo node)))
                 (and tab (hash-get tab (memo-key idx)))))))
      (define count-bt-step!
        (lambda ()
          (when (< bt-steps 10000000)
            (set! bt-steps (+ bt-steps 1)))
          (when (and (or has-backref?
                         (> bounded-depth 0)
                         (> lookbehind-depth 0))
                     (>= bt-steps 1000000))
            (pregexp-error 'pregexp-match-positions-aux
                           'backtracking-limit-exceeded))))
      (define memo-mark-failed!
        (lambda (node idx)
          (count-bt-step!)
          (when (and (not has-backref?)
                     (= bounded-depth 0)
                     (= lookbehind-depth 0)
                     (>= bt-steps 32))
            (unless fail-memo
              (set! fail-memo (make-hash-table-eq)))
            (let ((tab (or (hash-get fail-memo node)
                           (let ((t (make-hash-table-eqv)))
                             (hash-put! fail-memo node t)
                             t))))
              (hash-put! tab (memo-key idx) #t)))))
      (pregexp-reset-backrefs! backrefs)
      ;; Keep (let sub ...) in value position so Gambit gsc's effect-context
      ;; optimization does not replace tail-called loup-q/loup-p results with
      ;; #!void (which breaks greedy backtracking), and skip backrefs copy on miss.
      (and
       (let sub ((re re) (i i) (sk identity) (fk (lambda () #f)))
        ;(printf "sub ~s ~s\n" i re)
        (cond ((eqv? re ':bos)
               ;(if (= i 0) (sk i) (fk))
               (if (= i start) (sk i) (fk))
               )
              ((eqv? re ':eos)
               ;(if (>= i sn) (sk i) (fk))
               (if (>= i n) (sk i) (fk))
               )
              ((eqv? re ':empty)
               (sk i))
              ((eqv? re ':wbdry)
               (if (pregexp-at-word-boundary? s i n)
                   (sk i)
                   (fk)))
              ((eqv? re ':not-wbdry)
               (if (pregexp-at-word-boundary? s i n)
                   (fk)
                   (sk i)))
              ((and (char? re) (< i n))
               ;(printf "bingo\n")
               (if ((if case-sensitive? char=? char-ci=?)
                    (string-ref s i) re)
                   (sk (+ i 1)) (fk)))
              ((and (not (pair? re)) (< i n))
               (if (pregexp-check-if-in-char-class?
                     (string-ref s i) re)
                   (sk (+ i 1)) (fk)))
              ((and (pair? re) (eqv? (car re) ':char-range) (< i n))
               (let ((c (string-ref s i)))
                 (if (let ((c< (if case-sensitive? char<=? char-ci<=?)))
                       (and (c< (cadr re) c)
                            (c< c (caddr re))))
                     (sk (+ i 1)) (fk))))
              ((pair? re)
               (case (car re)
                 ((:char-range)
                  (if (>= i n) (fk)
                      (pregexp-error 'pregexp-match-positions-aux)))
                 ((:one-of-chars)
                  (if (>= i n) (fk)
                      (let loup-one-of-chars ((chars (cdr re)))
                        (if (null? chars) (fk)
                            (sub (car chars) i sk
                                 (lambda ()
                                   (loup-one-of-chars (cdr chars))))))))
                 ((:neg-char)
                  (if (>= i n) (fk)
                      (sub (cadr re) i
                           (lambda (i1) (fk))
                           (lambda () (sk (+ i 1))))))
                 ((:seq)
                  (let loup-seq ((res (cdr re)) (i i))
                    (if (null? res) (sk i )
                        (sub (car res) i
                             (lambda (i1 )
                               (loup-seq (cdr res) i1 ))
                             fk))))
                 ((:or)
                  (let ((can-memo? (and (not has-backref?)
                                        (= bounded-depth 0)
                                        (= lookbehind-depth 0))))
                    (if (and can-memo? (memo-failed? re i))
                        (fk)
                        (let ((res
                               (let loup-or ((alts (cdr re)))
                                 (if (null? alts) #f
                                     (sub (car alts) i
                                          (lambda (i1)
                                            (or (sk i1)
                                                (loup-or (cdr alts))))
                                          (lambda () (loup-or (cdr alts))))))))
                          (or res
                              (begin
                                (if can-memo?
                                    (memo-mark-failed! re i)
                                    (count-bt-step!))
                                (fk)))))))
                 ((:backref)
                  (let* ((c (pregexp-list-ref backrefs (cadr re)))
                         (backref
                           (cond (c => cdr)
                                 (else
                                   (pregexp-error 'pregexp-match-positions-aux
                                                  'non-existent-backref re)
                                   #f))))
                    (if backref
                        (pregexp-string-match
                          (substring s (car backref) (cdr backref))
                          s i n (lambda (i) (sk i)) fk)
                        (sk i))))
                 ((:sub)
                  (let* ((cell (assv re backrefs))
                         (old (cdr cell)))
                    (sub (cadr re) i
                         (lambda (i1)
                           (set-cdr! cell (cons i i1))
                           (or (sk i1)
                               (begin
                                 (set-cdr! cell old)
                                 #f)))
                         fk)))
                 ((:lookahead)
                  (let ((found-it?
                          (sub (cadr re) i
                               identity (lambda () #f))))
                    (if found-it? (sk i) (fk))))
                 ((:neg-lookahead)
                  (let ((found-it?
                          (sub (cadr re) i
                               identity (lambda () #f))))
                    (if found-it? (fk) (sk i))))
                 ((:lookbehind)
                  (let ((n-actual n) (sn-actual sn))
                    (set! n i) (set! sn i)
                    (set! lookbehind-depth (+ lookbehind-depth 1))
                    (let ((found-it?
                            (sub (list ':seq '(:between #f 0 #f :any)
                                       (cadr re) ':eos) 0
                                 identity (lambda () #f))))
                      (set! lookbehind-depth (- lookbehind-depth 1))
                      (set! n n-actual) (set! sn sn-actual)
                      (if found-it? (sk i) (fk)))))
                 ((:neg-lookbehind)
                  (let ((n-actual n) (sn-actual sn))
                    (set! n i) (set! sn i)
                    (set! lookbehind-depth (+ lookbehind-depth 1))
                    (let ((found-it?
                            (sub (list ':seq '(:between #f 0 #f :any)
                                       (cadr re) ':eos) 0
                                 identity (lambda () #f))))
                      (set! lookbehind-depth (- lookbehind-depth 1))
                      (set! n n-actual) (set! sn sn-actual)
                      (if found-it? (fk) (sk i)))))
                 ((:no-backtrack)
                  (let ((found-it? (sub (cadr re) i
                                        identity (lambda () #f))))
                    (if found-it?
                        (sk found-it?)
                        (fk))))
                 ((:case-sensitive :case-insensitive)
                  (let ((old case-sensitive?)
                        (inner (eqv? (car re) ':case-sensitive)))
                    (set! case-sensitive? inner)
                    (let ((res
                           (sub (cadr re) i
                                (lambda (i1)
                                  (set! case-sensitive? old)
                                  (let ((r (sk i1)))
                                    (unless r
                                      (set! case-sensitive? inner))
                                    r))
                                (lambda () #f))))
                      (unless res
                        (set! case-sensitive? old))
                      (or res (fk)))))
                 ((:between)
                  (let* ((between-node re)
                         (maximal? (not (cadr re)))
                         (p (caddr re))
                         (q (cadddr re))
                         (could-loop-infinitely? (and maximal? (not q)))
                         (body-re (car (cddddr re))))
                    (let loup-p ((k 0) (i i))
                      (if (< k p)
                          (begin
                            (set! bounded-depth (+ bounded-depth 1))
                            (let ((res
                                   (sub body-re i
                                        (lambda (i1)
                                          (set! bounded-depth (- bounded-depth 1))
                                          (if (and could-loop-infinitely?
                                                   (= i1 i))
                                              (pregexp-error
                                                'pregexp-match-positions-aux
                                                'greedy-quantifier-operand-could-be-empty))
                                          (let ((r (loup-p (+ k 1) i1)))
                                            (unless r
                                              (set! bounded-depth (+ bounded-depth 1)))
                                            r))
                                        (lambda () #f))))
                              (unless res
                                (set! bounded-depth (- bounded-depth 1)))
                              (or res (fk))))
                          (let ((q (and q (- q p))))
                            (let loup-q ((k 0) (i i))
                              (let ((can-memo? (and (not q)
                                                    (not has-backref?)
                                                    (= bounded-depth 0)
                                                    (= lookbehind-depth 0))))
                                (if (and can-memo? (memo-failed? between-node i))
                                    #f
                                    (let ((finish-q
                                           (lambda () (sk i))))
                                      (let ((res
                                             (if (and q (>= k q))
                                                 (finish-q)
                                                 (if maximal?
                                                     (begin
                                                       (when q (set! bounded-depth (+ bounded-depth 1)))
                                                       (let ((r
                                                              (sub body-re i
                                                                   (lambda (i1)
                                                                     (when q (set! bounded-depth (- bounded-depth 1)))
                                                                     (if (and could-loop-infinitely?
                                                                              (= i1 i))
                                                                         (pregexp-error
                                                                           'pregexp-match-positions-aux
                                                                           'greedy-quantifier-operand-could-be-empty))
                                                                     (let ((r2 (loup-q (+ k 1) i1)))
                                                                       (when (and (not r2) q)
                                                                         (set! bounded-depth (+ bounded-depth 1)))
                                                                       r2))
                                                                   (lambda () #f))))
                                                         (when (and (not r) q)
                                                           (set! bounded-depth (- bounded-depth 1)))
                                                         (or r (finish-q))))
                                                     (or (finish-q)
                                                         (begin
                                                           (when q (set! bounded-depth (+ bounded-depth 1)))
                                                           (let ((r
                                                                  (sub body-re i
                                                                       (lambda (i1)
                                                                         (when q (set! bounded-depth (- bounded-depth 1)))
                                                                         (if (and (not q) (= i1 i))
                                                                             #f
                                                                             (let ((r2 (loup-q (+ k 1) i1)))
                                                                               (when (and (not r2) q)
                                                                                 (set! bounded-depth (+ bounded-depth 1)))
                                                                               r2)))
                                                                       (lambda () #f))))
                                                             (when (and (not r) q)
                                                               (set! bounded-depth (- bounded-depth 1)))
                                                             r)))))))
                                        (unless res
                                          (if can-memo?
                                              (memo-mark-failed! between-node i)
                                              (count-bt-step!)))
                                        res))))))))))
                 (else (pregexp-error 'pregexp-match-positions-aux))))
              ((>= i n) (fk))
              (else (pregexp-error 'pregexp-match-positions-aux))))
       ;(printf "done\n")
       (let ((vals (map cdr backrefs)))
         (and (car vals) vals))))))

(define pregexp-match-positions-aux
  (lambda (re s sn start n i)
    (pregexp-match-positions-aux-fast
      re s sn start n i
      (pregexp-make-backref-list re)
      (pregexp-has-backref? re))))

;; Join a reversed list of strings into a single freshly allocated string in O(N).
(define pregexp-join-reverse
  (lambda (chunks total-len)
    (let ((out (make-string total-len)))
      (let lp ((cs chunks) (pos total-len))
        (if (null? cs)
            out
            (let* ((s (car cs))
                   (slen (string-length s))
                   (start (- pos slen)))
              (if (> slen 0)
                  (substring-move! s 0 slen out start))
              (lp (cdr cs) start)))))))

(define pregexp-replace-aux
  (lambda (str ins n backrefs)
    ;; Fast path: if replacement contains no backslash escapes, return ins directly.
    (let has-esc ((k 0))
      (cond
       ((>= k n) ins)
       ((char=? (string-ref ins k) #\\)
        (let loop ((i 0) (run-start 0) (chunks '()) (tlen 0))
          (if (>= i n)
              (let ((rem (- n run-start)))
                (if (> rem 0)
                    (pregexp-join-reverse (cons (substring ins run-start n) chunks) (+ tlen rem))
                    (pregexp-join-reverse chunks tlen)))
              (let ((c (string-ref ins i)))
                (if (char=? c #\\)
                    (let* ((rem (- i run-start))
                           (chunks (if (> rem 0) (cons (substring ins run-start i) chunks) chunks))
                           (tlen (+ tlen rem)))
                      (if (>= (+ i 1) n)
                          (pregexp-join-reverse (cons "\\" chunks) (+ tlen 1))
                          (let* ((br-i (pregexp-read-escaped-number ins i n))
                                 (br (if br-i (car br-i)
                                         (if (char=? (string-ref ins (+ i 1)) #\&) 0
                                             #f)))
                                 (next-i (if br-i (cadr br-i)
                                             (if br (+ i 2)
                                                 (+ i 1)))))
                            (if (not br)
                                (let ((c2 (string-ref ins next-i)))
                                  (if (char=? c2 #\$)
                                      (loop (+ next-i 1) (+ next-i 1) chunks tlen)
                                      (let ((cs (string c2)))
                                        (loop (+ next-i 1) (+ next-i 1) (cons cs chunks) (+ tlen 1)))))
                                (let ((backref (pregexp-list-ref backrefs br)))
                                  (if backref
                                      (let* ((s (substring str (car backref) (cdr backref)))
                                             (slen (string-length s)))
                                        (loop next-i next-i (cons s chunks) (+ tlen slen)))
                                      (loop next-i next-i chunks tlen)))))))
                    (loop (+ i 1) run-start chunks tlen))))))
       (else (has-esc (+ k 1)))))))

(define pregexp
  (lambda (s)
    (parameterize ((pregexp-space-sensitive? #t))
      (let* ((len (string-length s))
             (parsed (pregexp-read-pattern s 0 len)))
        (when (< (cadr parsed) len)
          (pregexp-error 'pregexp 'unmatched-closing-paren (cadr parsed)))
        (list ':sub (car parsed))))))


#;(define pregexp-match-positions
  (lambda (pat str . opt-args)
    (cond ((string? pat) (set! pat (pregexp pat)))
          ((pair? pat) #t)
          (else (pregexp-error 'pregexp-match-positions
                               'pattern-must-be-compiled-or-string-regexp
                               pat)))
    (let* ((str-len (string-length str))
           (start (if (null? opt-args) 0
                      (let ((start (car opt-args)))
                        (set! opt-args (cdr opt-args))
                        start)))
           (end (if (null? opt-args) str-len
                    (car opt-args))))
      (let loop ((i start))
        (and (<= i end)
             (or (pregexp-match-positions-aux
                   pat str str-len start end i)
                 (loop (+ i 1))))))))

(define +pregexp-cache-max-entries+ 256)
(define +pregexp-cache-max-pattern-len+ 256)
(define __pregexp-cache-mx (make-mutex 'pregexp-cache))
(define __pregexp-cache-cell (vector (make-hash-table-string)))

(define (%pregexp-make-entry pat)
  (vector pat (pregexp-has-backref? pat) (pregexp-anchored-bos? pat)))

(define (%pregexp-compile-cached s)
  (if (> (string-length s) +pregexp-cache-max-pattern-len+)
    (%pregexp-make-entry (pregexp s))
    (let* ((snap (__cow-cell-load __pregexp-cache-cell))
           (hit (hash-get snap s)))
      (or hit
          ;; Compile outside the mutex so invalid patterns fail closed without
          ;; blocking writers or entering the published CoW table.
          (let ((entry (%pregexp-make-entry (pregexp s))))
            (with-lock __pregexp-cache-mx
              (lambda ()
                (let* ((cur (__cow-cell-load __pregexp-cache-cell))
                       (again (hash-get cur s)))
                  (or again
                      (let ((next-tab (make-hash-table-string)))
                        (when (< (hash-length cur) +pregexp-cache-max-entries+)
                          (hash-for-each
                            (lambda (k v) (hash-put! next-tab k v))
                            cur))
                        (hash-put! next-tab (string-copy s) entry)
                        (__cow-cell-store! __pregexp-cache-cell next-tab)
                        entry))))))))))

;; vyzo: opt-lambda and range checking so that fixnum arithmetic and unchecked
;;       string-refs  can be used
(define pregexp-match-positions
  (lambda (pat str (start #f) (end #f))
    (let* ((cached (and (string? pat) (%pregexp-compile-cached pat)))
           (pat (cond (cached (vector-ref cached 0))
                      ((pair? pat) pat)
                      (else (pregexp-error 'pregexp-match-positions
                                           'pattern-must-be-compiled-or-string-regexp
                                           pat))))
           (str-len (string-length str))
           (start
            (if start
              (if (fixnum? start)
                (if (<= 0 start str-len)
                  start
                  (raise-bad-argument 'pregexp "start index: out of range" start))
                (raise-bad-argument 'pregexp "non-negative fixnum or #f" start))
              0))
           (end
            (if end
              (if (fixnum? end)
                (if (<= 0 end str-len) end
                    (raise-bad-argument 'pregexp "end index: out of range" end))
                (raise-bad-argument 'pregexp "fixnum" end))
              str-len))
           (backrefs (pregexp-make-backref-list pat))
           (has-backref? (if cached (vector-ref cached 1) (pregexp-has-backref? pat)))
           (anchored? (if cached (vector-ref cached 2) (pregexp-anchored-bos? pat))))
      (if anchored?
        (and (<= start end)
             (pregexp-match-positions-aux-fast
               pat str str-len start end start backrefs has-backref?))
        (let loop ((i start))
          (and (<= i end)
               (or (pregexp-match-positions-aux-fast
                     pat str str-len start end i backrefs has-backref?)
                   (loop (+ i 1)))))))))

(define pregexp-match
  (lambda (pat str (start #f) (end #f))
    (let ((ix-prs (pregexp-match-positions pat str start end)))
      (and ix-prs
           (map
             (lambda (ix-pr)
               (and ix-pr
                    (substring str (car ix-pr) (cdr ix-pr))))
             ix-prs)))))

(define pregexp-split
  (lambda (pat str)
    ;split str into substrings, using pat as delimiter
    (let ((pat (if (string? pat) (pregexp pat) pat))
          (n (string-length str)))
      (let loop ((i 0) (r '()) (picked-up-one-undelimited-char? #f))
        (cond ((>= i n) (pregexp-reverse! r))
              ((pregexp-match-positions pat str i n)
               =>
               (lambda (y)
                 (let ((jk (car y)))
                   (let ((j (car jk)) (k (cdr jk)))
                     ;(printf "j = ~a; k = ~a; i = ~a~n" j k i)
                     (cond ((= j k)
                            (if (>= j n)
                                (pregexp-reverse!
                                  (if (< i n) (cons (substring str i n) r) r))
                                (loop (+ k 1)
                                      (cons (substring str i (+ j 1)) r) #t)))
                           ((and (= j i) picked-up-one-undelimited-char?)
                            (loop k r #f))
                           (else
                             ;(printf "producing ~s~n" (substring str i j))
                             (loop k (cons (substring str i j) r) #f)))))))
              (else (loop n (cons (substring str i n) r) #f)))))))

(define pregexp-replace
  (lambda (pat str ins)
    (let* ((n (string-length str))
           (pp (pregexp-match-positions pat str 0 n)))
      (if (not pp) str
          (let ((ins-len (string-length ins))
                (m-i (caar pp))
                (m-n (cdar pp)))
            (string-append
              (substring str 0 m-i)
              (pregexp-replace-aux str ins ins-len pp)
              (substring str m-n n)))))))

(define pregexp-match-positions-from
  (lambda (pat str n from)
    (let ((backrefs (pregexp-make-backref-list pat))
          (has-backref? (pregexp-has-backref? pat)))
      (if (pregexp-anchored-bos? pat)
        (and (= from 0)
             (<= 0 n)
             (pregexp-match-positions-aux-fast pat str n 0 n 0 backrefs has-backref?))
        (let loop ((pos from))
          (and (<= pos n)
               (or (pregexp-match-positions-aux-fast pat str n 0 n pos backrefs has-backref?)
                   (loop (+ pos 1)))))))))

(define pregexp-replace*
  (lambda (pat str ins)
    ;return str with every occurrence of pat replaced by ins in O(N) time
    (let ((pat (cond ((string? pat) (vector-ref (%pregexp-compile-cached pat) 0))
                     ((pair? pat) pat)
                     (else (pregexp-error 'pregexp-replace*
                                          'pattern-must-be-compiled-or-string-regexp
                                          pat))))
          (n (string-length str))
          (ins-len (string-length ins)))
      (let loop ((i 0) (chunks '()) (tlen 0) (matched? #f) (allow-empty-at-end? #t))
        (if (or (> i n) (and (= i n) (not allow-empty-at-end?)))
            (if (not matched?) str (pregexp-join-reverse chunks tlen))
            (let ((pp (pregexp-match-positions-from pat str n i)))
              (if (not pp)
                  (if (not matched?)
                      str
                      (let ((rem (- n i)))
                        (if (> rem 0)
                            (pregexp-join-reverse (cons (substring str i n) chunks) (+ tlen rem))
                            (pregexp-join-reverse chunks tlen))))
                  (let* ((m-i (caar pp))
                         (m-n (cdar pp))
                         (prefix-len (- m-i i))
                         (chunks (if (> prefix-len 0)
                                     (cons (substring str i m-i) chunks)
                                     chunks))
                         (tlen (+ tlen prefix-len))
                         (rep (pregexp-replace-aux str ins ins-len pp))
                         (rep-len (string-length rep))
                         (chunks (if (> rep-len 0) (cons rep chunks) chunks))
                         (tlen (+ tlen rep-len)))
                    (if (= m-i m-n)
                        ;; Zero-length match: advance past 1 char so we never loop infinitely
                        (if (< m-n n)
                            (loop (+ m-n 1)
                                  (cons (substring str m-n (+ m-n 1)) chunks)
                                  (+ tlen 1)
                                  #t
                                  #t)
                            (pregexp-join-reverse chunks tlen))
                        (loop m-n chunks tlen #t #f))))))))))

(define (%pregexp-meta-char? c)
  (case c
    ((#\\ #\. #\? #\* #\+ #\| #\^ #\$ #\[ #\] #\{ #\} #\( #\)) #t)
    (else #f)))

(define pregexp-quote
  (lambda (s)
    (let ((n (string-length s)))
      (let count ((i 0) (extra 0))
        (if (< i n)
          (count (+ i 1) (if (%pregexp-meta-char? (string-ref s i)) (+ extra 1) extra))
          (if (= extra 0)
            s
            (let ((out (make-string (+ n extra))))
              (let fill ((i 0) (j 0))
                (if (< i n)
                  (let ((c (string-ref s i)))
                    (if (%pregexp-meta-char? c)
                      (begin
                        (##string-set! out j #\\)
                        (##string-set! out (+ j 1) c)
                        (fill (+ i 1) (+ j 2)))
                      (begin
                        (##string-set! out j c)
                        (fill (+ i 1) (+ j 1)))))
                  out)))))))))


;(trace pregexp-read-pattern pregexp-read-char-list pregexp-read-piece)
;eof
