;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; In-place actor envelope framing with detached Ed25519 signatures
(import :std/actor/message
        :std/actor/serde
        :std/crypto/pkey
        :std/crypto/random
        :std/error
        :std/io
        :std/io/bio/cache
        :std/serde/marshal
        :std/serde/serialize
        :std/string/utf8
        :std/time/time
        (only-in ../ucan/did canonical-did?)
        ../ucan/interface)
(cond-expand
  (,(compilation-target? C)
   (import (only-in :std/crypto/libcrypto EVP_PKEY_ED25519)))
  (,(compilation-target? js)
   (import (only-in :std/crypto/evp EVP_PKEY_ED25519))))
(export encode-envelope-frame!
        decode-envelope-frame)

;; The domain fits within the detached signature slot. Its last byte abuts B;
;; signing that contiguous range needs neither a payload copy nor a transcript.
(def envelope-signing-domain
  (string->utf8 (string-append "gerbil/ensemble/actor-envelope/v0" (string #\nul))))
(def envelope-signing-start (fx- 68 (u8vector-length envelope-signing-domain)))
(def envelope-signature-prefix
  (let (prefix (make-u8vector 64 0))
    (subu8vector-move! envelope-signing-domain 0 (u8vector-length envelope-signing-domain)
                      prefix (fx- envelope-signing-start 4))
    prefix))

;; Structural checks only: signature verification is not invocation authorization.
;; The caller must separately verify peer/destination identity and UCAN trust.
(def (check-wire-envelope (envelope : Envelope)
                         (now      : :integer))
  => :void
  (unless (and (Handle? envelope.source) (Handle? envelope.dest))
    (raise-io-error check-wire-envelope "wire envelope requires Handle endpoints"))
  (using ((source envelope.source :- Handle)
          (dest envelope.dest :- Handle))
    (unless (and (canonical-did? source.host) (canonical-did? dest.host))
      (raise-io-error check-wire-envelope "wire envelope requires canonical Host DIDs")))
  (unless (and envelope.expire (> envelope.expire now))
    (raise-io-error check-wire-envelope "missing or expired envelope expiration"))
  (unless envelope.auth
    (raise-io-error check-wire-envelope "missing envelope authorization"))
  (using (auth envelope.auth :- Auth)
    (unless (and auth.nonce (fx= (u8vector-length auth.nonce) 16))
      (raise-io-error check-wire-envelope "invalid envelope nonce"))
    (unless (and (pair? auth.auth) (list? auth.auth))
      (raise-io-error check-wire-envelope "expected nonempty invocation credential list"))
    (for-each
     (lambda (token)
       (unless (and (Token? token) (fx= (Token-type token) INVOKE))
         (raise-io-error check-wire-envelope "expected INVOKE credential")))
     auth.auth))
  (when envelope.continue
    (using (reply envelope.continue :- Continue)
      (unless (and (Token? reply.auth) (fx= (Token-type reply.auth) DELEGATE))
        (raise-io-error check-wire-envelope "expected continuation DELEGATE grant")))))

;; Prepare one unpublished frame in a caller-owned, empty MessageWriter. Signature
;; storage is cache-backed; serialization and signing operate on its payload buffer.
;; The caller retains publication (flush), deadline, compression and close ownership.
(def (encode-envelope-frame! (messages : MessageWriter)
                            (envelope : Envelope)
                            (key      : PrivKey)
                            (now      : :integer := (current-time-seconds)))
  => :void
  (unless (fxzero? (messages.payload-length))
    (raise-contract-violation encode-envelope-frame! "message writer is not empty"))
  (unless (fx= key.type EVP_PKEY_ED25519)
    (raise-bad-argument encode-envelope-frame! "Ed25519 private key"))
  (unless envelope.auth
    (raise-io-error encode-envelope-frame! "missing prepared authorization"))
  (using (auth envelope.auth :- Auth)
    (set! auth.nonce (random-bytes 16)))
  (check-wire-envelope envelope now)
  (with-catch
   (lambda (exn) (messages.discard) (raise exn))
   (lambda ()
     (using (writer (messages.writer) : BufferedWriter)
       ;; Reserve the slot and install the domain in one write, before marshaling.
       (writer.write envelope-signature-prefix)
       (writer.serialize envelope (marshal-context dag: #t)))
     (let* ((buffer (messages.payload-buffer))
            (end (fx+ 4 (messages.payload-length)))
            (signature (buffer-cache.get 64)))
       ;; Serialization and interface calls are outside this nonescaping region.
       (unwind-protect!
         (begin
           (digest-sign-range! key buffer envelope-signing-start end signature)
           (subu8vector-move! signature 0 64 buffer 4))
         (buffer-cache.put! signature))))))

;; Advance one frame and verify before decoding through the same cached reader.
;; Return EOF at clean stream end. On rejection the caller may skip-message and
;; continue, unless MessageReader itself reports unusable framing/transport.
(def (decode-envelope-frame (messages : MessageReader)
                           (key      : PubKey)
                           (now      : :integer := (current-time-seconds)))
  => :t
  (unless (fx= key.type EVP_PKEY_ED25519)
    (raise-bad-argument decode-envelope-frame "Ed25519 public key"))
  (let (size (messages.next-message))
    (if (eof-object? size)
      size
      (using (size :- :fixnum)
        ;; MessageReader validates configured/hard limits and fills existing storage.
        (let (buffer (messages.payload-buffer))
          (when (fx<= size 64)
            (raise-io-error decode-envelope-frame "missing signature or envelope bytes"))
          (let (signature (buffer-cache.get 64))
            (unwind-protect!
              (begin
                (subu8vector-move! buffer 4 68 signature 0)
                (unwind-protect!
                  (begin
                    (subu8vector-move! envelope-signing-domain 0 (u8vector-length envelope-signing-domain)
                                      buffer envelope-signing-start)
                    (unless (digest-verify-range! key buffer envelope-signing-start (fx+ size 4)
                                                  signature 0 64)
                      (raise-io-error decode-envelope-frame "invalid envelope signature")))
                  (subu8vector-move! signature 0 64 buffer 4)))
              (buffer-cache.put! signature)))
          (using (reader (messages.reader) : BufferedReader)
            (reader.skip 64)
            (using (envelope (deserialize-envelope reader) : Envelope)
              (unless (eof-object? (reader.read-u8))
                (raise-io-error decode-envelope-frame "trailing envelope bytes"))
              (check-wire-envelope envelope now)
              envelope)))))))
