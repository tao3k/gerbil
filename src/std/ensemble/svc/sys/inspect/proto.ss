;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Inspect requests; standard actor control owns !Status
(import :std/serde/interface
        :std/serde/deserialize)
(export #t)

(defstruct !Query ())

(defclass (!Info !Query) () final: #t)
(defclass (!Platform !Query) () final: #t)
(defclass (!System !Query) () final: #t)
(defclass (!ConfigureCommand !Query) () final: #t)
(defclass (!Actors !Query) () final: #t)
(defclass (!Services !Query) () final: #t)
(defclass (!ServiceStatus !Query)
  ((name : :string))
  final: #t)
(defclass (!Supervision !Query)
  ((path :~ (list-of? string?) :- :list))
  final: #t)
(defclass (!Connections !Query) () final: #t)
(defclass (!Streams !Query) () final: #t)

(defobject-untaint !Info !Platform !System !ConfigureCommand
                   !Actors !Services !ServiceStatus !Supervision !Connections !Streams)
