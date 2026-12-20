;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/dynamic
        :std/error
        :std/ensemble/client/config
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes!)
        ./common)
(export identity-new
        identity-show)

(def (identity-new opt)
  (let-values (((name directory) (profile-options opt)))
    (when (file-exists? directory #f)
      (raise-context-error gxensemble "profile directory already exists" directory))
    (let (secret (password "New operator passphrase: "))
      (unwind-protect!
        (let (again (password "Confirm passphrase: "))
          (unwind-protect!
            (begin
              (unless (equal? secret again)
                (raise-bad-argument gxensemble "passphrases differ"))
              (using (profile
                      (call-dynamic "std/ensemble/client/util" 'create-client! name secret directory: directory)
                      : ClientConfig)
                (displayln profile.identity)))
            (wipe-keystore-bytes! again)))
        (wipe-keystore-bytes! secret)))))

(def (identity-show opt)
  (let-values (((config directory) (existing-profile opt)))
    (displayln (ClientConfig-identity config))))
