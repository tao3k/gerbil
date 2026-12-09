;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; acyclic token serialization utilities
(import :std/serde/marshal
        :std/serde/unmarshal
        ./interface)
(export marshal-token
        unmarshal-token)

;; Serialize a token with a fresh DAG context, rejecting cyclic object graphs.
;; Use this at transport boundaries; shared acyclic subobjects remain supported.
(def (marshal-token (token : Token))
  => :u8vector
  (marshal token (marshal-context dag: #t)))

(def +token-class-id-string+
  (symbol->string (class-type-id Token::t)))

(def (allow-token-class? name)
  (string=? name +token-class-id-string+))

;; Decode and untaint a token with a fresh DAG environment. Reject cycles,
;; non-Token classes (preventing pre-auth module loading), and non-token roots
;; before the result is passed to in-process capability utilities.
(def (unmarshal-token (bytes : :u8vector))
  => Token
  (: (unmarshal bytes (unmarshal-environment dag: #t allow-class: allow-token-class?))
     Token))
