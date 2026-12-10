;;; -*- Gerbil -*-
;;; © vyzo
;;; format deserializer
(import :std/error
	:std/interface
	:std/io/interface
	:std/io/bio/api
	:std/io/bio/cache
	:std/serde/interface
        :std/serde/deserialize
	:std/iter
	./env
	./ascii
	./ioutil)
(export #t)

(def (reader-environment opt:             (opt : ReaderOpt := (ReaderOpt))
                         allow-class:     (allow-class? : :procedure := (lambda (x) #t))
                         allow-procedure: (allow-procedure? : :procedure := (lambda (x) #f))
                         intern-symbol:   (intern-symbol : :procedure := string->symbol)
                         intern-keyword:  (intern-keyword : :procedure := string->keyword)
                         dag:             (dag?            : :boolean := #f))
  => ReaderEnv
  (ReaderEnv
   ctx: (ReadContext allow-class:     allow-class?
                     allow-procedure: allow-procedure?
                     intern-symbol:   intern-symbol
                     intern-keyword:  intern-keyword
                     dag:             dag?)
   opt: opt
   sharp: __sharp-readtable))

(def (parse (reader : BufferedReader)
            (env    : ReaderEnv)
            (anchor : Anchor))
  (parse-seeded reader env anchor []))

(def (parse-seeded (reader : BufferedReader)
                   (env    : ReaderEnv)
                   (anchor : Anchor)
                   (prefix : :list))
  (let loop ((sk prefix :- :list) (esc? #f :- :boolean))
    (let (next (reader.peek-char-utf8))
      (cond
       ((eof-object? next)
        (cond
         ((null? sk) #!eof)
         (esc? (raise-premature-end-of-input parse))
         (else (parse-symbolic sk env anchor))))
       ((null? sk)
        ;; new token
        (cond
         ;; symbolic escape
         ((eq? next #\|)
          (loop (cons (reader.read-char-utf8) sk) #t))
         ((eq? next #\\)
          (let ((bs (reader.read-char-utf8))
                (escaped (reader.read-char-utf8)))
            (if (eof-object? escaped)
              (raise-premature-end-of-input parse)
              (loop (cons escaped (cons bs sk)) #f))))
         ;; sharp
         ((eq? next #\#)
          (parse-sharp reader env anchor))
         ;; string
         ((eq? next #\")
          (parse-string reader env anchor))
         ;; parenoid
         ((memq next '(#\( #\[ #\{))
          (parse-list reader env anchor))
         ;; stray parenoid end
         ((memq next '(#\) #\] #\}))
          (reader.read-char-utf8)
          (raise-parse-error parse "unexpected delimiter" char: next anchor: anchor))
         ;; quotoid
         ((memq next '(#\' #\` #\,))
          (parse-quote reader env anchor))
         ;; comment
         ((eq? next #\;)
          (reader.read-char-utf8)
          (skip-line-comment reader)
          (loop [] #f))
         ;; whitespace, skip
         ((char-whitespace? next)
          (reader.read-char-utf8)
          (loop sk #f))
         ;; readable?
         ((char-readable? next)
          ;; start a printable char stack
          (loop [(reader.read-char-utf8)] #f))
         (else
          (reader.read-char-utf8)
          (raise-parse-error parse "unreadable character" char: next anchor: anchor))))
       (esc?
        (cond
         ((eq? next #\\)
          (let ((bs (reader.read-char-utf8))
                (escaped (reader.read-char-utf8)))
            (if (eof-object? escaped)
              (raise-premature-end-of-input parse)
              (loop (cons escaped (cons bs sk)) #t))))
         ((eq? next #\|)
          (loop (cons (reader.read-char-utf8) sk) #f))
         (else
          (loop (cons (reader.read-char-utf8) sk) #t))))
       ;; mid-symbol escape
       ((eq? next #\|)
        (loop (cons (reader.read-char-utf8) sk) #t))
       ((eq? next #\\)
        (let ((bs (reader.read-char-utf8))
              (escaped (reader.read-char-utf8)))
          (if (eof-object? escaped)
            (raise-premature-end-of-input parse)
            (loop (cons escaped (cons bs sk)) #f))))
       ;; delimiter
       ((char-symbolic-delimiter? next)
        (parse-symbolic sk env anchor))
       ;; add to the stack
       ((char-readable? next)
        (loop (cons (reader.read-char-utf8) sk) esc?))
       (else
        (parse-symbolic sk env anchor))))))

(def (parse-sharp (reader : BufferedReader)
                  (env : ReaderEnv)
                  (anchor : Anchor))
  ;; eat #
  (reader.read-char-utf8)
  ;; dispatch
  (let (next (reader.peek-char-utf8))
    (if (eof-object? next)
      (raise-premature-end-of-input parse-sharp)
      (let (int (char->integer next))
        (cond
         ((and (fx< int (vector-length env.sharp))
               (##vector-ref env.sharp int))
          => (lambda ((parsef :- :procedure))
               (parsef reader env anchor)))
         (else
          (reader.read-char-utf8)
          (raise-parse-error parse-sharp "unreadable sharp token" char: next anchor: anchor)))))))

(def (parse-string (reader : BufferedReader)
                   (env : ReaderEnv)
                   (anchor : Anchor))
  (reader.read-char-utf8)
  (defrule (sk->string sk)
    (anchor.set! (list->string (reverse! sk))))
  (let loop ((sk [] :- :list))
    (let (next (reader.peek-char-utf8))
      (cond
       ((eof-object? next)
        (raise-premature-end-of-input parse-string))
       ((eq? #\" next)
        (reader.read-char-utf8)
        (sk->string sk))
       ((eq? #\\ next)
        (reader.read-char-utf8)
        (let (next (reader.read-char-utf8))
          (if (eof-object? next)
            (raise-premature-end-of-input parse-string)
            (case next
              ((#\\)
               (loop (cons #\\ sk)))
              ;; hex ascii encoding
              ((#\x)
               (let (char (parse-hex-char reader env anchor 2))
                 (loop (cons char sk))))
              ;; unicode encoding
              ((#\u)
               (let (char (parse-hex-char reader env anchor 4))
                 (loop (cons char sk))))
              (else
               (try-string-escape-char
                next
                (lambda (char)
                  (loop (cons char sk)))
                (lambda () (raise-parse-error parse-string "invalid escape char" char: next anchor: anchor))))))))
       ((char-readable? next)
        (loop (cons (reader.read-char-utf8) sk)))
       (else
        (reader.read-char-utf8)
        (raise-parse-error parse-string "unexpected character" char: next anchor: anchor))))))

(def (parse-hex-char (reader : BufferedReader)
                     (env    : ReaderEnv)
                     (anchor : Anchor)
                     (gits   : :fixnum))
  (let loop ((i 0 :- :fixnum) (int 0))
    (if (fx< i gits)
      (let (b (reader.read-char-utf8))
        (if (eof-object? b)
          (raise-premature-end-of-input parse-hex-char)
          (let* ((x (char->integer b))
                 (x (or (and (fx< x (vector-length __sharp-hex-alphabet))
                             (##vector-ref __sharp-hex-alphabet x))
                        (raise-parse-error parse-hex-char "invalid hex char" char: b anchor: anchor))))
            (loop (fx+ i 1) (fxior (fxshift int 4) (:- x :fixnum))))))
      (if (and (fx>= int #xD800) (fx<= int #xDFFF))
        (raise-parse-error parse-hex-char "invalid unicode surrogate codepoint" codepoint: int anchor: anchor)
        (integer->char int)))))

(def (parse-list (reader : BufferedReader)
                 (env    : ReaderEnv)
                 (anchor : Anchor)
                 (allow-improper? #t : :boolean))
  (let* ((start (reader.read-char-utf8))
         (end
          (case start
            ((#\() #\))
            ((#\[) #\])
            ((#\{) #\})
            (else (BUG parse-list "unexpected delimiter" start))))
         (lst
          (let loop ((lst []))
            (let (next (reader.peek-char-utf8))
              (cond
               ((eof-object? next)
                (raise-premature-end-of-input parse-list))
               ((eq? next end)
                (reader.read-char-utf8)
                (reverse! lst))
               ((char-whitespace? next)
                (reader.read-char-utf8)
                (loop lst))
               ((eq? next #\;)
                (reader.read-char-utf8)
                (skip-line-comment reader)
                (loop lst))
               ((eq? next #\.)
                (reader.read-char-utf8)
                (cond
                 ;; A leading dot followed by a non-delimiter starts a token
                 ;; (e.g. .1, ..., .foo) rather than a dotted pair.
                 ((let (following (reader.peek-char-utf8))
                    (and (char? following)
                         (not (char-whitespace? following))
                         (not (char-symbolic-delimiter? following))
                         (char-readable? following)))
                  (loop (cons (parse-seeded reader env (anchor.temporary) [#\.]) lst)))
                 ((not allow-improper?)
                  (raise-parse-error parse-list "unexpected character; improper list not allowed" char: next anchor: anchor))
                 ((null? lst)
                  (raise-parse-error parse-list "unexpected character; improper tail" char: next anchor: anchor))
                 (else
                  (let loop-tail ((tail? #f) (tail #f))
                    (let (next (reader.peek-char-utf8))
                      (cond
                       ((eof-object? next)
                        (raise-premature-end-of-input parse-list))
                       ((char-whitespace? next)
                        (reader.read-char-utf8)
                        (loop-tail tail? tail))
                       ((eq? next #\;)
                        (reader.read-char-utf8)
                        (skip-line-comment reader)
                        (loop-tail tail? tail))
                       ((char-readable? next)
                        (if tail?
                          (begin
                            (reader.read-char-utf8)
                            (if (eq? next end)
                              (foldl cons tail lst)
                              (raise-parse-error parse-list "unexpected character; expected list delimiter" char: next anchor: anchor)))
                          (let (tail (parse reader env (anchor.temporary)))
                            (loop-tail #t tail))))
                       (else
                        (raise-parse-error parse-list "unexpected character" char: next anchor: anchor))))))))
               (else
                (let (next (parse reader env (anchor.temporary)))
                  (loop (cons next lst))))))))
         (lst
          (case start
            ((#\() lst)
            ((#\[)
             (if env.opt.bracket
               (cons env.opt.bracket lst)
               lst))
            ((#\{)
             (if env.opt.brace
               (cons env.opt.brace lst)
               lst))
            (else
             (BUG parse-list "unexpected delimiter" start)))))
    (anchor.set! lst)))

(def (parse-quote (reader : BufferedReader)
                  (env    : ReaderEnv)
                  (anchor : Anchor))
  (let* ((next (reader.read-char-utf8))
         (splicing? (and (eq? next #\,)
                         (eq? (reader.peek-char-utf8) #\@)
                         (begin (reader.read-char-utf8) #t)))
         (obj  (parse reader env (anchor.temporary)))
         (_    (when (eof-object? obj)
                 (raise-premature-end-of-input parse-quote)))
         (lst
          (case next
            ((#\')
             (if env.opt.quote
               [env.opt.quote obj]
               (raise-parse-error parse-quote "unexpected quote" anchor: anchor)))
            ((#\`)
             (if env.opt.quasiquote
               [env.opt.quasiquote obj]
               (raise-parse-error parse-quote "unexpected quasiquote" anchor: anchor)))
            ((#\,)
             (if splicing?
               (if env.opt.unquote-splicing
                 [env.opt.unquote-splicing obj]
                 (raise-parse-error parse-quote "unexpected unquote-splicing" anchor: anchor))
               (if env.opt.unquote
                 [env.opt.unquote obj]
                 (raise-parse-error parse-quote "unexpected unquote" anchor: anchor))))
            (else
             (BUG parse-quote "unexpected quote character" next)))))
    (anchor.set! lst)))

;; symbol, keyword or number
(def (all-colons? (str :- :string) (len :- :fixnum))
  => :boolean
  (let loop ((i 0 :- :fixnum))
    (if (fx< i len)
      (and (eq? (##string-ref str i) #\:)
           (loop (fx+ i 1)))
      #t)))

(def (parse-symbolic (sk : :list) (env : ReaderEnv) (anchor : Anchor))
  (def (read-hex-digits rest count)
    (let lp ((r rest) (i 0) (val 0))
      (if (fx< i count)
        (if (null? r)
          (raise-parse-error parse-symbolic "truncated hex escape in symbol" anchor: anchor)
          (let* ((c (car r))
                 (code (char->integer c))
                 (d (and (fx< code (vector-length __sharp-hex-alphabet))
                         (##vector-ref __sharp-hex-alphabet code))))
            (unless d
              (raise-parse-error parse-symbolic "invalid hex escape in symbol" char: c anchor: anchor))
            (lp (cdr r) (fx+ i 1) (fxior (fxarithmetic-shift-left val 4) (:- d :fixnum)))))
        (begin
          (when (and (fx>= val #xD800) (fx<= val #xDFFF))
            (raise-parse-error parse-symbolic "invalid unicode surrogate in symbol" codepoint: val anchor: anchor))
          (values (integer->char val) r)))))

  (let ((lst (reverse! sk)))
    (when (null? lst)
      (raise-parse-error parse-symbolic "malformed symbolic sequence" sequence: "" anchor: anchor))
    (let lp ((rest lst) (in-bar? #f) (had-bars? #f) (last-colon? #f) (acc []))
      (cond
       ((null? rest)
        (when in-bar?
          (raise-parse-error parse-symbolic "unterminated escaped symbol"
                             sequence: (list->string lst) anchor: anchor))
        (let* ((str (list->string (reverse! acc)))
               (len (string-length str)))
          (cond
           (had-bars?
            (if last-colon?
              (anchor.set! (env.ctx.intern-keyword (substring str 0 (fx- len 1))))
              (anchor.set! (env.ctx.intern-symbol str))))
           ((and (fx<= len +max-decimal-number-digits+)
                 (string->number str))
            => (lambda (num)
                 (anchor.set! num)))
           ((and (fx> len +max-decimal-number-digits+)
                 (let ((c0 (##string-ref str 0)))
                   (or (char-numeric? c0) (eq? c0 #\+) (eq? c0 #\-) (eq? c0 #\.) (eq? c0 #\#))))
            (raise-parse-error parse-symbolic "numeric literal exceeds digit limit"
                               length: len limit: +max-decimal-number-digits+ anchor: anchor))
           ((and (fx> len 1)
                 last-colon?
                 (not (all-colons? str len)))
            (anchor.set! (env.ctx.intern-keyword (substring str 0 (fx- len 1)))))
           ((and (fx>= len 2)
                 (eq? (##string-ref str 0) #\#)
                 (eq? (##string-ref str 1) #\:))
            (anchor.set! (env.ctx.intern-keyword (substring str 2 len))))
           (else
            (anchor.set! (env.ctx.intern-symbol str))))))
       (in-bar?
        (let ((c (car rest)) (tl (cdr rest)))
          (cond
           ((eq? c #\|)
            (lp tl #f #t #f acc))
           ((eq? c #\\)
            (when (null? tl)
              (raise-parse-error parse-symbolic "dangling backslash in symbol"
                                 sequence: (list->string lst) anchor: anchor))
            (let ((ec (car tl)) (tl2 (cdr tl)))
              (case ec
                ((#\\ #\|)
                 (lp tl2 #t #t #f (cons ec acc)))
                ((#\x)
                 (let-values (((ch rem) (read-hex-digits tl2 2)))
                   (lp rem #t #t #f (cons ch acc))))
                ((#\u)
                 (let-values (((ch rem) (read-hex-digits tl2 4)))
                   (lp rem #t #t #f (cons ch acc))))
                (else
                 (try-string-escape-char
                  ec
                  (lambda (ch) (lp tl2 #t #t #f (cons ch acc)))
                  (lambda () (lp tl2 #t #t #f (cons ec acc))))))))
           (else
            (lp tl #t #t #f (cons c acc))))))
       (else
        (let ((c (car rest)) (tl (cdr rest)))
          (cond
           ((eq? c #\|)
            (lp tl #t #t #f acc))
           ((eq? c #\\)
            (when (null? tl)
              (raise-parse-error parse-symbolic "dangling backslash in symbol"
                                 sequence: (list->string lst) anchor: anchor))
            (lp (cdr tl) #f #t #f (cons (car tl) acc)))
           (else
            (lp tl #f had-bars? (eq? c #\:) (cons c acc))))))))))

(def (skip-line-comment (reader : BufferedReader))
  => :void
  (let loop ()
    (let (next (reader.peek-char-utf8))
      (unless (or (eof-object? next) (eq? next #\newline))
        (reader.read-char-utf8)
        (loop)))))

(def __readable-chars
  (let (rt (make-vector 128 #t))
    ;; 0..31 (#x00..#x1F) are ASCII control characters
    (for (i (in-range 0 #x20))
      (vector-set! rt i #f))
    ;; whitespace is readable
    (for (c (in-list '(#\space #\tab #\newline #\return)))
      (vector-set! rt (char->integer c) #t))
    ;; DEL is not readable
    (vector-set! rt 127 #f)
    rt))

(def (char-readable? (char : :char))
  => :boolean
  (let (int (char->integer char))
    (if (fx< int 128)
      (:- (##vector-ref __readable-chars int) :boolean)
      #t)))

(def __symbolic-delimiter-chars
  (let (rt (make-vector 128 #f))
    (for (c (in-list '(#\" #\( #\) #\[ #\] #\{ #\} #\' #\` #\, #\; #\space #\tab #\newline #\return)))
      (vector-set! rt (char->integer c) #t))
    rt))

(def (char-symbolic-delimiter? (char : :char))
  => :boolean
  (let (int (char->integer char))
    (and (fx< int (##vector-length __symbolic-delimiter-chars))
         (:- (##vector-ref __symbolic-delimiter-chars int)
             :boolean))))

(def (parse-sharp-index (reader : BufferedReader)
                        (env    : ReaderEnv)
                        (anchor : Anchor))
  (let loop ((sk [] :- :list))
    => :t
    (let (next (reader.read-char-utf8))
      (cond
       ((eof-object? next)
        (raise-premature-end-of-input parse-sharp-index))
       ((char-numeric? next)
        (loop (cons next sk)))
       ;; anchor
       ((eq? next #\=)
        (parse-sharp-anchor (sharp-index->fixnum sk) reader env anchor))
       ;; reference
       ((eq? next #\#)
        (parse-sharp-reference (sharp-index->fixnum sk) env anchor))
       (else
        (raise-parse-error parse-sharp-index "unexpected characater" char: next))))))

(def (parse-sharp-reference (index  : :fixnum)
                            (env    : ReaderEnv)
                            (anchor : Anchor))
  (anchor.set! (env.ctx.methods.reference index env.ctx)))

(def (parse-sharp-anchor (index  : :fixnum)
                         (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor))
  (let* ((ranchor (env.ctx.methods.anchor! index env.ctx))
         (val (parse reader env ranchor)))
    (when (eof-object? val)
      (raise-premature-end-of-input parse-sharp-anchor))
    (anchor.set! val)))

(def (sharp-index->fixnum (sk : :list))
  => :fixnum
  (when (null? sk)
    (raise-parse-error sharp-index->fixnum "missing anchor index"))
  (let loop ((rest (reverse sk)) (val 0))
    (match rest
      ([char . rest]
       (let* ((digit (fx- (char->integer char) (@char->int #\0)))
              (next (+ (* val 10) digit)))
         (unless (fixnum? next)
           (raise-parse-error sharp-index->fixnum "anchor index exceeds fixnum range" next))
         (loop rest (:- next :fixnum))))
      (else (:- val :fixnum)))))

(def (parse-sharp-vector (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor))
  (let (lst (parse-list reader env (anchor.temporary) #f))
    (anchor.set! (list->vector lst))))

(def (parse-sharp-values (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor))
  (let (lst (parse-list reader (if env.opt.bracket (@derive-reader-env env (bracket #f)) env) (anchor.temporary) #f))
    (anchor.set! (##list->values lst))))

(def (parse-sharp-box (reader : BufferedReader)
                      (env    : ReaderEnv)
                      (anchor : Anchor))
  (reader.read-char-utf8)
  (let (obj (parse reader env (anchor.temporary)))
    (when (eof-object? obj)
      (raise-premature-end-of-input parse-sharp-box))
    (anchor.set! (box obj))))

(def (parse-sharp-object (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor))
  (let ((lst (parse-list reader (if env.opt.brace (@derive-reader-env env (brace #f)) env) (anchor.temporary) #f)))
    (when (null? lst)
      (raise-parse-error parse-sharp-object "empty object literal" anchor: anchor))
    (let* ((raw-klass  (car lst))
           (klass-name (if (Anchor? raw-klass) (Anchor-resolve! raw-klass env.ctx) raw-klass))
           (klass      (env.ctx.methods.resolve-class! klass-name env.ctx)))
      (using (kons (anchor.cons! klass #f) : ObjectBuilder)
        (let loop ((rest (cdr lst)))
          (match rest
            ([slot val . rest]
             (kons.push! val slot env.ctx)
             (loop rest))
            ([]
             (kons.finish!))
            (else
             (raise-parse-error parse-sharp-object "invalid object body" class: klass rest: rest anchor: anchor))))))))

(def (parse-sharp-table (reader : BufferedReader)
                        (env    : ReaderEnv)
                        (anchor : Anchor))
  (reader.read-char-utf8)
  (let ((next (reader.peek-char-utf8)))
    (cond
     ((eof-object? next)
      (raise-premature-end-of-input parse-sharp-table))
     ((not (eq? next #\{))
      (raise-parse-error parse-sharp-table "expected '{' after #:" char: next anchor: anchor))))
  (let ((lst (parse-list reader (if env.opt.brace (@derive-reader-env env (brace #f)) env) (anchor.temporary) #f)))
    (unless (and (pair? lst) (pair? (cdr lst)) (null? (cddr lst)) (list? (cadr lst)))
      (raise-parse-error parse-sharp-table "invalid hash table literal" body: lst anchor: anchor))
    (let* ((raw-klass  (car lst))
           (klass-name (if (Anchor? raw-klass) (Anchor-resolve! raw-klass env.ctx) raw-klass))
           (klass      (env.ctx.methods.resolve-class! klass-name env.ctx)))
      (using (kons (anchor.cons! klass #f) : ObjectBuilder)
        (let loop ((rest (cadr lst)))
          (match rest
            ([[key . val] . rest]
             (kons.push! val key env.ctx)
             (loop rest))
            ([]
             (kons.finish!))
            (else
             (raise-parse-error parse-sharp-table "invalid hash table body" class: klass rest: rest anchor: anchor))))))))

(def (parse-sharp-true (reader : BufferedReader)
                       (env    : ReaderEnv)
                       (anchor : Anchor))
  (reader.read-char-utf8)
  (let ((next (reader.peek-char-utf8)))
    (unless (or (eof-object? next) (char-symbolic-delimiter? next))
      (raise-parse-error parse-sharp-true "unexpected character after #t" char: next anchor: anchor)))
  (anchor.set! #t))

(def (parse-sharp-false-or-fhvector (reader : BufferedReader)
                                    (env    : ReaderEnv)
                                    (anchor : Anchor))
  (reader.read-char-utf8)
  (let (next (reader.peek-char-utf8))
    (cond
     ((or (eof-object? next)
          (char-symbolic-delimiter? next))
      (anchor.set! #f))
     ((char-numeric? next)
      (reader.put-back (@char->int #\f))
      (parse-sharp-fhvector reader env anchor))
     (else
      (raise-parse-error parse-sharp-false-of-fhvector "unexpected character" char: next anchor: anchor)))))

(defsyntax-case @parse-hvector ()
  ((_ reader env anchor case-clause ...)
   (with-identifiers ((reader.peek-char-utf8 #'reader #'reader ".peek-char-utf8")
                      (anchor.temporary #'anchor #'anchor ".temporary")
                      (anchor.set! #'anchor #'anchor ".set!"))
     #'(let* ((size (parse reader env (anchor.temporary)))
              (list->hvector
               (case size
                 case-clause ...
                 (else
                  (raise-parse-error parse-sharp-hvector "bad hvector size indicator" size: size anchor: anchor))))
              (_
               (let ((delim (reader.peek-char-utf8)))
                 (cond
                  ((eof-object? delim)
                   (raise-premature-end-of-input parse-sharp-hvector))
                  ((not (eq? delim #\())
                   (raise-parse-error parse-sharp-hvector "expected '(' for hvector body" char: delim anchor: anchor)))))
              (body (parse-list reader env (anchor.temporary) #f))
              (obj
               (try (list->hvector body)
                    (catch (e)
                      (raise-parse-error parse-sharp-hvector "bad hvector body" body: body error: e)))))
         (anchor.set! obj)))))

(def (parse-sharp-uhvector (reader : BufferedReader)
                           (env    : ReaderEnv)
                           (anchor : Anchor))
  (reader.read-char-utf8)
  (@parse-hvector reader env anchor
    ((8) list->u8vector)
    ((16) list->u16vector)
    ((32) list->u32vector)
    ((64) list->u64vector)))

(def (parse-sharp-shvector (reader : BufferedReader)
                           (env    : ReaderEnv)
                           (anchor : Anchor))
  (reader.read-char-utf8)
  (@parse-hvector reader env anchor
    ((8) list->s8vector)
    ((16) list->s16vector)
    ((32) list->s32vector)
    ((64) list->s64vector)))

(def (parse-sharp-fhvector (reader : BufferedReader)
                           (env    : ReaderEnv)
                           (anchor : Anchor))
  (reader.read-char-utf8)
  (@parse-hvector reader env anchor
    ((32) list->f32vector)
    ((64) list->f64vector)))

(def (parse-sharp-syntax (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor))
  (let* ((next (reader.read-char-utf8))
         (splicing? (and (eq? next #\,)
                         (eq? (reader.peek-char-utf8) #\@)
                         (begin (reader.read-char-utf8) #t)))
         (obj (parse reader env (anchor.temporary)))
         (_   (when (eof-object? obj)
                (raise-premature-end-of-input parse-sharp-syntax)))
         (lst
          (case next
            ((#\')
             (if env.opt.syntax
               [env.opt.syntax obj]
               (raise-parse-error parse-sharp-syntax "unexpected quote" anchor: anchor)))
            ((#\`)
             (if env.opt.quasisyntax
               [env.opt.quasisyntax obj]
               (raise-parse-error parse-sharp-syntax "unexpected quasiquote" anchor: anchor)))
            ((#\,)
             (if splicing?
               (if env.opt.unsyntax-splicing
                 [env.opt.unsyntax-splicing obj]
                 (raise-parse-error parse-sharp-syntax "unexpected unsyntax-splicing" anchor: anchor))
               (if env.opt.unsyntax
                 [env.opt.unsyntax obj]
                 (raise-parse-error parse-sharp-syntax "unexpected unsyntax" anchor: anchor))))
            (else
             (BUG parse-sharp-syntax "unexpected syntax character" next)))))
    (anchor.set! lst)))

(def (parse-sharp-bang (reader : BufferedReader)
                       (env    : ReaderEnv)
                       (anchor : Anchor))
  (reader.read-char-utf8)
  (let loop ((sk [] :- :list))
    (let (next (reader.peek-char-utf8))
      (cond
       ((eof-object? next)
        (anchor.set! (sharp-bang->special sk)))
       ((or (char-alphabetic? next)
            (char-numeric? next))
        (reader.read-char-utf8)
        (loop (cons next sk)))
       ((char-symbolic-delimiter? next)
        (anchor.set! (sharp-bang->special sk)))
       (else
        (reader.read-char-utf8)
        (raise-parse-error parse-sharp-bang "unexpected character" char: next anchor: anchor))))))

(extern namespace: #f
  macro-unused-obj
  macro-deleted-obj
  macro-absent-obj)

(def (sharp-bang->special (sk : :list))
  => :special
  (let (str (list->string (reverse! sk)))
    (case str
      (("void")     #!void)
      (("eof")      #!eof)
      (("unbound")  #!unbound)
      (("unbound2") #!unbound2)
      (("unused")   (macro-unused-obj))
      (("deleted")  (macro-deleted-obj))
      (("absent")   (macro-absent-obj))
      (("key")      #!key)
      (("rest")     #!rest)
      (("optional") #!optional)
      (else
       (raise-parse-error parse-sharp-bang "unknown special object" name: str)))))

(def (parse-sharp-comment (reader : BufferedReader)
                          (env    : ReaderEnv)
                          (anchor : Anchor))
  (reader.read-char-utf8)
  ;; skip one
  (let ((skipped (parse reader env (anchor.temporary))))
    (when (eof-object? skipped)
      (raise-premature-end-of-input parse-sharp-comment)))
  ;; recur to read next object
  (parse reader env anchor))

(defrule (@sharp-alphabet (char int) ...)
  (let (rt (make-vector 128 #f))
    (vector-set! rt (@char->int char) int) ...
    rt))

(def __sharp-binary-alphabet
  (@sharp-alphabet (#\0 0) (#\1 1)))

(def __sharp-octal-alphabet
  (@sharp-alphabet (#\0 0) (#\1 1) (#\2 2) (#\3 3) (#\4 4) (#\5 5) (#\6 6) (#\7 7)))

(def __sharp-hex-alphabet
  (@sharp-alphabet (#\0 0) (#\1 1) (#\2 2) (#\3 3) (#\4 4) (#\5 5) (#\6 6) (#\7 7) (#\8 8) (#\9 9) (#\a 10) (#\A 10) (#\b 11) (#\B 11) (#\c 12) (#\C 12) (#\d 13) (#\D 13) (#\e 14) (#\E 14) (#\f 15) (#\F 15)))

(def +max-sharp-integer-bits+ 1048576) ;; 1 Mbit safe default bound
(def +max-decimal-number-digits+ 315653) ;; ceil(1048576 * log10(2))

;; Combine a list of LSB-first fixed-width integer chunks in O(N log N) via pairwise doubling.
(def (merge-sharp-chunks (chunks-lsb : :list) (chunk-bits : :fixnum))
  (cond
   ((null? chunks-lsb) 0)
   ((null? (cdr chunks-lsb)) (car chunks-lsb))
   (else
    (let pass ((lst chunks-lsb) (w chunk-bits))
      (if (null? (cdr lst))
        (car lst)
        (let pair-up ((rest lst) (acc []))
          (cond
           ((null? rest)
            (pass (reverse! acc) (fxarithmetic-shift-left w 1)))
           ((null? (cdr rest))
            (pass (reverse! (cons (car rest) acc)) (fxarithmetic-shift-left w 1)))
           (else
            (let* ((lo (car rest))
                   (hi (cadr rest))
                   (merged (if (eqv? hi 0)
                             lo
                             (bitwise-ior (arithmetic-shift hi w) lo))))
              (pair-up (cddr rest) (cons merged acc)))))))))))

(defsyntax-case @parse-sharp-integer ()
  ((_ reader env anchor alphabet shift)
   (with-identifiers ((reader.read-char-utf8
                       #'reader #'reader ".read-char-utf8")
                      (reader.peek-char-utf8
                       #'reader #'reader ".peek-char-utf8")
                      (anchor.set!
                       #'anchor #'anchor ".set!"))
     #'(begin
         (reader.read-char-utf8)
         (let* ((first (reader.peek-char-utf8))
                (neg? (cond
                       ((eq? first #\-) (reader.read-char-utf8) #t)
                       ((eq? first #\+) (reader.read-char-utf8) #f)
                       (else #f))))
           ;; Accumulate 24-bit fixnum chunks (divisible by shifts 1, 3, and 4; fits 32-bit fixnums).
           (let loop ((chunks []) (cur 0) (cbits 0) (total-bits 0) (has-digit? #f))
             (let (next (reader.peek-char-utf8))
               (cond
                ((or (eof-object? next) (char-symbolic-delimiter? next))
                 (if has-digit?
                   (let* ((hi (merge-sharp-chunks chunks 24))
                          (val (cond
                                ((fx= cbits 0) hi)
                                ((eqv? hi 0) cur)
                                (else (bitwise-ior (arithmetic-shift hi cbits) cur)))))
                     (anchor.set! (if neg? (- val) val)))
                   (raise-parse-error parse-sharp-integer "missing integer digits" anchor: anchor)))
                ((char-readable? next)
                 (reader.read-char-utf8)
                 (let (int (char->integer next))
                   (cond
                    ((and (fx< int (vector-length alphabet))
                          (##vector-ref alphabet int))
                     => (lambda (nval)
                          (let ((new-total (fx+ total-bits shift)))
                            (when (fx> new-total +max-sharp-integer-bits+)
                              (raise-parse-error parse-sharp-integer "integer literal exceeds bit limit"
                                                 bits: new-total limit: +max-sharp-integer-bits+ anchor: anchor))
                            (let ((ncur (fxior (fxarithmetic-shift-left cur shift) (:- nval :fixnum)))
                                  (nbits (fx+ cbits shift)))
                              (if (fx= nbits 24)
                                (loop (cons ncur chunks) 0 0 new-total #t)
                                (loop chunks ncur nbits new-total #t))))))
                    (else
                     (raise-parse-error parse-sharp-integer "unexpected character" char: next anchor: anchor)))))
                (else
                 (reader.read-char-utf8)
                 (raise-parse-error parse-sharp-integer "unexpected character" char: next anchor: anchor))))))))))

(def (parse-sharp-char (reader : BufferedReader)
                       (env    : ReaderEnv)
                       (anchor : Anchor))
  (reader.read-char-utf8)
  (let ((first (reader.read-char-utf8)))
    (when (eof-object? first)
      (raise-premature-end-of-input parse-sharp-char))
    (let loop ((sk [first]))
      (let ((next (reader.peek-char-utf8)))
        (if (or (eof-object? next) (char-symbolic-delimiter? next))
          (if (null? (cdr sk))
            (anchor.set! first)
            (let ((name (list->string (reverse! sk))))
              (cond
               ((and (fx>= (string-length name) 2) (eq? (string-ref name 0) #\x))
                (let ((n (string->number (substring name 1 (string-length name)) 16)))
                  (if (and (fixnum? n) (fx>= n 0) (fx<= n #x10FFFF)
                           (not (and (fx>= n #xD800) (fx<= n #xDFFF))))
                    (anchor.set! (integer->char n))
                    (raise-parse-error parse-sharp-char "invalid hex character literal" name: name anchor: anchor))))
               (else
                (let ((ch (case name
                            (("null" "nul" "NUL") #\x00)
                            (("alarm" "BEL") #\alarm)
                            (("backspace" "BS") #\backspace)
                            (("tab" "HT") #\tab)
                            (("newline" "LF") #\newline)
                            (("vtab" "VT") #\vtab)
                            (("page" "FF") #\page)
                            (("return" "CR") #\return)
                            (("escape" "ESC") #\x1b)
                            (("space" "SPACE") #\space)
                            (("delete" "DEL") #\x7f)
                            (else #f))))
                  (if ch
                    (anchor.set! ch)
                    (raise-parse-error parse-sharp-char "unknown character name" name: name anchor: anchor)))))))
          (begin
            (reader.read-char-utf8)
            (loop (cons next sk))))))))

(def (parse-sharp-binary (reader : BufferedReader)
                         (env    : ReaderEnv)
                         (anchor : Anchor))
  (@parse-sharp-integer reader env anchor __sharp-binary-alphabet 1))

(def (parse-sharp-octal (reader : BufferedReader)
                        (env    : ReaderEnv)
                        (anchor : Anchor))
  (@parse-sharp-integer reader env anchor __sharp-octal-alphabet 3))

(def (parse-sharp-hex (reader : BufferedReader)
                      (env    : ReaderEnv)
                      (anchor : Anchor))
  (@parse-sharp-integer reader env anchor __sharp-hex-alphabet 4))

(def __sharp-readtable
  (let (rt (make-vector 128 #f))
    (for (i (in-range 48 58))
      (vector-set! rt i parse-sharp-index))
    (vector-set! rt (@char->int #\() parse-sharp-vector)
    (vector-set! rt (@char->int #\[) parse-sharp-values)
    (vector-set! rt (@char->int #\{) parse-sharp-object)
    (vector-set! rt (@char->int #\&) parse-sharp-box)
    (vector-set! rt (@char->int #\:) parse-sharp-table)
    (vector-set! rt (@char->int #\t) parse-sharp-true)
    (vector-set! rt (@char->int #\f) parse-sharp-false-or-fhvector)
    (vector-set! rt (@char->int #\u) parse-sharp-uhvector)
    (vector-set! rt (@char->int #\s) parse-sharp-shvector)
    (vector-set! rt (@char->int #\\) parse-sharp-char)
    (for (c (in-list '(#\' #\` #\,)))
      (vector-set! rt (char->integer c) parse-sharp-syntax))
    (vector-set! rt (@char->int #\!) parse-sharp-bang)
    (vector-set! rt (@char->int #\;) parse-sharp-comment)
    (vector-set! rt (@char->int #\b) parse-sharp-binary)
    (vector-set! rt (@char->int #\o) parse-sharp-octal)
    (vector-set! rt (@char->int #\x) parse-sharp-hex)
    rt))
