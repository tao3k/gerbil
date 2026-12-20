;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil datum syntax, shared by programs and the expander.
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export __*readtable* make-scheme-readtable)
(import "gambit")

(declare (not safe))

;; Both delimiters group like parentheses unless a language supplies a
;; leading symbol. Keep the Gambit readtable macros inside the runtime.
(def (make-scheme-readtable (brackets #f) (braces #f))
  (let (rt (##make-standard-readtable))
    (macro-readtable-bracket-handler-set! rt brackets)
    (macro-readtable-brace-handler-set! rt braces)
    rt))

(def (__make-readtable)
  (let (rt (make-scheme-readtable '@list '@method))
    (macro-readtable-write-extended-read-macros?-set! rt #t)
    (##readtable-char-sharp-handler-set! rt #\! __read-sharp-bang)
    (##readtable-char-sharp-handler-set! rt #\" __read-sharp-template)
    (##readtable-char-sharp-handler-set! rt #\$ __read-sharp-template)
    rt))

(def (__readtable-bracket-keyword-set! rt kw)
  (macro-readtable-bracket-handler-set! rt kw)
  rt)

(def (__read-sharp-bang re next start-pos)
  (if (eq? start-pos 0)
    (let* ((line (##read-line (macro-readenv-port re) #\newline #f (##greatest-fixnum)))
           (script-line (substring line 1 (string-length line))))
      (macro-readenv-script-line-set! re script-line)
      (##script-marker))
    (##read-sharp-bang re next start-pos)))
;; Templates: #"text ${datum} text" and #$tag"text ${datum} text"
;;  => (@template #f (text ...) datum ...) and (@template tag (text ...) datum ...)
;; There is always one text more than there are data. The escapes are those of strings, and \$
;; for a $, so \${ is a literal ${.
(def (__read-sharp-template re next start-pos)
  (def port (macro-readenv-port re))
  (def rt (macro-readenv-readtable re))
  (def (fail kind . args)
    (apply ##raise-datum-parsing-exception kind re args))
  ;; the position of what is read next, for its source location
  (def (wrap-at pos x)
    (macro-readenv-filepos-set! re pos)
    (macro-readenv-wrap re x))
  (def (read-next)
    (let (c (read-char port))
      (if (eof-object? c)
        (begin (fail 'incomplete-form-eof-reached) #!eof)
        c)))

  (def (code->char n)
    (if (or (fx> n #x10ffff) (and (fx>= n #xd800) (fx<= n #xdfff)))
      (begin (fail 'character-out-of-range) #\nul)
      (integer->char n)))
  (def (digit c radix)
    (and (char? c)
         (let (n (cond
                  ((and (char>=? c #\0) (char<=? c #\9)) (fx- (char->integer c) 48))
                  ((and (char>=? c #\a) (char<=? c #\f)) (fx- (char->integer c) 87))
                  ((and (char>=? c #\A) (char<=? c #\F)) (fx- (char->integer c) 55))
                  (else radix)))
           (and (fx< n radix) n))))
  ;; at most `count` digits, and at least one
  (def (read-number radix count n)
    (let loop ((i 0) (n n))
      (let (d (and (fx< i count) (digit (peek-char port) radix)))
        (if d
          (begin (read-char port)
                 (loop (fx1+ i) (if (fx> n #x10ffff) n (fx+ (fx* n radix) d))))
          (values i n)))))
  ;; \xHH; in an R7RS readtable, and \xHH otherwise
  (def (read-hex-semicolon)
    (let ((values count n) (read-number 16 (##greatest-fixnum) 0))
      (cond
       ((fx= count 0) (fail 'invalid-hex-escape) #\nul)
       ((not (macro-readtable-r7rs-compatible-read? rt)) (code->char n))
       ((eqv? (peek-char port) #\;) (read-char port) (code->char n))
       (else (fail 'invalid-hex-escape) #\nul))))
  (def (read-hex count)
    (let ((values i n) (read-number 16 count 0))
      (if (fx= i count)
        (code->char n)
        (begin (fail 'invalid-hex-escape) #\nul))))
  ;; #f for a line that continues
  (def (read-escape)
    (let (c (read-next))
      (cond
       ((not (char? c)) #\nul)
       ((digit c 8)
        => (lambda (d) (let ((values _ n) (read-number 8 (if (fx< d 4) 2 1) d))
                         (code->char n))))
       ((eqv? c #\x) (read-hex-semicolon))
       ((eqv? c #\u) (read-hex 4))
       ((eqv? c #\U) (read-hex 8))
       ((eqv? c #\$) #\$)
       ((eqv? c #\newline)
        ;; and the blanks at the start of the next line
        (let skip ()
          (let (c (peek-char port))
            (when (and (char? c) (char-whitespace? c) (not (eqv? c #\newline)))
              (read-char port)
              (skip))))
        #f)
       ((assq c (macro-readtable-escaped-char-table rt)) => cdr)
       (else (fail 'invalid-escaped-character c) #\nul))))

  ;; what is between ${ and }
  (def (read-datum)
    (let (pos (##readenv-current-filepos re))
      (macro-readenv-filepos-set! re pos)
      (let (datum (##read-datum-or-label re))
        (macro-readenv-filepos-set! re (##readenv-current-filepos re))
        (unless (and (eq? (##read-datum-or-label-or-none re) (##none-marker))
                     (eqv? (peek-char port) #\}))
          (fail 'invalid-token))
        (read-char port)
        datum)))

  ;; the texts and the data, up to the closing "
  (def (read-parts)
    (let loop ((pos (##readenv-current-filepos re)) (chars []) (texts []) (data []))
      (def (text) (wrap-at pos (list->string (reverse chars))))
      (let (c (read-next))
        (cond
         ((or (eof-object? c) (eqv? c #\"))
          (values (reverse (cons (text) texts)) (reverse data)))
         ((eqv? c #\\)
          (let (c (read-escape))
            (loop pos (if (char? c) (cons c chars) chars) texts data)))
         ((and (eqv? c #\$) (eqv? (peek-char port) #\{))
          (read-char port)
          (let* ((texts (cons (text) texts))
                 (datum (read-datum)))
            (loop (##readenv-current-filepos re) [] texts (cons datum data))))
         (else
          (loop pos (cons c chars) texts data))))))

  (def old-pos (macro-readenv-filepos re))
  ;; #" has no tag, and #$ is followed by one
  (let* ((tagged? (eqv? (read-char port) #\$))
         (tag (if tagged?
                (begin
                  (macro-readenv-filepos-set! re (##readenv-current-filepos re))
                  (##read-datum-or-label re))
                (wrap-at start-pos #f))))
    (macro-readenv-filepos-set! re start-pos)
    (if (or (not tagged?) (eqv? (read-char port) #\"))
      (let ((values texts data) (read-parts))
        (def (wrap x) (wrap-at start-pos x))
        (wrap (cons* (wrap '@template) tag (wrap texts) data)))
      (begin
        (fail 'invalid-token)
        (macro-readenv-filepos-set! re old-pos)
        (##read-datum-or-label-or-none-or-dot re)))))
(##readtable-setup-for-language-set! void)

(def __*readtable*
  (__make-readtable))
