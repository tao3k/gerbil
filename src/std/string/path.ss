;; Manipulate strings denoting POSIX-style paths independently of the filesystem.

;; TODO: support Windows?
;; TODO: something inspired by UIOP:TRUENAMIZE, etc.

(import (only-in :std/list/list when/list)
        (only-in :std/string/misc string=))
(export #t)

(def (path-default-extension (path :  :string)
                             (ext  :? :string))
  => :string
  (if (and ext (string-empty? (path-extension path)))
    (string-append path ext)
    path))

(def (path-force-extension (path :  :string)
                           (ext  :? :string))
  => :string
  (if ext
    (string-append (path-strip-extension path) ext)
    path))

(def (path-extension-is? (path      :  :string)
                         (extension :? :string))
  => :boolean
  (equal? (path-extension path) extension))

(def (subpath (top : :string) . sub-components)
  => :string
  (path-expand (string-join sub-components "/") top))

;; If `maybe-subpath` is lexically under `base-path`, return the relative
;; suffix. Otherwise return #f. Canonicalize first if "." or ".." should
;; affect the comparison.
;;
;; A run of multiple separators in either base-path or maybe-subpath
;; is treated as a single path boundary while matching the base prefix.
;; The returned suffix preserves the spelling from `maybe-subpath`, except that
;; the boundary separator run is consumed so the result is relative.
;;
;; An empty relative base returns the original relative path unchanged.
(def (subpath? (maybe-subpath :? :string)
               (base-path     :? :string))
  => (Maybe :string)
  (and maybe-subpath
       base-path
       (let ((maybe-absolute? (path-absolute? maybe-subpath))
             (base-absolute? (path-absolute? base-path)))
         (and (eq? maybe-absolute? base-absolute?)
              (let ((ls (string-length maybe-subpath))
                    (lb (string-length base-path)))
                (let ()
                  (def (slash? c)
                    (eqv? c #\/))

                  (def (slash-at? s i)
                    (slash? (string-ref s i)))

                  (def (skip-slashes s i n)
                    (or (string-index s (lambda (c) (not (slash? c))) i) n))

                  (if (= lb 0)
                    maybe-subpath
                    (let match ((ib 0) (is 0))
                      (let ((ib (skip-slashes base-path ib lb)))
                        (if (= ib lb)
                          ;; The base has been fully matched. The candidate
                          ;; must be done too, or sitting at a boundary slash
                          ;; run. Consume that run before returning the suffix.
                          (cond
                           ((= is ls)
                            "")

                           ((slash-at? maybe-subpath is)
                            (let ((start (skip-slashes maybe-subpath is ls)))
                              (if (= start ls)
                                ""
                                (substring maybe-subpath start ls))))

                           (else
                            #f))

                          ;; Match the next base component against the next
                          ;; same-length candidate slice. The candidate slice
                          ;; must end at end-of-string or at a slash boundary.
                          (let* ((is (skip-slashes maybe-subpath is ls))
                                 (jb (or (string-index base-path #\/ ib)
                                         lb))
                                 (len (- jb ib))
                                 (js (+ is len)))
                            (and (<= js ls)
                                 (string= base-path maybe-subpath
                                          ib jb
                                          is js)
                                 (or (= js ls)
                                     (slash-at? maybe-subpath js))
                                 (match jb js)))))))))))))

(def (path-absolute? (path : :string))
  => :boolean
  (string-prefix? "/" path))

(def (absolute-path? path)
  => :boolean
  (and (string? path) (path-absolute? path)))

;; Return the absolute path associated to a designator.
;; Throw an error if the designator is invalid or does not designate an absolute path.
;; A string designates itself. A thunk designates its result. #f designates the current-directory.
(def (get-absolute-path path-designator)
  => :string
  (cond
   ((string? path-designator)
    (unless (path-absolute? path-designator)
      (error "Path not absolute" path-designator))
    path-designator)
   ((not path-designator) (get-absolute-path (current-directory)))
   ((procedure? path-designator) (get-absolute-path (path-designator)))
   (else (error "Invalid path designator" path-designator))))

;; Resolve the base designator only for relative paths.
(def (ensure-absolute-path (path : :string)
                           (base #f))
  => :string
  (if (path-absolute? path) path
      (path-expand path (get-absolute-path base))))

;; Fall back to lexical simplification if the filesystem can't resolve the path.
(def (path-maybe-normalize (path : :string))
  => :string
  (with-catch (lambda (_) (path-simplify path)) (cut path-normalize path)))

;; If `sub` is a pathname that is under `base`, return a pathname string that
;; when used with `path-expand` with defaults `base`, returns `sub`.
;; Compare CL:ENOUGH-NAMESTRING, UIOP:ENOUGH-PATHNAME.
(def (path-enough (sub  :  :string)
                  (base :? :string))
  => :string
  (or (and base (subpath? sub base)) sub))

(def (path-simplify-directory (path : :string))
  => :string
  (path-simplify (path-directory path)))

(def (path-normalized-directory (path : :string))
  => :string
  (path-maybe-normalize (path-directory path)))

(def (path-parent (path : :string))
  => :string
  (path-maybe-normalize (path-expand "../" path)))

;; Simplify "." and repeated separators without consulting the filesystem.
;; Keep "dir/.." intact when keep-dot-dot: is true, e.g. for symlinks.
(def (path-simplify (path                       : :string)
                    keep-dot-dot: (keep-dot-dot : :boolean := #f))
  => :string
  (def abs? (string-prefix? "/" path))
  (def dir? (string-suffix? "/" path))
  (def l (remove (cut member <> '("" ".")) (string-split path #\/)))
  (when abs?
    (while (and (pair? l) (equal? (car l) ".."))
      (set! l (cdr l))))
  (unless keep-dot-dot
    (let loop ((head (reverse l)) (tail '()))
      (cond
       ((and (pair? head) (pair? tail) (equal? (car tail) "..") (not (equal? (car head) "..")))
        (loop (cdr head) (cdr tail)))
       ((pair? head)
        (loop (cdr head) (cons (car head) tail)))
       (else (set! l tail)))))
  (cond
   ((pair? l) (string-join (append (when/list abs? '("")) l (when/list dir? '(""))) "/"))
   (abs? "/")
   (else ""))) ;; "" is our standard "here" path, though we could have picked "." or "./".
