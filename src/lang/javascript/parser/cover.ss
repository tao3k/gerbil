;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the cover grammars of ECMAScript: from expressions to patterns and parameters
;;;
;;; Whether `{a, b}` or `(a, b)` is an expression is only clear at the `=` or `=>` after it.
;;; So the grammar has cover grammars, which match both, and says what they stand for once
;;; that is known.
;;;
;;; The quotes are from ECMA-262, 17th edition.
(import (only-in :std/text/parsec/transformer error-at)
        ./ast)
(export raise-syntax-error-at
        expression->assignment-target
        expression->binding-element
        cover->parameters
        arguments->parameters)

;; “a Syntax Error”, as an exception that no `or` or `try` stops
(def (raise-syntax-error-at (node : Node) (message : :string))
  (raise (error-at node.start message)))

;;; assignment patterns

;; 13.15.1: “AssignmentExpression : LeftHandSideExpression `=` AssignmentExpression. If
;; |LeftHandSideExpression| is either an |ObjectLiteral| or an |ArrayLiteral|,
;; |LeftHandSideExpression| must cover an |AssignmentPattern|.” The rules for the other targets
;; are in early-errors.ss.
;;
;; DestructuringAssignmentTarget[Yield, Await] :
;;   LeftHandSideExpression[?Yield, ?Await]
(def (expression->assignment-target (e : Node))
  (cond
   ((ObjectLiteral? e) (object->pattern e assignment))
   ((ArrayLiteral? e)  (array->pattern e assignment))
   (else e)))

;;; parameters

;; 15.3.1: “ArrowParameters : CoverParenthesizedExpressionAndArrowParameterList.
;; |CoverParenthesizedExpressionAndArrowParameterList| must cover an |ArrowFormalParameters|.”
(def (cover->parameters (cover : CoverParenthesizedExpressionAndArrowParameterList))
  => :list
  (let (parameters (map expression->binding-element cover.expressions))
    (if cover.rest
      (append parameters [cover.rest])
      parameters)))

;; 15.9.1: “AsyncArrowFunction : CoverCallExpressionAndAsyncArrowHead `=>` AsyncConciseBody.
;; |CoverCallExpressionAndAsyncArrowHead| must cover an |AsyncArrowHead|.”
(def (arguments->parameters (arguments : :list))
  => :list
  (match arguments
    ([] [])
    ([(? SpreadElement? e)]
     (using (e :- SpreadElement)
       [(BindingRestElement e.start e.end (spread-target e binding))]))
    ([e . rest]
     (cons (expression->binding-element e) (arguments->parameters rest)))))

;; BindingElement[Yield, Await] :
;;   SingleNameBinding[?Yield, ?Await]
;;   BindingPattern[?Yield, ?Await] Initializer[+In, ?Yield, ?Await]?
(def (expression->binding-element (e : Node))
  (expression->element e binding))

(def (expression->binding-target (e : Node))
  (cond
   ((IdentifierReference? e)
    (using (e :- IdentifierReference)
      (BindingIdentifier e.start e.end e.name)))
   ((ObjectLiteral? e) (object->pattern e binding))
   ((ArrayLiteral? e)  (array->pattern e binding))
   ((ObjectAssignmentPattern? e)
    (using (e :- ObjectAssignmentPattern)
      (ObjectBindingPattern e.start e.end
                            (map assignment->binding e.properties)
                            (and e.rest (rest-identifier e.rest)))))
   ((ArrayAssignmentPattern? e)
    (using (e :- ArrayAssignmentPattern)
      (ArrayBindingPattern e.start e.end
                           (map (lambda (x) (and x (assignment->binding x))) e.elements)
                           (and e.rest (expression->binding-target e.rest)))))
   (else
    (raise-syntax-error-at e "this can't be a parameter"))))

;; In `([a] = b) => 1`, the `[a]` is a part of an assignment, and became a pattern of that.
(def (assignment->binding (x : Node))
  (cond
   ((AssignmentProperty? x)
    (using (x :- AssignmentProperty)
      (BindingProperty x.start x.end x.name (assignment->binding x.element))))
   (else
    (using (x :- AssignmentElement)
      (BindingElement x.start x.end (expression->binding-target x.target) x.initializer)))))

