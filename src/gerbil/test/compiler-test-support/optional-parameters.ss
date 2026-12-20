;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Exercise arity dispatch through an unknown procedure.
(import (only-in :gerbil/runtime/error RuntimeException? RuntimeException-exception))
(export main)

(def (unknown f)
  (let (v (vector f))
    (vector-ref v (if (getenv "GERBIL_TEST_NOTHING" #f) 1 0))))

(def (expect got want)
  (unless (equal? got want)
    (error "wrong result" got want)))

(defrule (raises-arity? expr)
  (with-catch (lambda (e) (let (e (if (RuntimeException? e) (RuntimeException-exception e) e))
                            (wrong-number-of-arguments-exception? e)))
              (lambda () expr #f)))

(def count 0)
(def (next!) (set! count (1+ count)) count)

(def (main . _)
  ;; optional parameters
  (let (f (unknown (lambda (a (b 1) (c (+ a b))) [a b c])))
    (expect (f 5) [5 1 6])
    (expect (f 5 2) [5 2 7])
    (expect (f 5 2 3) [5 2 3])
    (expect (apply f [5 2 3]) [5 2 3])
    (expect (f 5 #f #!void) [5 #f #!void])
    (expect (raises-arity? (f)) #t)
    (expect (raises-arity? (f 1 2 3 4)) #t))
  ;; Both absence sentinels must survive an explicit positional argument.
  (let (f (unknown (lambda ((a 'none) (b 'none)) [a b])))
    (expect (f) ['none 'none])
    (for-each (lambda (x) (expect (f x) [x 'none]) (expect (f 1 x) [1 x]))
              [absent-obj absent-value #!void #!eof '() #f '#!optional '#!rest '#!key '#!unbound2]))
  ;; a default is only evaluated without an argument
  (let (f (unknown (lambda (a (b (next!))) b)))
    (expect [(f 1 'x) count] ['x 0])
    (expect (f 1) 1)
    (expect (f 1) 2))
  ;; with a rest
  (let (f (unknown (lambda (a (b 1) . c) [a b c])))
    (expect (f 5) [5 1 []])
    (expect (f 5 6) [5 6 []])
    (expect (f 5 6 7 8) [5 6 [7 8]])
    (expect (apply f (iota 1000)) [0 1 (iota 998 2)]))
  ;; case-lambda, with arities one after the other and others
  (let (f (unknown (case-lambda (() 0) ((x) [x]) ((x y) [x y]))))
    (expect [(f) (f 1) (f 1 2)] [0 [1] [1 2]])
    (expect (raises-arity? (f 1 2 3)) #t))
  (let (f (unknown (case-lambda (() 0) ((x . r) [x r]))))
    (expect [(f) (f 1) (f 1 2 3)] [0 [1 []] [1 [2 3]]]))
  (let (f (unknown (case-lambda ((x) [x]) ((x . r) [x r]))))
    (expect [(f 1) (f 1 2 3)] [[1] [1 [2 3]]])
    (expect (raises-arity? (f)) #t))
  (let (f (unknown (case-lambda ((x) [x]) (r r))))
    (expect [(f) (f 1) (f 1 2 3)] [[] [1] [1 2 3]]))
  (let (f (unknown (case-lambda (() 0) ((x y) [x y]))))
    (expect [(f) (f 1 2)] [0 [1 2]])
    (expect (raises-arity? (f 1)) #t))
  (let (f (unknown (case-lambda ((x y) [x y]) ((x) [x]))))
    (expect [(f 1) (f 1 2)] [[1] [1 2]]))
  (let (f (unknown (case-lambda ((x) [x]) ((x y z . r) [x y z r]))))
    (expect [(f 1) (f 1 2 3) (f 1 2 3 4)] [[1] [1 2 3 []] [1 2 3 [4]]])
    (expect (raises-arity? (f 1 2)) #t)))
