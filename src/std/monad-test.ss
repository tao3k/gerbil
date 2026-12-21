;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; :std/monad unit-tests
(export monad-test)
(import :std/test
        :std/error
        :std/instance
        :std/struct/option
        :std/monad)

(def (check-identity-laws monad v)
  (using (m monad : Monad)
    (m.>>= (m.return v)
           (lambda (a) (if (eqv? a v) (m.return a) (error "not the same" a v))))))

;; an option of its own kind, not the default Some
(definstance SomeString (SomeOf :string))

;; a state that also remembers the last one that was put
(defstruct (recorder state-monad) (last))

(instance State (self recorder)
  ((put! new)
   (lambda (s)
     (set! self.last new)
     [s . new])))

(defstruct (maybe monad) (nothing))

(instance Monad (self maybe)
  ((return a) a)
  ((>>= ma f) (if (eqv? self.nothing ma) ma (f ma))))

(instance Fail (self maybe)
  ((fail . _) self.nothing))

;; the parser of "Monadic Parser Combinators"
(interface (Items MonadState ErrorHandler Fail Zero Or Plus)
  (item)
  (char c))

(defstruct (items errorT) (string))

(instance (P Items) (self items)
  ((item)
   (du P
     i <- (P.get)
     (P.put! (1+ i))
     (if (< i (string-length self.string))
       (P.return (string-ref self.string i))
       (P.fail))))
  ((char c)
   (du P
     x <- (P.item)
     (if (char=? x c) (P.return x) (P.fail)))))

