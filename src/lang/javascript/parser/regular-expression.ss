;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the grammar of ECMAScript regular expressions, only to see if one is valid
;;;
;;; The quotes are from ECMA-262, 17th edition: 22.2.1 Patterns, and B.1.2 Regular
;;; Expressions Patterns, with what is also allowed without [UnicodeMode]. “These changes
;;; introduce ambiguities that are broken by the ordering of grammar productions and by
;;; contextual information. When parsing using the following grammar, each alternative is
;;; considered only if previous production alternatives do not match.”
(import :std/error
        :std/text/parsec
        ./unicode)
(export regular-expression-error)

;; What is wrong with a RegularExpressionLiteral, or #f if it's valid.
(def (regular-expression-error (body : :string) (flags : :string))
  (def (flag? c) (and (string-index flags c) #t))
  (def (wrong-with named-groups?)
    (try
     (let (groups (parse <Pattern> body
                         user: (make-mode (or (flag? #\u) (flag? #\v)) (flag? #\v)
                                          named-groups? (count-groups body))))
       (unresolved-reference groups))
     (catch (ParsecError? e) (Error-message e))))
  (cond
   ((not (valid-flags? flags))
    "the flags of this regular expression aren't valid")
   ;; B.1.2.9: without `u` or `v`, [NamedCaptureGroups] is only there if there's a GroupName
   (else
    (wrong-with (or (flag? #\u) (flag? #\v) (has-group-name? body))))))

;; 22.2.3.3: “If _F_ contains any code unit other than *"d"*, *"g"*, *"i"*, *"m"*, *"s"*, *"u"*,
;; *"v"*, or *"y"*, or if _F_ contains any code unit more than once, throw a *SyntaxError*
;; exception.” And with both `u` and `v`.
(def (valid-flags? (flags : :string))
  => :boolean
  (let loop ((chars (string->list flags)) (seen []))
    => :boolean
    (match chars
      ([] (not (and (memv #\u seen) (memv #\v seen))))
      ([c . rest]
       (and (string-index "dgimsuvy" c)
            (not (memv c seen))
            (loop rest [c . seen]))))))

;; `unicode?`, `sets?` and `names?` are [UnicodeMode, UnicodeSetsMode, NamedCaptureGroups].
;; `groups` is CountLeftCapturingParensWithin the whole Pattern.
(defstruct mode (unicode? sets? names? groups)
  final: #t)

;; calls `f` with the index of each `(` that isn't escaped or in a class
(def (for-each-paren (f : :procedure) (body : :string))
  (def len (string-length body))
  (let loop ((i 0) (class? #f))
    (when (fx< i len)
      (case (string-ref body i)
        ((#\\) (loop (fx+ i 2) class?))
        ((#\[) (loop (fx1+ i) #t))
        ((#\]) (loop (fx1+ i) #f))
        ((#\() (unless class? (f i)) (loop (fx1+ i) class?))
        (else  (loop (fx1+ i) class?))))))

(def (char-at (str : :string) (i : :fixnum))
  (and (fx< i (string-length str)) (string-ref str i)))

(def (group-name-at? (body : :string) (i : :fixnum))
  => :boolean
  (and (eqv? (char-at body (fx+ i 1)) #\?)
       (eqv? (char-at body (fx+ i 2)) #\<)
       (not (memv (char-at body (fx+ i 3)) '(#\= #\!)))))

(def (count-groups (body : :string))
  => :fixnum
  (def n 0)
  (for-each-paren (lambda (i)
                    (when (or (not (eqv? (char-at body (fx1+ i)) #\?))
                              (group-name-at? body i))
                      (set! n (fx1+ n))))
                  body)
  (: n :fixnum))

(def (has-group-name? (body : :string))
  => :boolean
  (def found? #f)
  (for-each-paren (lambda (i) (when (group-name-at? body i) (set! found? #t))) body)
  (: found? :boolean))

;;; The value of these is the groups in it: `names` is a list of the GroupSpecifiers, and
;;; `references` of those after a `\k`. Or #f, if there are none.
(defstruct groups (names references)
  final: #t)

(def (merge-groups a b)
  (cond
   ((not a) b)
   ((not b) a)
   (else
    (make-groups (append (groups-names a) (groups-names b))
                 (append (groups-references a) (groups-references b))))))

;; “AtomEscape :: `k` GroupName. It is a Syntax Error if GroupSpecifiersThatMatch(|GroupName|) is
;; empty.”
(def (unresolved-reference groups)
  (and groups
       (let (missing (find (lambda (name) (not (member name (groups-names groups))))
                           (groups-references groups)))
         (and missing (string-append "there is no group named " missing)))))

(def (same-name? a b)
  (and a b (ormap (lambda (name) (member name (groups-names b))) (groups-names a))))

(def (hex-digit? (c : :char))
  => :boolean
  (or (char<=? #\0 c #\9) (char<=? #\a c #\f) (char<=? #\A c #\F)))

(def (letter? (c : :char))
  => :boolean
  (or (char<=? #\a c #\z) (char<=? #\A c #\Z)))

(def-parsec (hex4 low high)
  digits <- (.count 4 (.satisfy hex-digit?))
  (let (n (string->number (list->string digits) 16))
    (if (and (fixnum? n) (fx<= low n high)) (.return n) (.zero))))

;; `p`, if this mode is there
(def-parsec (if-mode mode? p)
  mode <- (.user)
  (if (mode? mode) p (.zero)))

(def-parsec-bnf
  ;; Pattern[UnicodeMode, UnicodeSetsMode, NamedCaptureGroups] ::
  ;;   Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups]
  <Pattern> ::=
    groups <- <Disjunction>
    (.or (.eof) (.throw "there is a `)` too many"))
    (.return groups)

  ;; Disjunction[UnicodeMode, UnicodeSetsMode, NamedCaptureGroups] ::
  ;;   Alternative[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups]
  ;;   Alternative[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `|` Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups]
  <Disjunction> ::=
    alternatives <- (.sep-by1 <Alternative> (.char #\|))
    (.return (foldl merge-groups #f alternatives))

  ;; Alternative[UnicodeMode, UnicodeSetsMode, NamedCaptureGroups] ::
  ;;   [empty]
  ;;   Alternative[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] Term[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups]
  ;;
  ;; “It is a Syntax Error if |Pattern| contains two distinct |GroupSpecifier|s _x_ and _y_ such that
  ;; the CapturingGroupName of _x_ is the CapturingGroupName of _y_ and such that
  ;; MightBothParticipate(_x_, _y_) is *true*.” That's when they aren't in two alternatives of
  ;; one Disjunction.
  <Alternative> ::=
    terms <- (.many <Term>)
    (let loop ((terms terms) (groups #f))
      (cond
       ((null? terms) (.return groups))
       ((same-name? groups (car terms)) (.throw "there are two groups with the same name"))
       (else (loop (cdr terms) (merge-groups groups (car terms))))))

  ;; Term[UnicodeMode, UnicodeSetsMode, NamedCaptureGroups] ::
  ;;   [+UnicodeMode] Assertion[+UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups]
  ;;   [+UnicodeMode] Atom[+UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] Quantifier
  ;;   [+UnicodeMode] Atom[+UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups]
  ;;   [~UnicodeMode] QuantifiableAssertion[?NamedCaptureGroups] Quantifier
  ;;   [~UnicodeMode] Assertion[~UnicodeMode, ~UnicodeSetsMode, ?NamedCaptureGroups]
  ;;   [~UnicodeMode] ExtendedAtom[?NamedCaptureGroups] Quantifier
  ;;   [~UnicodeMode] ExtendedAtom[?NamedCaptureGroups]
  <Term> ::=
    (.choice
     <Assertion>
     (do-parsec
       groups <- <Atom>
       (.optional <Quantifier>)
       (.return groups)))

  ;; Assertion[UnicodeMode, UnicodeSetsMode, NamedCaptureGroups] ::
  ;;   `^`
  ;;   `$`
  ;;   `\b`
  ;;   `\B`
  ;;   [+UnicodeMode] `(?=` Disjunction[+UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   [+UnicodeMode] `(?!` Disjunction[+UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   [~UnicodeMode] QuantifiableAssertion[?NamedCaptureGroups]
  ;;   `(?<=` Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   `(?<!` Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;; QuantifiableAssertion[NamedCaptureGroups] ::
  ;;   `(?=` Disjunction[~UnicodeMode, ~UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   `(?!` Disjunction[~UnicodeMode, ~UnicodeSetsMode, ?NamedCaptureGroups] `)`
  <Assertion> ::=
    (.choice
     (.>> (.one-of "^$") (.return #f))
     (.>> (.try (.>> (.char #\\) (.one-of "bB"))) (.return #f))
     (.>> (.try (.>> (.string "(?<") (.one-of "=!"))) <RestOfGroup>)
     (do-parsec
       (.try (.>> (.string "(?") (.one-of "=!")))
       groups <- <RestOfGroup>
       (.optional (if-mode (lambda (mode) (not (mode-unicode? mode))) <Quantifier>))
       (.return groups)))

  ;; Disjunction `)`
  <RestOfGroup> ::=
    groups <- <Disjunction>
    (.or (.char #\)) (.throw "there is a `(` without a `)`"))
    (.return groups)

  ;; Quantifier ::
  ;;   QuantifierPrefix
  ;;   QuantifierPrefix `?`
  ;; QuantifierPrefix ::
  ;;   `*`
  ;;   `+`
  ;;   `?`
  ;;   `{` DecimalDigits[~Sep] `}`
  ;;   `{` DecimalDigits[~Sep] `,}`
  ;;   `{` DecimalDigits[~Sep] `,` DecimalDigits[~Sep] `}`
  <Quantifier> ::=
    (.or (.one-of "*+?")
         <BracedQuantifier>)
    (.optional (.char #\?))

  <BracedQuantifier> ::=
    bounds <- (.try
               (.between (.char #\{) (.char #\})
                         (do-parsec
                           from <- (.natural)
                           to <- (.option from (.>> (.char #\,) (.option #f (.natural))))
                           (.return (cons from to)))))
    ;; “It is a Syntax Error if the MV of the first |DecimalDigits| is strictly greater than the MV
    ;; of the second |DecimalDigits|.”
    (if (and (cdr bounds) (> (car bounds) (cdr bounds)))
      (.throw "the numbers of a quantifier are out of order")
      (.return #f))

  ;; Atom[UnicodeMode, UnicodeSetsMode, NamedCaptureGroups] ::
  ;;   PatternCharacter
  ;;   `.`
  ;;   `\` AtomEscape[?UnicodeMode, ?NamedCaptureGroups]
  ;;   CharacterClass[?UnicodeMode, ?UnicodeSetsMode]
  ;;   `(` GroupSpecifier[?UnicodeMode]? Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   `(?` RegularExpressionModifiers `:` Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   `(?` RegularExpressionModifiers `-` RegularExpressionModifiers `:` Disjunction[?UnicodeMode, ?UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;; SyntaxCharacter :: one of
  ;;   `^` `$` `\` `.` `*` `+` `?` `(` `)` `[` `]` `{` `}` `|`
  ;; PatternCharacter ::
  ;;   SourceCharacter but not SyntaxCharacter
  ;;
  ;; ExtendedAtom[NamedCaptureGroups] ::
  ;;   `.`
  ;;   `\` AtomEscape[~UnicodeMode, ?NamedCaptureGroups]
  ;;   `\` [lookahead == `c`]
  ;;   CharacterClass[~UnicodeMode, ~UnicodeSetsMode]
  ;;   `(` GroupSpecifier[~UnicodeMode]? Disjunction[~UnicodeMode, ~UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   `(?` RegularExpressionModifiers `:` Disjunction[~UnicodeMode, ~UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   `(?` RegularExpressionModifiers `-` RegularExpressionModifiers `:` Disjunction[~UnicodeMode, ~UnicodeSetsMode, ?NamedCaptureGroups] `)`
  ;;   InvalidBracedQuantifier
  ;;   ExtendedPatternCharacter
  ;; ExtendedPatternCharacter ::
  ;;   SourceCharacter but not one of `^` `$` `\` `.` `*` `+` `?` `(` `)` `[` `|`
  <Atom> ::=
    c <- (.peek-token)
    mode <- (.user)
    (case c
      ((#\\) (.>> (.any-token) <AtomEscape>))
      ((#\() (.>> (.any-token) <Group>))
      ((#\[) (.>> <CharacterClass> (.return #f)))
      ((#\) #\|) (.zero))
      ((#\* #\+ #\?) (.throw "there is nothing to repeat here"))
      ((#\{ #\})
       (if (mode-unicode? mode)
         (.throw "a brace needs a `\\` here")
         ;; InvalidBracedQuantifier: “It is a Syntax Error if any source text is matched by this
         ;; production.”
         (.or (.>> <BracedQuantifier> (.throw "there is nothing to repeat here"))
              (.>> (.any-token) (.return #f)))))
      ((#\])
       (if (mode-unicode? mode)
         (.throw "a bracket needs a `\\` here")
         (.>> (.any-token) (.return #f))))
      (else
       (.>> (.any-token) (.return #f))))

  ;; after the `(`
  <Group> ::=
    (.choice
     (do-parsec
       name <- (.>> (.try (.string "?<")) <RegExpIdentifierName>)
       groups <- <RestOfGroup>
       (if (and groups (member name (groups-names groups)))
         (.throw "there are two groups with the same name")
         (.return (merge-groups (make-groups [name] []) groups))))
     (do-parsec
       (.char #\?)
       ;; RegularExpressionModifier :: one of
       ;;   `i` `m` `s`
       add <- (.many (.one-of "ims"))
       minus <- (.option #f (.char #\-))
       remove <- (if minus (.many (.one-of "ims")) (.return []))
       (.or (.char #\:) (.throw "this group isn't valid"))
       ;; “It is a Syntax Error if the source text matched by |RegularExpressionModifiers| contains
       ;; the same code point more than once.” And if both are empty, or have one in common.
       (if (or (duplicate? (append add remove))
               (and minus (null? add) (null? remove)))
         (.throw "the modifiers of a group aren't valid")
         <RestOfGroup>))
     <RestOfGroup>)

  ;; GroupName[UnicodeMode] ::
  ;;   `<` RegExpIdentifierName[?UnicodeMode] `>`
  ;; RegExpIdentifierName[UnicodeMode] ::
  ;;   RegExpIdentifierStart[?UnicodeMode]
  ;;   RegExpIdentifierName[?UnicodeMode] RegExpIdentifierPart[?UnicodeMode]
  ;; RegExpIdentifierStart[UnicodeMode] ::
  ;;   IdentifierStartChar
  ;;   `\` RegExpUnicodeEscapeSequence[+UnicodeMode]
  ;;   [~UnicodeMode] UnicodeLeadSurrogate UnicodeTrailSurrogate
  ;;
  ;; from after the `<` to the `>`
  <RegExpIdentifierName> ::=
    start <- (name-character id-start-char?)
    rest <- (.many (name-character id-part-char?))
    (.or (.char #\>) (.throw "the name of this group isn't valid"))
    (.return (list->string [start . rest]))

  (name-character valid?) ::=
    c <- (.or (.satisfy (lambda (c) (not (memv c '(#\\ #\>)))))
              (.>> (.char #\\)
                   (do-parsec
                     n <- (.>> (.char #\u) <UnicodeEscape>)
                     (if (fx<= #xd800 n #xdfff) (.zero) (.return (integer->char n))))))
    (if (valid? c) (.return c) (.throw "the name of this group isn't valid"))

  ;; AtomEscape[UnicodeMode, NamedCaptureGroups] ::
  ;;   [+UnicodeMode] DecimalEscape
  ;;   [~UnicodeMode] DecimalEscape but only if the CapturingGroupNumber of DecimalEscape is ≤ CountLeftCapturingParensWithin(the Pattern containing DecimalEscape)
  ;;   CharacterClassEscape[?UnicodeMode]
  ;;   CharacterEscape[?UnicodeMode, ?NamedCaptureGroups]
  ;;   [+NamedCaptureGroups] `k` GroupName[?UnicodeMode]
  ;;
  ;; after the `\`
  <AtomEscape> ::=
    mode <- (.user)
    c <- (.peek-token)
    (cond
     ((and (eqv? c #\k) (mode-names? mode))
      (do-parsec
        (.any-token)
        (.or (.char #\<) (.throw "`\\k` needs the name of a group"))
        name <- <RegExpIdentifierName>
        (.return (make-groups [] [name]))))
     ((and (char? c) (char<=? #\1 c #\9) (mode-unicode? mode))
      (do-parsec
        n <- (.natural)
        (if (<= n (mode-groups mode))
          (.return #f)
          (.throw "there is no group with this number"))))
     (else
      (.>> (.or <CharacterClassEscape> <CharacterEscape>) (.return #f))))

  ;; CharacterClassEscape[UnicodeMode] ::
  ;;   `d`
  ;;   `D`
  ;;   `s`
  ;;   `S`
  ;;   `w`
  ;;   `W`
  ;;   [+UnicodeMode] `p{` UnicodePropertyValueExpression `}`
  ;;   [+UnicodeMode] `P{` UnicodePropertyValueExpression `}`
  ;;
  ;; The value is strings, if it MayContainStrings, and class otherwise
  <CharacterClassEscape> ::=
    (.or (.>> (.one-of "dDsSwW") (.return 'class))
         (if-mode mode-unicode? (do-parsec
           p <- (.one-of "pP")
           mode <- (.user)
           name <- (.or (.between (.char #\{) (.char #\}) (.take-while property-char?))
                        (.throw "`\\p` needs the name of a property"))
           (cond
            ((property? name)
             (.return 'class))
            ;; “It is a Syntax Error if the enclosing |Pattern| does not have a [UnicodeSetsMode]
            ;; parameter and [...] is a binary property of strings”, and “CharacterClassEscape ::
            ;; `P{` UnicodePropertyValueExpression `}`. It is a Syntax Error if MayContainStrings of
            ;; the |UnicodePropertyValueExpression| is *true*.”
            ((and (mode-sets? mode) (eqv? p #\p)
                  (hash-get properties-of-strings (string->symbol name)))
             (.return 'strings))
            (else
             (.throw "there is no such property"))))))

  ;; CharacterEscape[UnicodeMode, NamedCaptureGroups] ::
  ;;   ControlEscape
  ;;   `c` AsciiLetter
  ;;   `0` [lookahead ∉ DecimalDigit]
  ;;   HexEscapeSequence
  ;;   RegExpUnicodeEscapeSequence[?UnicodeMode]
  ;;   [~UnicodeMode] LegacyOctalEscapeSequence
  ;;   IdentityEscape[?UnicodeMode, ?NamedCaptureGroups]
  ;; ControlEscape :: one of
  ;;   `f` `n` `r` `t` `v`
  ;;
  ;; the value is the CharacterValue
  <CharacterEscape> ::=
    c <- (.or (.any-token) (.throw "there is nothing after the `\\`"))
    mode <- (.user)
    (let (strict? (mode-unicode? mode))
      (case c
        ((#\t) (.return 9))
        ((#\n) (.return 10))
        ((#\v) (.return 11))
        ((#\f) (.return 12))
        ((#\r) (.return 13))
        ((#\c)
         (.or (do-parsec
                letter <- (.satisfy letter?)
                (.return (fxand (char->integer letter) 31)))
              ;; `\` [lookahead == `c`]: the `c` is a character by itself
              (if strict? (.throw "`\\c` needs a letter") (.return 92))))
        ((#\x)
         (.or (.try (do-parsec
                      digits <- (.count 2 (.satisfy hex-digit?))
                      (.return (string->number (list->string digits) 16))))
              (if strict? (.throw "`\\x` needs two hexadecimal digits") (.return 120))))
        ((#\u)
         (.or (.try (if strict? <UnicodeEscape> (hex4 0 #xffff)))
              (if strict? (.throw "this `\\u` isn't valid") (.return 117))))
        ((#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7)
         (if strict?
           (if (eqv? c #\0)
             (.or (.>> (.not (.digit)) (.return 0))
                  (.throw "an octal escape sequence can't be here"))
             (.throw "an octal escape sequence can't be here"))
           (legacy-octal-escape (fx- (char->integer c) 48) (if (char<=? c #\3) 2 1))))
        ;; IdentityEscape[UnicodeMode, NamedCaptureGroups] ::
        ;;   [+UnicodeMode] SyntaxCharacter
        ;;   [+UnicodeMode] `/`
        ;;   [~UnicodeMode] SourceCharacterIdentityEscape[?NamedCaptureGroups]
        ;; SourceCharacterIdentityEscape[NamedCaptureGroups] ::
        ;;   [~NamedCaptureGroups] SourceCharacter but not `c`
        ;;   [+NamedCaptureGroups] SourceCharacter but not one of `c` or `k`
        (else
         (if (if strict?
               (string-index "^$\\.*+?()[]{}|/" c)
               (not (and (eqv? c #\k) (mode-names? mode))))
           (.return (char->integer c))
           (.throw "this character can't be after a `\\`")))))

  (legacy-octal-escape n more) ::=
    (if (fx= more 0)
      (.return n)
      (.or (do-parsec
             d <- (.one-of "01234567")
             (legacy-octal-escape (fx+ (fx* n 8) (fx- (char->integer d) 48)) (fx1- more)))
           (.return n)))

  ;; RegExpUnicodeEscapeSequence[UnicodeMode] ::
  ;;   [+UnicodeMode] `u` HexLeadSurrogate `\u` HexTrailSurrogate
  ;;   [+UnicodeMode] `u` HexLeadSurrogate
  ;;   [+UnicodeMode] `u` HexTrailSurrogate
  ;;   [+UnicodeMode] `u` HexNonSurrogate
  ;;   [~UnicodeMode] `u` Hex4Digits
  ;;   [+UnicodeMode] `u{` CodePoint `}`
  ;;
  ;; after the `u`, with [+UnicodeMode]
  <UnicodeEscape> ::=
    (.choice
     (do-parsec
       digits <- (.between (.char #\{) (.char #\}) (.take-while1 hex-digit?))
       (let (n (string->number digits 16))
         (if (<= n #x10ffff) (.return n) (.zero))))
     (.try
      (do-parsec
        lead <- (hex4 #xd800 #xdbff)
        (.string "\\u")
        trail <- (hex4 #xdc00 #xdfff)
        (.return (fx+ #x10000 (fx* (fx- lead #xd800) #x400) (fx- trail #xdc00)))))
     (hex4 0 #xffff)))

(def (duplicate? (chars : :list))
  (and (pair? chars)
       (or (memv (car chars) (cdr chars))
           (duplicate? (cdr chars)))))

(def (property-char? (c : :char))
  => :boolean
  (or (letter? c) (char<=? #\0 c #\9) (eqv? c #\_) (eqv? c #\=)))

;; UnicodePropertyValueExpression ::
;;   UnicodePropertyName `=` UnicodePropertyValue
;;   LoneUnicodePropertyNameOrValue
(def (property? (str : :string))
  (let (i (string-index str #\=))
    (if i
      (let ((name (substring str 0 i))
            (value (string->symbol (substring str (fx1+ i) (string-length str)))))
        (cond
         ((member name '("General_Category" "gc")) (hash-get general-categories value))
         ((member name '("Script" "sc" "Script_Extensions" "scx")) (hash-get scripts value))
         (else #f)))
      (let (name (string->symbol str))
        (or (hash-get general-categories name)
            (hash-get binary-properties name))))))

;;; character classes
;;;
;;; A part of a class is a number, if it's one character, or else class or strings. The last is
;;; for MayContainStrings.

(def-parsec-bnf
  ;; CharacterClass[UnicodeMode, UnicodeSetsMode] ::
  ;;   `[` [lookahead != `^`] ClassContents[?UnicodeMode, ?UnicodeSetsMode] `]`
  ;;   `[^` ClassContents[?UnicodeMode, ?UnicodeSetsMode] `]`
  ;; ClassContents[UnicodeMode, UnicodeSetsMode] ::
  ;;   [empty]
  ;;   [~UnicodeSetsMode] NonemptyClassRanges[?UnicodeMode]
  ;;   [+UnicodeSetsMode] ClassSetExpression
  ;;
  ;; “CharacterClass :: `[^` ClassContents `]`. It is a Syntax Error if MayContainStrings of the
  ;; |ClassContents| is *true*.”
  <CharacterClass> ::=
    (.char #\[)
    negative? <- (.option #f (.char #\^))
    mode <- (.user)
    contents <- (if (mode-sets? mode) <ClassSetExpression> <ClassRanges>)
    (.or (.char #\]) (.throw "there is a `[` without a `]`"))
    (if (and negative? (eq? contents 'strings))
      (.throw "a class with `^` can't have strings")
      (.return contents))

  ;; NonemptyClassRanges[UnicodeMode] ::
  ;;   ClassAtom[?UnicodeMode]
  ;;   ClassAtom[?UnicodeMode] NonemptyClassRangesNoDash[?UnicodeMode]
  ;;   ClassAtom[?UnicodeMode] `-` ClassAtom[?UnicodeMode] ClassContents[?UnicodeMode, ~UnicodeSetsMode]
  <ClassRanges> ::=
    (.skip-many
     (do-parsec
       from <- <ClassAtom>
       (.optional
        (do-parsec
          ;; a `-` before the `]` is a ClassAtom
          (.try (.>> (.char #\-) (.not (.char #\]))))
          to <- <ClassAtom>
          mode <- (.user)
          (if (and (fixnum? from) (fixnum? to))
            (class-range from to)
            ;; “It is a Syntax Error if IsCharacterClass of the first |ClassAtom| is *true*”: B.1.2
            ;; only has that with [UnicodeMode]
            (if (mode-unicode? mode)
              (.throw "a range has to be between two characters")
              (.return #f)))))))
    (.return 'class)

  ;; “It is a Syntax Error if [...] the CharacterValue of the first |ClassAtom| is strictly greater
  ;; than the CharacterValue of the second |ClassAtom|.”
  (class-range from to) ::=
    (if (fx> from to)
      (.throw "a range in a class is out of order")
      (.return 'class))

  ;; ClassAtom[UnicodeMode] ::
  ;;   `-`
  ;;   ClassAtomNoDash[?UnicodeMode]
  ;; ClassAtomNoDash[UnicodeMode, NamedCaptureGroups] ::
  ;;   SourceCharacter but not one of `\` or `]` or `-`
  ;;   `\` ClassEscape[?UnicodeMode, ?NamedCaptureGroups]
  ;;   `\` [lookahead == `c`]
  ;; ClassEscape[UnicodeMode, NamedCaptureGroups] ::
  ;;   `b`
  ;;   [+UnicodeMode] `-`
  ;;   [~UnicodeMode] `c` ClassControlLetter
  ;;   CharacterClassEscape[?UnicodeMode]
  ;;   CharacterEscape[?UnicodeMode, ?NamedCaptureGroups]
  ;; ClassControlLetter ::
  ;;   DecimalDigit
  ;;   `_`
  <ClassAtom> ::=
    (.or (do-parsec
           c <- (.satisfy (lambda (c) (not (memv c '(#\\ #\])))))
           (.return (char->integer c)))
         (.>> (.char #\\)
              (.choice
               (.>> (.char #\b) (.return 8))
               (if-mode mode-unicode? (.>> (.char #\-) (.return 45)))
               (if-mode (lambda (mode) (not (mode-unicode? mode)))
                        (.try (do-parsec
                                (.char #\c)
                                c <- (.one-of "0123456789_")
                                (.return (fxand (char->integer c) 31)))))
               <CharacterClassEscape>
               <CharacterEscape>)))

  ;; ClassSetExpression ::
  ;;   ClassUnion
  ;;   ClassIntersection
  ;;   ClassSubtraction
  <ClassSetExpression> ::=
    (.or (do-parsec
           first <- <ClassSetOperand>
           (.choice
            (.>> (.look-ahead (.try (.string "&&"))) (class-intersection first))
            (.>> (.look-ahead (.try (.string "--"))) (class-subtraction first))
            (do-parsec
              first <- (class-set-range first)
              (class-union first))))
         (.return 'class))

  ;; ClassUnion ::
  ;;   ClassSetRange ClassUnion?
  ;;   ClassSetOperand ClassUnion?
  (class-union before) ::=
    (.or (do-parsec
           operand <- <ClassSetOperand>
           next <- (class-set-range operand)
           (class-union (if (eq? before 'strings) before next)))
         (.return before))

  ;; ClassSetRange ::
  ;;   ClassSetCharacter `-` ClassSetCharacter
  (class-set-range from) ::=
    (.or (do-parsec
           (.try (.>> (.char #\-) (.not (.char #\-))))
           to <- <ClassSetOperand>
           (if (and (fixnum? from) (fixnum? to))
             (class-range from to)
             (.throw "a range has to be between two characters")))
         (.return from))

  ;; ClassIntersection ::
  ;;   ClassSetOperand `&&` [lookahead != `&`] ClassSetOperand
  ;;   ClassIntersection `&&` [lookahead != `&`] ClassSetOperand
  (class-intersection before) ::=
    (.or (do-parsec
           (.try (.string "&&"))
           (.or (.not (.char #\&)) (.throw "there is a `&` too many"))
           next <- (.or <ClassSetOperand> (.throw "there is nothing after the `&&`"))
           (class-intersection
            (if (and (eq? before 'strings) (eq? next 'strings)) 'strings 'class)))
         (.return before))

  ;; ClassSubtraction ::
  ;;   ClassSetOperand `--` ClassSetOperand
  ;;   ClassSubtraction `--` ClassSetOperand
  (class-subtraction before) ::=
    (.or (do-parsec
           (.try (.string "--"))
           (.or <ClassSetOperand> (.throw "there is nothing after the `--`"))
           (class-subtraction before))
         (.return before))

  ;; ClassSetOperand ::
  ;;   NestedClass
  ;;   ClassStringDisjunction
  ;;   ClassSetCharacter
  ;; NestedClass ::
  ;;   `[` [lookahead != `^`] ClassContents[+UnicodeMode, +UnicodeSetsMode] `]`
  ;;   `[^` ClassContents[+UnicodeMode, +UnicodeSetsMode] `]`
  ;;   `\` CharacterClassEscape[+UnicodeMode]
  <ClassSetOperand> ::=
    (.choice
     <CharacterClass>
     (.try (.>> (.char #\\) <CharacterClassEscape>))
     (.>> (.try (.string "\\q{")) <ClassStrings>)
     <ClassSetCharacter>)

  ;; ClassStringDisjunction ::
  ;;   `\q{` ClassStringDisjunctionContents `}`
  ;; ClassStringDisjunctionContents ::
  ;;   ClassString
  ;;   ClassString `|` ClassStringDisjunctionContents
  ;;
  ;; from after the `{`. It's strings if one of them isn't exactly one character.
  <ClassStrings> ::=
    lengths <- (.sep-by1 (.skip-many <ClassSetCharacter>) (.char #\|))
    (.or (.char #\}) (.throw "`\\q{` needs a `}`"))
    (.return (if (andmap (cut eqv? <> 1) lengths) 'class 'strings))

  ;; ClassSetCharacter ::
  ;;   [lookahead ∉ ClassSetReservedDoublePunctuator] SourceCharacter but not ClassSetSyntaxCharacter
  ;;   `\` CharacterEscape[+UnicodeMode]
  ;;   `\` ClassSetReservedPunctuator
  ;;   `\b`
  <ClassSetCharacter> ::=
    (.or (.>> (.char #\\)
              (.choice
               (.>> (.char #\b) (.return 8))
               ;; ClassSetReservedPunctuator :: one of
               ;;   `&` `-` `!` `#` `%` `,`
               ;;   `:` `;` `<` `=` `>` `@`
               ;;   ``` `~`
               (.liftM char->integer (.one-of "&-!#%,:;<=>@`~"))
               <CharacterEscape>))
         (do-parsec
           (.not <ReservedDoublePunctuator>)
           c <- (.none-of "()[]{}/-\\|")
           (.return (char->integer c))))

  ;; ClassSetReservedDoublePunctuator :: one of
  ;;   `&&` `!!` `##`
  ;;   `$$` `%%` `**`
  ;;   `++` `,,` `..`
  ;;   `::` `;;` `<<`
  ;;   `==` `>>` `??`
  ;;   `@@` `^^` ````
  ;;   `~~`
  <ReservedDoublePunctuator> ::=
    c <- (.one-of "&!#$%*+,.:;<=>?@^`~")
    (.char c))
