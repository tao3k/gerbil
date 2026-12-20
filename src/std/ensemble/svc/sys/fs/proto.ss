;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Filesystem actor requests
(import :std/serde/interface
        :std/serde/deserialize
        (only-in :std/number/misc uint?))
(export #t)

(defclass !Roots () final: #t)
(defclass !Stat
  ((root : :string)
   (path : :string))
  final: #t)
(defclass !List
  ((root : :string)
   (path : :string))
  final: #t)
(defclass !GetFile
  ((root     :  :string)
   (path     :  :string)
   (encoding :~ (one-of none zlib)))
  final: #t)
(defclass !PutFile
  ((root     :  :string)
   (path     :  :string)
   (size     :~ uint? :- :integer)
   (encoding :~ (one-of none zlib)))
  final: #t)
(defclass !Touch
  ((root : :string)
   (path : :string))
  final: #t)
(defclass !Mkdir
  ((root : :string)
   (path : :string))
  final: #t)
(defclass !Delete
  ((root      : :string)
   (path      : :string)
   (recursive : :boolean))
  final: #t)

(defobject-untaint !Roots !Stat !List !GetFile !PutFile !Touch !Mkdir !Delete)
