;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 22.2.2 Pattern Semantics: from the text of a regular expression to a procedure that matches
;;;
;;; As in the specification, a Matcher takes a state, a position and a continuation, and returns
;;; what that does, or #f. It's a closure for each part of the pattern. Characters are code points,
;;; with or without the flag `u`.
(import :std/error
        ./parser/regular-expression
        ./parser/unicode
        ./unicode)
(export compile-pattern
        Pattern? Pattern-groups Pattern-names
        match-pattern)

;; `matcher` is for the whole pattern, `groups` the number of groups, and `names` a list of
;; (name . number) in their order. `first?` is a test for the first character of any match, or #f
;; if there's no such test.
(defstruct Pattern (matcher (groups : :fixnum) names first?)
  final: #t)

;; what doesn't change in a match, and the groups: 2 positions for each, or #f
(defstruct State ((text : :string) (size : :fixnum) (groups : :vector))
  final: #t)

;; Calls (fail message) if the pattern or the flags aren't valid. The patterns that were used
;; before are kept.
(def patterns (make-hash-table))
(def patterns-mutex (make-mutex 'patterns))
(def (compile-pattern (body : :string) (flags : :string) fail)
  (let* ((key (string-append flags "/" body))
         (found (with-lock patterns-mutex (lambda () (hash-get patterns key)))))
    (or found
        (let (wrong (regular-expression-error body flags))
          (if wrong
            (fail wrong)
            (let (pattern (new-pattern body flags fail))
              (with-lock patterns-mutex
                (lambda ()
                  (when (> (hash-length patterns) 1000) (hash-clear! patterns))
                  (hash-put! patterns key pattern)))
              pattern))))))

;; The groups of a match at `start` or, if `sticky?` is #f, at the first position after it where
;; there's one. #f without a match.
(def (match-pattern (pattern : Pattern) (text : :string) (start : :fixnum) sticky?)
  (let ((size (string-length text)) (first? pattern.first?) (matcher pattern.matcher))
    (let loop ((i start))
      (cond
       ((fx> i size) #f)
       ((and first? (or (fx= i size) (not (first? (string-ref text i)))))
        (if sticky? #f (loop (fx1+ i))))
       (else
        (let* ((groups (make-vector (fx* 2 (fx1+ pattern.groups)) #f))
               (end (matcher (make-State text size groups) i (lambda (j) j))))
          (cond
           (end
            (vector-set! groups 0 i)
            (vector-set! groups 1 end)
            groups)
           (sticky? #f)
           (else (loop (fx1+ i))))))))))

;;; the text of a pattern, which is known to be valid, to a tree
;;;
;;; (empty), (char test), (strings strings test), (seq node ...), (or node ...),
;;; (group n node), (repeat node min max greedy? first-group last-group),
;;; (look node ahead? negative?), (reference numbers ignore-case?), (start multiline?),
;;; (end multiline?) and (boundary negative? ignore-case?)

(def (new-pattern (body : :string) flags fail)
  (def size (string-length body))
  (def i 0)
  (def (flag? c) (and (string-index flags c) #t))
  (def sets? (flag? #\v))
  (def unicode? (or sets? (flag? #\u)))
  (def group-count 0)
  (def names [])
  (def named? (or unicode? (string-contains body "(?<")))

  (def (peek (n 0))
    (let (j (fx+ i n)) (if (fx< j size) (string-ref body j) #f)))
  (def (next!) (let (c (string-ref body i)) (set! i (fx1+ i)) c))
  (def (at? str)
    (let (end (fx+ i (string-length str)))
      (and (fx<= end size) (string=? (substring body i end) str))))
  (def (skip? str)
    (and (at? str) (begin (set! i (fx+ i (string-length str))) #t)))

  ;; the `ignore-case`, `multiline` and `dot-all` flags change in a group with modifiers
  (def (disjunction ic m s)
    (let loop ((nodes [(alternative ic m s)]))
      (if (skip? "|")
        (loop [(alternative ic m s) . nodes])
        (if (null? (cdr nodes)) (car nodes) ['or (reverse nodes) ...]))))

  (def (alternative ic m s)
    (let loop ((nodes []))
      (if (memv (peek) '(#f #\| #\)))
        (cond
         ((null? nodes) ['empty])
         ((null? (cdr nodes)) (car nodes))
         (else ['seq (reverse nodes) ...]))
        (loop [(term ic m s) . nodes]))))

  (def (term ic m s)
    (let* ((groups-before group-count) (node (atom ic m s)))
      (quantified node (fx1+ groups-before))))

  (def (quantified node first-group)
    (let (c (peek))
      (cond
       ((memv c '(#\* #\+ #\?))
        (next!)
        (repeat node (if (eqv? c #\+) 1 0) (if (eqv? c #\?) 1 #f) first-group))
       ((eqv? c #\{)
        (let (before i)
          (next!)
          (let* ((from (number))
                 (to (cond
                      ((not from) #f)
                      ((skip? ",") (number))
                      (else from))))
            (if (and from (skip? "}"))
              (repeat node from to first-group)
              ;; it's a character by itself
              (begin (set! i before) node)))))
       (else node))))
  (def (repeat node min max first-group)
    (let (greedy? (not (skip? "?")))
      ['repeat node min max greedy? first-group group-count]))

  (def (number)
    (let loop ((n #f))
      (let (c (peek))
        (if (and c (char<=? #\0 c #\9))
          (begin (next!) (loop (+ (* 10 (or n 0)) (fx- (char->integer c) 48))))
          n))))

  (def (atom ic m s)
    (let (c (next!))
      (case c
        ((#\^) ['start m])
        ((#\$) ['end m])
        ((#\.) ['char (if s (lambda (c) #t) (lambda (c) (not (line-terminator? c))))])
        ((#\() (group ic m s))
        ((#\[)
         (let ((values test strings) (class ic))
           (if (null? strings) ['char test] ['strings strings test ic])))
        ((#\\) (escape ic))
        (else (character c ic)))))

  (def (character c ic)
    ['char (fast-test (if ic (ignoring-case (cut eqv? <> c) unicode?) (cut eqv? <> c))) (if ic #f c)])

  (def (rest-of-group ic m s)
    (let (node (disjunction ic m s))
      (next!)
      node))

  (def (group ic m s)
    (def (capture name)
      (set! group-count (fx1+ group-count))
      (let (n group-count)
        (when name (set! names [(cons name n) . names]))
        ['group n (rest-of-group ic m s)]))
    (cond
     ((skip? "?:") (rest-of-group ic m s))
     ((skip? "?=")  ['look (rest-of-group ic m s) #t #f])
     ((skip? "?!")  ['look (rest-of-group ic m s) #t #t])
     ((skip? "?<=") ['look (rest-of-group ic m s) #f #f])
     ((skip? "?<!") ['look (rest-of-group ic m s) #f #t])
     ((skip? "?<")  (capture (group-name)))
     ((skip? "?")
      (let loop ((on? #t) (ic ic) (m m) (s s))
        (case (next!)
          ((#\:) (rest-of-group ic m s))
          ((#\-) (loop #f ic m s))
          ((#\i) (loop on? on? m s))
          ((#\m) (loop on? ic on? s))
          (else  (loop on? ic m on?)))))
     (else (capture #f))))

  ;; from after the `<`
  (def (group-name)
    (let loop ((chars []))
      (let (c (next!))
        (cond
         ((eqv? c #\>) (list->string (reverse chars)))
         ((eqv? c #\\) (next!) (loop [(integer->char (unicode-escape)) . chars]))
         (else (loop [c . chars]))))))

  ;; after the `\`, outside of a class
  (def (escape ic)
    (let (c (peek))
      (cond
       ((not c) (character #\\ ic))
       ((eqv? c #\b) (next!) ['boundary #f (and ic unicode?)])
       ((eqv? c #\B) (next!) ['boundary #t (and ic unicode?)])
       ((and (eqv? c #\k) named?)
        (next!) (next!)
        ['reference (group-name) ic])
       ((and (char<=? #\1 c #\9) (decimal-reference))
        => (lambda (n) ['reference [n] ic]))
       ((character-class-escape ic) => (lambda (class) (class-node class ic)))
       (else (character (code->char (character-escape)) ic)))))

  (def (class-node class ic)
    ['char (fast-test (if ic (ignoring-case class unicode?) class))])

  ;; the number of a group that's there, or #f. Without `u` it can also be an octal number.
  (def (decimal-reference)
    (let* ((before i) (n (number)))
      (if (or unicode? (<= n (total-groups)))
        n
        (begin (set! i before) #f))))
  (def total #f)
  (def (total-groups)
    (or total
        (let loop ((j 0) (class? #f) (n 0))
          (if (fx< j size)
            (case (string-ref body j)
              ((#\\) (loop (fx+ j 2) class? n))
              ((#\[) (loop (fx1+ j) #t n))
              ((#\]) (loop (fx1+ j) #f n))
              ((#\()
               (loop (fx1+ j) class?
                     (if (and (not class?)
                              (or (not (eqv? (char-at body (fx+ j 1)) #\?))
                                  (and (eqv? (char-at body (fx+ j 2)) #\<)
                                       (not (memv (char-at body (fx+ j 3)) '(#\= #\!))))))
                       (fx1+ n) n)))
              (else (loop (fx1+ j) class? n)))
            (begin (set! total n) n)))))

  ;; a test, or #f if it isn't one of these
  (def (character-class-escape ic)
    (case (peek)
      ((#\d) (next!) digit?)
      ((#\D) (next!) (complement digit?))
      ((#\s) (next!) space?)
      ((#\S) (next!) (complement space?))
      ((#\w) (next!) (if (and ic unicode?) folded-word? word?))
      ((#\W) (next!) (complement (if (and ic unicode?) folded-word? word?)))
      ((#\p #\P)
       (if unicode?
         (let (negative? (eqv? (next!) #\P))
           (next!)
           (let (end (string-index body #\} i))
             (let (test (property-test (substring body i end) fail))
               (set! i (fx1+ end))
               (if negative? (complement test) test))))
         #f))
      (else #f)))

  (def (hex digits)
    (let (end (fx+ i digits))
      (if (and (fx<= end size)
               (let loop ((j i))
                 (or (fx= j end) (and (hex-digit? (string-ref body j)) (loop (fx1+ j))))))
        (let (n (string->number (substring body i end) 16))
          (set! i end)
          n)
        #f)))

  ;; after the `\u`, or #f
  (def (unicode-escape)
    (cond
     ((and (eqv? (peek) #\{) (or unicode? named?) (string-index body #\} i))
      => (lambda (end)
           (let (n (string->number (substring body (fx1+ i) end) 16))
             (set! i (fx1+ end))
             n)))
     (else
      (let (n (hex 4))
        (if (and n (fx<= #xd800 n #xdbff) (at? "\\u"))
          (let (before i)
            (set! i (fx+ i 2))
            (let (low (hex 4))
              (if (and low (fx<= #xdc00 low #xdfff))
                (fx+ #x10000 (fx* (fx- n #xd800) 1024) (fx- low #xdc00))
                (begin (set! i before) n))))
          n)))))

  ;; the CharacterValue
  (def (character-escape)
    (let (c (next!))
      (case c
        ((#\t) 9) ((#\n) 10) ((#\v) 11) ((#\f) 12) ((#\r) 13)
        ((#\c)
         (let (letter (peek))
           (if (and letter (or (char<=? #\a letter #\z) (char<=? #\A letter #\Z)))
             (begin (next!) (fxand (char->integer letter) 31))
             (begin (set! i (fx1- i)) 92))))
        ((#\x) (or (hex 2) 120))
        ((#\u) (or (unicode-escape) 117))
        ((#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7)
         (let loop ((n (fx- (char->integer c) 48)) (more (if (char<=? c #\3) 2 1)))
           (let (d (peek))
             (if (and (fx> more 0) d (char<=? #\0 d #\7))
               (begin (next!) (loop (fx+ (fx* n 8) (fx- (char->integer d) 48)) (fx1- more)))
               n))))
        (else (char->integer c)))))

  ;;; classes: a test and a list of strings

  ;; after the `[`
  (def (class ic)
    (let (negative? (skip? "^"))
      (let ((values test strings) (if sets? (set-contents ic) (values (ranges ic) [])))
        (next!)
        (let (test (if ic (ignoring-case test unicode?) test))
          (values (fast-test (if negative? (complement test) test)) strings)))))

  (def (ranges ic)
    (let loop ((codes []) (tests []))
      (if (eqv? (peek) #\])
        (any-of (code-test codes) tests)
        (let (from (class-atom ic))
          (if (and (eqv? (peek) #\-) (not (eqv? (peek 1) #\])))
            (begin
              (next!)
              (let (to (class-atom ic))
                (if (and (fixnum? from) (fixnum? to))
                  (loop [(cons from to) . codes] tests)
                  (let loop* ((parts [from to]) (codes [(cons 45 45) . codes]) (tests tests))
                    (match parts
                      ([] (loop codes tests))
                      ([(? fixnum? n) . rest] (loop* rest [(cons n n) . codes] tests))
                      ([test . rest] (loop* rest codes [test . tests])))))))
            (if (fixnum? from)
              (loop [(cons from from) . codes] tests)
              (loop codes [from . tests])))))))

  ;; a number, or a test
  (def (class-atom ic)
    (let (c (next!))
      (if (and (eqv? c #\\) (peek))
        (cond
         ((skip? "b") 8)
         ((skip? "-") 45)
         ((and (not unicode?) (eqv? (peek) #\c) (peek 1)
               (or (char<=? #\0 (peek 1) #\9) (eqv? (peek 1) #\_)))
          (next!)
          (fxand (char->integer (next!)) 31))
         ((character-class-escape ic) => values)
         (else (character-escape)))
        (char->integer c))))

  ;; [UnicodeSetsMode]
  (def (set-contents ic)
    (def (operand)
      (cond
       ((skip? "[")
        (class ic))
       ((skip? "\\q{")
        (let loop ((strings []) (chars []))
          (def (add) [(list->string (reverse chars)) . strings])
          (cond
           ((skip? "}")
            (let (all (add))
              (def (single? str) (fx= (string-length str) 1))
              (values (any-of (code-test (map (lambda (str) (let (n (char->integer (string-ref str 0))) (cons n n)))
                                              (filter single? all)))
                              [])
                      (filter (lambda (str) (not (single? str))) all))))
           ((skip? "|") (loop (add) []))
           (else (loop strings [(code->char (class-atom ic)) . chars])))))
       (else
        (let (atom (class-atom ic))
          (if (fixnum? atom)
            (if (and (eqv? (peek) #\-) (not (eqv? (peek 1) #\-)))
              (begin (next!)
                     (let (to (class-atom ic)) (values (code-test [(cons atom to)]) [])))
              (values (code-test [(cons atom atom)]) []))
            (values atom []))))))
    (def (folded test) (if ic (ignoring-case test unicode?) test))
    (if (eqv? (peek) #\])
      (values (lambda (c) #f) [])
      (let ((values test strings) (operand))
        (let loop ((test test) (strings strings))
          (cond
           ((eqv? (peek) #\]) (values test strings))
           ((skip? "&&")
            (let ((values test2 strings2) (operand))
              (let ((a (folded test)) (b (folded test2)))
                (loop (lambda (c) (and (a c) (b c)))
                      (filter (lambda (str) (member str strings2)) strings)))))
           ((skip? "--")
            (let ((values test2 strings2) (operand))
              (let ((a (folded test)) (b (folded test2)))
                (loop (lambda (c) (and (a c) (not (b c))))
                      (filter (lambda (str) (not (member str strings2))) strings)))))
           (else
            (let ((values test2 strings2) (operand))
              (loop (lambda (c) (or (test c) (test2 c)))
                    (append strings strings2)))))))))

  (let* ((node (disjunction (flag? #\i) (flag? #\m) (flag? #\s)))
         (names (reverse names)))
    (def (numbers name)
      (filter-map (lambda (p) (and (equal? (car p) name) (cdr p))) names))
    (make-Pattern (compile-node node #f numbers) group-count names (first-test node))))

(def (char-at (str : :string) (i : :fixnum))
  (and (fx< i (string-length str)) (string-ref str i)))
(def (hex-digit? (c : :char))
  (or (char<=? #\0 c #\9) (char<=? #\a c #\f) (char<=? #\A c #\F)))

;; a string can't have one half of a surrogate pair, so nothing matches these
(def (code->char n)
  (if (fx<= #xd800 n #xdfff) #\xfffd (integer->char n)))

;;; tests for a character

(def (line-terminator? c)
  (memv c '(#\newline #\return #\x2028 #\x2029)))
(def (digit? (c : :char)) (char<=? #\0 c #\9))
(def (word? (c : :char))
  (or (char<=? #\a c #\z) (char<=? #\A c #\Z) (char<=? #\0 c #\9) (eqv? c #\_)))
;; 22.2.2.9.3 WordCharacters: with `i` and `u` also ſ and the Kelvin sign
(def (folded-word? (c : :char))
  (or (word? c) (memv c '(#\x17f #\x212a))))
(def (space? (c : :char))
  (let (n (char->integer c))
    (or (fx<= 9 n 13) (fx= n 32) (fx= n 160)
        (and (fx> n 160)
             (or (fx= n #x1680) (fx<= #x2000 n #x200a) (memv n '(#x2028 #x2029 #x202f #x205f #x3000 #xfeff)))))))

(def (complement test)
  (lambda (c) (not (test c))))

(def (any-of test tests)
  (if (null? tests)
    test
    (lambda (c) (or (test c) (ormap (lambda (test) (test c)) tests)))))

;; `codes` are pairs: the first and the last
(def (code-test codes)
  (match codes
    ([] (lambda (c) #f))
    ([[from . to]] (lambda (c) (fx<= from (char->integer c) to)))
    (else
     (lambda (c)
       (let (n (char->integer c))
         (let loop ((rest codes))
           (match rest
             ([[from . to] . rest] (or (fx<= from n to) (loop rest)))
             (else #f))))))))

;; 22.2.2.7.3 Canonicalize: whether the test is true for a character that's the same without case
(def (ignoring-case test unicode?)
  (def others (if unicode? [only-unicode-cases ... more-cases ...] more-cases))
  (lambda (c)
    (or (test c)
        (let ((up (char-upcase c)) (down (char-downcase c)))
          (or (test up) (test down)
              (let loop ((rest others))
                (match rest
                  ([same . rest] (if (memv c same) (ormap test same) (loop rest)))
                  (else #f))))))))

;; where there are more than two
(def more-cases
  (map string->list
       '("\x3c3;\x3c2;\x3a3;" "\x3b2;\x3d0;\x392;" "\x3b5;\x3f5;\x395;" "\x3b8;\x3d1;\x398;" "\x3ba;\x3f0;\x39a;"
         "\xb5;\x3bc;\x39c;" "\x3c0;\x3d6;\x3a0;" "\x3c1;\x3f1;\x3a1;" "\x3c6;\x3d5;\x3a6;" "\x1e61;\x1e9b;\x1e60;"
         "\x3b9;\x345;\x1fbe;\x399;" "\x1c5;\x1c4;\x1c6;" "\x1c8;\x1c7;\x1c9;" "\x1cb;\x1ca;\x1cc;" "\x1f2;\x1f1;\x1f3;")))
;; “If cu's value ≥ 128 and ch's value < 128, return ch”, or where only the case folding is the same
(def only-unicode-cases
  (map string->list
       '("sS\x17f;" "kK\x212a;" "\xe5;\xc5;\x212b;" "\x3c9;\x3a9;\x2126;" "\xdf;\x1e9e;" "\x3b8;\x3d1;\x398;\x3f4;")))

(def (same-ignoring-case? (a : :char) (b : :char))
  (or (eqv? a b) (eqv? (char-upcase a) (char-upcase b)) (eqv? (char-downcase a) (char-downcase b))
      (ormap (lambda (same) (and (memv a same) (memv b same) #t)) more-cases)))

;; the same test, with a table for ASCII
(def (fast-test test)
  (let (table (make-vector 128 #f))
    (let loop ((i 0))
      (when (fx< i 128)
        (vector-set! table i (and (test (integer->char i)) #t))
        (loop (fx1+ i))))
    (lambda (c)
      (let (n (char->integer c))
        (if (fx< n 128) (##vector-ref table n) (test c))))))

;;; 22.2.2.9.7 CharacterClassEscape :: `p{` UnicodePropertyValueExpression `}`

(def (range-search (ranges : :vector) (step : :fixnum) (n : :fixnum))
  (let loop ((low 0) (high (fxquotient (vector-length ranges) step)))
    (if (fx= low high)
      #f
      (let* ((middle (fxquotient (fx+ low high) 2)) (i (fx* middle step)))
        (cond
         ((fx< n (vector-ref ranges i)) (loop low middle))
         ((fx> n (vector-ref ranges (fx1+ i))) (loop (fx1+ middle) high))
         (else i))))))

(def (index-of (v : :vector) x)
  (let loop ((i 0))
    (cond
     ((fx= i (vector-length v)) #f)
     ((eq? (vector-ref v i) x) i)
     (else (loop (fx1+ i))))))

(def long-categories
  '((Uppercase_Letter . Lu) (Lowercase_Letter . Ll) (Titlecase_Letter . Lt) (Modifier_Letter . Lm)
    (Other_Letter . Lo) (Nonspacing_Mark . Mn) (Spacing_Mark . Mc) (Enclosing_Mark . Me)
    (Decimal_Number . Nd) (digit . Nd) (Letter_Number . Nl) (Other_Number . No)
    (Connector_Punctuation . Pc) (Dash_Punctuation . Pd) (Open_Punctuation . Ps)
    (Close_Punctuation . Pe) (Initial_Punctuation . Pi) (Final_Punctuation . Pf)
    (Other_Punctuation . Po) (Math_Symbol . Sm) (Currency_Symbol . Sc) (Modifier_Symbol . Sk)
    (Other_Symbol . So) (Space_Separator . Zs) (Line_Separator . Zl) (Paragraph_Separator . Zp)
    (Control . Cc) (cntrl . Cc) (Format . Cf) (Surrogate . Cs) (Private_Use . Co)
    (Unassigned . Cn)))
(def category-groups
  '((L Lu Ll Lt Lm Lo) (Letter Lu Ll Lt Lm Lo) (LC Lu Ll Lt) (Cased_Letter Lu Ll Lt)
    (M Mn Mc Me) (Mark Mn Mc Me) (Combining_Mark Mn Mc Me) (N Nd Nl No) (Number Nd Nl No)
    (P Pc Pd Ps Pe Pi Pf Po) (Punctuation Pc Pd Ps Pe Pi Pf Po) (punct Pc Pd Ps Pe Pi Pf Po)
    (S Sm Sc Sk So) (Symbol Sm Sc Sk So) (Z Zs Zl Zp) (Separator Zs Zl Zp)
    (C Cc Cf Cs Co Cn) (Other Cc Cf Cs Co Cn)))

(def (category c)
  (let (i (range-search category-ranges 3 (char->integer c)))
    (if i (vector-ref categories (vector-ref category-ranges (fx+ i 2))) 'Cn)))

(def (category-test name)
  (cond
   ((assq name category-groups) => (lambda (p) (let (names (cdr p)) (lambda (c) (memq (category c) names)))))
   (else
    (let (name (cond ((assq name long-categories) => cdr) (else name)))
      (and (or (eq? name 'Cn) (index-of categories name))
           (lambda (c) (eq? (category c) name)))))))

(def (script-test name)
  (let* ((name (cond ((assq name script-aliases) => cdr) (else name)))
         (index (index-of script-names name)))
    (and index
         (lambda (c)
           (let (i (range-search script-ranges 3 (char->integer c)))
             (and i (eq? (vector-ref script-ranges (fx+ i 2)) index)))))))

;; “\p{Script_Extensions=...}”: a character can be used in more than one script
(def (script-extensions-test name)
  (let ((own? (script-test name)) (name (cond ((assq name script-aliases) => cdr) (else name))))
    (and own?
         (let (more (cond ((assq name script-extensions) => cdr) (else #())))
           (lambda (c)
             (let (n (char->integer c))
               (or (range-search more 2 n)
                   (and (own? c) (not (range-search script-exceptions 2 n))))))))))

(def short-properties
  '((Alpha . Alphabetic) (Upper . Uppercase) (Lower . Lowercase) (space . White_Space) (EPres . Emoji_Presentation)
    (EMod . Emoji_Modifier) (EBase . Emoji_Modifier_Base) (EComp . Emoji_Component)
    (ExtPict . Extended_Pictographic) (Ideo . Ideographic) (Hex . Hex_Digit) (Dia . Diacritic)
    (DI . Default_Ignorable_Code_Point) (RI . Regional_Indicator) (VS . Variation_Selector)
    (QMark . Quotation_Mark) (STerm . Sentence_Terminal) (Term . Terminal_Punctuation)
    (IDS . ID_Start) (IDC . ID_Continue) (AHex . ASCII_Hex_Digit) (XIDS . XID_Start) (XIDC . XID_Continue)
    (LOE . Logical_Order_Exception) (SD . Soft_Dotted) (Bidi_C . Bidi_Control) (Bidi_M . Bidi_Mirrored)
    (Join_C . Join_Control) (CI . Case_Ignorable) (Dep . Deprecated) (Ext . Extender) (Gr_Base . Grapheme_Base)
    (Gr_Ext . Grapheme_Extend) (IDSB . IDS_Binary_Operator) (IDST . IDS_Trinary_Operator)
    (NChar . Noncharacter_Code_Point) (Pat_Syn . Pattern_Syntax) (Pat_WS . Pattern_White_Space)
    (UIdeo . Unified_Ideograph)))

(def (binary-test name)
  (let (name (cond ((assq name short-properties) => cdr) (else name)))
    (case name
      ((Any) (lambda (c) #t))
      ((Assigned) (lambda (c) (not (eq? (category c) 'Cn))))
      ((ASCII) (lambda (c) (fx< (char->integer c) 128)))
      ((ASCII_Hex_Digit) hex-digit?)
      ((White_Space) (lambda (c) (or (and (space? c) (not (eqv? c #\xfeff))) (eqv? c #\x85))))
      ((ID_Start) (lambda (c) (and (id-start-char? c) (not (memv c '(#\$ #\_))))))
      ((ID_Continue) (lambda (c) (and (id-part-char? c) (not (memv c '(#\$ #\x200c #\x200d))))))
      (else
       (let (ranges (assq name binary-ranges))
         (and ranges
              (lambda (c) (range-search (cdr ranges) 2 (char->integer c)))))))))

(def (property-test (str : :string) fail)
  (let (i (string-index str #\=))
    (or (if i
          (let ((name (substring str 0 i))
                (value (string->symbol (substring str (fx1+ i) (string-length str)))))
            (cond
             ((member name '("General_Category" "gc")) (category-test value))
             ((member name '("Script_Extensions" "scx")) (script-extensions-test value))
             (else (script-test value))))
          (let (name (string->symbol str))
            (or (category-test name) (binary-test name))))
        (fail (string-append "`\\p{" str "}` isn't supported")))))

;;; the tree to matchers

;; a test for the first character, if it's the same for all matches
(def (first-test node)
  (match node
    (['char test . _] test)
    (['seq first . _] (first-test first))
    (['group _ node] (first-test node))
    (['or . nodes]
     (let (tests (map first-test nodes))
       (and (andmap values tests)
            (lambda (c) (ormap (lambda (test) (test c)) tests)))))
    (['repeat node min . _] (and (fx> min 0) (first-test node)))
    (else #f)))

;; `back?` is for what is in a `(?<=...)`, where the direction is backward
(def (compile-node node back? numbers)
  (def (compile node) (compile-node node back? numbers))
  (match node
    (['empty] (lambda (st i k) (k i)))
    (['char test . _] (char-matcher test back?))
    (['strings strings test ic]
     (let* ((strings (list-sort (lambda (a b) (fx> (string-length a) (string-length b))) strings))
            (longer (filter (lambda (str) (fx> (string-length str) 0)) strings)))
       (or-matcher (append (map (lambda (str)
                                  (seq-matcher
                                   (map (lambda (c)
                                          (char-matcher (if ic (cut same-ignoring-case? <> c) (cut eqv? <> c)) back?))
                                        (string->list str))
                                   back?))
                                longer)
                           [(char-matcher test back?)]
                           (if (eq? (length longer) (length strings)) [] [(lambda (st i k) (k i))])))))
    (['seq . nodes] (seq-matcher (compile-all nodes back? numbers) back?))
    (['or . nodes] (or-matcher (map compile nodes)))
    (['group n node] (group-matcher n (compile node) back?))
    (['repeat ['char test . _] min max greedy? . _]
     (char-repeat-matcher test min max greedy? back?))
    (['repeat node min max greedy? first-group last-group]
     (repeat-matcher (compile node) min max greedy? first-group last-group))
    (['look node ahead? negative?]
     (look-matcher (compile-node node (not ahead?) numbers) negative?))
    (['reference name-or-numbers ic]
     (reference-matcher (if (string? name-or-numbers) (numbers name-or-numbers) name-or-numbers) ic back?))
    (['start multiline?]
     (lambda (st i k)
       (and (or (fx= i 0)
                (and multiline? (line-terminator? (string-ref (&State-text st) (fx1- i)))))
            (k i))))
    (['end multiline?]
     (lambda (st i k)
       (and (or (fx= i (&State-size st))
                (and multiline? (line-terminator? (string-ref (&State-text st) i))))
            (k i))))
    (['boundary negative? ic]
     (let (word? (if ic folded-word? word?))
       (def (word-at? st i)
         (and (fx>= i 0) (fx< i (&State-size st)) (word? (string-ref (&State-text st) i)) #t))
       (lambda (st i k)
         (and (if (eq? (word-at? st (fx1- i)) (word-at? st i)) negative? (not negative?))
              (k i)))))))

;; characters without `i` after each other become a string
(def (compile-all nodes back? numbers)
  (let loop ((rest nodes) (matchers []))
    (match rest
      ([] (reverse matchers))
      ([['char _ (? char? a)] ['char _ (? char? b)] . _]
       (let collect ((rest rest) (chars []))
         (match rest
           ([['char _ (? char? c)] . rest] (collect rest [c . chars]))
           (else (loop rest [(string-matcher (list->string (reverse chars)) back?) . matchers])))))
      ([node . rest] (loop rest [(compile-node node back? numbers) . matchers])))))

(def (string-matcher (str : :string) back?)
  (let (n (string-length str))
    (lambda (st i k)
      (let ((start (if back? (fx- i n) i)) (text (&State-text st)))
        (and (fx>= start 0) (fx<= (fx+ start n) (&State-size st))
             (let loop ((j 0))
               (or (fx= j n)
                   (and (eq? (string-ref text (fx+ start j)) (string-ref str j))
                        (loop (fx1+ j)))))
             (k (if back? start (fx+ start n))))))))

(def (char-matcher test back?)
  (if back?
    (lambda (st i k)
      (and (fx> i 0) (test (string-ref (&State-text st) (fx1- i))) (k (fx1- i))))
    (lambda (st i k)
      (and (fx< i (&State-size st)) (test (string-ref (&State-text st) i)) (k (fx1+ i))))))

(def (seq-matcher matchers back?)
  (match (if back? (reverse matchers) matchers)
    ([] (lambda (st i k) (k i)))
    ([m] m)
    ([m . rest]
     (let (next (seq-matcher rest #f))
       (lambda (st i k) (m st i (lambda (j) (next st j k))))))))

(def (or-matcher matchers)
  (match matchers
    ([m] m)
    ([m . rest]
     (let (next (or-matcher rest))
       (lambda (st i k) (or (m st i k) (next st i k)))))))

(def (group-matcher (n : :fixnum) m back?)
  (let* ((start (fx* 2 n)) (end (fx1+ start)))
    (lambda (st i k)
      (m st i
         (lambda (j)
           (let* ((groups (&State-groups st))
                  (old-start (vector-ref groups start)) (old-end (vector-ref groups end)))
             (vector-set! groups start (if back? j i))
             (vector-set! groups end (if back? i j))
             (or (k j)
                 (begin
                   (vector-set! groups start old-start)
                   (vector-set! groups end old-end)
                   #f))))))))

;; a loop for one character, which needs no continuation for each
(def (char-repeat-matcher test min max greedy? back?)
  (let (step (if back? -1 1))
    (lambda (st i k)
      (let ((text (&State-text st)) (size (&State-size st)))
        (def (match? j)
          (if back?
            (and (fx> j 0) (test (string-ref text (fx1- j))))
            (and (fx< j size) (test (string-ref text j)))))
        (let first ((n 0) (j i))
          (cond
           ((fx< n min) (and (match? j) (first (fx1+ n) (fx+ j step))))
           (greedy?
            (let more ((n n) (j* j))
              (if (and (or (not max) (fx< n max)) (match? j*))
                (more (fx1+ n) (fx+ j* step))
                (let back ((j* j*))
                  (or (k j*)
                      (and (not (fx= j* j)) (back (fx- j* step))))))))
           (else
            (let more ((n n) (j j))
              (or (k j)
                  (and (or (not max) (fx< n max)) (match? j) (more (fx1+ n) (fx+ j step))))))))))))

;; 22.2.2.3.1 RepeatMatcher
(def (repeat-matcher m min max greedy? first-group last-group)
  (let ((from (fx* 2 first-group)) (to (fx* 2 (fx1+ last-group))))
    (lambda (st i k)
      (def (clear-groups!)
        ;; what was there, to put it back
        (if (fx< from to)
          (let* ((groups (&State-groups st)) (old (subvector groups from to)))
            (vector-fill! groups #f from to)
            old)
          #f))
      (def (restore-groups! old)
        (when old
          (subvector-move! old 0 (vector-length old) (&State-groups st) from))
        #f)
      (let loop ((n 0) (i i))
        (def (again)
          (let (old (clear-groups!))
            (or (m st i (lambda (j)
                          ;; “If min = 0 and y's endIndex = x's endIndex, return failure.”
                          (if (and (fx>= n min) (fx= i j)) #f (loop (fx1+ n) j))))
                (restore-groups! old))))
        (cond
         ((fx< n min) (again))
         ((and max (fx>= n max)) (k i))
         (greedy? (or (again) (k i)))
         (else (or (k i) (again))))))))

(def (look-matcher m negative?)
  (lambda (st i k)
    (let* ((groups (&State-groups st)) (old (vector-copy groups)))
      (def (restore!)
        (subvector-move! old 0 (vector-length old) groups 0)
        #f)
      (if (m st i (lambda (j) #t))
        (if negative?
          (restore!)
          (or (k i) (restore!)))
        (and negative? (k i))))))

;; 22.2.2.7.2 BackreferenceMatcher. With the same name twice, it's the group that has a match.
(def (reference-matcher numbers ic back?)
  (lambda (st i k)
    (let* ((groups (&State-groups st)) (text (&State-text st))
           (n (find (lambda (n) (vector-ref groups (fx1+ (fx* 2 n)))) numbers)))
      (if n
        (let* ((from (vector-ref groups (fx* 2 n)))
               (size (fx- (vector-ref groups (fx1+ (fx* 2 n))) from))
               (start (if back? (fx- i size) i)))
          (and (fx>= start 0) (fx<= (fx+ start size) (&State-size st))
               (let loop ((j 0))
                 (or (fx= j size)
                     (let ((a (string-ref text (fx+ from j))) (b (string-ref text (fx+ start j))))
                       (and (if ic (same-ignoring-case? a b) (eqv? a b))
                            (loop (fx1+ j))))))
               (k (if back? start (fx+ start size)))))
        (k i)))))
