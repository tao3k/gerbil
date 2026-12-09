;;; -*- Gerbil -*-
;;; © vyzo
;;; common environment context for tools
(import (only-in :std/cli/getopt flag option))
(export #t)

(def global-env-flag
  (flag 'global-env "-g" "--global-env"
        help: "use the user global env even in local package context"))

(def gerbil-path-option
  (option 'gerbil-path "-G" "--gerbil-path"
    help: "specifies the GERBIL_PATH for ensemble operations"))

(def (setup-local-env! (opt : HashTable))
  (cond
   ((hash-get opt 'gerbil-path)
    => (lambda (path)
         (let (path (path-expand path))
           (unless (file-exists? path)
             (create-directory* path))
           (setenv "GERBIL_PATH" path)
           (add-load-path! (path-expand "lib" path)))))
   ((hash-get opt 'global-env)
    (setup-global-pkg-env!))
   (else
    (setup-local-pkg-env! #f))))

(def (setup-global-pkg-env!)
  (unless (let ((v (getenv "GERBIL_PATH" #f)))
            (and (string? v) (fx> (string-length v) 0)))
    (let ((global-path (path-expand "~/.gerbil")))
      (setenv "GERBIL_PATH" global-path)
      (add-load-path! (path-expand "lib" global-path)))))

(def (setup-pkg-env! global? create?)
  (if global?
    (setup-global-pkg-env!)
    (setup-local-pkg-env! create?)))

(def (setup-local-pkg-env! create?)
  (unless (let ((v (getenv "GERBIL_PATH" #f)))
            (and (string? v) (fx> (string-length v) 0)))
    (let* ((here (path-normalize (current-directory)))
           (gerbil.pkg (path-expand "gerbil.pkg" here))
           (local-here (path-expand ".gerbil" here))
           (global-path (path-expand "~/.gerbil"))
           (resolved (if (file-exists? gerbil.pkg)
                       local-here
                       (let ((gp (gerbil-path)))
                         (and (not (string=? gp global-path)) gp)))))
      (when resolved
        (when (and create? (not (file-exists? resolved)))
          (create-directory* resolved))
        (setenv "GERBIL_PATH" resolved)
        (add-load-path! (path-expand "lib" resolved))))))
