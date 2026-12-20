;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; acyclic token serialization utilities
(import :std/encoding/base64
        :std/serde/marshal
        :std/serde/unmarshal
        ./interface)
(export marshal-token
        unmarshal-token
        token->base64
        base64->token)

;; Serialize a token with a fresh DAG context, rejecting cyclic object graphs.
;; Use this at transport boundaries; shared acyclic subobjects remain supported.
(def (marshal-token (token : Token))
  => :u8vector
  (marshal token (marshal-context dag: #t)))

;; Decode and untaint a token with a fresh DAG environment. Reject cycles and
;; non-token roots before the result is passed to in-process capability utilities.
(def (unmarshal-token (bytes : :u8vector))
  => Token
  (: (unmarshal bytes (unmarshal-environment dag: #t)) Token))

(def (token->base64 (token : Token))
  => :string
  (base64-encode (marshal-token token)))

(def (base64->token (text : :string))
  => Token
  (unmarshal-token (base64-decode text)))
