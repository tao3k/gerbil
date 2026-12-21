;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the lexical grammar of ECMAScript: from characters to tokens
;;;
;;; The quotes are from ECMA-262, 17th edition, June 2026: ECMAScript® 2026 Language
;;; Specification, https://262.ecma-international.org/17.0/. There, `::` is for the
;;; lexical grammar, with characters as its terminals, and `:` for the syntactic grammar,
;;; with tokens. Here both are parsers: those of this module for characters, and those
;;; of grammar.ss for the tokens that come from here.
;;;
;;; 12 Lexical Grammar: “There are several situations where the identification of lexical
;;; input elements is sensitive to the syntactic grammar context that is consuming the
;;; input elements. This requires multiple goal symbols for the lexical grammar.”
;;;
;;; So there isn't a list of tokens, but a Stream that reads the next one when the
;;; parser gets there, with the goal InputElementDiv. Where the syntactic grammar wants a
;;; regular expression or the rest of a template, it reads the token again with that goal.
(import :std/instance
        (only-in :std/list/list append-map)
        (only-in :std/text/parser/base location location-xoff)
        :std/text/parsec
        (only-in :std/text/parsec/stream input-peek input-advance input-xoff)
        ./unicode)
(export Token Token? Token-type Token-terminal Token-value Token-raw
        Token-start Token-end Token-newline? Token-previous-end
        open-javascript
        read-again
        <RegularExpressionLiteral>
        <TemplateSubstitutionTail>
        id-start-char?
        id-part-char?)

