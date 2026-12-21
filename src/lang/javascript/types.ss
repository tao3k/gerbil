;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; which local variables are always numbers, for compiler.ss
;;;
;;; The type of an expression or variable is
;;;   int      a fixnum
;;;   float    a flonum
;;;   number   one of both
;;;   #f       not known
;;;
;;; The type of a variable comes from all its assignments, which are all in the scope of its
;;; declaration. So this is only for variables that nothing uses before they have a value.
(import ./parser
        (only-in ./operator normalize max-integer))
(export #t)

;; calls (visit node) for each node in `x`, and for those in it if the result isn't #f
(def (walk visit x)
  (cond
   ((Node? x) (when (visit x) (for-each-child (cut walk visit <>) x)))
   ((pair? x) (for-each (cut walk visit <>) x))))

;; the type of a value that has one of these
(def (join a b)
  (cond
   ((eq? a 'none) b)
   ((eq? b 'none) a)
   ((eq? a b) a)
   ((and a b) 'number)
   (else #f)))

;; The type of an expression, where (variable-type name) is the one of a variable. It's `none` as
;; long as nothing is known about a variable in it, while `infer-types` looks for them.
(def (expression-type x variable-type)
  (let type-of ((x x))
    (cond
     ((NumericLiteral? x)
      (let (value (NumericLiteral-value x))
        (cond
         ((not (flonum? value)) #f)     ; a BigInt
         ((fixnum? (normalize value)) 'int)
         (else 'float))))
     ((IdentifierReference? x) (variable-type (IdentifierReference-name x)))
     ((ParenthesizedExpression? x) (type-of (ParenthesizedExpression-expression x)))
     ((BinaryExpression? x)
      (operator-type (BinaryExpression-operator x)
                     (type-of (BinaryExpression-left x)) (type-of (BinaryExpression-right x))))
     ((UnaryExpression? x)
      (let (type (type-of (UnaryExpression-argument x)))
        (case (UnaryExpression-operator x)
          ;; -0 is a flonum
          ((-) (cond ((not (eq? type 'int)) type) ((nonzero-literal? (UnaryExpression-argument x)) 'int) (else 'number)))
          ((+) (or type 'number))
          ((~) (if type (if (eq? type 'none) 'none 'int) #f))
          (else #f))))
     ((UpdateExpression? x) (type-of (UpdateExpression-argument x)))
     ((AssignmentExpression? x)
      (assigned-type (AssignmentExpression-operator x)
                     (type-of (AssignmentExpression-target x))
                     (type-of (AssignmentExpression-value x))))
     ((ConditionalExpression? x)
      (join (type-of (ConditionalExpression-consequent x)) (type-of (ConditionalExpression-alternate x))))
     ((CommaExpression? x) (type-of (last (CommaExpression-expressions x))))
     (else #f))))

(def (nonzero-literal? x)
  (and (number-literal? x) (not (eqv? (normalize (NumericLiteral-value x)) 0))))

(def or-operator (string->symbol "||"))
(def bit-or      (string->symbol "|"))

(def (operator-type operator a b)
  (def (either? type) (or (eq? a type) (eq? b type)))
  (cond
   ;; it's the value of one side
   ((memq operator ['&& '?? or-operator]) (join a b))
   ((memq operator ['& bit-or '^ '<< '>> '>>>])
    ;; both could be a BigInt, but not only one of them
    (cond ((or (number-type? a) (number-type? b)) 'int) ((either? 'none) 'none) (else #f)))
   ((memq operator '(- * / % **))
    (cond
     ((either? 'none) 'none)
     ;; the others can give a fixnum for two flonums
     ((and (either? 'float) (memq operator '(- * /))) 'float)
     ((or a b) 'number)
     (else #f)))
   ((eq? operator '+)
    (cond
     ((either? 'none) 'none)
     ;; the other one can be a string
     ((not (and a b)) #f)
     ((either? 'float) 'float)
     (else 'number)))
   (else #f)))

(def (number-type? type)
  (memq type '(int float number)))

;; `operator` is the one of an assignment, such as +=
(def (assigned-type operator old value)
  (if (eq? operator '=)
    value
    (let (str (symbol->string operator))
      (operator-type (string->symbol (substring str 0 (1- (string-length str)))) old value))))

;; The types of `names`, as (name . type), without those that aren't known. They are declared in
;; `scope`, which has all their assignments. `types` are for the other variables.
(def (infer-types names scope types)
  (let ((declared (make-hash-table-eq)) (sources []) (unknown [])
        ;; how many assignments and updates each name has, and what the update of a loop stays below
        (writes (make-hash-table-eq)) (bounds (make-hash-table-eq)))
    (def (write! name)
      (hash-update! writes name 1+ 0))
    ;; `i++` and `i--` of an `int` stay one if the loop's test keeps them in the range of a safe
    ;; integer, and nothing else assigns `i`. Otherwise they can round to a flonum. The loop has to
    ;; declare `i`: a variable of an outer function could be stepped again by a call in the body
    ;; that runs the same loop, after the test.
    (def (step-type node name type-of)
      (let (bound (hash-get bounds node))
        (cond
         ((not (and bound (eqv? (hash-get writes name) 1))) 'number)
         ((eq? bound #t) 'int)
         (else (let (type (type-of bound)) (if (memq type '(int none)) type 'number))))))
    (def (source! name make-type)
      (when (memq name names)
        (set! sources [[name . make-type] . sources])))
    (def (unknown! x)
      (walk (lambda (node)
              (when (IdentifierReference? node)
                (set! unknown [(IdentifierReference-name node) . unknown]))
              #t)
            x))
    (def (declaration! target initializer)
      (if (BindingIdentifier? target)
        (source! (BindingIdentifier-name target)
                 (lambda (type-of) (and initializer (type-of initializer))))
        (walk (lambda (node)
                (when (BindingIdentifier? node)
                  (set! unknown [(BindingIdentifier-name node) . unknown]))
                #t)
              target)))
    (walk
     (lambda (node)
       (cond
        ((BindingIdentifier? node)
         (hash-update! declared (BindingIdentifier-name node) 1+ 0))
        ((LexicalBinding? node)
         (declaration! (LexicalBinding-target node) (LexicalBinding-initializer node)))
        ((VariableDeclaration? node)
         (declaration! (VariableDeclaration-target node) (VariableDeclaration-initializer node)))
        ((ForStatement? node)
         (let ((update (bare* (ForStatement-update node))) (test (ForStatement-test node)))
           (when (and test (UpdateExpression? update) (IdentifierReference? (bare (UpdateExpression-argument update))))
             (let* ((name (IdentifierReference-name (bare (UpdateExpression-argument update))))
                    (bound (and (memq name (loop-names (ForStatement-initializer node)))
                                (step-bound (bare test) (UpdateExpression-operator update) name))))
               (when bound (hash-put! bounds update bound))))))
        ((UpdateExpression? node)
         (let (target (bare (UpdateExpression-argument node)))
           (when (IdentifierReference? target)
             (let (name (IdentifierReference-name target))
               (write! name)
               (source! name (lambda (type-of)
                               (let (old (type-of target))
                                 (if (eq? old 'int) (step-type node name type-of) old))))))))
        ((AssignmentExpression? node)
         (let ((target (bare (AssignmentExpression-target node))) (value (AssignmentExpression-value node))
               (operator (AssignmentExpression-operator node)))
           (cond
            ((IdentifierReference? target)
             (write! (IdentifierReference-name target))
             (source! (IdentifierReference-name target)
                      (lambda (type-of)
                        (assigned-type operator (type-of target) (type-of value)))))
            ((or (ObjectAssignmentPattern? target) (ArrayAssignmentPattern? target))
             (unknown! target)))))
        ((ForInStatement? node) (unless-declared unknown! (ForInStatement-left node)))
        ((ForOfStatement? node) (unless-declared unknown! (ForOfStatement-left node))))
       #t)
     scope)
    ;; From `none`, the types can only get wider, so this ends
    (let loop ((found (filter-map (lambda (name)
                                    (and (eqv? (hash-get declared name) 1)
                                         (not (memq name unknown))
                                         (cons name 'none)))
                                  names)))
      (def (variable-type name)
        (cond
         ((assq name found) => cdr)
         ;; a name that is declared in the scope can be another variable there
         ((or (memq name names) (hash-get declared name)) #f)
         ((assq name types) => cdr)
         (else #f)))
      (def (type-of x) (expression-type x variable-type))
      (let (new (map (lambda (p)
                       (cons (car p)
                             (foldl (lambda (source type)
                                      (if (eq? (car source) (car p))
                                        (join type ((cdr source) type-of))
                                        type))
                                    (cdr p) sources)))
                     found))
        (if (equal? new found)
          (filter (lambda (p) (number-type? (cdr p))) found)
          (loop new))))))

(def (unless-declared f left)
  (unless (or (ForDeclaration? left) (VariableDeclaration? left)) (f left)))

(def (bare x)
  (if (ParenthesizedExpression? x) (bare (ParenthesizedExpression-expression x)) x))

;; not a BigInt
(def (number-literal? x)
  (and (NumericLiteral? x) (flonum? (NumericLiteral-value x))))

(def (bare* x)
  (and x (bare x)))

;; the names that the start of a `for` declares, as in `let i = 0, j = 1`
(def (loop-names init)
  (def (target-name target)
    (and (BindingIdentifier? target) (BindingIdentifier-name target)))
  (cond
   ((LexicalDeclaration? init)
    (filter-map (lambda (b) (target-name (LexicalBinding-target b))) (LexicalDeclaration-bindings init)))
   ((VariableStatement? init)
    (filter-map (lambda (d) (target-name (VariableDeclaration-target d))) (VariableStatement-declarations init)))
   (else [])))

;; For a loop `for (...; test; i++)`: what keeps `i` below the largest safe integer before each
;; step, or #f if `test` doesn't. It's an expression that has to be an `int`, or #t for a constant
;; one, which is never more than 2^53 - 2. `i--` is the same with `>`.
(def (step-bound test operator name)
  (def (variable? x)
    (let (x (bare x)) (and (IdentifierReference? x) (eq? (IdentifierReference-name x) name))))
  (def (constant? x)
    (eq? (expression-type x (lambda (_) #f)) 'int))
  (and (BinaryExpression? test)
       (let ((op (BinaryExpression-operator test))
             (left (BinaryExpression-left test)) (right (BinaryExpression-right test)))
         ;; as `i < n`, with the variable on the left
         (let-values (((op other)
                       (cond
                        ((variable? left) (values op right))
                        ((variable? right) (values (case op ((<) '>) ((>) '<) ((<=) '>=) ((>=) '<=) (else #f)) left))
                        (else (values #f #f)))))
           (case operator
             ((++) (case op ((<) other) ((<=) (constant? other)) (else #f)))
             ((--) (case op ((>) other) ((>=) (constant? other)) (else #f)))
             (else #f))))))
