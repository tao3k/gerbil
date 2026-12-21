;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 22.2 RegExp Objects; pattern.ss is what does the matching
(import ../object ../operator ../runtime ../pattern ./define ./object ./text)
(export #t)

(defstruct (JSRegExp JSObject) (pattern (source : :string) (flags : :string))
  final: #t)

(def RegExp.prototype (new-object))
(add-class-name! JSRegExp? "RegExp")

(def (syntax-error message)
  (raise (new-error SyntaxError.prototype message)))

(def (new-regexp source flags (proto RegExp.prototype))
  => JSRegExp
  (let* ((pattern (compile-pattern source flags syntax-error))
         (regexp (make-JSRegExp proto empty-shape #() #t pattern source flags)))
    (own-put! regexp 'lastIndex 0 WRITABLE)
    regexp))

(set-make-regexp! (lambda (source flags) (new-regexp source flags)))

(def (check-regexp x)
  (unless (JSRegExp? x) (throw-type-error "this is not a regular expression"))
  x)

(def RegExp
  (let (make (lambda (proto pattern flags)
               (if (JSRegExp? pattern)
                 (new-regexp (JSRegExp-source pattern)
                             (if (undefined? flags) (JSRegExp-flags pattern) (to-string flags)) proto)
                 (new-regexp (if (undefined? pattern) "" (to-string pattern))
                             (if (undefined? flags) "" (to-string flags)) proto))))
    (make-constructor 'RegExp RegExp.prototype
                      (fn (pattern flags)
                        (if (and (JSRegExp? pattern) (undefined? flags))
                          pattern
                          (make RegExp.prototype pattern flags)))
                      (lambda (new-target (pattern (undefined)) (flags (undefined)) . _)
                        (make (prototype-for new-target RegExp.prototype) pattern flags)))))

;; 22.2.5.1 RegExp.escape
(def-functions RegExp
  ((escape str)
   (unless (string? str) (throw-type-error "the argument has to be a string"))
   (def (hex c n)
     (let (digits (number->string (char->integer c) 16))
       (string-append (make-string (fxmax 0 (fx- n (string-length digits))) #\0) digits)))
   (let loop ((chars (string->list str)) (parts []))
     (match chars
       ([] (apply string-append (reverse parts)))
       ([c . rest]
        (loop rest
              [(cond
                ((and (null? parts) (or (char<=? #\0 c #\9) (char<=? #\a c #\z) (char<=? #\A c #\Z)))
                 (string-append "\\x" (hex c 2)))
                ((string-index "^$\\.*+?()[]{}|/" c) (string #\\ c))
                ((assv c '((#\tab . "\\t") (#\newline . "\\n") (#\vtab . "\\v") (#\page . "\\f") (#\return . "\\r")))
                 => cdr)
                ((string-index ",-=<>#&!%:;@~'`\"" c) (string-append "\\x" (hex c 2)))
                ((space? c)
                 (if (char<? c #\x100) (string-append "\\x" (hex c 2)) (string-append "\\u" (hex c 4))))
                (else (string c)))
               . parts]))))))

(def (space? c) (and (string-empty? (trim (string c))) #t))

;;; matching

(def (flag-set? (regexp : JSRegExp) c) (and (string-index regexp.flags c) #t))

;; 22.2.7.2 RegExpBuiltinExec: the groups as positions, or #f
(def (exec-groups (regexp : JSRegExp) (text : :string))
  (let* ((last (get regexp 'lastIndex)) (last (if (fixnum? last) last (to-integer last)))
         (sticky? (flag-set? regexp #\y))
         (moves? (or sticky? (flag-set? regexp #\g)))
         (start (if moves? last 0))
         (groups (and (fixnum? start) (fx<= start (string-length text))
                      (match-pattern regexp.pattern text (fxmax 0 start) sticky?))))
    (when moves?
      (put! regexp 'lastIndex (if groups (vector-ref groups 1) 0)))
    groups))

(def (group-text text groups n)
  (let (start (vector-ref groups (fx* 2 n)))
    (if start (substring text start (vector-ref groups (fx1+ (fx* 2 n)))) (undefined))))

(def (group-texts regexp text groups)
  (map (lambda (n) (group-text text groups (fx1+ n))) (iota (Pattern-groups (JSRegExp-pattern regexp)))))

;; the object with the named groups, where (value n) is that of a group
(def (named-groups regexp groups value)
  (let (names (Pattern-names (JSRegExp-pattern regexp)))
    (if (null? names)
      (undefined)
      (let (object (new-object []))
        (for-each (lambda (p)
                    (let ((key (string->key (car p))) (n (cdr p)))
                      ;; with the same name twice, the one that matched
                      (when (or (vector-ref groups (fx* 2 n)) (not (has-own-property? object key)))
                        (define-own! object key (value n)))))
                  names)
        object))))

(def (match-array regexp text groups)
  (let (array (list->array [(group-text text groups 0) (group-texts regexp text groups) ...]))
    (define-own! array 'index (vector-ref groups 0))
    (define-own! array 'input text)
    (define-own! array 'groups (named-groups regexp groups (lambda (n) (group-text text groups n))))
    (when (flag-set? regexp #\d)
      (let* ((positions (lambda (n)
                          (let (start (vector-ref groups (fx* 2 n)))
                            (if start (list->array [start (vector-ref groups (fx1+ (fx* 2 n)))]) (undefined)))))
             (indices (list->array (map positions (iota (fx1+ (Pattern-groups (JSRegExp-pattern regexp))))))))
        (define-own! indices 'groups (named-groups regexp groups positions))
        (define-own! array 'indices indices)))
    array))

(def (exec regexp text)
  (let (groups (exec-groups regexp text))
    (if groups (match-array regexp text groups) [])))

;; after an empty match, the next one can't be at the same place
(def (advance! regexp groups)
  (when (eqv? (vector-ref groups 0) (vector-ref groups 1))
    (put! regexp 'lastIndex (fx1+ (vector-ref groups 1)))))

;; all matches from the start
(def (all-groups regexp text)
  (put! regexp 'lastIndex 0)
  (let loop ((found []))
    (let (groups (exec-groups regexp text))
      (if groups
        (begin (advance! regexp groups) (loop [groups . found]))
        (reverse found)))))

(def-methods RegExp.prototype
  ((exec this text) (exec (check-regexp this) (to-string text)))
  ((test this text) (and (exec-groups (check-regexp this) (to-string text)) #t))
  ((toString this) (string-append "/" (to-string (get this 'source)) "/" (to-string (get this 'flags)))))

(def (escaped-source source)
  (if (string-empty? source)
    "(?:)"
    ;; a `/` or the end of a line can't be in a literal
    (let loop ((chars (string->list source)) (class? #f) (result []))
      (match chars
        ([] (list->string (reverse result)))
        ([#\\ c . rest] (loop rest class? [c #\\ . result]))
        ([#\/ . rest] (loop rest class? (if class? [#\/ . result] [#\/ #\\ . result])))
        ([#\newline . rest] (loop rest class? [#\n #\\ . result]))
        ([c . rest] (loop rest (cond ((eqv? c #\[) #t) ((eqv? c #\]) #f) (else class?)) [c . result]))))))

(def-getters RegExp.prototype
  ((source this) (if (eq? this RegExp.prototype) "(?:)" (escaped-source (JSRegExp-source (check-regexp this)))))
  ((flags this) (if (JSRegExp? this) (list->string (list-sort char<? (string->list (JSRegExp-flags this)))) "")))

(defrule (def-flags (name c) ...)
  (def-getters RegExp.prototype
    ((name this) (if (eq? this RegExp.prototype) (undefined) (flag-set? (check-regexp this) c))) ...))
(def-flags (hasIndices #\d) (global #\g) (ignoreCase #\i) (multiline #\m) (dotAll #\s) (unicode #\u)
  (unicodeSets #\v) (sticky #\y))

;;; what the methods of strings use

(defrule (def-symbol-methods (symbol (this . params) body ...) ...)
  (begin
    (define-own! RegExp.prototype symbol (method->property (fn/this (this . params) body ...)
                       (make-info symbol (if (memq symbol [Symbol.replace Symbol.split]) 2 1)))
      HIDDEN) ...))

(def-symbol-methods
  ;; 22.2.6.8
  (Symbol.match (this text)
   (let (text (to-string text))
     (if (flag-set? (check-regexp this) #\g)
       (let (found (all-groups this text))
         (if (null? found) [] (list->array (map (lambda (groups) (group-text text groups 0)) found))))
       (exec this text))))
  ;; 22.2.6.9
  (Symbol.matchAll (this text)
   (let* ((text (to-string text)) (regexp (check-regexp this))
          (regexp (let (copy (new-regexp (JSRegExp-source regexp) (JSRegExp-flags regexp)))
                    (put! copy 'lastIndex (get regexp 'lastIndex))
                    copy))
          (end? #f))
     (iteration->iterator
      (make-Iteration (lambda ()
                        (let (groups (and (not end?) (exec-groups regexp text)))
                          (cond
                           (groups
                            (if (flag-set? regexp #\g) (advance! regexp groups) (set! end? #t))
                            (match-array regexp text groups))
                           (else (set! end? #t) done))))
                      #f #f)
      Iterator.regexp)))
  ;; 22.2.6.11
  (Symbol.replace (this text with)
   (let* ((text (to-string text))
          (template (if (procedure? with) #f (to-string with)))
          (found (if (flag-set? (check-regexp this) #\g)
                   (all-groups this text)
                   (let (groups (exec-groups this text)) (if groups [groups] [])))))
     (let loop ((found found) (from 0) (parts []))
       (match found
         ([] (apply string-append (reverse [(substring text from (string-length text)) . parts])))
         ([groups . found]
          (let* ((start (vector-ref groups 0)) (what (group-text text groups 0))
                 (texts (group-texts this text groups))
                 (named (named-groups this groups (lambda (n) (group-text text groups n))))
                 (new (if template
                        (substitute template text what start texts named)
                        (to-string (apply with what (append texts [start text] (if (undefined? named) [] [named])))))))
            (loop found (vector-ref groups 1) [new (substring text from start) . parts])))))))
  ;; 22.2.6.12
  (Symbol.search (this text)
   (let (groups (match-pattern (JSRegExp-pattern (check-regexp this)) (to-string text) 0 (flag-set? this #\y)))
     (if groups (vector-ref groups 0) -1)))
  ;; 22.2.6.14
  (Symbol.split (this text limit)
   (let* ((text (to-string text)) (size (string-length text))
          (limit (if (undefined? limit) #xffffffff (js>>> limit 0)))
          (pattern (JSRegExp-pattern (check-regexp this))))
     (list->array
      (take*
       (if (fx= size 0)
         (if (match-pattern pattern text 0 #t) [] [text])
         (let loop ((from 0) (search 0) (parts []))
           (let (groups (and (fx< search size) (match-pattern pattern text search #f)))
             (cond
              ((or (not groups) (fx>= (vector-ref groups 0) size))
               (reverse [(substring text from size) . parts]))
              ((fx= (vector-ref groups 1) from)
               (loop from (fx1+ search) parts))
              (else
               (let (end (vector-ref groups 1))
                 (loop end (if (fx= end (vector-ref groups 0)) (fx1+ end) end)
                       (append (reverse (group-texts this text groups))
                               [(substring text from (vector-ref groups 0)) . parts]))))))))
       limit)))))
