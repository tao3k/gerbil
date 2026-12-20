;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Durable, immutable upload directories
(import :std/error
        :std/format
        :std/interface
        :std/io
        :std/os/fcntl
        :std/ensemble/svc/proto/data
        ./interface)
(export #t)

(def loader-staging-prefix ".upload-")

(def loader-artifact-filename "artifact.o1")

(def (loader-artifact-path (entry : :string))
  => :string
  (path-expand loader-artifact-filename entry))

;; Check at upload admission and again before loading persisted artifacts.
;; Version overrides never permit a different native target.
(def (loader-check-arch! (metadata : ModuleUpload))
  => :void
  (unless (equal? metadata.arch (system-type-string))
    (raise-contract-violation Loader "system architecture mismatch"
                              expected: (system-type-string) actual: metadata.arch)))

;; Names identify entries, not module paths or native linker symbols.
(def (loader-upload-directory (directory : :string)
                              (name      : :string))
  => :string
  (when (or (string-empty? name)
            (string-prefix? "." name)
            (string-index name #\/))
    (raise-bad-argument Loader "nonempty upload name without slash or leading dot" name))
  (path-expand (string-append "./" name) directory))

;; The service owns this directory exclusively. Interrupted transfers never enter
;; the public inventory; discard their staging directories on service restart.
(def (loader-open-directory (directory : :string))
  => :string
  (let (uploads (path-expand "uploads" directory))
    (create-directory* uploads)
    (for-each
     (lambda ((name :- :string))
       (when (string-prefix? loader-staging-prefix name)
         (delete-file-or-directory (path-expand name uploads) #t)))
     (directory-files [path: uploads ignore-hidden: 'dot-and-dot-dot]))
    uploads))

(def (loader-read-upload (directory : :string)
                         (name      : :string))
  => ModuleUpload
  (let (entry (loader-upload-directory directory name))
    (using (metadata (call-with-file-reader (path-expand "metadata" entry)
                       (lambda (input) (call-with-buffered-reader input read-object)))
                     : ModuleUpload)
      (unless (string=? name metadata.name)
        (raise-io-error Loader "upload metadata name mismatch" name: name))
      metadata)))

(def (loader-list-uploads (directory : :string))
  => :list
  (map (cut loader-read-upload directory <>)
       (list-sort string<? (directory-files directory))))

(def (loader-delete-upload (directory : :string)
                           (name      : :string))
  => :boolean
  (let (entry (loader-upload-directory directory name))
    (and (file-exists? entry)
         (begin (delete-file-or-directory entry #t) #t))))

(defclass loader-upload
  ((metadata    : ModuleUpload)
   (destination : :string)
   (temporary   : :string)
   (output      : Writer)
   (closed      : :boolean := #f))
  final: #t)

;; The reservation belongs to the actor; the receiver owns only the staging
;; directory. No upload replaces an existing entry, including after a failed load.
(def (new-loader-upload (directory : :string)
                        (metadata  : ModuleUpload))
  => DataReceiver
  (loader-check-arch! metadata)
  (let ((destination (loader-upload-directory directory metadata.name))
        (temporary (parameterize ((current-temporary-directory directory))
                     (make-temporary-file-name loader-staging-prefix))))
    (when (file-exists? destination)
      (raise-contract-violation Loader.upload "upload already exists" metadata.name))
    (when (or (string-empty? metadata.module)
              (string-empty? metadata.loader)
              (string-empty? metadata.version))
      (raise-contract-violation Loader.upload "module name, loader name and Gerbil version must be nonempty"))
    (create-directory [path: temporary permissions: #o700])
    (let (owned? #f)
      (unwind-protect!
        (begin0
          (DataReceiver
           (loader-upload metadata: metadata destination: destination temporary: temporary
                          output: (open-file-writer (loader-artifact-path temporary)
                                    flags: (fxior O_CREAT O_EXCL) mode: #o600)))
          (set! owned? #t))
        (unless owned? (delete-file-or-directory temporary #t))))))

(def (loader-upload-commit! (self : loader-upload))
  => :void
  (call-with-file-writer (path-expand "metadata" self.temporary)
    (lambda (output)
      (call-with-buffered-writer output
        (lambda (writer) (write-object writer self.metadata)))))
  ;; Artifact and manifest become visible together. The destination is immutable.
  (rename-file self.temporary self.destination))

(def (loader-upload-close (self : loader-upload))
  => :void
  (unless self.closed
    (set! self.closed #t)
    (unwind-protect!
      (self.output.close)
      (when (file-exists? self.temporary)
        (delete-file-or-directory self.temporary #t)))))

(implement Closer loader-upload
  (close __loader-upload-close))
(implement DataReceiver loader-upload
  (writer
   (lambda (self)
     self.output))
  (commit! __loader-upload-commit!))
