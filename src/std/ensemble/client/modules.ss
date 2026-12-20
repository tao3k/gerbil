;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Client-side runtime dependency planning and persistent artifact uploads
(import :gerbil/expander
        :std/error
        :std/io
        :std/crypto/random
        :std/crypto/digest
        :std/encoding/hex
        :std/ensemble/host/interface
        :std/ensemble/svc/proto/data
        :std/ensemble/svc/sys/fs/interface
        :std/ensemble/server/config
        (only-in :std/ensemble/svc/sys/loader/files loader-artifact-filename)
        :std/ensemble/svc/sys/loader/interface
        :std/ensemble/svc/sys/exec/interface)
(export upload-exec-module!
        upload-service-module!
        service-module-artifacts
        plan-service-module
        runtime-artifacts
        runtime-module-name
        runtime-import-contexts)

(def (runtime-module-name (ctx : module-context))
  => :string
  (symbol->string (expander-context-id ctx)))

;; Select phase-zero imports, including template imports of syntax dependencies.
(def (runtime-import-contexts (imports : :list))
  => :list
  (def seen (make-hash-table-eq))
  (def contexts [])
  (def (collect ctx)
    (unless (hash-get seen ctx)
      (hash-put! seen ctx #t)
      (set! contexts (cons ctx contexts))))
  (def (visit entry phi)
    (cond
     ((module-context? entry)
      (when (fxzero? phi) (collect entry)))
     ((module-import? entry)
      (when (fxzero? (fx+ phi (module-import-phi entry)))
        (collect (module-export-context (module-import-source entry)))))
     ((import-set? entry)
      (let ((phase (fx+ phi (import-set-phi entry)))
            (ctx (import-set-source entry)))
        (cond
         ((fxzero? phase) (collect ctx))
         ((fxpositive? phase)
          (for-each (cut visit <> phase) (reverse (module-context-import ctx)))))))))
  (for-each (cut visit <> 0) imports)
  (reverse! contexts))

(def (runtime-artifacts (contexts : :list)
                        (skip?    : :procedure))
  => :list
  (def visited (make-hash-table))
  (def artifacts [])
  (def (add-artifact name path)
    (unless (and path (string-prefix? ".o" (path-extension path)))
      (raise-context-error runtime-artifacts "compiled module artifact required" name path))
    (set! artifacts (cons (cons name path) artifacts)))
  (def (visit ctx)
    (let (name (runtime-module-name ctx))
      (unless (or (hash-get visited name) (skip? name))
        (hash-put! visited name #t)
        ;; Module contexts record imports in reverse declaration order.
        (for-each visit (runtime-import-contexts (reverse (module-context-import ctx))))
        (let (section (string-append name "~0"))
          (unless (skip? section)
            (cond ((__find-library-module section) => (cut add-artifact section <>)))))
        (add-artifact name (__find-library-module name)))))
  (for-each visit contexts)
  (reverse! artifacts))

(def (module-entry (ctx : module-context) (entry : :symbol))
  => :symbol
  (let (ns (module-context-ns ctx))
    (if (or (not ns) (string-index (symbol->string entry) #\#))
      entry
      (make-symbol ns "#" entry))))

;; Return the factory symbol and its dependency-ordered native files.
(def (service-module-artifacts (id       : :symbol)
                               (factory  : :symbol)
                               (requires :~ (list-of? symbol?) :- :list)
                               (skip?    : :procedure))
  (gerbil-load-expander!)
  (using (ctx (import-module id) : module-context)
    (values (module-entry ctx factory)
            (runtime-artifacts (append (map import-module requires) [ctx]) skip?))))

(def (plan-service-module (id       : :symbol)
                          (factory  : :symbol)
                          (requires :~ (list-of? symbol?) :- :list)
                          (skip?    : :procedure)
                          (visit    : :procedure))
  => ServiceModule
  (let-values (((entry artifacts) (service-module-artifacts id factory requires skip?)))
    (let (names
          (map (lambda (artifact)
                 (with ([module . path] artifact)
                   (let* ((digest (call-with-file-reader path (cut digest-from-reader! (Digest::sha256) <>)))
                          (name (string-append "svc-" (hex-encode digest))))
                     (visit (ModuleUpload name: name module: module loader: (path-strip-directory path)
                              version: (gerbil-version-string) arch: (system-type-string)
                              size: (file-info-size (file-info path)))
                            path)
                     name)))
               artifacts))
      (ServiceModule uploads: names entry: entry))))

(def (upload-service-module! (loader : Loader) (id : :symbol) (factory : :symbol)
                             host: (host : Host := (current-host)))
  => ServiceModule
  (let ()
    (def installed (make-hash-table-string))
    (def uploaded (make-hash-table-string))
    (for-each (lambda ((item :- ModuleUpload)) (hash-put! uploaded item.name item))
              (loader.list-uploads))
    (for-each
     (lambda ((item :- LoadedModule))
       (when (or (eq? item.state 'builtin)
                 (and item.path (not (equal? (path-strip-directory item.path) loader-artifact-filename))))
         (hash-put! installed item.name #t)))
     (loader.list-loaded-modules))
    (plan-service-module id factory [] (cut hash-key? installed <>)
      (lambda ((item : ModuleUpload) path)
        (unless (hash-key? uploaded item.name)
          (using (ticket (loader.upload item.name item.module item.loader item.version item.arch item.size
                                        encoding: 'zlib)
                         : DataTransfer)
            (call-with-file-reader path
              (lambda (reader) (send-data! host ticket.token.issuer ticket reader)))))))))

;; Each release has a fresh directory. Only return it to the caller once all
;; uploads commit. FS owns each staging file and acknowledges its publication.
(def (upload-exec-module! (fs   : FS)
                          (id   : :symbol)
                          (main : :symbol := 'main)
                          host: (host : Host := (current-host)))
  => ExecModule
  (def ctx
    (begin
      (gerbil-load-expander!)
      (import-module id)))
  (def name (runtime-module-name ctx))
  (def entry (symbol->string (module-entry ctx main)))
  (def builtins (make-hash-table))
  (def library (string-append "gxrun-" (hex-encode (random-bytes 16))))
  (def dirs (make-hash-table))
  (def (ensure-directory! parts)
    (if (null? parts) library
      (let (dir (string-append (ensure-directory! (cdr parts)) "/" (car parts)))
        (unless (hash-key? dirs dir)
          (fs.mkdir "share" dir)
          (hash-put! dirs dir #t))
        dir)))
  (def (upload! artifact)
    (with ([module . path] artifact)
      (let* ((parts (reverse (string-split module #\/)))
             (dir (ensure-directory! (cdr parts)))
             (base (string-append dir "/" (car parts)))
             (ext (path-extension path)))
        ;; The runtime probes consecutive filenames and loads only the last one.
        (let loop ((i 1))
          (let (suffix (string-append ".o" (number->string i)))
            (unless (string=? suffix ext)
              (fs.touch "share" (string-append base suffix))
              (loop (fx1+ i)))))
        (using (ticket
                (fs.put-file "share" (string-append base ext)
                             (file-info-size (file-info path)) encoding: 'zlib)
                : DataTransfer)
          (call-with-file-reader path
            (lambda (reader) (send-data! host ticket.token.issuer ticket reader)))))))
  (for-each (lambda (item)
              (when (and (eq? (cdr item) 'builtin) (string-prefix? "gerbil/" (car item)))
                (hash-put! builtins (car item) #t)))
            (list-modules))
  (let ((artifacts (runtime-artifacts [ctx] (cut hash-key? builtins <>)))
        (complete? #f))
    (fs.mkdir "share" library)
    (unwind-protect
      (begin
        (for-each upload! artifacts)
        (begin0 (ExecModule library: library name: name entry: entry
                            arch: (system-type-string) version: (gerbil-version-string))
          (set! complete? #t)))
      (unless complete?
        (ignore-errors (fs.delete "share" library recursive: #t))))))
