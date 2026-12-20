;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Synchronize the REPL's runtime imports with the remote Loader.
(import :std/error
        :std/io
        :std/crypto/random
        :std/encoding/base64
        :std/ensemble/host/interface
        :std/ensemble/svc/proto/data
        :std/ensemble/svc/sys/loader/interface
        ../modules)
(export runtime-import-contexts
        runtime-module-name
        repl-sync-imports!)

(def (repl-sync-imports! (loader : Loader)
                         (host : Host)
                         (contexts : :list)
                         reload: (reload? : :boolean := #f)
                         check-version: (check-version? : :boolean := #t))
  => :void
  (def remote (make-hash-table))
  (def (skip? name)
    (let (state (hash-get remote name))
      (when (and (not reload?) (memq state '(loading error)))
        (raise-context-error repl-sync-imports! "remote module needs explicit reload" name state))
      (or (eq? state 'builtin) (and (not reload?) (eq? state 'loaded)))))
  (unless (null? contexts)
    (for-each
     (lambda ((entry :- LoadedModule)) (hash-put! remote entry.name entry.state))
     (loader.list-loaded-modules))
    (for-each
     (lambda (artifact)
       (with ([module . path] artifact)
         (let (name (string-append "repl-" (base64-encode (random-bytes 18) padding: #f urlsafe: #t)))
           (using (transfer
                   (loader.upload name module (path-strip-directory path) (gerbil-version-string)
                                  (system-type-string)
                                  (file-info-size (file-info path)) encoding: 'zlib)
                   : DataTransfer)
             (call-with-file-reader path
               (lambda (reader)
                 (send-data! host transfer.token.issuer transfer reader)))
             (if reload?
               (loader.reload-module name check-version: check-version?)
               (loader.load-module name check-version: check-version?))))))
     (runtime-artifacts contexts skip?))))
