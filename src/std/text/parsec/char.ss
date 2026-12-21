;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; parsers for characters
(import :std/instance
        :std/monad
        ./interface
        ./stream
        ./transformer)
(export)

(def (string-member? (str : :string) c)
  => :boolean
  (let (len (string-length str))
    (let loop ((i 0))
      (and (fx< i len)
           (or (eqv? c (string-ref str i))
               (loop (fx1+ i)))))))

(instance (P Parsec) (self parsecT)
  ((char c)
   (lambda (s)
     (using ((s :- parstate)
             (m self.monad :- Monad))
       (m.return
        (if (eqv? c (input-peek s.input))
          (make-reply c (make-parstate (input-advance s.input) s.user) #t #f)
          (make-failed (expected-note s [c]) #f #f))))))
  ((string str c=?)
   (let (len (string-length str))
     (lambda (s)
       (using (m self.monad :- Monad)
         (let loop ((i 0)
                    (input (parstate-input s))
                    (chars []))
           (if (fx= i len)
             (m.return
              (make-reply (list->string (reverse chars))
                          (make-parstate input (parstate-user s))
                          (fx> len 0) #f))
             (let (c (input-peek input))
               (if (and (char? c) (c=? c (string-ref str i)))
                 (loop (fx1+ i) (input-advance input) [c . chars])
                 (m.return
                  (make-failed
                   (expected-note (make-parstate input #f) [str])
                   (fx> i 0) #f))))))))))
  ((one-of chars)
   (P.satisfy (cut string-member? chars <>)))
  ((none-of chars)
   (P.satisfy (lambda (c) (not (string-member? chars c)))))

  ((take-while pred)
   (lambda (s)
     (using (m self.monad :- Monad)
       (let loop ((input (parstate-input s)) (chars []))
         (let (c (input-peek input))
           (if (and (char? c) (pred c))
             (loop (input-advance input) [c . chars])
             (m.return
              (make-reply (list->string (reverse chars))
                          (make-parstate input (parstate-user s))
                          (pair? chars) #f))))))))
  ((take-while1 pred)
   (du P
     str <- (P.take-while pred)
     (if (string-empty? str) (P.zero) (P.return str))))

  ((letter)
   (P.label (P.satisfy (lambda (c) (and (char? c) (char-alphabetic? c)))) "a letter"))
  ((digit)
   (P.label (P.satisfy (lambda (c) (and (char? c) (char<=? #\0 c #\9)))) "a digit"))
  ((alphanumeric)
   (P.label (P.or (P.letter) (P.digit)) "a letter or digit"))
  ((space)
   (P.label (P.satisfy (lambda (c) (and (char? c) (char-whitespace? c)))) "white space"))
  ((spaces)
   (P.take-while char-whitespace?))
  ((newline)
   (P.char #\newline))
  ((end-of-line)
   (P.label (P.choice (P.newline)
                      (P.try (P.>> (P.char #\return) (P.newline)))
                      (P.eof))
            "the end of the line"))
  ((natural)
   (P.label (P.liftM string->number
                     (P.take-while1 (lambda (c) (char<=? #\0 c #\9))))
            "a number")))
