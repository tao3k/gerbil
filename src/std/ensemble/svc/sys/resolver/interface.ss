;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver administration shares the Host's public resolver interface
(import :std/actor/message
        :std/ensemble/host/interface
        :std/serde/interface
        :std/serde/deserialize)
(export #t
        (interface-out Resolver))

(def actor:/sys/resolver "/sys/resolver/v0")
(def proto:/sys/resolver "/sys/resolver/v0")

(defrule (resolver-capacity? x)
  (and (fixnum? x) (fxpositive? x)))

(defclass ResolverConfig
  ((max-lookups :~ resolver-capacity? :- :fixnum := 32))
  final: #t)

(defclass ResolverStatus
  ((active      :  :fixnum)
   (max-lookups :  :fixnum)
   (upstreams   :~ (list-of? Handle?) :- :list))
  final: #t)

(defobject-untaint ResolverConfig ResolverStatus)
