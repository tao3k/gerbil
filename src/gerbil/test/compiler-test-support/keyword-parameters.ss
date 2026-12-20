;;; -*- Gerbil -*-
;;; calls of procedures with keyword parameters that the compiler doesn't know at the call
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

(defrule (error-of expr)
  (with-catch error-message (lambda () expr "no error")))

(def (optional+keywords a (b 1) c: (c 2) d: (d (+ a b)))
  [a b c d])

(def (open-keywords a #!key keys c: (c 2))
  [a c (keyword-rest keys c:)])

(def (check-keywords f)
  (expect (f 5) [5 1 2 6])
  (expect (f 5 6) [5 6 2 11])
  (expect (f 5 c: 7) [5 1 7 6])
  (expect (f 5 6 d: 8 c: 7) [5 6 7 8])
  (expect (f 5 6 c: 7 d: 8) [5 6 7 8])
  (expect (f 5 c: #f d: #!void) [5 1 #f #!void])
  (expect (f c: 7 5) [5 1 7 6])
  (expect (f c: 7 5 d: 8 6) [5 6 7 8])
  (expect (f 5 c: d: d: 'c) [5 1 d: 'c])
  ;; a keyword as an argument
  (expect (f #!key c: 6 c: 7 d: 8) [c: 6 7 8])
  (expect (f 5 d: 8 #!rest c:) [5 c: 2 8])
  (expect (error-of (f 5 e: 1)) "Unexpected keyword argument")
  (expect (error-of (f 5 c: 1 c: 2)) "Duplicate keyword argument")
  (expect (raises-arity? (f c: 1)) #t)
  (expect (raises-arity? (f 1 2 3 c: 1)) #t)
  (expect (raises-arity? (f 1 2 3)) #t))

(def (main . _)
  ;; with keywords
  (let (f (unknown (lambda (a (b 1) c: (c 2)) [a b c])))
    (expect (f 5) [5 1 2])
    (expect (f 5 c: 6) [5 1 6])
    (expect (f 5 7 c: 6) [5 7 6]))
  (check-keywords (unknown (lambda (a (b 1) c: (c 2) d: (d (+ a b))) [a b c d])))
  (check-keywords (unknown optional+keywords))
  (check-keywords (unknown (let (f (lambda (a (b 1) c: (c 2) d: (d (+ a b))) [a b c d])) f)))
  (let (f (unknown (lambda (c: c . rest) [c rest])))
    (expect (f c: 1) [1 []])
    (expect (f 1 2 c: 3) [3 [1 2]])
    (expect (f c: 3 1 2) [3 [1 2]])
    (expect (f 1 c: 3 2) [3 [1 2]])
    (expect (error-of (f 1)) "Missing required keyword argument"))
  ;; A known open entry builds the table at the call site.
  (expect (open-keywords 1 e: 5 c: 3) [1 3 [e: 5]])
  (let (f (unknown open-keywords))
    (expect (f 1 c: 3) [1 3 []])
    (expect (f 1 e: 5 c: 3) [1 3 [e: 5]]))
  (let* ((args [1 2 c: 3]) (f (unknown optional+keywords)))
    (expect (apply f args) [1 2 3 3])
    (expect args [1 2 c: 3])))
