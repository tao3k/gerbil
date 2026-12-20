;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Typed resolver administration requests
(import :std/actor/message
        :std/net/address/types
        :std/serde/interface
        :std/serde/deserialize)
(export #t)

(defclass !LookupAddresses
  ((host : :string))
  final: #t)

(defclass !LookupHosts
  ((alias :  :string)
   (limit :? :fixnum := #f))
  final: #t)

(defclass !AddHost
  ((host      :  :string)
   (addresses :~ (list-of? Address?) :- :list)
   (aliases   :~ (list-of? string?) :- :list))
  final: #t)

(defclass !AddUpstream
  ((upstream : Handle))
  final: #t)

(defclass !RemoveUpstream
  ((upstream : Handle))
  final: #t)

(defclass !Upstreams () final: #t)

(defobject-untaint !LookupAddresses !LookupHosts !AddHost
                  !AddUpstream !RemoveUpstream !Upstreams)
