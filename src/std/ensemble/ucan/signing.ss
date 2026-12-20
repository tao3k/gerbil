;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Canonical, versioned token signature input, independent of transport encoding
(import :std/error
        :std/io
        :std/string/utf8
        (only-in :std/number/misc uint32?)
        ./interface)
(export token-signing-version
        token-signing-bytes)

(def token-signing-version 2)
(def token-signing-domain
  (string->utf8 (string-append "ucan/v" (number->string token-signing-version))))

;; Lengths count bytes, not characters; BufferedWriter writes integers big endian.
(def (write-token-length (writer : BufferedWriter)
                         (size   :~ uint32? :- :integer))
  => :void
  (writer.write-u32 size)
  (void))

(def (write-token-string (writer : BufferedWriter)
                         (text   : :string))
  => :void
  (write-token-length writer (string-utf8-length text))
  (writer.write-string-utf8 text)
  (void))

(def (write-token-bytes (writer : BufferedWriter)
                        (bytes  :? :u8vector))
  => :void
  (write-token-length writer (if bytes (u8vector-length bytes) 0))
  (when bytes (writer.write bytes))
  (void))

(def (write-token-fields (writer    : BufferedWriter)
                         (token     : Token)
                         (signature :? :u8vector))
  => :void
  (writer.write-u8 token.type)
  (write-token-string writer token.issuer)
  (write-token-string writer token.audience)
  (write-token-string writer token.subject)
  (write-token-string writer token.protocol)
  (write-token-string writer (or token.group ""))
  (write-token-length writer (length token.args))
  (for-each (lambda ((arg :- :string)) (write-token-string writer arg)) token.args)
  (writer.write-u64 token.expire)
  (write-token-bytes writer token.nonce)
  (write-token-bytes writer signature))

;; Ignore only the leaf's signature, retaining ancestor signatures. Iterative
;; traversal rejects chain cycles without depending on serde's object identities.
;; Callers must not mutate the token or its ancestors while encoding.
(def (token-signing-bytes (token : Token))
  => (:- :u8vector)
  (call-with-buffered-writer 'u8vector
    (lambda ((writer :- BufferedWriter))
      (writer.write token-signing-domain)
      (let (seen (make-hash-table-eq))
        (let loop ((current token :- Token) (signature #f :? :u8vector))
          (when (hash-key? seen current)
            (raise-bad-argument token-signing-bytes "acyclic token chain"))
          (hash-put! seen current #t)
          (write-token-fields writer current signature)
          (if current.chain
            (begin
              (writer.write-u8 1)
              (loop current.chain current.chain.signature))
            (writer.write-u8 0)))))))
