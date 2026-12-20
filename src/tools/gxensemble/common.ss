;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/misc/ports
        (only-in :std/ensemble/config profile-directory)
        :std/ensemble/client/config)
(export profile-options
        existing-profile
        password)

(def (profile-options opt)
  (let* ((selected (hash-get opt 'profile))
         (name (or (hash-get opt 'profile-name) selected "default"))
         (base (hash-get opt 'config-dir)))
    (unless (and (client-name? name) (or (not selected) (equal? selected name)))
      (raise-bad-argument gxensemble "invalid or conflicting profile name" name))
    (values name (or (hash-get opt 'profile-dir)
                     (if base (profile-directory name base) (profile-directory name))))))

(def (existing-profile opt (required? #t))
  (let-values (((name directory) (profile-options opt)))
    (cond
     ((file-exists? (client-config-path directory))
      (using (config (read-client-config directory) : ClientConfig)
        (unless (equal? config.name name)
          (raise-context-error gxensemble "configured profile name differs from selected name" config.name name))
        (values config directory)))
     ((or required? (hash-get opt 'profile) (hash-get opt 'profile-dir))
      (raise-context-error gxensemble "profile does not exist; select one with -p NAME or create it with identity new" name))
     (else (values #f directory)))))

(def (password prompt)
  (unless (tty? (current-input-port))
    (raise-context-error gxensemble "passphrase entry needs a terminal"))
  (let (str (read-password (current-input-port) (current-error-port) prompt: prompt))
    (unless (and (string? str) (not (string-empty? str)))
      (raise-bad-argument gxensemble "expected a nonempty passphrase"))
    (unwind-protect (string->utf8 str) (string-fill! str #\nul))))
