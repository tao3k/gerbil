;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the writerT transformer: output next to the values
;;;
;;; A value is a pair of the value and the output, in the inner monad.
(import :std/instance
        ./interface
        ./identity
        ./transformer
        ./syntax)
(export writer
        (struct-out writerT))

;; The output is a monoid: `empty` is the output of `return`, and `append` takes
;; two outputs. By default it is a list.
(defstruct (writerT direct-transformer) (empty append)
  constructor: :init!)

(defmethod {:init! writerT}
  (lambda (self inner empty: (empty []) append: (append append))
    (set! self.inner inner)
    (set! self.empty empty)
    (set! self.append append)))

(def writer (make-writerT Identity))

(instance Monad (self writerT)
  ((return a)
   (Monad-return self.inner [a . self.empty]))
  ((>>= ma f)
   (du (inner self.inner : Monad)
     one <- ma
     (with ([a . output] one)
       (du inner
         two <- (f a)
         (with ([b . more] two)
           (inner.return (cons b (self.append output more)))))))))

(instance Transformer (self writerT)
  ((lift c)
   (du (inner self.inner : Monad)
     a <- c
     (inner.return [a . self.empty]))))

(instance MonadWriter (self writerT)
  ((tell output)
   (Monad-return self.inner [(void) . output]))
  ((listen ma)
   (du (inner self.inner : Monad)
     both <- ma
     (inner.return (cons both (cdr both)))))
  ((censor f ma)
   (du (inner self.inner : Monad)
     both <- ma
     (inner.return (cons (car both) (f (cdr both)))))))
