;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/os/flock
        :std/ensemble/config
        :std/ensemble/ucan/did
        ./common)
(export alias-set alias-lookup alias-list alias-remove
        profile-alias-did profile-did-aliases)

(def (read-aliases path)
  (if (file-exists? path) (read-config-object path) []))

(def (profile-aliases directory)
  (call-with-config-lock directory LOCK_SH
    (lambda () (read-aliases (path-expand "aliases" directory)))))

(def (profile-alias-did directory name)
  (aget name (profile-aliases directory)))

(def (profile-did-aliases directory did)
  (filter-map (lambda (entry) (and (equal? did (cdr entry)) (car entry)))
              (profile-aliases directory)))

(def (update-alias! opt did)
  (let-values (((_ directory) (existing-profile opt)))
    (let ((name (hash-ref opt 'alias))
          (path (path-expand "aliases" directory)))
      (unless (ensemble-name? name)
        (raise-bad-argument gxensemble "expected an identity alias such as fare" name))
      (call-with-config-lock directory LOCK_EX
        (lambda ()
          (let (others (filter (lambda (entry) (not (equal? name (car entry)))) (read-aliases path)))
            (write-config-object! directory path
              (if did (cons (cons name did) others) others))))))))

(def (alias-set opt)
  (update-alias! opt (normalize-did (hash-ref opt 'did))))

(def (alias-remove opt)
  (update-alias! opt #f))

(def (alias-lookup opt)
  (let-values (((_ directory) (existing-profile opt)))
    (let (name (hash-ref opt 'alias))
      (displayln (or (profile-alias-did directory name)
                     (raise-bad-argument gxensemble "unknown identity alias" name))))))

(def (alias-list opt)
  (let-values (((_ directory) (existing-profile opt)))
    (for-each (lambda (entry) (displayln (car entry) " " (cdr entry)))
              (list-sort (lambda (a b) (string<? (car a) (car b)))
                         (profile-aliases directory)))))
