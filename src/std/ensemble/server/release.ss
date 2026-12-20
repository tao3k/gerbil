;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; A complete target-native release and its runtime manifest.
(import :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/format
        :std/io
        :std/iter
        :std/serde/interface
        :std/serde/deserialize
        (only-in :std/string/misc string-every)
        :std/string/path
        :std/ensemble/config
        (only-in :std/ensemble/svc/sys/loader/files loader-upload-directory)
        :std/ensemble/svc/sys/loader/interface
        ./config
        ./definition)
(export (struct-out ServerRelease ReleaseFile ReleaseArtifact)
        release-content-targets
        release-relative-path
        content-relative?
        copy-release-file!
        release-file-digest
        config-bytes
        release-id
        release-directory
        read-server-bundle
        publish-server-release!
        verify-server-release!
        load-active-release!)

(def (content-relative? (name : :string))
  => :boolean
  (and (not (string-empty? name))
       (not (ormap (cut member <> '("" "." "..")) (string-split name #\/)))))

(def (content-digest? (digest : :string))
  (and (fx= (string-length digest) 64) (string-every unhex* digest)))

(defclass ReleaseArtifact
  ((module :~ content-relative? :- :string)
   (linker : :string)
   (digest :~ content-digest? :- :string))
  final: #t)
(defobject-untaint ReleaseArtifact)

(defclass ReleaseFile
  ((service : :string)
   (path    :~ content-relative? :- :string)
   (digest  :~ content-digest? :- :string))
  final: #t)
(defobject-untaint ReleaseFile)

(defclass ServerRelease
  ((settings : ServerSettings)
   (version  : :string)
   (arch     : :string)
   (modules  : :list)
   (configs  : :list)
   (artifacts :~ (maybe (list-of? ReleaseArtifact?)) := #f)
   ;; Read descriptors produced by the former per-upload bundler.
   (uploads  :~ (maybe (list-of? ModuleUpload?)) := #f)
   ;; Earlier release descriptors have no content slot.
   (content  :~ (maybe (list-of? ReleaseFile?)) := []))
  final: #t)
(defobject-untaint ServerRelease)

(def (config-bytes (value : :t)) => (:- :u8vector)
  (call-with-buffered-writer 'u8vector
    (lambda ((writer : BufferedWriter))
      (write-object writer value)
      (writer.write-newline))))

(def (release-file-digest (path : :string)) => :string
  (hex-encode (call-with-file-reader path (cut digest-from-reader! (Digest::sha256) <>))))

;; Check each existing parent without following links. Prefixing the component
;; with ./ also treats a leading tilde as a literal filename.
(def (release-relative-path (base : :string)
                            (name :~ content-relative? :- :string))
  => :string
  (let loop ((dir base) (parts (string-split name #\/)))
    (when (and (file-exists? dir #f)
               (not (eq? (file-info-type (file-info dir #f)) 'directory)))
      (raise-context-error release-relative-path "expected a directory in managed path" dir))
    (let (child (path-expand (string-append "./" (car parts)) dir))
      (if (null? (cdr parts)) child (loop child (cdr parts))))))

;; Reserve managed filenames and their parents. This also catches collisions
;; between trees and with a nested service's configuration before publication.
(def (release-content-targets (release : ServerRelease))
  => :list
  (let ((entries (make-hash-table-string)) (services (make-hash-table-string)))
    (def (reserve! name)
      (when (hash-get entries name)
        (raise-context-error release-content-targets "conflicting release path" name))
      (hash-put! entries name 'file)
      (let loop ((path name))
        (let (sep (string-rindex path #\/))
          (when sep
            (let (parent (substring path 0 sep))
              (case (hash-get entries parent)
                ((file) (raise-context-error release-content-targets "file used as directory" parent))
                ((directory) (void))
                (else (hash-put! entries parent 'directory) (loop parent))))))))
    (for (entry release.modules)
      (hash-put! services (car entry) #t))
    (for (entry release.configs)
      (reserve! (path-enough (service-config-path (car entry) "/") "/")))
    (map (lambda ((item :- ReleaseFile))
           (unless (and (string-prefix? "/app/" item.service) (hash-get services item.service))
             (raise-context-error release-content-targets "unknown application service" item.service))
           (let (name (string-append (path-enough (service-directory item.service "/") "/") "/" item.path))
             (reserve! name)
             (cons name item.digest)))
         (or release.content []))))

;; Publish a verified copy atomically, including when restoring an older blob.
(def (copy-release-file! (source : :string) (destination : :string) (digest : :string))
  => :void
  (let (parent (path-directory destination))
    (create-directory* parent #o700)
    (call-with-temporary-file-name (path-expand ".deploy-" parent)
      (lambda (tmp)
        (call-with-file-reader source
          (lambda (reader)
            (call-with-file-writer tmp (cut io-copy! reader <>) mode: #o600)))
        (unless (equal? digest (release-file-digest tmp))
          (raise-context-error copy-release-file! "file differs from release digest" source))
        (rename-file tmp destination #t)
        destination)))
  (void))

(def (release-id (release : ServerRelease))
  => :string
  (hex-encode (sha256 (config-bytes release))))

(def (release-directory (home : :string) (id :~ content-digest? :- :string))
  => :string
  (subpath home "deploy/releases" id))

(def (artifact-path root (artifact : ReleaseArtifact))
  (release-relative-path root (string-append "modules/" artifact.module ".o1")))

;; Map canonical module names to source files. Blobs share a digest irrespective
;; of which services need them. Reject a conflicting module before activation.
(def (release-sources (root : :string) (release : ServerRelease))
  (let ((sources (make-hash-table-string)) (seen (make-hash-table-string)))
    (for (item release.artifacts : ReleaseArtifact)
      (when (hash-key? seen item.module)
        (raise-context-error read-server-bundle "duplicate release module" item.module))
      (hash-put! seen item.module #t)
      (hash-put! sources item.digest (artifact-path root item)))
    (for (item (or release.content []) : ReleaseFile)
      (hash-put! sources item.digest (subpath root "content" item.digest)))
    sources))

;; Convert a previously published per-upload bundle when deploying it. The
;; ordered upload inventory already records each original native linker name.
(def (read-server-bundle (root : :string))
  (using (release (read-config-object (path-expand "release" root)) : ServerRelease)
    (if release.artifacts
      (values release (release-sources root release))
      (let (sources (make-hash-table-string))
        (set! release.artifacts
          (map (lambda ((item : ModuleUpload))
                 (unless (string-prefix? "svc-" item.name)
                   (raise-context-error read-server-bundle "invalid legacy upload" item.name))
                 (let ((digest (substring item.name 4 (string-length item.name)))
                       (entry (loader-upload-directory (path-expand "uploads" root) item.name)))
                   (hash-put! sources digest (path-expand "artifact.o1" entry))
                   (ReleaseArtifact module: item.module linker: item.loader digest: digest)))
               release.uploads))
        (set! release.uploads #f)
        (for (entry release.modules)
          (with ([name spec] entry)
            (using (spec : ServiceModule) (set! spec.uploads []))))
        (for (item (or release.content []) : ReleaseFile)
          (hash-put! sources item.digest (subpath root "content" item.digest)))
        (values release sources)))))

(def (verify-server-release! (root : :string) (release : ServerRelease))
  => :void
  (unless (equal? (config-bytes release) (config-bytes (read-config-object (path-expand "release" root))))
    (raise-context-error verify-server-release! "release descriptor differs" root))
  (def (verify! path digest)
    (unless (and (eq? (file-info-type (file-info path #f)) 'regular)
                 (equal? digest (release-file-digest path)))
      (raise-context-error verify-server-release! "release file differs from manifest" path)))
  (for (item release.artifacts : ReleaseArtifact)
    (verify! (artifact-path root item) item.digest))
  (for (item (or release.content []) : ReleaseFile)
    (verify! (subpath root "content" item.digest) item.digest)))

(def (publish-server-release! (release : ServerRelease) (sources : HashTable) (destination : :string))
  => :string
  (call-with-temporary-file-name (path-expand ".bundle-" (path-directory destination))
    (lambda (tmp)
      (create-directory [path: tmp permissions: #o700])
      (for (item release.artifacts : ReleaseArtifact)
        (copy-release-file! (hash-ref sources item.digest) (artifact-path tmp item) item.digest))
      (for (item (or release.content []) : ReleaseFile)
        (let (dest (subpath tmp "content" item.digest))
          (unless (file-exists? dest)
            (copy-release-file! (hash-ref sources item.digest) dest item.digest))))
      (write-config-object! tmp (path-expand "release" tmp) release)
      (rename-file tmp destination)
      destination)))

;; The runner is a fresh process. Load dependencies before their importers,
;; using the original linker even when the bundle's filename ends in .o1.
(def (load-active-release! (home : :string))
  => :void
  (let (active (path-expand "deploy/active" home))
    (when (file-exists? active)
      (let (root (release-directory home (read-config-object active)))
        (using (release (read-config-object (path-expand "release" root)) : ServerRelease)
          (unless (and (equal? release.arch (system-type-string))
                       (equal? release.version (gerbil-version-string)))
            (raise-context-error load-active-release! "release and runtime differ" release.arch release.version))
          (for (item release.artifacts : ReleaseArtifact)
            (let (path (artifact-path root item))
              (cond
               ((assoc item.module (list-modules))
                => (lambda (entry)
                     (unless (and (string? (cdr entry))
                                  (equal? item.digest (release-file-digest (cdr entry))))
                       (raise-context-error load-active-release! "conflicting loaded module" item.module))))
               (else (load-module-from-file item.module path linker: item.linker)))))))))
  (void))
