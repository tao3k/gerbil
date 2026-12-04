;;; -*- Gerbil -*-
;;; © vyzo
;;; actor message serde
(import :std/error
        :std/io
        :std/serde/interface
        :std/serde/deserialize
        :std/serde/marshal
        :std/serde/unmarshal
        ./message
        ./proto)
(export #t)

;; Reject forged local-only/bare Peer subclasses at the deserialization boundary:
;; only network-safe peers (`Handle`, `ActorGroup`) may survive `untaint!`.
(defmethod {untaint! Peer}
  (lambda (self seen)
    (raise-bad-argument untaint! "bare Peer cannot be deserialized" self))
  interface: ObjectDeserializer)

(defmethod {untaint! LocalActor}
  (lambda (self seen)
    (raise-bad-argument untaint! "LocalActor cannot be deserialized" self))
  interface: ObjectDeserializer)

(defmethod {untaint! DirectReplyPeer}
  (lambda (self seen)
    (raise-bad-argument untaint! "DirectReplyPeer cannot be deserialized" self))
  interface: ObjectDeserializer)

(defobject-untaint
  Handle
  ActorGroup
  ReplyOption
  AuthOption
  Options
  Envelope
  !OK
  !Error
  !Shutdown
  !Ping)

(def (marshal-envelope (e : Envelope))
  => :u8vector
  (marshal e (marshal-context dag: #t)))

(def (unmarshal-envelope (bytes : :u8vector)
                         allow-class: (allow-class? : :procedure := (lambda (x) #t)))
  => Envelope
  (: (unmarshal bytes (unmarshal-environment dag: #t allow-class: allow-class?))
     Envelope))

(def (deserialize-envelope (reader : BufferedReader)
                           allow-class: (allow-class? : :procedure := (lambda (x) #t)))
  => Envelope
  (: (reader.deserialize (unmarshal-environment dag: #t allow-class: allow-class?))
     Envelope))
