;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the parsecT transformer: the parser monad and its primitives
;;;
;;; A parser is a procedure from a parstate to a reply or a failed, in the inner
;;; monad. As none of these change, a parser goes back by using an old parstate.
(import :std/error
        :std/instance
        :std/monad
        (only-in :std/text/parser/base ParseError location)
        ./interface
        ./stream)
(export (struct-out parsecT parstate reply failed)
        ParsecError ParsecError?
        ParsecError-location ParsecError-expected
        expected-note
        note->error
        error-at
        parser-fold
        parser-until
        parser-sep-end)

;; `input` is from open-stream. `user` is for the user of the parser, and goes back
;; together with the input.
(defstruct parstate (input
                     user)
  final: #t)

;; What went wrong, and where. Each item of `expected` is a string that names it,
;; or a list with the literal token or string. Most notes are never shown, so
;; only `note->error` makes text of that, together with the token that is there.
(defstruct note (input
                 (expected  : :list)
                 (message   :? :string)
                 (irritants : :list))
  final: #t)

;; Success. `consumed?` is whether any input was used. `hint` is the note of what
;; else could have been here, or #f.
(defstruct reply (value
                  (state : parstate)
                  consumed?
                  hint)
  final: #t)

;; Failure. Only one that hasn't consumed any input lets `or` try the next
;; parser. After `throw` it never does.
(defstruct failed ((reason : note)
                   consumed?
                   thrown?)
  final: #t)

;;; notes

(def (expected-note (s : parstate) . expected)
  => note
  (make-note s.input expected #f []))

;; the note that got further is the better one
(def (merge-notes (a :? note) (b :? note))
  (cond
   ((not a) b)
   ((not b) a)
   (else
    (using ((a :- note)
            (b :- note))
      (let ((a-xoff (input-xoff a.input))
            (b-xoff (input-xoff b.input)))
        (cond
         ((fx> a-xoff b-xoff) a)
         ((fx< a-xoff b-xoff) b)
         (b.message b)
         (a.message a)
         ((null? b.expected) a)
         ((null? a.expected) b)
         (else
          (make-note a.input
                     (foldr (lambda (x xs) (if (member x xs) xs [x . xs]))
                            a.expected b.expected)
                     #f []))))))))

;; `result`, that followed something with the note `hint` without consuming input
(def (add-note hint consumed? result)
  (if (reply? result)
    (using (r result :- reply)
      (if r.consumed?
        r
        (make-reply r.value r.state consumed? (merge-notes hint r.hint))))
    (using (r result :- failed)
      (if (or r.consumed? r.thrown?)
        r
        (make-failed (merge-notes hint r.reason) consumed? #f)))))

;;; errors

(deferror-class (ParsecError ParseError) (location expected))

;; A token can have a method `describe` that returns a string
(def (describe token)
  => :string
  (cond
   ((eof-object? token) "the end of the input")
   ((method-ref token 'describe) => (lambda (method) (: (method token) :string)))
   (else (call-with-output-string (cut write token <>)))))

(def (describe-expected item)
  => :string
  (if (string? item) item (describe (car item))))

(def (join-expected (strs : (List :string)))
  => :string
  (match strs
    ([x] x)
    ([x y] (string-append x " or " y))
    ([x . rest] (string-append x ", " (join-expected rest)))))

(def (note->error (n : note))
  (using ((loc (input-location n.input) :- location)
          (expected (map describe-expected (reverse n.expected)) :- (List :string)))
    (error-at loc
              (or n.message
                  (let (found (describe (input-peek n.input)))
                    (if (null? expected)
                      (string-append "unexpected " found)
                      (string-append "expected " (join-expected expected)
                                     ", but found " found))))
              n.irritants
              expected)))

;; a ParsecError for something that is wrong at `loc`
(def (error-at (loc : location) (message : :string) (irritants []) (expected []))
  (ParsecError
   message
   where: (string-append "line " (number->string (1+ loc.line))
                         ", column " (number->string (1+ loc.col)))
   irritants: irritants
   location: loc
   expected: expected))

;;; the monad

;; `inner` is Identity for a parser that has one result. With the list monad,
;; `plus` can have any number of them.
(defstruct (parsecT transformer) ((monad : Monad))
  constructor: :init!)

(defmethod {:init! parsecT}
  (lambda (self (inner Identity))
    (set! self.inner inner)
    (set! self.monad (Monad inner))))

;; runs `p` and then the body, with its result in `r`
(defrule (after ((r p) (m self) s) body ...)
  (using (m (parsecT-monad self) :- Monad)
    (&Monad->>= m (p s) (lambda (r) body ...))))

;; a parser that always succeeds, with `value` and the new state
(defrule (succeed self (s value state))
  (lambda (s)
    (using (s :- parstate)
      (&Monad-return (parsecT-monad self)
                    (make-reply value state #f #f)))))

(defrule (fail-with self s (note ...) consumed? thrown?)
  (&Monad-return (parsecT-monad self)
                (make-failed (make-note (parstate-input s) note ...)
                             consumed? thrown?)))

(instance Monad (self parsecT)
  ((return a)
   (succeed self (s a s)))
  ((>>= p f)
   (lambda (s)
     (after ((r p) (m self) s)
       (if (reply? r)
         (using (r :- reply)
           ;; not `r` after this: it would keep the input from here on alive
           (let* ((hint r.hint)
                  (consumed? r.consumed?)
                  (next ((f r.value) r.state)))
             (if (or consumed? hint)
               (m.>>= next
                      (lambda (n)
                        (m.return (add-note hint consumed? n))))
               next)))
         (m.return r))))))

(instance Transformer (self parsecT)
  ((lift c)
   (lambda (s)
     (using (m self.monad :- Monad)
       (m.>>= c (lambda (a) (m.return (make-reply a s #f #f))))))))

(instance Zero (self parsecT)
  ((zero)
   (lambda (s)
     (fail-with self s ([] #f []) #f #f))))

(instance Fail (self parsecT)
  ((fail . args)
   (lambda (s)
     (match args
       ([] (fail-with self s ([] #f []) #f #f))
       ([message . irritants]
        (fail-with self s ([] message irritants) #f #f))))))

(instance Or (self parsecT)
  ((or a b)
   (lambda (s)
     (after ((r a) (m self) s)
       (if (and (failed? r)
                (not (failed-consumed? r))
                (not (failed-thrown? r)))
         (m.>>= (b s)
                (lambda (n) (m.return (add-note (failed-reason r) #f n))))
         (m.return r))))))

;; both, if the inner monad has room for that
(instance Plus (self parsecT)
  ((plus a b)
   (if (is-Plus? self.inner)
     (lambda (s) (Plus-plus self.inner (a s) (b s)))
     (Or-or self a b))))

;; `handler` gets an error for any failure, and goes on from where `p` started
(instance ErrorHandler (self parsecT)
  ((error? thing) (Error? thing))
  ((throw message . irritants)
   (lambda (s)
     (fail-with self s ([] message irritants) #t #t)))
  ((catch p handler)
   (lambda (s)
     (after ((r p) (m self) s)
       (if (reply? r)
         (m.return r)
         ((handler (note->error (failed-reason r))) s))))))

;; the state is a parstate
(instance State (self parsecT)
  ((get)
   (succeed self (s s s)))
  ((put! new)
   (succeed self (s s new))))

(instance MonadState (self parsecT)
  ((state f)
   (lambda (s)
     (with ([a . new] (f s))
       (&Monad-return self.monad (make-reply a new #f #f))))))

;; The value is that of the inner monad, with replies and faileds. See run.ss for
;; something easier.
(instance Runnable (self parsecT)
  ((run . args)
   (match args
     ([p input] (p (make-parstate (open-stream input) #f)))
     ([p input user] (p (make-parstate (open-stream input) user))))))

(instance Parsec (self parsecT)
  ((satisfy pred)
   (lambda (s)
     (using ((s :- parstate)
             (m self.monad :- Monad))
       (let (token (input-peek s.input))
         (if (and (not (eof-object? token))
                  (pred token))
           (m.return (make-reply token (make-parstate (input-advance s.input) s.user) #t #f))
           (fail-with self s ([] #f []) #f #f))))))
  ((eof)
   (lambda (s)
     (let (token (input-peek (parstate-input s)))
       (if (eof-object? token)
         (&Monad-return self.monad (make-reply token s #f #f))
         (fail-with self s (["the end of the input"] #f []) #f #f)))))
  ((peek-token)
   (succeed self (s (input-peek s.input) s)))
  ((try p)
   (lambda (s)
     (after ((r p) (m self) s)
       (m.return
        (if (reply? r) r (make-failed (failed-reason r) #f #f))))))
  ((look-ahead p)
   (lambda (s)
     (after ((r p) (m self) s)
       (m.return
        (if (reply? r) (make-reply (reply-value r) s #f #f) r)))))
  ((not p)
   (lambda (s)
     (after ((r p) (m self) s)
       (if (reply? r)
         (fail-with self s ([] #f []) #f #f)
         (m.return (make-reply #t s #f #f))))))
  ((label p what)
   (lambda (s)
     (after ((r p) (m self) s)
       (m.return (expect r s what)))))
  ((xoff)
   (succeed self (s (input-xoff s.input) s)))
  ((location)
   (succeed self (s (input-location s.input) s)))
  ((input)
   (succeed self (s s.input s)))
  ((input-set! input)
   (succeed self (s (void) (make-parstate (open-stream input) s.user))))
  ((user)
   (succeed self (s s.user s)))
  ((user-set! value)
   (succeed self (s (void) (make-parstate s.input value))))
  ((liftM f . ps)
   (apply liftM self f ps)))

;; The note of a result that hasn't consumed anything becomes `what`. An own
;; message of the parser is better than that.
(def (expect result (s : parstate) (what : :string))
  (if (reply? result)
    (using (r result :- reply)
      (if (or r.consumed? (not r.hint))
        r
        (make-reply r.value r.state #f (expected-note s what))))
    (using (r result :- failed)
      (if (or r.consumed? r.thrown? (note-message r.reason))
        r
        (make-failed (expected-note s what) #f #f)))))

;; Applies `p` as often as it succeeds, in constant space. `f` takes a value and
;; the result so far, and the parser's value is `finish` of the last result.
(def (parser-fold (self   : parsecT)
                  (p      : :procedure)
                  (f      : :procedure)
                  init
                  (finish : :procedure))
  (lambda (s)
    (let loop ((s s) (acc init) (consumed? #f) (hint #f))
      (after ((r p) (m self) s)
        (cond
         ((failed? r)
          (using (r :- failed)
            (m.return
             (if (or r.consumed? r.thrown?)
               r
               (make-reply (finish acc) s consumed? (merge-notes hint r.reason))))))
         ((reply-consumed? r)
          (loop (reply-state r) (f (reply-value r) acc) #t (reply-hint r)))
         (else
          (endless self s)))))))

;; The list of the values of `p` until `end` succeeds, in constant space. `end`
;; goes first.
(def (parser-until (self : parsecT)
                   (p    : :procedure)
                   (end  : :procedure))
  (lambda (s)
    (let loop ((s s) (acc []) (consumed? #f) (hint #f))
      (after ((e end) (m self) s)
        (cond
         ((reply? e)
          (using (e :- reply)
            (m.return
             (make-reply (reverse acc) e.state (or consumed? e.consumed?) e.hint))))
         ((or (failed-consumed? e) (failed-thrown? e))
          (m.return e))
         (else
          (let (hint (merge-notes hint (failed-reason e)))
            (after ((r p) (m self) s)
              (cond
               ((failed? r)
                (m.return (add-note hint consumed? r)))
               ((reply-consumed? r)
                (loop (reply-state r) [(reply-value r) . acc] #t (reply-hint r)))
               (else
                (endless self s)))))))))))

;; The list of the values of `p`, with `sep` between them and maybe after the last one, in
;; constant space. That can be none.
(def (parser-sep-end (self : parsecT)
                     (p    : :procedure)
                     (sep  : :procedure))
  (lambda (s)
    (let loop ((s s) (acc []) (consumed? #f) (hint #f))
      (after ((r p) (m self) s)
        (cond
         ((reply? r)
          (using (r :- reply)
            (let ((acc [r.value . acc])
                  (consumed? (or consumed? r.consumed?))
                  (hint (if r.consumed? r.hint (merge-notes hint r.hint))))
              (after ((e sep) (m self) r.state)
                (cond
                 ((reply? e)
                  (using (e :- reply)
                    (if (or e.consumed? r.consumed?)
                      (loop e.state acc #t (if e.consumed? e.hint (merge-notes hint e.hint)))
                      (endless self s))))
                 ((or (failed-consumed? e) (failed-thrown? e))
                  (m.return e))
                 (else
                  (m.return
                   (make-reply (reverse acc) r.state consumed?
                               (merge-notes hint (failed-reason e))))))))))
         ((or (failed-consumed? r) (failed-thrown? r))
          (m.return r))
         (else
          (m.return
           (make-reply (reverse acc) s consumed?
                       (merge-notes hint (failed-reason r))))))))))

;; a parser that is repeated and doesn't consume anything would go on forever
(def (endless (self : parsecT) s)
  (fail-with self s
             ([] "a repeated parser succeeded without consuming input" [])
             #t #t))
