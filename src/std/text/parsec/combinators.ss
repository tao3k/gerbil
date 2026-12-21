;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; parsers made of other parsers
(import :std/instance
        :std/monad
        ./interface
        ./transformer)
(export)

(instance (P Parsec) (self parsecT)
  ((any-token)
   (P.satisfy true))

  ((many p)
   (parser-fold self p cons [] reverse))
  ((many1 p)
   (P.liftM cons p (P.many p)))
  ((skip-many p)
   (parser-fold self p (lambda (_ n) (fx1+ n)) 0 identity))
  ((skip-many1 p)
   (P.>> p (P.liftM fx1+ (P.skip-many p))))
  ((many-till p end)
   (parser-until self p end))
  ((count n p)
   (repeatM P n p))

  ((choice . ps)
   (foldr (lambda (a b) (P.or a b)) (P.zero) ps))
  ((option default p)
   (P.or p (P.return default)))
  ((optional p)
   (P.or (P.>> p (P.return (void))) (P.return (void))))
  ((between open close p)
   (du P
     open
     x <- p
     close
     (P.return x)))

  ((sep-by p sep)
   (P.or (P.sep-by1 p sep) (P.return [])))
  ((sep-by1 p sep)
   (P.liftM cons p (P.many (P.>> sep p))))
  ((end-by p sep)
   (P.many (P.liftM (lambda (x _) x) p sep)))
  ((end-by1 p sep)
   (P.many1 (P.liftM (lambda (x _) x) p sep)))
  ((sep-end-by p sep)
   (parser-sep-end self p sep))
  ((sep-end-by1 p sep)
   (du P
     x <- p
     (P.or (P.>> sep (P.liftM (cut cons x <>) (P.sep-end-by p sep)))
           (P.return [x]))))

  ((chainl1 p op)
   (du P
     x <- p
     rest <- (P.many (P.liftM cons op p))
     (P.return
      (foldl (lambda (next acc)
               (with ([f . y] next) (f acc y)))
             x rest))))
  ((chainr1 p op)
   (du P
     x <- p
     (P.or (du P
             f <- op
             y <- (P.chainr1 p op)
             (P.return (f x y)))
           (P.return x)))))
