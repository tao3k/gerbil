;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Cross-language canonical token encoding and signature vectors
(import :std/test
        :std/error
        :std/crypto/pkey
        :std/encoding/hex
        :std/encoding/json
        :std/text/include
        ./interface
        ./signing
        ./util)
(export signing-test)

(def vectors
  (read-json (open-input-string (include-text "signing-v2.json"))
             (JSONReadOptions object-as-hash: #t)))

(def (vector-token (object : HashTable))
  => Token
  (def (field (name : :string)) => :t (hash-ref object name))
  (Token type: (field "type") issuer: (field "issuer") audience: (field "audience")
         subject: (field "subject") protocol: (field "protocol") args: (field "args") expire: (field "expire")
         group: (let (value (field "group")) (and (not (void? value)) value))
         nonce: (hex-decode (field "nonce"))
         signature: (hex-decode (field "signature"))
         chain: (let (value (field "chain"))
                  (and (not (void? value)) (vector-token value)))))

(def (sample-token)
  => Token
  (vector-token (hash-ref (car vectors) "token")))

(def signing-test
  (test-suite "Canonical token signatures"
    (test-case "Python encoder and Ed25519 vectors agree for roots and chains"
      (check token-signing-version => 2)
      (for-each
       (lambda (vector)
         (using ((token (vector-token (hash-ref vector "token")) : Token)
                 (key (bytes->ed25519-private-key (hex-decode (hash-ref vector "seed"))) : PrivKey)
                 (pub (bytes->ed25519-public-key (private-key->public-bytes key)) : PubKey))
           (unwind-protect!
             (let (data (token-signing-bytes token))
               (check (hex-encode data) => (hash-ref vector "signing_hex"))
               (check (digest-sign! key data) => token.signature)
               (check (digest-verify! pub data token.signature) => #t)
               (check (token-signing-bytes (unmarshal-token (marshal-token token))) => data))
             (foreign-release! key.key)
             (foreign-release! pub.key))))
       vectors))

    (test-case "adding a wildcard to a v1 delegation cannot upgrade its signature"
      (let* ((old (read-json (open-input-string (include-text "signing-v1.json"))
                             (JSONReadOptions object-as-hash: #t)))
             (vector (car old))
             (fields (hash-ref vector "token")))
        (hash-put! fields "subject" "*")
        (using ((token (vector-token fields) : Token)
                (key (bytes->ed25519-private-key (hex-decode (hash-ref vector "seed"))) : PrivKey)
                (pub (bytes->ed25519-public-key (private-key->public-bytes key)) : PubKey))
          (unwind-protect!
            (check (digest-verify! pub (token-signing-bytes token) token.signature) => #f)
            (foreign-release! key.key)
            (foreign-release! pub.key)))))

    (test-case "only the current signature is excluded"
      (using (token (vector-token (hash-ref (cadr vectors) "token")) : Token)
        (let ((data (token-signing-bytes token)) (parent-signature token.chain.signature))
          (set! token.signature #f)
          (check (token-signing-bytes token) => data)
          (set! token.signature #u8(1 2 3))
          (check (token-signing-bytes token) => data)
          (check (eq? token.chain.signature parent-signature) => #t)
          (set! token.chain.signature #f)
          (check (equal? (token-signing-bytes token) data) => #f)
          (let (absent (token-signing-bytes token))
            (set! token.chain.signature #u8())
            (check (token-signing-bytes token) => absent)))))

    (test-case "every other field and argument order affect the signature input"
      (for-each
       (lambda (change)
         (using (token (sample-token) : Token)
           (let (data (token-signing-bytes token))
             (change token)
             (check (equal? (token-signing-bytes token) data) => #f))))
       [(lambda ((t : Token)) (set! t.type INVOKE))
        (lambda ((t : Token)) (set! t.issuer t.audience))
        (lambda ((t : Token)) (set! t.audience "*"))
        (lambda ((t : Token)) (set! t.subject t.issuer))
        (lambda ((t : Token)) (set! t.protocol "/svc/read"))
        (lambda ((t : Token)) (set! t.group "/team"))
        (lambda ((t : Token)) (set! t.args (reverse t.args)))
        (lambda ((t : Token)) (set! t.expire (- t.expire 1)))
        (lambda ((t : Token)) (set! t.nonce #f))
        (lambda ((t : Token)) (set! t.chain (sample-token)))]))

    (test-case "length prefixes preserve boundaries and zero means absent bytes"
      (using ((a (sample-token) : Token) (b (sample-token) : Token))
        (set! a.args ["ab" "c"])
        (set! b.args ["a" "bc"])
        (check (equal? (token-signing-bytes a) (token-signing-bytes b)) => #f)
        (set! b.args a.args)
        (set! a.nonce #f)
        (set! b.nonce #u8())
        (check (token-signing-bytes a) => (token-signing-bytes b))
        (set! a.nonce b.nonce)
        (set! b.group "/team")
        (check (equal? (token-signing-bytes a) (token-signing-bytes b)) => #f)
        (check-exception (set! b.group "") ContractViolation?)
        (using (bad (struct-copy b) :- Token)
          (set! bad.group "")
          (check-exception (unmarshal-token (marshal-token bad)) ContractViolation?))))

    (test-case "string sharing does not change the canonical bytes"
      (using ((a (sample-token) : Token) (b (sample-token) : Token))
        (let (text (string-copy "same"))
          (set! a.args [text text])
          (set! b.args [(string-copy text) (string-copy text)])
          (check (token-signing-bytes a) => (token-signing-bytes b)))))

    (test-case "expiration bounds, token kinds, and string arguments are enforced"
      (using (token (sample-token) : Token)
        (for-each
         (lambda (expire)
           (set! token.expire expire)
           (check (token-signing-bytes token) ? u8vector?))
         [0 (expt 2 63) (- (expt 2 64) 1)])
        (for-each
         (lambda (expire)
           (check-exception (set! token.expire expire) ContractViolation?)
           (using (bad (struct-copy token) :- Token)
             (set! bad.expire expire)
             (check-exception (unmarshal-token (marshal-token bad)) ContractViolation?)))
         [-1 (expt 2 64)])
        (check-exception (set! token.type 256) ContractViolation?)
        (check-exception (set! token.args ["read" 1]) ContractViolation?)))

    (test-case "chain cycles are rejected without changing the token"
      (using ((a (sample-token) : Token) (b (sample-token) : Token))
        (let (signature a.signature)
          (set! a.chain a)
          (check-exception (token-signing-bytes a) ContractViolation?)
          (set! a.chain b)
          (set! b.chain a)
          (check-exception (token-signing-bytes a) ContractViolation?)
          (check (eq? a.signature signature) => #t))))))
