;;; -*- Gerbil -*-
;;; (C) vyzo
;;; std parser for lexeme regular expressions

(import ../base
        ./rlang
        ./lexer
        ./defparser
        (only-in :gerbil/core/expander datum->syntax))
(export parse-rx current-rx-syntax-context)

(def (simplify e)
  (match e
    (['@cat e] e)
    (['@alt e] e)
    (else e)))

(def current-rx-syntax-context
  (make-parameter #f))

(def (wrap-identifier-e lst loc)
  (let (sym (string->symbol (list->string lst)))
    (cond
     ((current-rx-syntax-context)
      => (lambda (stx)
           (datum->syntax stx sym (location->source-location loc))))
     (else sym))))

(def (apply-suffix e suffix)
  (let (op (unwrap-ast suffix))
    (if op [op e] e)))

(defparser parse-rx
  lexer: lex-chars
  (RX (@cat (@maybe (Alt $1)) $$)
      => (let ((e (unwrap-ast $1))) (or e '@eps)))
  (Alt (@cat (Seq $1) (@rep* (@cat (@eq #\|) (Seq $2))))
       => (simplify ['@alt $1 $2 ...]))
  (Seq (@rep+ (Term $1))
       => (simplify ['@cat $1 ...]))
  (Term (@cat (Atom $1) (@maybe (SuffixOp $2)))
        => (apply-suffix $1 $2))
  (SuffixOp
   (@eq #\*)
   => '@rep*
   (@eq #\+)
   => '@rep+
   (@eq #\?)
   => '@maybe)
  (Atom
   (@cat (@eq #\() (Alt $1) (@eq #\)))
   => $1
   (@cat (@eq #\{) (@rep+ (IdentifierChar $1)) (@eq #\}))
   => (wrap-identifier-e $1 @loc)
   (EscapedChar $1)
   => ['@char $1]
   NegSet
   CharSet
   (@eq #\.)
   => '@dot
   SpecialChar
   !
   (Char $1)
   => ['@char $1])
  (EscapedChar
   (@cat (@eq #\\) (Char $1))
   => (escape-char $1))
  (CharSet
   (@cat (@eq #\[) (@eq #\-) (@rep* (CharRange $1)) (@eq #\]))
   => ['@charset ['quote (apply append [#\-] (map unwrap-ast $1))]]
   (@cat (@eq #\[) (@rep+ (CharRange $1)) (@eq #\]))
   => ['@charset ['quote (apply append (map unwrap-ast $1))]])
  (NegSet
   (@cat (@eq #\[) (@eq #\^) (@eq #\-) (@rep* (CharRange $1)) (@eq #\]))
   => ['@negset ['quote (apply append [#\-] (map unwrap-ast $1))]]
   (@cat (@eq #\[) (@eq #\^) (@rep+ (CharRange $1)) (@eq #\]))
   => ['@negset ['quote (apply append (map unwrap-ast $1))]])
  (CharRange
   (@cat (CharRangeChar $1) (@eq #\-) (CharRangeChar $2))
   => (make-char-range (unwrap-ast $1) (unwrap-ast $2) @loc)
   (CharRangeChar $1)
   => [(unwrap-ast $1)])
  (CharRangeChar
   (@eq #\]) !                      ; cut, we hit the end of the range
   (@eq #\-)
   => (raise-parse-error parse-rx "Illegal character range" @@)
   EscapedChar
   Char)
  (IdentifierChar
   (@eq #\}) !                      ; cut, we hit the end of macro name
   SeparatorChar
   => (raise-parse-error parse-rx "Illegal identifier character" @@)
   Char)
  (SpecialChar
   (@eq #\*)
   (@eq #\+)
   (@eq #\?)
   (@eq #\.)
   SeparatorChar)
  (SeparatorChar
   (@eq #\()
   (@eq #\))
   (@eq #\|)
   (@eq #\{)
   (@eq #\}))
  (Char %))

(def (escape-char char)
  (case char
    ((#\n) #\newline)
    ((#\r) #\return)
    ((#\t) #\tab)
    (else char)))

(def (make-char-range char-start char-end loc)
  (let ((start (char->integer char-start))
        (end (char->integer char-end)))
    (if (fx<= start end)
      (let lp ((k start) (chars []))
        (cond
         ((fx> k end)
          (reverse chars))
         ((and (fx>= k #xD800) (fx<= k #xDFFF))
          (lp #xE000 chars))
         (else
          (lp (fx1+ k) (cons (integer->char k) chars)))))
      (raise-parse-error parse-rx "Illegal character range"
                         (make-token 'CharRange [char-start char-end] loc)))))
