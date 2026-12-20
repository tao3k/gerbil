;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; REPL requests; all session requests use its granted interaction protocol
(import :std/serde/interface
        :std/serde/deserialize
        (only-in ./interface repl-positive?))
(export #t)

(defstruct !Request ())
(defclass (!Open !Request)
  ((version        : :string)
   (check-version? : :boolean := #t))
  final: #t)
(defclass (!Eval !Request)
  ((code        :  :u8vector)
   (mode        :~ (one-of print object))
   (pretty      :  :boolean := #f)
   (width       :~ repl-positive? :- :fixnum := 80)
   (serials     :  :boolean := #f)
   (class-names :  :boolean := #t)
   (debug       :  :boolean)
   (arguments   :~ (list-of? string?) :- :list))
  final: #t)
(defclass (!Inspect !Request)
  ((command :~ (one-of threads groups state backtrace))
   (target  : :t))
  final: #t)
(defclass (!Debug !Request)
  ((command  :~ (one-of b be bed e ed y i frame exception abort))
   (argument : :t))
  final: #t)
(defobject-untaint !Open !Eval !Inspect !Debug)
