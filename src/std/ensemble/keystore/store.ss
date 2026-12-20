;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Internal shared keystore operations
(import :std/error
        :std/interface
        :std/io/interface
        :std/crypto/hmac
        :std/crypto/pkey
        :std/encoding/hex
        :std/crypto/random
        :std/ensemble/ucan/did
        ./interface
        ./crypto)
(export KeystoreBackend
        (struct-out keystore)
        keystore-init!)

;; Internal storage specialization used by the shared Keystore implementation.
;; Backend methods run under the base mutex, except during private construction
;; and failure cleanup. No method may retain decrypted seed buffers.
(interface KeystoreBackend
  ;; Read the current encrypted snapshot under a held storage lock. The caller
  ;; treats the returned bytes as read-only and authenticates them before use.
  (load-snapshot) => :u8vector

  ;; Publish an encrypted snapshot under an exclusive storage lock. The caller
  ;; must not mutate snapshot afterward; persistent backends sync before return.
  ;; A failure after publication must not be reported as a rollback.
  (save-snapshot! (snapshot : :u8vector)) => :void

  ;; Each opaque id identifies one authenticated passphrase record.
  (record-ids) => (List :string)
  (load-record (id : :string)) => (Maybe :u8vector)
  (save-record! (id : :string) (record : :u8vector)) => :void

  ;; Acquire shared access when write? is false, exclusive access otherwise.
  ;; Unwind any acquired lock if backend validation fails before returning.
  (lock! (write? : :boolean)) => :void

  ;; Release the storage lock acquired by lock!, including on transaction failure.
  (unlock!) => :void

  ;; Release backend resources without writing. Also supports cleanup of a
  ;; partially constructed backend; the base handles clearing its derived key.
  (close-storage!) => :void)