;; “BindingRestProperty : `...` BindingIdentifier”: no pattern
(def (rest-identifier (e : Node))
  (if (IdentifierReference? e)
    (expression->binding-target e)
    (raise-syntax-error-at e "the rest of an object can only be a name here")))

;;; both

;; The two kinds of patterns have the same form. What is different is the targets, and the
;; struct for each part.
(defstruct pattern-kind (target rest-target object array property element)
  final: #t)

(def assignment
  (make-pattern-kind expression->assignment-target
                     (lambda (e)
                       ;; “It is a Syntax Error if |DestructuringAssignmentTarget| is either an
                       ;; |ArrayLiteral| or an |ObjectLiteral|.”
                       (if (or (ArrayLiteral? e) (ObjectLiteral? e))
                         (raise-syntax-error-at e "the rest of an object can't be a pattern")
                         e))
                     make-ObjectAssignmentPattern
                     make-ArrayAssignmentPattern
                     make-AssignmentProperty
                     make-AssignmentElement))

(def binding
  (make-pattern-kind expression->binding-target
                     rest-identifier
                     make-ObjectBindingPattern
                     make-ArrayBindingPattern
                     make-BindingProperty
                     make-BindingElement))

;; a target, with an initializer if it's `target = value`
(def (expression->element (e : Node) (kind : pattern-kind))
  (if (and (AssignmentExpression? e)
           (eq? (AssignmentExpression-operator e) '=))
    (using (e :- AssignmentExpression)
      (kind.element e.start e.end
                    ;; this has been through expression->assignment-target already
                    (if (eq? kind assignment) e.target (kind.target e.target))
                    e.value))
    (kind.element (Node-start e) (Node-end e) (kind.target e) #f)))

;; Two values: all but the last one and that one if it's a SpreadElement, or all and #f
(def (split-rest (elements : :list))
  (let loop ((rest elements) (acc []))
    (match rest
      ([] (values elements #f))
      ([(? SpreadElement? last)] (values (reverse acc) last))
      ([(? SpreadElement? e) . _] (raise-rest-error e))
      ([x . rest] (loop rest [x . acc])))))

(def (raise-rest-error e)
  (raise-syntax-error-at e "the rest has to be the last one, without a comma"))

(def (spread-target (e : SpreadElement) (kind : pattern-kind))
  (if e.comma?
    (raise-rest-error e)
    (kind.target e.expression)))

;; ArrayAssignmentPattern :                          and the same for ArrayBindingPattern
;;   `[` Elision? AssignmentRestElement? `]`
;;   `[` AssignmentElementList `]`
;;   `[` AssignmentElementList `,` Elision? AssignmentRestElement? `]`
(def (array->pattern (e : ArrayLiteral) (kind : pattern-kind))
  (let ((values elements last) (split-rest e.elements))
    (kind.array e.start e.end
                (map (lambda (x) (and x (expression->element x kind))) elements)
                (and last (spread-target last kind)))))

;; ObjectAssignmentPattern :                         and the same for ObjectBindingPattern
;;   `{` `}`
;;   `{` AssignmentRestProperty `}`
;;   `{` AssignmentPropertyList `}`
;;   `{` AssignmentPropertyList `,` AssignmentRestProperty? `}`
(def (object->pattern (e : ObjectLiteral) (kind : pattern-kind))
  (let ((values properties last) (split-rest e.properties))
    (kind.object e.start e.end
                 (map (cut property->pattern <> kind) properties)
                 (and last
                      (using (last :- SpreadElement)
                        (if last.comma?
                          (raise-rest-error last)
                          (kind.rest-target last.expression)))))))

;; AssignmentProperty[Yield, Await] :
;;   IdentifierReference[?Yield, ?Await] Initializer[+In, ?Yield, ?Await]?
;;   PropertyName[?Yield, ?Await] `:` AssignmentElement[?Yield, ?Await]
(def (property->pattern (x : Node) (kind : pattern-kind))
  (cond
   ((IdentifierReference? x)
    (expression->element x kind))
   ((CoverInitializedName? x)
    (using (x :- CoverInitializedName)
      (kind.element x.start x.end (kind.target x.name) x.initializer)))
   ((PropertyDefinition? x)
    (using (x :- PropertyDefinition)
      (kind.property x.start x.end x.name (expression->element x.value kind))))
   (else
    (raise-syntax-error-at x "a method can't be in a pattern"))))