(def monad-test
  (test-suite "test :std/monad"
    (test-case "Identity"
      (using (m Identity : Monad)
        (check (m.>>= (m.return 41) (lambda (a) (m.return (1+ a)))) => 42)
        (check (m.>> (void) 42) => 42)))

    (test-case "only monads are monads"
      (check (Monad? (Monad [])) => #t)
      (check (is-Monad? 'anything) => #f)
      ;; a monad stays the same one in another interface
      (using (m (stateT []) : MonadState)
        (check ((Monad-return m 1) 's) => '((1 . s)))))

    (test-case "List"
      (using (m [] : Monad)
        (check (m.>>= (m.return 41) (lambda (a) (m.return (1+ a)))) => '(42))
        (check (m.>> [1 2] [42]) => '(42 42))
        (check (m.>>= [1 2] (lambda (a) [a (* 10 a)])) => '(1 10 2 20))))

    (test-case "left and right identity"
      (check (check-identity-laws Identity 42) => 42)
      (check (check-identity-laws [] 42) => '(42))
      (check ((check-identity-laws state 42) 'foo) => '(42 . foo))
      (check ((check-identity-laws (stateT Identity) 42) 'foo) => '(42 . foo))
      (check (check-identity-laws (errorT []) 42) => '(42)))

    (test-case "state"
      (using (s state : MonadState)
        (check (s.run (s.return 42) 'hey) => '(42 . hey))
        (check (s.run (s.>>= (s.put! 'hey) (lambda (_) (s.return 42))) 'old) => '(42 . hey))
        (check (s.run (s.put! 'hey) 42) => '(42 . hey))
        (check (s.run (s.state (lambda (s) ['yeh (+ s 1) ...])) 41) => '(yeh . 42))
        (check (state-monad? (cdr (s.run (s.return 42)))) => #t)))

    (test-case "a monad can carry state"
      (def rec (recorder 41))
      (check (using (m rec : MonadState) (m.run (m.put! 42) 84)) => '(84 . 42))
      (check (recorder-last rec) => 42))

    (test-case "du"
      (check (du (m Identity : Monad)
               n <- (m.return 41)
               v <- (m.return (+ n 1))
               (= v 42))
             => #t)
      (def (answer n)
        (using (s state : MonadState)
          (s.run (du s
                   n <- (s.get)
                   (let (v (+ n 1))
                     (s.put! (if (eqv? v 42) v 'wrong)))
                   (s.return 'yeh))
                 n)))
      (check (answer 41) => '(yeh . 42))
      (check (answer 46) => '(yeh . wrong)))

    (test-case "Fail"
      (def (test-maybe o (nothing #f))
        (du (m (maybe nothing) : MonadFail)
          a <- 1
          b <- (if (even? o) (m.fail) o)
          (+ a b)))
      (check (test-maybe 4) => #f)
      (check (test-maybe 5) => 6)
      (check (test-maybe 2 'huh) => 'huh)
      (check (du (m [] : MonadFail)
               n <- [1 2 3 4 5 6]
               o <- (if (even? n) (m.fail "even") (m.return (+ 41 n)))
               (m.return (eqv? 42 o)))
             => '(#t #f #f)))

    (test-case "Zero, Or and Plus"
      (using (m [] : MonadZeroOrPlus)
        (check (m.plus (m.return 42) [42]) => '(42 42))
        (check (m.zero) => '())
        (check (m.or (m.plus (m.return 42) (m.zero)) (m.return 1)) => '(42))
        (check (m.or (m.zero) (m.return 1)) => '(1))))

    (test-case "stateT"
      (def (first-and-second m)
        (du (m : MonadState)
          a <- (m.put! 42)
          b <- (m.get)
          (m.put! 'final)
          (m.return [a b])))
      (check ((first-and-second (stateT Identity)) 'first) => '((first 42) . final))
      (check ((first-and-second (stateT [])) 'first) => '(((first 42) . final)))
      (using (m (stateT []) : MonadZeroOrPlus)
        (check ((m.plus (m.return 'a) (m.return 'b)) 42) => '((a . 42) (b . 42)))
        (check ((m.or (m.return 'a) (m.return 'b)) 42) => '((a . 42)))
        (check ((m.or (m.zero) (m.return 'b)) 42) => '((b . 42))))
      (check ((Fail-fail (stateT []) "a reason") 42) => '())
      (check ((du (m (stateT []) : MonadTrans)
                a <- (m.lift [41 43])
                (m.return (+ a 1)))
              's)
             => '((42 . s) (44 . s))))

    (test-case "errorT"
      (def (not-42 m n)
        (du (m : MonadError)
          a <- (m.return n)
          (if (eqv? a 42) (m.throw "LTUAE" a) (m.return (- a 1)))))
      (check (not-42 (errorT Identity) 43) => 42)
      (check (not-42 (errorT []) 43) => '(42))
      (check (Error-message (not-42 (errorT Identity) 42)) => "LTUAE")
      (check (Error-irritants (not-42 (errorT Identity) 42)) => '(42))
      (using (m (errorT []) : MonadError)
        (check (m.catch (not-42 m 43) (lambda (_) (m.return 'caught))) => '(42))
        (check (m.catch (not-42 m 42) (lambda (_) (m.return 'caught))) => '(caught))
        (check (map Error-message (m.>>= (m.throw "stop") (lambda (_) (error "not reached"))))
               => '("stop")))
      (check (Transformer-lift (errorT []) [1]) => '(1)))

    (test-case "stateT passes errors through from errorT"
      (using (m (stateT (errorT Identity)) : MonadError)
        (check (Error-message ((m.>> (m.throw "stop") (m.return 1)) 's)) => "stop")
        (check ((m.catch (m.throw "stop") (lambda (e) (m.return (Error-message e)))) 's)
               => '("stop" . s))))

    (test-case "a parser of items"
      (def P (Items (items (stateT []) "42")))
      (check ((Items-item P) 0) => '((#\4 . 1)))
      (check ((Items-plus P (Items-item P) (Items-item P)) 0) => '((#\4 . 1) (#\4 . 1)))
      (check ((Items-item P) 2) => '())
      (def (answer str)
        (using (p (items (stateT []) str) : Items)
          (p.run (p.or (p.>> (p.char #\4) (p.char #\2))
                       (p.throw "Not The Answer"))
                 0)))
      (check (answer "42") => '((#\2 . 2)))
      (check (Error-message (caar (answer "43"))) => "Not The Answer"))

    (test-case "the monad laws"
      ;; `run` makes a monadic value into something that can be compared
      (def (check-laws name monad run)
        (using (m monad : Monad)
          (def (f a) (m.return (+ a 1)))
          (def (g a) (m.return (* a 2)))
          (def ma (m.return 5))
          (check [name left: (run (m.>>= (m.return 5) f))] => [name left: (run (f 5))])
          (check [name right: (run (m.>>= ma (lambda (a) (m.return a))))] => [name right: (run ma)])
          (check [name assoc: (run (m.>>= (m.>>= ma f) g))]
                 => [name assoc: (run (m.>>= ma (lambda (a) (m.>>= (f a) g))))])))
      (check-laws 'identity Identity identity)
      (check-laws 'list [] identity)
      (check-laws 'state state (lambda (ma) (ma 's)))
      (check-laws 'maybe MaybeMonad identity)
      (check-laws 'reader reader (lambda (ma) (ma 'env)))
      (check-laws 'writer writer identity)
      (check-laws 'cont cont (lambda (ma) (ma list)))
      (check-laws 'error (errorT []) identity)
      (check-laws 'stack (stateT (readerT (writerT (maybeT []))))
                  (lambda (ma) ((ma 's) 'env))))

    (test-case "lifting keeps return and >>="
      (def (check-lift name transformer run)
        (using (t transformer : MonadTrans)
          (check [name (run (t.lift [1 2]))]
                 => [name (run (t.>>= (t.lift [0 1]) (lambda (a) (t.return (1+ a)))))])
          (check [name (run (t.lift [1]))] => [name (run (t.return 1))])))
      (check-lift 'stateT (stateT []) (lambda (ma) (ma 's)))
      (check-lift 'readerT (readerT []) (lambda (ma) (ma 'env)))
      (check-lift 'writerT (writerT []) identity)
      (check-lift 'maybeT (maybeT []) identity)
      (check-lift 'errorT (errorT []) identity)
      (check-lift 'contT (contT []) (lambda (ma) (ma list))))

    (test-case "MaybeMonad"
      (def parents '((dolly . molly) (molly . polly) (polly . #f)))
      (def (mother sheep) (value->option (assgetq sheep parents)))
      (def (grandmother sheep)
        (du (m MaybeMonad : Monad)
          mom <- (mother sheep)
          (mother mom)))
      (check (grandmother 'dolly) => (Some 'polly))
      (check (grandmother 'molly) => #f)
      (check (grandmother 'nobody) => #f)
      (using (m MaybeMonad : MonadZeroOrPlus)
        (check (m.or (m.zero) (m.return 1)) => (Some 1))
        (check (m.or (m.return #f) (m.return 1)) => (Some #f)))
      (check (Fail-fail MaybeMonad "why") => #f)
      ;; any option is a value, not only the default Some
      (check (Monad->>= MaybeMonad (SomeString "hi") (lambda (s) (Some (string-length s))))
             => (Some 2))
      ;; #f is nothing, but (Some #f) is the value #f
      (check (Monad->>= MaybeMonad #f (lambda (x) (Some [x]))) => #f)
      (check (Monad->>= MaybeMonad (Some #f) (lambda (x) (Some [x]))) => (Some [#f])))

    (test-case "reader"
      (using (r reader : MonadReader)
        (def (greeting)
          (du r
            name <- (asksM r car)
            (r.return (string-append "Hi " name))))
        (check ((greeting) '("Drew")) => "Hi Drew")
        (check ((du r
                  inside <- (r.local (lambda (env) ["you" env ...]) (greeting))
                  outside <- (greeting)
                  (r.return [inside outside]))
                '("me"))
               => '("Hi you" "Hi me"))))

    (test-case "writer"
      (def (factorial w n)
        (using (w : MonadWriter)
          (if (= n 0)
            (w.return 1)
            (du w
              f <- (factorial w (- n 1))
              (w.tell [n])
              (w.return (* n f))))))
      (check (factorial writer 4) => '(24 1 2 3 4))
      ;; any monoid will do
      (using (w (writerT Identity empty: 0 append: +) : MonadWriter)
        (check (w.>> (w.tell 40) (w.>> (w.tell 2) (w.return 'a))) => '(a . 42)))
      (using (w writer : MonadWriter)
        (check (w.listen (factorial w 2)) => '((2 1 2) 1 2))
        (check (w.censor reverse (factorial w 3)) => '(6 3 2 1))))

    (test-case "continuations"
      (def (safe-divide a b)
        (using (m cont : MonadCont)
          (m.call/cc
           (lambda (return)
             (du m
               (whenM m (zero? b) (return 'infinity))
               (m.return (quotient a b)))))))
      (check (Runnable-run cont (safe-divide 10 2)) => 5)
      (check (Runnable-run cont (safe-divide 10 0)) => 'infinity)
      (check (Runnable-run cont (safe-divide 10 2) list) => '(5)))

    (test-case "the order of the stack matters"
      (def (put-and-throw m)
        (using ((s m : MonadState)
                (e m : MonadError))
          (e.catch (e.>> (s.put! 'new) (e.throw "oops"))
                   (lambda (_) (s.get)))))
      ;; with the state inside, it survives the error; outside, it is lost
      (check ((put-and-throw (errorT state)) 'old) => '(new . new))
      (check ((put-and-throw (stateT (errorT Identity))) 'old) => '(old . old)))

    (test-case "methods reach through the stack"
      (def stack (stateT (readerT (writerT (maybeT Identity)))))
      (def (run ma) ((ma 1) 'env))
      (def program
        (using ((s stack : MonadState)
                (r stack : MonadReader)
                (w stack : MonadWriter))
          (du s
            env <- (r.ask)
            (w.tell [env])
            (modifyM s 1+)
            n <- (s.get)
            (w.tell [n])
            here <- (r.local list (r.ask))
            (s.return [env here]))))
      (check (run program) => (Some '(((env (env)) . 2) env 2)))
      (check (run (Fail-fail stack "why")) => #f)
      (check (run (Or-or stack (Fail-fail stack) (Monad-return stack 'b)))
             => (Some '((b . 1)))))

    (test-case "procedures for any monad"
      (check (liftM [] + [1 2] [10 20]) => '(11 21 12 22))
      (check (apM [] [1+ 1-] [10]) => '(11 9))
      (check (joinM [] [[1] [2 3]]) => '(1 2 3))
      (check (sequenceM [] [[1 2] [3]]) => '((1 3) (2 3)))
      (check (sequenceM MaybeMonad [(Some 1) #f]) => #f)
      (check (mapM MaybeMonad (lambda (x) (Some (1+ x))) [1 2 3]) => (Some '(2 3 4)))
      (check (for-eachM writer (cut MonadWriter-tell writer <>) ['(a) '(b)])
             => [(void) 'a 'b])
      (check (foldM writer (lambda (x acc) [(+ x acc) x]) 0 [1 2 3]) => '(6 1 2 3))
      ;; the power set, as in the Haskell one
      (check (filterM [] (lambda (_) [#t #f]) [1 2]) => '((1 2) (1) (2) ()))
      (check (zipWithM MaybeMonad (lambda (a b) (and (not (zero? b)) (Some (quotient a b))))
                       [10 20] [2 5])
             => (Some '(5 4)))
      (check (zipWithM MaybeMonad (lambda (a b) (and (not (zero? b)) (Some (quotient a b))))
                       [10 20] [2 0])
             => #f)
      (check (repeatM [] 2 [0 1]) => '((0 0) (0 1) (1 0) (1 1)))
      (check (sumM [] [[1] [] [2 3]]) => '(1 2 3))
      (check (du (m [] : MonadZero)
               a <- [1 2 3 4 5 6 7 8]
               b <- [1 2 3 4 5 6 7 8]
               (guardM m (and (< a b) (= 24 (* a b))))
               (m.return [a b]))
             => '((3 8) (4 6)))
      ;; constant space
      (check (foldM Identity + 0 (iota 100000)) => 4999950000))))
