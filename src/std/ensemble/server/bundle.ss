;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Build a deployment release from a workstation-side declaration.
(import :gerbil/expander
        :std/error
        :std/iter
        :std/string/path
        :std/ensemble/client/modules
        ./config
        ./definition
        ./release)
(export read-server-definition
        resolve-server-release
        server-content-mappings
        write-server-bundle!)

;; Produce the same ordering regardless of the build filesystem's enumeration.
(def (collect-content (base : :string) (service : :string)
                      (source : :string) (destination : :string) (visit : :procedure))
  (let* ((src (path-strip-trailing-directory-separator source))
         (dst (path-strip-trailing-directory-separator destination))
         (root (release-relative-path base src)))
    (unless (and (content-relative? dst) (eq? (file-info-type (file-info root #f)) 'directory))
      (raise-bad-argument collect-content "relative source and destination directories" source destination))
    (let walk ((dir root) (target dst))
      (for (entry (list-sort string<? (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot])))
        (let ((path (path-expand (string-append "./" entry) dir))
              (relative (string-append target "/" entry)))
          (case (file-info-type (file-info path #f))
            ((directory) (walk path relative))
            ((regular) (visit (ReleaseFile service: service path: relative digest: (release-file-digest path))
                              path))
            (else (raise-bad-argument collect-content "regular content file or directory" path))))))))

(def (call-with-server-definition (file : :string) (proc : :procedure))
  (gerbil-load-expander!)
  (parameterize ((current-expander-context (make-top-context)))
    (let* ((ctx (import-module (path-expand file) #f #t))
           (provider (find (lambda (e) (and (fxzero? (module-export-phi e))
                                            (eq? (module-export-name e) 'server-definition)))
                           (module-context-export ctx))))
      (unless provider
        (raise-bad-argument call-with-server-definition "module exporting server-definition" file))
      (proc ((eval (binding-id (core-resolve-module-export provider))))))))

(def (read-server-definition (file : :string))
  => ServerDefinition
  (: (call-with-server-definition file identity) ServerDefinition))

;; External content is resolved on the workstation, independently of target-native artifacts.
(def (server-content-mappings (file : :string)
                              (decl : ServerDefinition := (read-server-definition file)))
  => :list
  (let ((base (path-directory (path-expand file))) (mappings []))
    (for (service decl.services : ServiceDefinition)
      (for (mapping service.external-content)
        (with ([src dst] mapping)
          (let ((source (release-relative-path base (path-strip-trailing-directory-separator src)))
                (target (path-strip-trailing-directory-separator dst)))
            (unless (and (string-prefix? "/" target)
                         (content-relative? (substring target 1 (string-length target))))
              (raise-bad-argument server-content-mappings "absolute destination directory below /" dst))
            (unless (eq? (file-info-type (file-info source #f)) 'directory)
              (raise-bad-argument server-content-mappings "source directory" source))
            (let (entry (cons source target))
              (unless (member entry mappings)
                (when (ormap (lambda (other)
                               (or (subpath? target (cdr other)) (subpath? (cdr other) target)))
                             mappings)
                  (raise-context-error server-content-mappings "overlapping content destinations" target))
                (set! mappings (cons entry mappings))))))))
    (reverse! mappings)))

(def (resolve-server-release (file : :string))
  => :t
  (call-with-server-definition file
    (lambda ((decl : ServerDefinition))
        (def paths (make-hash-table-string))
        (def artifacts [])
        (def seen (make-hash-table-string))
        (def configs [])
        (def content [])
        (def modules [])
        (def builtins (filter-map (lambda (item) (and (eq? (cdr item) 'builtin) (car item)))
                                  (list-modules)))
        (def (installed? name)
          (or (member name builtins)
              (and (or (string-prefix? "std/" name) (string-prefix? "gerbil/" name))
                   (subpath? (__find-library-module name) (path-expand "~~lib")))))
        (def (visit artifact)
          (with ([module . path] artifact)
            (unless (hash-key? seen module)
              (let (digest (release-file-digest path))
                (hash-put! seen module #t)
                (hash-put! paths digest path)
                (set! artifacts
                  (cons (ReleaseArtifact module: module linker: (path-strip-directory path) digest: digest)
                        artifacts))))))
        (for (entry decl.system)
          (with ([name config] entry)
            (unless (and (member name '("/sys/logger/v0" "/sys/fs/v0" "/sys/loader/v0"
                                        "/sys/inspect/v0" "/sys/resolver/v0" "/sys/cap/v0"
                                        "/sys/exec/v0" "/sys/repl/v0"))
                         (not (assoc name configs)))
              (raise-bad-argument resolve-server-release "unique configured system service" name))
            (set! configs (cons [name (config-bytes config)] configs))))
        (for (service decl.services : ServiceDefinition)
          ;; service-config-path also checks every path component.
          (service-config-path service.name "/")
          (unless (and (string-prefix? "/app/" service.name) (not (assoc service.name modules)))
            (raise-bad-argument resolve-server-release "unique /app/ service name" service.name))
          (for (mapping service.content)
            (with ([source destination] mapping)
              (collect-content (path-directory (path-expand file)) service.name source destination
                (lambda ((item :- ReleaseFile) path)
                  (hash-put! paths item.digest path)
                  (set! content (cons item content))))))
          (let-values (((entry files) (service-module-artifacts service.module service.factory service.requires installed?)))
            (for-each visit files)
            (set! modules (cons [service.name (ServiceModule uploads: [] entry: entry)] modules))
            (set! configs (cons [service.name (config-bytes service.config)] configs))))
        (let (release (ServerRelease settings: decl.settings version: (gerbil-version-string)
                                    arch: (system-type-string) modules: (reverse! modules)
                                    configs: (reverse! configs) artifacts: (reverse! artifacts)
                                    content: (reverse! content)))
          (release-content-targets release)
          (values release paths)))))

(def (write-server-bundle! (file : :string) (destination : :string))
  => :string
  (let (destination (path-expand destination))
    (when (file-exists? destination #f)
      (raise-context-error write-server-bundle! "bundle destination already exists" destination))
    (let-values (((release sources) (resolve-server-release file)))
      (publish-server-release! release sources destination))))
