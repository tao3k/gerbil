;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Readable network observations without live resource references
(import :std/net/address/types
        :std/net/address/serde
        :std/serde/interface
        :std/serde/deserialize
        (only-in :std/os/device DIRECTION-IN DIRECTION-OUT))
(export #t)

;; Stream IDs are local to a connection; endpoints identify the observed route.
;; Values are immutable by convention and do not keep a stream alive.
(defclass StreamInfo
  ((peer         :  :string)
   (address      :  Address)
   (peer-address :  Address)
   (id           :  :integer)
   (protocol     :  :string)
   (direction    :~ (one-of ,DIRECTION-IN ,DIRECTION-OUT) :- :fixnum)
   (expire       :  :integer))
  final: #t)

(defobject-untaint StreamInfo)
