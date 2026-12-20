;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Route passphrases by profile-local name. Signing always uses the master.
(import :std/error
        :std/io/tempfile
        (only-in :std/string/path path-enough)
        :std/ensemble/config
        :std/ensemble/keystore
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes!)
        (only-in :std/ensemble/ucan/cap capability-includes?)
        ../agent)
(export call-with-profile-stores
        profile-passphrase-store
        new-profile-store!
        list-profile-stores
        attach-profile-store!
        export-profile-passphrases!
        credential-prefix?)

(definstance StoreHandles (Table :string Keystore))

(defstruct profile-stores
  ((home    :- :string)
   (master  :- Keystore)
   (paths   :- :list)
   (handles :- StoreHandles))
  final: #t transparent: #f)

(def (credential-prefix? (prefix : :string))
  => :boolean
  (and (server-credential-name? prefix)
       (member (car (string-split prefix #\/)) '("console" "server")) #t))

(def (mount-slot prefix)
  (string-append "keystore/" prefix))

(def (profile-passphrase-store (stores : profile-stores)
                               (name   : :string)
                               (create? : :boolean := #f))
  => Keystore
  (let loop ((prefix name))
    (or (hash-get stores.handles prefix)
        (cond ((string-rindex prefix #\/) => (lambda (end) (loop (substring prefix 0 end))))
              ((and create? (equal? prefix "server"))
               (new-profile-store! stores prefix)
               (hash-ref stores.handles prefix))
              (else stores.master)))))

;; A single foreground agent owns these handles and serializes mount changes.
(def (call-with-profile-stores (home   : :string)
                               (master : Keystore)
                               (proc   : :procedure))
  (let* ((manifest (path-expand "keystores" home))
         (paths (if (file-exists? manifest) (read-config-object manifest) []))
         (handles (:> StoreHandles (make-hash-table-string))))
    (unwind-protect
      (begin
        (for-each
         (lambda (entry)
           (match entry
             ([(? credential-prefix? prefix) (? string? path)]
              (let (secret (master.get-passphrase (mount-slot prefix)))
                (unless secret
                  (raise-context-error call-with-profile-stores "missing secondary keystore passphrase" prefix))
                (when (hash-key? handles prefix)
                  (raise-context-error call-with-profile-stores "duplicate keystore prefix" prefix))
                (unwind-protect!
                  (hash-put! handles prefix (open-persistent-keystore (path-expand path home) secret))
                  (wipe-keystore-bytes! secret))))))
         paths)
        (proc (profile-stores home master paths handles)))
      (for-each Keystore-close (hash-values handles)))))

(def (list-profile-stores (stores : profile-stores))
  => :list
  stores.paths)

;; Generate each store's independent unlock credential before creating it. A
;; crash after directory publication can resume with the same encrypted secret.
(def (new-profile-store! (stores : profile-stores)
                         (prefix :~ credential-prefix? :- :string))
  => :void
  (when (hash-key? stores.handles prefix)
    (raise-bad-argument new-profile-store! "credential prefix already attached" prefix))
  (let* ((base (path-expand "stores" stores.home))
         (path (path-expand (string-join (string-split prefix #\/) "@") base))
         (slot (mount-slot prefix))
         (existing (file-exists? path #f))
         (secret (stores.master.get-passphrase slot (not existing))))
    (unless secret (raise-context-error new-profile-store! "unowned keystore directory" path))
    (unwind-protect!
      (begin
        (unless existing
          (create-directory* base #o700)
          (call-with-temporary-file-name (path-expand ".store-" base)
            (lambda (tmp)
              (Keystore-close (create-persistent-keystore tmp secret))
              (rename-file tmp path)
              path)))
        (attach-profile-store! stores prefix path secret))
      (wipe-keystore-bytes! secret))))

;; Verify the supplied keystore before saving its unlock credential. Publish
;; the mapping last so an interrupted attachment can be retried.
(def (attach-profile-store! (stores : profile-stores)
                            (prefix :~ credential-prefix? :- :string)
                            (path   : :string)
                            (secret : :u8vector))
  => :void
  (let* ((path (path-strip-trailing-directory-separator (path-normalize path)))
         (paths (cons [prefix (path-enough path (path-expand stores.home))] stores.paths)))
    (when (or (hash-key? stores.handles prefix)
              (equal? path (path-strip-trailing-directory-separator
                            (path-normalize (path-expand "keys" stores.home))))
              (ormap (lambda (entry) (equal? path (path-expand (cadr entry) stores.home))) stores.paths))
      (raise-bad-argument attach-profile-store! "keystore or prefix already attached" prefix path))
    (using (store (open-persistent-keystore path secret) : Keystore)
      (let (attached? #f)
        (unwind-protect!
          (begin
            (stores.master.put-passphrase! (mount-slot prefix) secret)
            (write-config-object! stores.home (path-expand "keystores" stores.home) paths)
            (hash-put! stores.handles prefix store)
            (set! stores.paths paths)
            (set! attached? #t))
          (unless attached? (store.close)))))))

;; Publish a standalone encrypted keystore only after every selected credential
;; has been copied. Local attachments can override a parent at a narrower prefix.
(def (export-profile-passphrases! (stores : profile-stores)
                                  (prefix :~ credential-prefix? :- :string)
                                  (path   : :string)
                                  (secret : :u8vector))
  => :string
  (let (dest (path-expand path))
    (when (file-exists? dest #f)
      (raise-bad-argument export-profile-passphrases! "destination already exists" dest))
    (call-with-temporary-file-name (path-expand ".export-" (path-directory dest))
      (lambda (tmp)
        (using (out (create-persistent-keystore tmp secret) : Keystore)
          (unwind-protect!
            (for-each
             (lambda ((source :- Keystore))
               (for-each
                (lambda (name)
                  (when (and (capability-includes? prefix name) (eq? source (profile-passphrase-store stores name)))
                    (let (bytes (source.get-passphrase name))
                      (unwind-protect!
                        (out.put-passphrase! name bytes)
                        (wipe-keystore-bytes! bytes)))))
                (source.list-passphrases)))
             (cons (profile-passphrase-store stores prefix)
                   (filter-map (lambda (mount)
                                 (and (not (equal? mount prefix)) (capability-includes? prefix mount)
                                      (hash-ref stores.handles mount)))
                               (hash-keys stores.handles))))
            (out.close)))
        (rename-file tmp dest)
        dest))))
