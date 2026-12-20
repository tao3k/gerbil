;;; -*- Gerbil -*-
prelude: :gerbil/base
package: test
(import :test/parametric-provider (only-in :gerbil/runtime/error ContractViolation?))
(export check-results)

(def (retained) => :symbol (checked-retain 'ok))
(def (called) => :fixnum (run (lambda () 7)))

(def after? (comparing symbol->string string>?))
(def (ordered?)
  => :boolean
  (and (before? 'a 'b) (after? 'b 'a)))

(defstruct Label (text))

;; Exercise the same imported type parameter at two different concrete types.
(def (check-dots)
  (let (label (checked-retain (Label 'ok)))
    (and (eq? label.text 'ok)
         (= (.x (retain (retain (Point 7)))) 7)
         (= (.x (select-key label value: (Point 8))) 8)
         (= (.x (run origin)) 0)
         (= (.x (call-with-parameters origin)) 0))))

;; A callback with no declared result can still go through the checked call.
(defsyntax (expect-unknown stx)
  (syntax-case stx ()
    ((_ expr)
     (if (shallow-type #'expr)
       (raise-syntax-error #f "Unexpected shallow result type" stx #'expr)
       #'expr))))
(def (forward thunk)
  (expect-unknown (run thunk)))

(def {T} (choose first? (a : T) (b : T))
  => T
  (if first? a b))

(def (check-results)
  (let ((p (make-parameter 'outside))
        (q (make-parameter 'outside)))
    (and (check-dots)
         (ordered?)
         (eq? (forward (lambda () 'dynamic)) 'dynamic)
         (= (.x (choose #t (Point 1) (Point 2))) 1)
         (Label? (expect-unknown (choose #f (Point 1) (Label 'other))))
         (eq? (retained) 'ok)
         (equal? (retain-pair '(a . b)) '(a . b))
         (with-catch ContractViolation? (lambda () (apply retain-pair ['a]) #f))
         (= (called) 7)
         (equal? (run (lambda () (list (p) (q))) p 'first q 'second)
                 '(first second))
         (equal? (call-with-values
                     (lambda ()
                       (call-with-parameters (lambda () (values (p) (q))) p 'a q 'b))
                   list)
                 '(a b))
         (eq? (p) 'outside)
         (eq? (q) 'outside))))
