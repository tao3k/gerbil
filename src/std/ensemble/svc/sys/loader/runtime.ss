;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Raw loading with the ordinary Gerbil runtime registry
(import :std/error
        :std/io/file
        :std/crypto/digest
        :std/log
        ./interface
        ./files)
(export loader-load-upload!
        loader-list-loaded-modules
        log log.error log.warn log.info log.debug log.verbose)

(deflogger log name: "/ensemble/svc/sys/loader")

;; A cold Server can load an installed dependency before replaying its manifest.
;; Require identical native code before reusing it under the same canonical name.
(def (same-artifact? (registered : :string) (upload : :string))
  => :boolean
  (or (equal? (path-normalize registered) (path-normalize upload))
      (and (file-exists? registered)
           (= (file-info-size (file-info registered)) (file-info-size (file-info upload)))
           (let (digest (lambda (path)
                          (call-with-file-reader path (cut digest-from-reader! (Digest::sha256) <>))))
             (equal? (digest registered) (digest upload))))))

;; Core owns canonical registration, waiting, failure retention, and load order.
;; Explicit-file loading does not expose the service directory to dependencies.
(def (loader-load-upload! (directory : :string)
                          (name      : :string)
                          reload: (reload? : :boolean := #f)
                          reuse: (reuse? : :boolean := #f)
                          check-version: (check-version? : :boolean := #t))
  => :void
  (using (metadata (loader-read-upload directory name) : ModuleUpload)
    (loader-check-arch! metadata)
    (when (and check-version? (not (string=? metadata.version (gerbil-version-string))))
      (raise-contract-violation Loader.load-module "Gerbil version mismatch"
                                expected: (gerbil-version-string) actual: metadata.version))
    (when (or (string-prefix? ":" metadata.module)
              (ormap (cut member <> '("" "." "..")) (string-split metadata.module #\/)))
      (raise-bad-argument Loader.load-module "canonical relative module name without a leading colon"
                          metadata.module))
    (let* ((entry (loader-upload-directory directory name))
           (path (loader-artifact-path entry)))
      (unless (= metadata.size (file-info-size (file-info path)))
        (raise-io-error Loader.load-module "upload size differs from metadata" name: name))
      (cond
       ((and (not reload?) (assoc metadata.module (list-modules)))
        => (lambda (registered)
             (unless (and reuse? (string? (cdr registered))
                          (same-artifact? (cdr registered) path))
               (raise-contract-violation Loader.load-module "module already registered" metadata.module))))
       (else
        (try
         (log.info "loading uploaded module" upload: name module: metadata.module reload: reload?)
         (if reload?
           (reload-module-from-file metadata.module path linker: metadata.loader)
           (load-module-from-file metadata.module path linker: metadata.loader))
         (log.info "uploaded module loaded" upload: name module: metadata.module)
         (catch (e)
           (log.error "uploaded module load failed" upload: name module: metadata.module
                      exception: (exception->string e))
           (raise e)))))))
  (void))

;; Return wire-safe views of the runtime snapshot, including modules loaded by
;; other services and builtins. Exceptions themselves do not cross the wire.
(def (loader-list-loaded-modules)
  => :list
  (map
   (lambda (entry)
     (with ([name . state] entry)
       (cond
        ((string? state) (LoadedModule name: name state: 'loaded path: state))
        ((pair? state) (LoadedModule name: name state: 'error error: (exception->string (cadr state))))
        (else (LoadedModule name: name state: state)))))
   (list-sort (lambda (a b) (string<? (car a) (car b))) (list-modules))))
