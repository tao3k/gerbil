;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Directory-scan compiled object (.o<N>) hygiene & kernel-reclaimed per-module flock(2)
prelude: "../../core"
package: gerbil/compiler/base
namespace: gxc

(import "../../expander")
(export #t)

(def current-held-module-commit-locks
  (make-parameter []))

;;;----------------------------------------------------------------------------
;;; Directory-Scan Compiled Object (.o<N>) Hygiene & Kernel-Reclaimed Commit Lock

;; Parse a filename strictly matching `<stem>.o<N>` where `<N>` is a positive
;; decimal integer with no leading zero (`N >= 1`) and non-empty `<stem>`.
;; Returns `(values stem N)` or `(values #f #f)`.
(def (parse-any-compiled-object-filename fname)
  (if (not (string? fname))
    (values #f #f)
    (let ((len (##string-length fname)))
      (if (##fx< len 4)
        (values #f #f)
        (let lp ((i (##fx- len 1)))
          (if (and (##fx>= i 0)
                   (let ((c (##string-ref fname i)))
                     (and (##char>=? c #\0) (##char<=? c #\9))))
            (lp (##fx- i 1))
            (let ((dstart (##fx+ i 1)))
              (if (and (##fx< dstart len)
                       (##fx>= i 2)
                       (##char=? (##string-ref fname i) #\o)
                       (##char=? (##string-ref fname (##fx- i 1)) #\.)
                       (not (##char=? (##string-ref fname dstart) #\0)))
                (let ((n (string->number (substring fname dstart len))))
                  (if (and (fixnum? n) (##fx>= n 1))
                    (values (substring fname 0 (##fx- i 1)) n)
                    (values #f #f)))
                (values #f #f)))))))))

;; If `fname` strictly matches `<stem>.o<N>` for the given `stem`, returns `N`; else `#f`.
(def (parse-compiled-object-version fname stem)
  (let-values (((s n) (parse-any-compiled-object-filename fname)))
    (and n (string=? s stem) n)))

;; Scan `(path-directory base)` and return all existing `<stem>.o<N>` files as
;; a list of `(N . abs-path)` sorted ascending by `N` (immune to version gaps!).
(def (list-compiled-object-files base)
  (let* ((abs-base (path-expand base))
         (dir (path-directory abs-base))
         (stem (path-strip-directory abs-base))
         (entries (if (and (string? dir) (##fx> (##string-length dir) 0) (file-exists? dir))
                    (with-catch
                     (lambda (e)
                       (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                         []
                         (raise e)))
                     (lambda () (directory-files dir)))
                    [])))
    (let lp ((rest entries) (acc []))
      (if (null? rest)
        ;; Insertion sort (typically 0..3 entries)
        (let sort ((xs acc) (out []))
          (if (null? xs)
            out
            (sort (cdr xs)
                  (let ins ((x (car xs)) (ys out))
                    (cond
                     ((null? ys) (list x))
                     ((##fx< (caar ys) (car x)) (cons (car ys) (ins x (cdr ys))))
                     (else (cons x ys)))))))
        (let* ((name (car rest))
               (n (parse-compiled-object-version name stem)))
          (if n
            (lp (cdr rest) (cons (cons n (path-expand name dir)) acc))
            (lp (cdr rest) acc)))))))

;; True iff ANY `<stem>.o<N>` with `N >= 2` exists on disk (even if `.o1` is absent!).
(def (has-higher-compiled-object? base)
  (let lp ((xs (list-compiled-object-files base)))
    (and (pair? xs)
         (or (##fx>= (caar xs) 2)
             (lp (cdr xs))))))

;; Directory-scan purge of ALL `<stem>.o<N>` files (optionally preserving `keep-n`).
;; Returns the list of deleted absolute paths.
(def (delete-all-compiled-objects! base (keep-n #f))
  (let lp ((xs (list-compiled-object-files base)) (deleted []))
    (if (null? xs)
      deleted
      (let ((n (caar xs))
            (p (cdar xs)))
        (if (and keep-n (##fx= n keep-n))
          (lp (cdr xs) deleted)
          (begin
            (with-catch void (lambda () (when (file-exists? p) (delete-file p))))
            (lp (cdr xs) (cons p deleted))))))))

;; Canonicalize path prefix even when leaf directories do not yet exist on disk
;; (e.g., `/tmp/a/b` -> `/private/tmp/a/b` on macOS before `b` is created).
(def (canonicalize-path-prefix path)
  (let* ((abs (path-expand path))
         (res
          (let lp ((cur abs) (tail []))
            (cond
             ((file-exists? cur)
              (let ((base (with-catch
                           (lambda (e)
                             (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                               cur
                               (raise e)))
                           (lambda () (path-normalize cur)))))
                (let build ((acc base) (rest tail))
                  (if (null? rest)
                    acc
                    (build (path-expand (car rest) acc) (cdr rest))))))
             (else
              (let* ((stripped (let ((n (##string-length cur)))
                                 (if (and (##fx> n 1) (##char=? (##string-ref cur (##fx- n 1)) #\/))
                                   (substring cur 0 (##fx- n 1))
                                   cur)))
                     (parent (path-directory stripped))
                     (leaf (path-strip-directory stripped)))
                (if (or (string=? parent stripped) (string=? parent cur) (##fx= (##string-length leaf) 0))
                  abs
                  (lp parent (cons leaf tail)))))))))
    (let ((n (##string-length res)))
      (if (and (##fx> n 1) (##char=? (##string-ref res (##fx- n 1)) #\/))
        (substring res 0 (##fx- n 1))
        res))))

;; Deterministic 128-bit double-FNV1a hex digest (zero external deps in Stage 1).
(def (string-hash-hex128 s)
  (let ((len (##string-length s))
        (mask64 (- (arithmetic-shift 1 64) 1)))
    (let lp ((i 0)
             (h1 #xcbf29ce484222325)
             (h2 #x84222325cbf29ce4))
      (if (##fx>= i len)
        (let ((s1 (number->string h1 16))
              (s2 (number->string h2 16)))
          (string-append (make-string (##fxmax 0 (##fx- 16 (##string-length s1))) #\0) s1
                         (make-string (##fxmax 0 (##fx- 16 (##string-length s2))) #\0) s2))
        (let ((c (##char->integer (##string-ref s i))))
          (lp (##fx+ i 1)
              (bitwise-and (* (bitwise-xor h1 c) #x100000001b3) mask64)
              (bitwise-and (* (bitwise-xor h2 (##fx+ c (##fx* i 131))) #x100000001b3) mask64)))))))

(def +module-commit-lock-dir+
  (let* ((tmp-root (if (file-exists? "/tmp")
                     (with-catch
                      (lambda (e)
                        (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                          "/tmp"
                          (raise e)))
                      (lambda () (path-normalize "/tmp")))
                     #f))
         (user (or (getenv "USER" #f) (getenv "LOGNAME" #f) "default")))
    (and tmp-root
         (path-expand (string-append ".gerbil-modlocks-" user) tmp-root))))

;; Derive canonical per-module `flock(2)` commit lock path outside `libdir`
;; (`/tmp/.gerbil-modlocks-<user>/<hex128>.modlock`, keyed by normalized `(dir, top-stem)`)
;; so `libdir/<pkg>/` stays 100% free of hidden dotfiles, symlink aliases (`/tmp` vs
;; `/private/tmp`) always share one lock inode, and `flock(2)` runs on local POSIX FS.
(def (module-commit-lock-path target-path)
  (let* ((abs (path-expand target-path))
         (dir (path-directory abs))
         (base (path-strip-directory abs))
         (no-obj
          (let-values (((stem n) (parse-any-compiled-object-filename base)))
            (if n stem base)))
         (no-ext
          (cond
           ((string-suffix? ".ssxi.ssb" no-obj)
            (substring no-obj 0 (##fx- (##string-length no-obj) 9)))
           ((string-suffix? ".ssxi.ss" no-obj)
            (substring no-obj 0 (##fx- (##string-length no-obj) 8)))
           ((string-suffix? ".ssib" no-obj)
            (substring no-obj 0 (##fx- (##string-length no-obj) 5)))
           ((string-suffix? ".ssi" no-obj)
            (substring no-obj 0 (##fx- (##string-length no-obj) 4)))
           ((string-suffix? ".scm" no-obj)
            (substring no-obj 0 (##fx- (##string-length no-obj) 4)))
           (else no-obj)))
         (top-stem
          (let ((len (##string-length no-ext)))
            (let lp ((i 0))
              (cond
               ((##fx>= i len) no-ext)
               ((##char=? (##string-ref no-ext i) #\~)
                (if (##fx> i 0) (substring no-ext 0 i) no-ext))
               (else (lp (##fx+ i 1)))))))
         (canon-dir (canonicalize-path-prefix dir)))
    (if +module-commit-lock-dir+
      (path-expand (string-append (string-hash-hex128 (string-append canon-dir "/" top-stem))
                                  ".modlock")
                   +module-commit-lock-dir+)
      (path-expand (string-append "." top-stem ".modlock") canon-dir))))

;; Acyclic per-module kernel-reclaimed `flock(2)` commit lock hook.
;; Registered at load time by `:std/make/cas/store` (native C non-blocking `flock`),
;; with lazy `:std/os/flock` fallback for standalone `gxc` CLI invocations.
(def +module-commit-lock-hook+ #f)
(def +module-commit-lock-init-mx+ (make-mutex 'compiler/modlock-init))
(def +module-commit-lock-tried-stdlib?+ #f)

(def (register-module-commit-lock-hook! fn)
  (set! +module-commit-lock-hook+ fn))

(def (resolve-module-commit-lock-hook!)
  (or +module-commit-lock-hook+
      (and (not +module-commit-lock-tried-stdlib?+)
           (not (getenv "GERBIL_BUILD_PREFIX" #f))
           (with-lock +module-commit-lock-init-mx+
             (lambda ()
               (or +module-commit-lock-hook+
                   (begin
                     (set! +module-commit-lock-tried-stdlib?+ #t)
                     (with-catch
                      (lambda (e)
                        (if (or (os-exception? e)
                                (no-such-file-or-directory-exception? e)
                                (error-object? e)
                                (and (##structure? e)
                                     (##eq? (##type-id (##structure-type e)) 'gx#syntax-error::t)))
                          #f
                          (raise e)))
                      (lambda ()
                        (import-module ':std/os/flock #f #t)
                        (let ((open-lock (eval 'std/os/flock#open-output-file/lock))
                              (do-flock (eval 'std/os/flock#flock))
                              (lock-ex (eval 'std/os/flock#LOCK_EX))
                              (lock-un (eval 'std/os/flock#LOCK_UN))
                              (dev-close (eval 'std/os/device#device-close)))
                          (let ((fn (lambda (lock-path thunk)
                                      (let ((dir (path-directory lock-path)))
                                        (when (and (string? dir) (##fx> (##string-length dir) 0)
                                                   (not (file-exists? dir)))
                                          (with-catch void (lambda () (create-directory* dir)))))
                                      (let ((dev (open-lock lock-path op: lock-ex)))
                                        (unwind-protect
                                          (thunk)
                                          (begin
                                            (with-catch void (lambda () (do-flock dev lock-un)))
                                            (with-catch void (lambda () (dev-close dev)))))))))
                            (unless +module-commit-lock-hook+
                              (set! +module-commit-lock-hook+ fn))
                            +module-commit-lock-hook+)))))))))))

;; Execute `thunk` holding the short-scoped kernel-reclaimed `flock(2)` on `lock-path`.
;; Same-thread re-entrant via `current-held-module-commit-locks` (zero self-deadlock!).
(def (with-module-commit-lock! lock-path thunk)
  (let* ((norm (canonicalize-path-prefix lock-path))
         (held (current-held-module-commit-locks)))
    (if (member norm held)
      (thunk)
      (let ((hook (resolve-module-commit-lock-hook!)))
        (if hook
          (parameterize ((current-held-module-commit-locks (cons norm held)))
            (hook norm thunk))
          (thunk))))))

