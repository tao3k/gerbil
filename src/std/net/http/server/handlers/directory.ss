;;; -*- Gerbil -*-
;;; © vyzo
;;; directory handlers
(import :std/error
        :std/interface
        :std/io
        :std/os/error
        ../interface
        ../status
        ./empty
        ./file)
(export new-directory-handler
        new-directory-listing-handler)

(defstruct directory-handler
  ((path   :- :string) ; canonical root directory path (without trailing slash except "/")
   (path/  :- :string) ; canonical root directory path with trailing slash
   (rpath  :- :string) ; base request path
   (rpath/ :- :string)); base request path with trailing slash
  final: #t)

(def (canonicalize-root-path (path : :string))
  (let* ((real (http-resolve-realpath path))
         (canon (cond
                 ((string? real) real)
                 (else
                  (or (try (path-normalize path)
                           (catch (e) #f))
                      (path-expand path)))))
         (stripped (path-strip-trailing-directory-separator canon))
         (root (if (string-empty? stripped) "/" stripped))
         (root/ (if (string=? root "/") "/" (string-append root "/"))))
    (values root root/)))

;; Lexical defense-in-depth check: rejects leading `/`, NUL bytes, and any `..`
;; traversal escaping below the root directory before touching the filesystem.
(def (subpath-escapes-root? (subpath : :string))
  => :boolean
  (let ((len (string-length subpath)))
    (or (and (fx> len 0) (eqv? (string-ref subpath 0) #\/))
        (and (string-index subpath #\nul) #t)
        (let lp ((i 0) (depth 0))
          (if (fx>= i len)
            #f
            (let seg-end ((j i))
              (if (and (fx< j len) (not (eqv? (string-ref subpath j) #\/)))
                (seg-end (fx+ j 1))
                (let ((seg-len (fx- j i)))
                  (cond
                   ((or (fx= seg-len 0)
                        (and (fx= seg-len 1) (eqv? (string-ref subpath i) #\.)))
                    (lp (fx+ j 1) depth))
                   ((and (fx= seg-len 2)
                         (eqv? (string-ref subpath i) #\.)
                         (eqv? (string-ref subpath (fx+ i 1)) #\.))
                    (if (fx<= depth 0)
                      #t
                      (lp (fx+ j 1) (fx- depth 1))))
                   (else
                    (lp (fx+ j 1) (fx+ depth 1))))))))))))

;; Strict canonical root confinement: rejects `..` traversal, absolute subpaths,
;; sibling-prefix escapes (`/dir-secret`), and symlinks resolving outside `root`.
(def (path-within-root? (target : :string) (root : :string) (root/ : :string))
  => :boolean
  (or (string=? target root)
      (string-prefix? root/ target)))

(def (new-directory-handler (rpath : :string) (path : :string))
  => RequestHandler
  (let-values (((root root/) (canonicalize-root-path path)))
    (let ((rpath/
           (cond
            ((string-empty? rpath) "/")
            ((eqv? (string-ref rpath (fx- (string-length rpath) 1)) #\/) rpath)
            (else (string-append rpath "/")))))
      (RequestHandler
       (make-directory-handler root root/ rpath rpath/)))))

(def (new-directory-listing-handler (path : :string))
  => RequestHandler
  (TODO new-directory-listing-handler))

(def +enotdir-message+ (strerror ENOTDIR))

(def (not-found-os-error? e)
  (or (no-such-file-or-directory-exception? e)
      (and (os-exception? e)
           (let ((code (os-exception-code e)))
             (and (fixnum? code)
                  (equal? (err-code->string code) +enotdir-message+))))))

(implement RequestHandler
  (directory-handler
   (handle-request!
    (lambda (self req res)
      (def (serve-file path)
        (using (handler (new-file-handler path) : RequestHandler)
          (handler.handle-request! req res)))
      (def (forbidden)
        (using (handler Forbidden-handler : RequestHandler)
          (handler.handle-request! req res)))
      (def (not-found)
        (using (handler Not-Found-handler : RequestHandler)
          (handler.handle-request! req res)))
      (def (serve-dir path)
        (let ((index (http-resolve-realpath (path-expand "index.html" path))))
          (cond
           ((not index) (forbidden))
           ((not (string? index)) (forbidden))
           ((not (path-within-root? index self.path self.path/))
            (forbidden))
           (else
            (serve-file index)))))

      (let ((rpath req.url.path))
        (cond
         ((or (string=? self.rpath rpath)
              (string=? self.rpath/ rpath))
          (serve-dir self.path))
         ((not (string-prefix? self.rpath/ rpath))
          (not-found))
         (else
          (let ((subpath (substring rpath (string-length self.rpath/) (string-length rpath))))
            (if (subpath-escapes-root? subpath)
              (forbidden)
              (let ((target (http-resolve-realpath (string-append self.path/ subpath))))
                (cond
                 ((not target)
                  (not-found))
                 ((not (string? target))
                  (forbidden))
                 ((not (path-within-root? target self.path self.path/))
                  (forbidden))
                 (else
                  (let ((info (with-catch
                               (lambda (e)
                                 (if (not-found-os-error? e)
                                   #f
                                   (raise e)))
                               (lambda () (file-info target)))))
                    (if info
                      (case (file-info-type info)
                        ((regular)
                         (serve-file target))
                        ((directory)
                         (serve-dir target))
                        (else
                         (forbidden)))
                      (not-found)))))))))))))))