;; `type` is name, private, punctuator, number, string, template, regexp or eof.
;;
;; `terminal` is the symbol for this token as a terminal of the syntactic grammar: a
;; punctuator, a name, or which of the four parts of a template it is. It's #f for what
;; has no such symbol, and also for a name with an escape sequence. 5.1.5: “All
;; terminal symbol code points specified in this way are to be understood as the appropriate
;; Unicode code points [...]. A code point in a terminal symbol cannot be expressed by a
;; `\` |UnicodeEscapeSequence|.”
;;
;; `value` and `raw` are as in the node for this token; see ast.ss. `cursor` is the input at
;; the start of the token. `newline?` is whether there's a LineTerminator before it, and
;; `previous-end` is the end of the token before it.
(defstruct Token (type terminal value raw
                  start end cursor newline? previous-end))

(def (token type terminal value (raw #f))
  => Token
  (make-Token type terminal value raw #f #f #f #f #f))

(defmethod {describe Token}
  (lambda (self)
    (using (self :- Token)
      (case self.type
        ((eof) "the end of the input")
        ((template) "a template")
        (else
         (string-append "`" (or self.raw (symbol->string self.value)) "`"))))))

;;; 12.2 White Space, 12.3 Line Terminators

;; LineTerminator ::
;;   <LF>
;;   <CR>
;;   <LS>
;;   <PS>
(def (line-terminator? (c : :char))
  => :boolean
  (or (eqv? c #\newline) (eqv? c #\return)
      (eqv? c #\x2028) (eqv? c #\x2029)))

(def (not-line-terminator? (c : :char))
  => :boolean
  (not (line-terminator? c)))

;; WhiteSpace ::
;;   <TAB>
;;   <VT>
;;   <FF>
;;   <ZWNBSP>
;;   <USP>      any code point in general category “Space_Separator”
(def (white-space? (c : :char))
  => :boolean
  (let (n (char->integer c))
    (if (fx< n 128)
      (or (fx= n 32) (fx= n 9) (fx= n 11) (fx= n 12))
      (or (fx= n #xa0) (fx= n #xfeff) (fx= n #x1680) (fx<= #x2000 n #x200a)
          (fx= n #x202f) (fx= n #x205f) (fx= n #x3000)))))

(def (blank? (c : :char))
  => :boolean
  (or (white-space? c) (line-terminator? c)))

(def (has-line-terminator? (str : :string))
  => :boolean
  (let loop ((i 0))
    (and (fx< i (string-length str))
         (or (line-terminator? (string-ref str i))
             (loop (fx1+ i))))))

;;; 12.4 Comments
;;;
;;; “Comments behave like white space and are discarded except that, if a
;;; |MultiLineComment| contains a line terminator code point, then the entire comment is
;;; considered to be a |LineTerminator| for purposes of parsing by the syntactic grammar.”

;; These have as their value whether there was a LineTerminator.
(def-parsec-bnf
  ;; SingleLineComment ::
  ;;   `//` SingleLineCommentChars?
  <SingleLineComment> ::=
    (.try (.string "//"))
    <SingleLineCommentChars>

  ;; SingleLineCommentChar ::
  ;;   SourceCharacter but not LineTerminator
  <SingleLineCommentChars> ::=
    (.take-while not-line-terminator?)
    (.return #f)

  ;; MultiLineComment ::
  ;;   `/*` MultiLineCommentChars? `*/`
  <MultiLineComment> ::=
    (.try (.string "/*"))
    (multi-line-comment-chars #f)

  (multi-line-comment-chars newline?) ::=
    chars <- (.take-while (lambda (c) (not (eqv? c #\*))))
    (.or (.char #\*) (.throw "unterminated comment"))
    (let (newline? (or newline? (has-line-terminator? chars)))
      (.or (.>> (.char #\/) (.return newline?))
           (multi-line-comment-chars newline?)))

  ;; B.1.1 HTML-like Comments, “not allowed when parsing source text using the goal symbol
  ;; |Module|”. The state of the user in this grammar is whether that's the goal.
  ;;
  ;; SingleLineHTMLOpenComment ::
  ;;   `<!--` SingleLineCommentChars?
  ;; SingleLineHTMLCloseComment ::
  ;;   LineTerminatorSequence HTMLCloseComment
  ;; HTMLCloseComment ::
  ;;   WhiteSpaceSequence? SingleLineDelimitedCommentSequence? `-->` SingleLineCommentChars?
  (html-like-comment newline?) ::=
    module? <- (.user)
    (if module?
      (.zero)
      (.or (.try (.string "<!--"))
           (if newline? (.try (.string "-->")) (.zero))))
    <SingleLineCommentChars>

  ;; Skips everything that isn't a token. `newline?` is whether there was a
  ;; LineTerminator already.
  (skip-trivia newline?) ::=
    c <- (.peek-token)
    (cond
     ((eof-object? c)
      (.return newline?))
     ((blank? c)
      (do-parsec
        str <- (.take-while blank?)
        (skip-trivia (or newline? (has-line-terminator? str)))))
     ((memv c '(#\/ #\< #\-))
      (.or (do-parsec
             comment-newline? <- (.choice <SingleLineComment>
                                          <MultiLineComment>
                                          (html-like-comment newline?))
             (skip-trivia (or newline? comment-newline?)))
           (.return newline?)))
     (else
      (.return newline?)))

  ;; 12.5 Hashbang Comments: “Hashbang Comments are location-sensitive”, and only at the
  ;; start of a Script or Module
  ;;
  ;; HashbangComment ::
  ;;   `#!` SingleLineCommentChars?
  <HashbangComment> ::=
    (.try (.string "#!"))
    <SingleLineCommentChars>)

;;; 12.7 Names and Keywords

(def (hex-digit? (c : :char))
  => :boolean
  (or (char<=? #\0 c #\9) (char<=? #\a c #\f) (char<=? #\A c #\F)))

(def (hex->integer (str : :string))
  => :fixnum
  (:- (string->number str 16) :fixnum))

(def (chars->string (c : :char) (chars : :list))
  => :string
  (list->string [c . chars]))

(def-parsec-bnf
  ;; UnicodeEscapeSequence ::
  ;;   `u` Hex4Digits
  ;;   `u{` CodePoint `}`
  ;; The value is the number of the code point. Without the `u`
  <AfterU> ::=
    (.or (.between (.char #\{) (.char #\}) <CodePoint>)
         (hex-digits 4))

  ;; CodePoint ::
  ;;   HexDigits[~Sep] but only if the MV of HexDigits ≤ 0x10FFFF
  <CodePoint> ::=
    digits <- (.take-while1 hex-digit?)
    (let (n (string->number digits 16))
      (if (<= n #x10ffff) (.return n) (.zero)))

  (hex-digits n) ::=
    digits <- (.count n (.satisfy hex-digit?))
    (.return (hex->integer (list->string digits)))

  ;; IdentifierStart ::                    IdentifierPart ::
  ;;   IdentifierStartChar                   IdentifierPartChar
  ;;   `\` UnicodeEscapeSequence             `\` UnicodeEscapeSequence
  (identifier-char valid?) ::=
    (.or (.satisfy valid?)
         (do-parsec
           (.char #\\)
           n <- (.or (.try (.>> (.char #\u) <AfterU>))
                     (.throw "invalid escape sequence in a name"))
           ;; “It is a Syntax Error if the IdentifierCodePoint of |UnicodeEscapeSequence|
           ;; is not some Unicode code point matched by the |IdentifierStartChar| lexical
           ;; grammar production.” And the same for IdentifierPartChar.
           (if (and (not (surrogate? n)) (valid? (integer->char n)))
             (.return (integer->char n))
             (.throw "an escape sequence for what can't be in a name"))))

  ;; IdentifierName ::
  ;;   IdentifierStart
  ;;   IdentifierName IdentifierPart
  ;;
  ;; the name, and whether it has escapes
  <IdentifierName> ::=
    cursor <- (.input)
    start <- (identifier-char id-start-char?)
    (let (c (input-peek cursor))
      (do-parsec
        chars <- (.take-while id-part-char?)
        more <- (.many (identifier-char id-part-char?))
        (.return
         (cons (string->symbol (string-append (string start) chars (list->string more)))
               (or (eqv? c #\\) (pair? more))))))

  <NameToken> ::=
    name <- <IdentifierName>
    (with ([name . escaped?] name)
      (.return (token 'name (and (not escaped?) name) name)))

  ;; PrivateIdentifier ::
  ;;   `#` IdentifierName
  <PrivateIdentifier> ::=
    (.char #\#)
    name <- <IdentifierName>
    (.return (token 'private #f (car name) (string-append "#" (symbol->string (car name))))))

(def (surrogate? (n : :fixnum))
  => :boolean
  (fx<= #xd800 n #xdfff))

;;; 12.8 Punctuators
;;;
;;; 12: “repeatedly taking the longest possible sequence of code points as the next input
;;; element”

;; OtherPunctuator :: one of                      DivPunctuator ::
;;   `{` `(` `)` `[` `]`                            `/`
;;   `.` `...` `;` `,`                              `/=`
;;   `<` `>` `<=` `>=`
;;   `==` `!=` `===` `!==`                        RightBracePunctuator ::
;;   `+` `-` `*` `%` `**`                           `}`
;;   `++` `--`
;;   `<<` `>>` `>>>`
;;   `&` `|` `^`
;;   `!` `~`
;;   `&&` `||` `??`
;;   `?` `:`
;;   `=` `+=` `-=` `*=` `%=` `**=` `<<=` `>>=` `>>>=` `&=` `|=` `^=`
;;   `&&=` `||=` `??=`
;;   `=>`
(def punctuators
  '("{" "(" ")" "[" "]" "}"
    "." ";" ","
    "<" ">" "<=" ">="
    "==" "!=" "===" "!=="
    "+" "-" "*" "%" "**"
    "++" "--"
    "<<" ">>" ">>>"
    "&" "|" "^"
    "!" "~"
    "&&" "||" "??"
    "?" ":"
    "=" "+=" "-=" "*=" "%=" "**=" "<<=" ">>=" ">>>=" "&=" "|=" "^="
    "&&=" "||=" "??="
    "=>"
    "/" "/="))

;; From a punctuator to those with one more character, as ((char . symbol) ...). It can be
;; like this because all of these, without the last character, are another one, or empty.
(def longer-punctuators
  (let (table (make-hash-table-eq))
    (for-each
      (lambda (str)
        (let* ((last (fx1- (string-length str)))
               (shorter (string->symbol (substring str 0 last))))
          (hash-update! table shorter
                        (cut cons (cons (string-ref str last) (string->symbol str)) <>)
                        [])))
      punctuators)
    table))

(def-parsec-bnf
  ;; `symbol` is what is there already
  (longest-punctuator symbol) ::=
    c <- (.peek-token)
    (cond
     ((assv c (hash-ref longer-punctuators symbol []))
      => (lambda (next)
           (.>> (.any-token) (longest-punctuator (cdr next)))))
     ((eq? symbol '||)
      (.zero))
     (else
      (.return symbol)))

  ;; Punctuator ::
  ;;   OptionalChainingPunctuator
  ;;   OtherPunctuator
  ;; OptionalChainingPunctuator ::
  ;;   `?.` [lookahead ∉ DecimalDigit]
  <Punctuator> ::=
    c <- (.peek-token)
    symbol <- (case c
                ((#\?)
                 (.or (.try (.>> (.string "?.")
                                 (.>> (.not (.digit)) (.return '?.))))
                      (longest-punctuator '||)))
                ((#\.)
                 (.or (.try (.>> (.string "...") (.return '...)))
                      (longest-punctuator '||)))
                (else
                 (longest-punctuator '||)))
    (.return (token 'punctuator symbol symbol)))

;;; 12.9.3 Numeric Literals

(def (digit-of radix)
  (lambda (c)
    (or (eqv? c #\_)
        (let (n (char->integer (char-downcase c)))
          (cond
           ((fx<= 48 n 57)  (fx< (fx- n 48) radix))
           ((fx<= 97 n 102) (fx= radix 16))
           (else #f))))))

(def decimal-digit? (digit-of 10))
(def (real-digit? (c : :char))
  => :boolean
  (char<=? #\0 c #\9))

;; The digits without separators, or #f if a separator isn't between two digits.
(def (remove-separators (str : :string))
  (if (string-index str #\_)
    (let loop ((chars (string->list str)) (digit? #f) (digits []))
      (match chars
        ([] (and digit? (list->string (reverse digits))))
        ([#\_ . rest] (and digit? (loop rest #f digits)))
        ([c . rest] (loop rest #t [c . digits]))))
    str))

(def-parsec-bnf
  ;; DecimalDigits[Sep] ::
  ;;   DecimalDigit
  ;;   DecimalDigits[?Sep] DecimalDigit
  ;;   [+Sep] DecimalDigits[+Sep] NumericLiteralSeparator DecimalDigit
  ;; and the same for the others
  (digits digit?) ::=
    str <- (.take-while1 digit?)
    (let (str (remove-separators str))
      (if str
        (.return str)
        (.throw "a numeric separator is only allowed between two digits")))

  ;; BigIntLiteralSuffix ::
  ;;   `n`
  ;; A BigInt is exact, and a Number is a flonum
  (number-or-bigint n) ::=
    (.or (.>> (.char #\n) (.return n))
         (.return (exact->inexact n)))

  ;; NonDecimalIntegerLiteral[Sep] ::
  ;;   BinaryIntegerLiteral[?Sep]         `0b` or `0B` and BinaryDigits[?Sep]
  ;;   OctalIntegerLiteral[?Sep]          `0o` or `0O` and OctalDigits[?Sep]
  ;;   HexIntegerLiteral[?Sep]            `0x` or `0X` and HexDigits[?Sep]
  <NonDecimalIntegerLiteral> ::=
    (.char #\0)
    c <- (.one-of "xXoObB")
    (let (radix (case c ((#\x #\X) 16) ((#\o #\O) 8) (else 2)))
      (do-parsec
        str <- (digits (digit-of radix))
        (number-or-bigint (string->number str radix))))

  ;; LegacyOctalIntegerLiteral ::
  ;;   `0` OctalDigit
  ;;   LegacyOctalIntegerLiteral OctalDigit
  <LegacyOctalIntegerLiteral> ::=
    (.char #\0)
    str <- (.take-while1 real-digit?)
    ;; with an 8 or 9 it's a NonOctalDecimalIntegerLiteral
    (let (n (string->number str 8))
      (if n (.return (exact->inexact n)) (.zero)))

  ;; DecimalIntegerLiteral ::
  ;;   `0`
  ;;   NonZeroDigit
  ;;   NonZeroDigit NumericLiteralSeparator? DecimalDigits[+Sep]
  ;;   NonOctalDecimalIntegerLiteral
  <DecimalIntegerLiteral> ::=
    (.or (.>> (.look-ahead (.char #\0)) (.take-while1 real-digit?))
         (digits decimal-digit?))

  ;; ExponentPart[Sep] ::
  ;;   ExponentIndicator SignedInteger[?Sep]
  <ExponentPart> ::=
    (.one-of "eE")
    sign <- (.option #\+ (.one-of "+-"))
    str <- (digits decimal-digit?)
    (.return (string-append (string sign) str))

  ;; DecimalLiteral ::
  ;;   DecimalIntegerLiteral `.` DecimalDigits[+Sep]? ExponentPart[+Sep]?
  ;;   `.` DecimalDigits[+Sep] ExponentPart[+Sep]?
  ;;   DecimalIntegerLiteral ExponentPart[+Sep]?
  ;; DecimalBigIntegerLiteral ::
  ;;   `0` BigIntLiteralSuffix
  ;;   NonZeroDigit DecimalDigits[+Sep]? BigIntLiteralSuffix
  ;;   NonZeroDigit NumericLiteralSeparator DecimalDigits[+Sep] BigIntLiteralSuffix
  <DecimalLiteral> ::=
    int <- (.option #f <DecimalIntegerLiteral>)
    fraction <- (.option #f (.>> (.char #\.)
                                 (if int
                                   (.option "0" (digits decimal-digit?))
                                   (digits decimal-digit?))))
    exponent <- (.option #f <ExponentPart>)
    (if (and int (not fraction) (not exponent)
             (or (equal? int "0")
                 (not (eqv? (string-ref int 0) #\0))))
      (number-or-bigint (string->number int))
      (.return
       (string->number
        (string-append "#i" (or int "0") "." (or fraction "0") "e" (or exponent "0")))))

  ;; NumericLiteral ::
  ;;   DecimalLiteral
  ;;   DecimalBigIntegerLiteral
  ;;   NonDecimalIntegerLiteral[+Sep]
  ;;   NonDecimalIntegerLiteral[+Sep] BigIntLiteralSuffix
  ;;   LegacyOctalIntegerLiteral
  <NumericLiteral> ::=
    cursor <- (.input)
    value <- (.choice (.try <NonDecimalIntegerLiteral>)
                      (.try <LegacyOctalIntegerLiteral>)
                      <DecimalLiteral>)
    ;; “The |SourceCharacter| immediately following a |NumericLiteral| must not be an
    ;; |IdentifierStart| or |DecimalDigit|.”
    next <- (.peek-token)
    (if (and (char? next)
             (or (id-start-char? next) (real-digit? next) (eqv? next #\\)))
      (.throw "a number can't be followed by a letter or digit")
      (.return #f))
    raw <- (source-from cursor)
    (.return (token 'number #f value raw))

  ;; the source text from `start`, which is an older input, to here
  (source-from start) ::=
    end <- (.input)
    (.return (source-text start end)))

(def (source-text start end)
  => :string
  (let (end (input-xoff end))
    (let loop ((input start) (chars []))
      => :string
      (if (fx< (input-xoff input) end)
        (loop (input-advance input) [(input-peek input) . chars])
        (list->string (reverse chars))))))

;;; 12.9.4 String Literals
;;;
;;; The value of a string is put together from pieces: a string, or the number of a code
;;; point or of half a surrogate pair.

;; A string, or a vector of UTF-16 code units if there's half a pair.
(def (pieces->value (pieces : :list))
  (let loop ((pieces pieces) (strs []))
    (match pieces
      ([] (string-concatenate-reverse strs))
      (["" . rest] (loop rest strs))
      ([(? string? str) . rest] (loop rest [str . strs]))
      ([high "" . rest] (loop [high . rest] strs))
      ([high low . rest]
       (cond
        ((not (surrogate? high))
         (loop (cdr pieces) [(string (integer->char high)) . strs]))
        ((and (fixnum? low) (fx<= #xd800 high #xdbff) (fx<= #xdc00 low #xdfff))
         (loop rest
               [(string (integer->char
                         (fx+ #x10000 (fx* (fx- high #xd800) #x400) (fx- low #xdc00))))
                . strs]))
        (else
         (pieces->code-units (append (reverse strs) pieces)))))
      ([n]
       (if (surrogate? n)
         (pieces->code-units (append (reverse strs) pieces))
         (loop [] [(string (integer->char n)) . strs]))))))

(def (string-concatenate-reverse (strs : :list))
  => :string
  (match strs
    ([] "")
    ([str] (:- str :string))
    ;; not with `apply`, as there can be any number of them
    (else
     (:- (call-with-output-string
          (lambda (port)
            (for-each (cut write-string <> port) (reverse strs))))
         :string))))

(def (pieces->code-units (pieces : :list))
  => :vector
  (def (units n)
    (if (fx< n #x10000)
      [n]
      (let (n (fx- n #x10000))
        [(fx+ #xd800 (fxquotient n #x400)) (fx+ #xdc00 (fxremainder n #x400))])))
  (list->vector
   (append-map (lambda (piece)
                 (if (string? piece)
                   (append-map (lambda (c) (units (char->integer c))) (string->list piece))
                   (units piece)))
               pieces)))

(def (octal-digit? (c : :char))
  => :boolean
  (char<=? #\0 c #\7))

(def-parsec-bnf
  ;; LineContinuation ::
  ;;   `\` LineTerminatorSequence
  ;; EscapeSequence ::                     and for a template:
  ;;   CharacterEscapeSequence             TemplateEscapeSequence ::
  ;;   `0` [lookahead ∉ DecimalDigit]        CharacterEscapeSequence
  ;;   LegacyOctalEscapeSequence             `0` [lookahead ∉ DecimalDigit]
  ;;   NonOctalDecimalEscapeSequence         HexEscapeSequence
  ;;   HexEscapeSequence                     UnicodeEscapeSequence
  ;;   UnicodeEscapeSequence
  ;;
  ;; This is after the `\`, and the value is a piece
  (escape-sequence template?) ::=
    c <- (.any-token)
    (case c
      ;; SingleEscapeCharacter :: one of
      ;;   `'` `"` `\` `b` `f` `n` `r` `t` `v`
      ((#\n) (.return "\n"))
      ((#\t) (.return "\t"))
      ((#\r) (.return "\r"))
      ((#\b) (.return "\b"))
      ((#\f) (.return "\f"))
      ((#\v) (.return "\v"))
      ((#\x) (hex-digits 2))
      ((#\u) <AfterU>)
      ((#\return) (.>> (.optional (.newline)) (.return "")))
      ((#\newline #\x2028 #\x2029) (.return ""))
      ((#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)
       (cond
        ((not template?)
         (legacy-octal-escape-sequence c))
        ((eqv? c #\0)
         (.>> (.not (.digit)) (.return 0)))
        (else
         (.zero))))
      ;; NonEscapeCharacter ::
      ;;   SourceCharacter but not one of EscapeCharacter or LineTerminator
      (else (.return (string c))))

  ;; LegacyOctalEscapeSequence ::
  ;;   `0` [lookahead ∈ { `8`, `9` }]
  ;;   NonZeroOctalDigit [lookahead ∉ OctalDigit]
  ;;   ZeroToThree OctalDigit [lookahead ∉ OctalDigit]
  ;;   FourToSeven OctalDigit
  ;;   ZeroToThree OctalDigit OctalDigit
  ;; NonOctalDecimalEscapeSequence :: one of
  ;;   `8` `9`
  (legacy-octal-escape-sequence c) ::=
    (if (char<=? c #\7)
      (do-parsec
        d <- (.option #f (.satisfy octal-digit?))
        e <- (if (and d (char<=? c #\3))
               (.option #f (.satisfy octal-digit?))
               (.return #f))
        (.return
         (string->number (list->string (filter identity [c d e])) 8)))
      (.return (string c)))

  ;; StringLiteral ::
  ;;   `"` DoubleStringCharacters? `"`
  ;;   `'` SingleStringCharacters? `'`
  <StringLiteral> ::=
    cursor <- (.input)
    quotation-mark <- (.any-token)
    pieces <- (string-characters quotation-mark [])
    raw <- (source-from cursor)
    (.return (token 'string #f (pieces->value (reverse pieces)) raw))

  ;; DoubleStringCharacter ::
  ;;   SourceCharacter but not one of `"` or `\` or LineTerminator
  ;;   <LS>
  ;;   <PS>
  ;;   `\` EscapeSequence
  ;;   LineContinuation
  (string-characters quotation-mark pieces) ::=
    str <- (.take-while (lambda (c)
                          (not (or (eqv? c quotation-mark) (eqv? c #\\)
                                   (eqv? c #\newline) (eqv? c #\return)))))
    c <- (.option #f (.any-token))
    (cond
     ((eqv? c quotation-mark)
      (.return [str . pieces]))
     ((eqv? c #\\)
      (do-parsec
        piece <- (.or (.try (escape-sequence #f))
                      (.throw "invalid escape sequence"))
        (string-characters quotation-mark [piece str . pieces])))
     (else
      (.throw "unterminated string"))))

;;; 12.9.5 Regular Expression Literals

(def-parsec-bnf
  ;; RegularExpressionLiteral ::
  ;;   `/` RegularExpressionBody `/` RegularExpressionFlags
  ;; RegularExpressionFlags ::
  ;;   [empty]
  ;;   RegularExpressionFlags IdentifierPartChar
  <RegularExpressionLiteral> ::=
    (.char #\/)
    cursor <- (.input)
    (.skip-many <RegularExpressionChar>)
    body <- (source-from cursor)
    (.or (.char #\/) (.throw "unterminated regular expression"))
    flags <- (.take-while id-part-char?)
    (.return (token 'regexp #f body flags))

  ;; RegularExpressionChar ::
  ;;   RegularExpressionNonTerminator but not one of `\` or `/` or `[`
  ;;   RegularExpressionBackslashSequence
  ;;   RegularExpressionClass
  ;; RegularExpressionBackslashSequence ::
  ;;   `\` RegularExpressionNonTerminator
  ;; RegularExpressionNonTerminator ::
  ;;   SourceCharacter but not LineTerminator
  <RegularExpressionChar> ::=
    (.choice <RegularExpressionClass>
             <RegularExpressionBackslashSequence>
             (.satisfy (lambda (c) (and (not (eqv? c #\/)) (not-line-terminator? c)))))

  <RegularExpressionBackslashSequence> ::=
    (.char #\\)
    (.or (.satisfy not-line-terminator?)
         (.throw "unterminated regular expression"))

  ;; RegularExpressionClass ::
  ;;   `[` RegularExpressionClassChars `]`
  ;; RegularExpressionClassChar ::
  ;;   RegularExpressionNonTerminator but not one of `]` or `\`
  ;;   RegularExpressionBackslashSequence
  <RegularExpressionClass> ::=
    (.char #\[)
    (.skip-many
     (.or <RegularExpressionBackslashSequence>
          (.satisfy (lambda (c) (and (not (eqv? c #\])) (not-line-terminator? c))))))
    (.or (.char #\])
         (.throw "unterminated regular expression")))

;;; 12.9.6 Template Literal Lexical Components

(def-parsec-bnf
  ;; Template ::
  ;;   NoSubstitutionTemplate     ``` TemplateCharacters? ```
  ;;   TemplateHead               ``` TemplateCharacters? `${`
  <Template> ::=
    (.char #\`)
    (template-characters [] [] 'NoSubstitutionTemplate 'TemplateHead)

  ;; TemplateSubstitutionTail ::
  ;;   TemplateMiddle             `}` TemplateCharacters? `${`
  ;;   TemplateTail               `}` TemplateCharacters? ```
  <TemplateSubstitutionTail> ::=
    (.char #\})
    (template-characters [] [] 'TemplateTail 'TemplateMiddle)

  ;; TemplateCharacter ::
  ;;   `$` [lookahead != `{`]
  ;;   `\` TemplateEscapeSequence
  ;;   `\` NotEscapeSequence
  ;;   LineContinuation
  ;;   LineTerminatorSequence
  ;;   SourceCharacter but not one of ``` or `\` or `$` or LineTerminator
  ;;
  ;; `pieces` is for the value, the TV, or #f after a NotEscapeSequence. `raw` is a list of
  ;; strings for the TRV. “<CR><LF> and <CR> LineTerminatorSequences are normalized to
  ;; <LF> for both TV and TRV.”
  (template-characters pieces raw tail head) ::=
    str <- (.take-while (lambda (c) (not (memv c '(#\` #\\ #\$ #\return)))))
    cursor <- (.input)
    c <- (.option #f (.any-token))
    (let ((pieces (and pieces [str . pieces]))
          (raw [str . raw]))
      (def (finish terminal)
        (token 'template terminal
               (and pieces (pieces->value (reverse pieces)))
               (string-concatenate-reverse raw)))
      (case c
        ((#\`)
         (.return (finish tail)))
        ((#\$)
         (.or (.>> (.char #\{) (.return (finish head)))
              (template-characters (and pieces ["$" . pieces]) ["$" . raw] tail head)))
        ((#\return)
         (do-parsec
           (.optional (.newline))
           (template-characters (and pieces ["\n" . pieces]) ["\n" . raw] tail head)))
        ((#\\)
         (do-parsec
           piece <- (.choice (.try (escape-sequence #t))
                             (.>> (.any-token) (.return #f))
                             (.throw "unterminated template"))
           text <- (source-from cursor)
           (template-characters (and pieces piece [piece . pieces])
                                [(normalize-newlines text) . raw]
                                tail head)))
        (else
         (.throw "unterminated template")))))

;; the text of an escape sequence, where a <CR> can only be after the `\`
(def (normalize-newlines (str : :string))
  => :string
  (if (eqv? (string-ref str 1) #\return) "\\\n" str))

;;; 12.6 Tokens

(def-parsec-bnf
  ;; CommonToken ::
  ;;   IdentifierName
  ;;   PrivateIdentifier
  ;;   Punctuator
  ;;   NumericLiteral
  ;;   StringLiteral
  ;;   Template
  <CommonToken> ::=
    cursor <- (.input)
    (let (c (input-peek cursor))
      (cond
       ((eof-object? c)
        (.return (token 'eof #f #f)))
       ((or (id-start-char? c) (eqv? c #\\))
        <NameToken>)
       ((real-digit? c)
        <NumericLiteral>)
       (else
        (case c
          ((#\.)
           (if (let (next (input-peek (input-advance cursor)))
                 (and (char? next) (real-digit? next)))
             <NumericLiteral>
             <Punctuator>))
          ((#\" #\') <StringLiteral>)
          ((#\`)     <Template>)
          ((#\#)     <PrivateIdentifier>)
          (else
           (.or <Punctuator>
                (.throw "this character can't be here")))))))

  ;; InputElementDiv ::
  ;;   WhiteSpace
  ;;   LineTerminator
  ;;   Comment
  ;;   CommonToken
  ;;   DivPunctuator
  ;;   RightBracePunctuator
  (input-element previous-end first?) ::=
    (if first? (.optional <HashbangComment>) (.return #f))
    newline? <- (skip-trivia first?)
    cursor <- (.input)
    start <- (.location)
    tok <- <CommonToken>
    end <- (.location)
    (.return
     (using (tok : Token)
       (set! tok.start start)
       (set! tok.end end)
       (set! tok.cursor cursor)
       (set! tok.newline? newline?)
       (set! tok.previous-end (or previous-end start))
       tok)))

;;; the tokens as the input of a parser

;; `token` is the one here, and `cursor` is the input after it. `next` is the
;; token-input after this one, or #f if the parser hasn't been there yet.
(defstruct token-input (token cursor module? next)
  final: #t)

(instance Stream (self token-input)
  ((peek)     self.token)
  ((advance)  (Stream (advance self)))
  ((xoff)     (: (location-xoff (Token-start self.token)) :fixnum))
  ((location) (: (Token-start self.token) location)))

;; At the end, this is the same token again.
(def (advance (self : token-input))
  => token-input
  (:- (or self.next
          (let (next (if (eq? (Token-type self.token) 'eof)
                       self
                       (read-token self.cursor (Token-end self.token) self.module?)))
            (set! self.next next)
            next))
      token-input))

(def (read-token cursor previous-end module? (first? #f))
  => token-input
  (let ((values tok rest)
        (parse/rest (input-element previous-end first?) cursor user: module?))
    (make-token-input tok rest module? #f)))

;; The tokens of `input`, for the parsers of grammar.ss. That's a string, an input port, or
;; the rest of an input. `module?` is whether the goal is Module.
(def (open-javascript input (module? #f))
  => token-input
  (read-token input #f module? #t))

;; Reads the token `tok` again, with the parser of another goal. The value is the input from
;; there.
(def (read-again (tok : Token) goal module?)
  => token-input
  (let ((values new rest) (parse/rest goal tok.cursor))
    (using (new :- Token)
      (set! new.start tok.start)
      (set! new.cursor tok.cursor)
      (set! new.newline? tok.newline?)
      (set! new.previous-end tok.previous-end)
      ;; where the rest starts is the end of the token
      (set! new.end (parse end-location rest))
      (make-token-input new rest module? #f))))

(def-parsec end-location
  (.location))
