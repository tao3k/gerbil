;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Maybe returns — source execution and syntax hygiene.
(import :std/test :gerbil/expander :gerbil/expander/ast
        "compiler-test-support/maybe-client")
(export maybe-test)

(def maybe-test
  (test-suite "Maybe return syntax and source contracts"
    (test-case "source contracts" (main))
    (test-case "writable slot contracts are invariant"
      (for-each
        (lambda (declarations)
          (check-exception
           (core-expand `(let () ,@declarations (void)))
           (lambda (e)
             (and (syntax-error? e)
                  (equal? (error-message e)
                          "Writable slot must keep its inherited type and contract")))))
        '(((defclass A ((x : (Maybe :fixnum))))
           (defclass (B A) ((x : :fixnum))))
          ((defclass A ((x : :symbol)))
           (defclass (B A) ((x : (U :symbol :string)))))
          ((defclass A (x))
           (defclass (B A) ((x : :fixnum))))
          ((defclass A ((x :? :fixnum)))
           (defclass (B A) ((x : :fixnum))))
          ((defclass A ((x : :fixnum)))
           (defclass (B A) ((x :~ positive? : :fixnum))))
          ((defclass A ((x :~ positive? : :fixnum)))
           (defclass (B A) ((x : :fixnum))))
          ((defclass A ((x : :fixnum)))
           (defclass B (x))
           (defclass (C A B) ())))))
    (test-case "invalid type expressions"
      (for-each
        (lambda (expr) (check-exception (core-expand expr) syntax-error?))
        '((Maybe :fixnum)
          Maybe
          (lambda () => Maybe #f)
          (lambda () => (Maybe) #f)
          (lambda () => (Maybe :fixnum :string) #f)
          (lambda () => (Maybe . :fixnum) #f)
          (lambda () => (Maybe MissingType) #f)
          (lambda () => (maybe :fixnum) #f)
          (lambda () => :? :fixnum #f)
          (let (Maybe identity) (lambda () => (Maybe :fixnum) #f))
          (let-syntax ((Maybe (syntax-rules () ((_ x) x))))
            (lambda () => (Maybe :fixnum) #f))
          (lambda ((x : (U :fixnum Missing))) x)
          (: #f (U . :string))
          (interface BadMaybe (get) => (Maybe))
          (definline (bad-inline x) => (Maybe :fixnum :string) x)
          (begin
            (interface MaybeLeft (value) => (Maybe :fixnum))
            (interface MaybeRight (value) => :fixnum)
            (interface (MaybeConflict MaybeLeft MaybeRight))))))))