;; Common secret ownership, lifecycle, and per-instance serialization state.
;; Concrete subclasses supply storage methods; this caches their interface view.
(defstruct keystore
  ((salt :- :u8vector)
   (key :- :u8vector)
   (mutex :- :mutex)
   (closed? :- :boolean)
   (this :- KeystoreBackend))
  transparent: #f)

;; Initialize the cached backend interface, validate the initial snapshot, and
;; return the public interface. The concrete constructor supplies all fields.
;; Ownership transfers only on successful return; on failure the constructor
;; remains responsible for closing storage and wiping its salt/key.
(def (keystore-init! (self : keystore))
  => Keystore
  (unless (and (fx= (u8vector-length self.salt) 32)
               (fx= (u8vector-length self.key) 64))
    (raise-contract-violation keystore-init! "expected salt:32 and key:64"))
  (set! self.this (KeystoreBackend self))
  (when (keystore-transaction self (lambda (entries _) (ormap named-passphrase? entries)))
    ;; An interrupted migration can repeat under the exclusive lock. The old
    ;; snapshot remains authoritative until every record has been published.
    (keystore-transaction self
      (lambda (entries _)
        (let (legacy (filter named-passphrase? entries))
          (when (pair? legacy)
            (for-each
             (lambda ((item :- named-passphrase))
               (save-passphrase! self (record-id self item.name) item.name item.bytes))
             legacy)
            (self.this.save-snapshot!
             (encrypt-keystore self.key self.salt (filter u8vector? entries))))))
      #t))
  (Keystore self))

(definstance SeedIndex (Table :string :u8vector))

;; Serialize an operation and call proc with decrypted seeds and a DID-to-seed
;; index under the requested storage lock. Reload and authenticate each time,
;; rejecting duplicate identities. Proc must not retain the borrowed seeds.
;; Cleanup wipes seeds and releases both locks on success or failure. A fresh
;; native key may escape through get; managed-memory cleansing is best effort.
(def {R} (keystore-transaction (self   : keystore)
                               (proc   : (Fn ((List (U :u8vector named-passphrase)) SeedIndex) R))
                               (write? : :boolean := #f))
  => (:- R)
  (with-keystore-lock self write?
    (lambda ()
      (let (seeds (decrypt-keystore self.key self.salt (self.this.load-snapshot)))
        (unwind-protect
          (let (index (:> SeedIndex (make-hash-table-string)))
            (for-each
             (lambda (entry)
               (let (key (if (named-passphrase? entry)
                           (string-append "passphrase:" (named-passphrase-name entry))
                           (keystore-seed->did entry)))
                 (when (index.ref key #f)
                   (raise-contract-violation Keystore "duplicate key in snapshot"))
                 (index.set! key (if (named-passphrase? entry) (named-passphrase-bytes entry) entry))))
             seeds)
            (proc seeds index))
          (for-each wipe-keystore-entry! seeds))))))

(def {R} (with-keystore-lock (self : keystore) (write? : :boolean) (proc : (Fn () R)))
  => R
  (do-with-lock self.mutex
    (when self.closed?
      (raise-contract-violation Keystore "keystore has been closed"))
    (self.this.lock! write?)
    (unwind-protect (proc) (self.this.unlock!))))

;; Derive the canonical public DID from a borrowed seed, releasing the temporary
;; native private key on every exit path without modifying the seed.
(def (keystore-seed->did (seed : :u8vector)) => :string
  (let (priv (bytes->ed25519-private-key seed))
    (unwind-protect!
      (private-key->did priv)
      (foreign-release! (PrivKey-key priv)))))

;; Resolve supported DID aliases to the canonical encoding. Translate decoder
;; failures to the keystore's invalid-DID contract.
(def (keystore-normalize-did (did : :string)) => :string
  ;; Decoders have several error classes; none should escape this contract or
  ;; retain the untrusted input as an irritant.
  (with-catch
    (lambda (e) (raise-contract-violation Keystore "invalid Ed25519 DID"))
    (lambda () (normalize-did did))))

;; Look up a normalized DID and import a fresh private key, checking its identity.
;; Transfer ownership only after the transaction and unlock complete; otherwise
;; release the native key, including when cleanup raises after a successful read.
(def (keystore-get-private-key (self : keystore)
                               (did : :string))
  => PrivKey
  (let ((priv #f) (success? #f))
    (unwind-protect
      (begin
        (keystore-transaction
         self
         (lambda (seeds (index : SeedIndex))
           (let* ((did (keystore-normalize-did did))
                  (seed (index.ref did #f)))
             (unless seed
               (raise-contract-violation Keystore "key not found"))
             (set! priv (bytes->ed25519-private-key seed))
             (unless (equal? did (private-key->did priv))
               (raise-contract-violation Keystore "key identity mismatch"))
             priv)))
        ;; Ownership transfers only after cleanup and unlocking also succeed.
        (let (key priv : PrivKey)
          (set! success? #t)
          key))
      (when (and priv (not success?))
        (foreign-release! (PrivKey-key priv))))))

;; Insert a borrowed Ed25519 key under an exclusive transaction and return its
;; canonical DID. Existing identities do not rewrite the snapshot. Export through
;; the public key API and cleanse the returned seed buffer even if saving fails.
(def (keystore-insert! (self : keystore)
                       (priv : PrivKey)
                       (seeds :^ (List :u8vector))
                       (index : SeedIndex))
  => :string
  (let* ((did (private-key->did priv))
         (seed (private-key->private-bytes priv)))
    (unwind-protect
      (begin
        (unless (fx= (u8vector-length seed) 32)
          (raise-contract-violation Keystore "expected 32-byte Ed25519 seed"))
        (unless (equal? did (keystore-seed->did seed))
          (raise-contract-violation Keystore "key identity mismatch"))
        (unless (index.ref did #f)
          (self.this.save-snapshot! (encrypt-keystore self.key self.salt (cons seed seeds))))
        did)
      (wipe-keystore-bytes! seed))))

;; Authenticate the current state and insert priv under an exclusive lock.
;; The caller retains ownership of priv even if persistence fails.
(def (keystore-put-private-key! (self : keystore)
                                (priv : PrivKey))
  => :string
  (keystore-transaction self (lambda (seeds index) (keystore-insert! self priv seeds index)) #t))

;; Generate and insert within one exclusive transaction using the same path as
;; put. Release the temporary native private key whether insertion succeeds or not.
(def (keystore-generate-key! (self : keystore)) => :string
  (keystore-transaction
   self
   (lambda (seeds index)
     (let (priv (generate-ed25519-key))
        (unwind-protect
          (keystore-insert! self priv seeds index)
          (foreign-release! (PrivKey-key priv)))))
   #t))

;; Return a sorted list of identities from a freshly authenticated read transaction.
(def (keystore-list-keys (self : keystore))
  => (List :string)
  (list-sort string<?
    (keystore-transaction self
      (lambda (_ (index : SeedIndex))
        (filter (cut string-prefix? did-key-prefix <>) (hash-keys index))))))

;; A keyed locator conceals hierarchical names on disk and binds each envelope
;; to the requested slot through its authenticated salt.
(def (record-id (self : keystore) name)
  (hmac-sha256 self.key (string->utf8 (string-append "passphrase/v1/" name))))

(def (save-passphrase! (self : keystore) id name bytes)
  (self.this.save-record! (hex-encode id)
    (encrypt-keystore self.key id [(named-passphrase name bytes)])))

(def (keystore-get-passphrase (self : keystore) (name : :string)
                              (create? : :boolean))
  => (Maybe :u8vector)
  (when (string-empty? name) (raise-bad-argument Keystore.get-passphrase "nonempty name"))
  (with-keystore-lock self create?
    (lambda ()
      (let* ((id (record-id self name))
             (record (self.this.load-record (hex-encode id))))
        (cond
         (record
          (let (entries (decrypt-keystore self.key id record))
            (unwind-protect
              (match entries
                ([(named-passphrase (? (cut equal? <> name)) bytes)] (u8vector-copy bytes))
                (else (raise-contract-violation Keystore.get-passphrase "invalid passphrase record")))
              (for-each wipe-keystore-entry! entries))))
         (create?
          (generate-passphrase! self id name))
         (else #f))))))

;; Caller holds an exclusive transaction and has established absence.
(def (generate-passphrase! (self : keystore) id name)
  (let (bytes (random-bytes 32))
    (unwind-protect
      (begin (save-passphrase! self id name bytes) (u8vector-copy bytes))
      (wipe-keystore-bytes! bytes))))

(def (keystore-create-passphrase! (self : keystore) (name : :string))
  => (Maybe :u8vector)
  (when (string-empty? name) (raise-bad-argument Keystore.create-passphrase! "nonempty name"))
  (with-keystore-lock self #t
    (lambda ()
      (let (id (record-id self name))
        (and (not (self.this.load-record (hex-encode id))) (generate-passphrase! self id name))))))

;; Enumeration is explicit. Ordinary lookups never enumerate the store.
(def (keystore-list-passphrases (self : keystore))
  => :list
  (with-keystore-lock self #f
    (lambda ()
      (list-sort string<?
        (map (lambda (id)
               (let (entries (decrypt-keystore self.key (hex-decode id) (self.this.load-record id)))
                 (unwind-protect
                   (match entries
                     ([(named-passphrase name _)]
                      (unless (equal? id (hex-encode (record-id self name)))
                        (raise-contract-violation Keystore.list-passphrases "misplaced passphrase record"))
                      name)
                     (else (raise-contract-violation Keystore.list-passphrases "invalid passphrase record")))
                   (for-each wipe-keystore-entry! entries))))
             (self.this.record-ids))))))

(def (keystore-put-passphrase! (self : keystore) (name : :string) (bytes : :u8vector))
  => :void
  (when (string-empty? name) (raise-bad-argument Keystore.put-passphrase! "nonempty name"))
  (with-keystore-lock self #t
    (lambda () (save-passphrase! self (record-id self name) name bytes))))

;; Serialize close against active operations and make closure final before
;; cleanup. Attempt key/salt cleansing and backend cleanup even if an earlier
;; cleanup step fails; subsequent closes do nothing.
(def (keystore-close (self : keystore)) => :void
  (do-with-lock self.mutex
    (unless self.closed?
      (set! self.closed? #t)
      (unwind-protect!
        (wipe-keystore-bytes! self.key)
        (unwind-protect!
          (wipe-keystore-bytes! self.salt)
          (self.this.close-storage!))))))

(implement
 (Closer (keystore (close __keystore-close)))
 (Keystore
  (keystore
   (get-private-key __keystore-get-private-key)
   (put-private-key! __keystore-put-private-key!)
   (generate-key! __keystore-generate-key!)
   (create-passphrase! __keystore-create-passphrase!)
   (get-passphrase __keystore-get-passphrase)
   (list-passphrases __keystore-list-passphrases)
   (put-passphrase! __keystore-put-passphrase!)
   (list-keys __keystore-list-keys))))
