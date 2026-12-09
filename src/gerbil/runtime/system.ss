;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil runtime system related things
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "control")
(include "version.ss")

(def gerbil-system-manifest
  [["Gerbil" :: (gerbil-version-string)]
   ["Gambit" :: (system-version-string)]])

(def __build-manifest-cell
  (vector gerbil-system-manifest))

(def (build-manifest)
  (__atomic-slot-load __build-manifest-cell 0 (__memory-order-code acquire)))

(def/c (build-manifest-set! (new-value : :list))
  (__atomic-slot-exchange! __build-manifest-cell 0 new-value (__memory-order-code release))
  (void))

(def (display-build-manifest (manifest : :list := (build-manifest))
                             (port     : :port := (current-output-port)))
  (let ((p (cut display <> port))
        (l (length manifest))
        (i 0))
    (for-each ;; we can't use for (for ((i (in-range l)) (layer manifest)) ...)
      (lambda (layer)
        (cond
         ((zero? i) (void))
         ((= i 1) (p " on "))
         (else (p ", ")))
        (match layer ([name . version] (p name) (p " ") (p version)))
        (set! i (+ i 1)))
      manifest)))

(def (build-manifest/layer layer)
  (let (l (assoc layer (build-manifest)))
    (if l [l] [])))

(def (build-manifest/head)
  [(car (build-manifest))])

(def (build-manifest-string (manifest : :list := (build-manifest)))
  => :string
  (call-with-output-string [] (lambda (p) (display-build-manifest manifest p))))

(def (gerbil-system-version-string)
  => :string
  (build-manifest-string gerbil-system-manifest))

(def __gerbil-greeting-cell
  (vector (gerbil-system-version-string)))

(def (gerbil-greeting)
  (__atomic-slot-load __gerbil-greeting-cell 0 (__memory-order-code acquire)))

(def/c (gerbil-greeting-set! (new-value : :string))
  (__atomic-slot-exchange! __gerbil-greeting-cell 0 new-value (__memory-order-code release))
  (void))

(def (gerbil-system)
  'gerbil-gambit)

(def (gerbil-home)
  (or (getenv "GERBIL_HOME" #f)
      (path-expand "~~")))

(def (__os-or-fs-exception? e)
  (or (os-exception? e)
      (no-such-file-or-directory-exception? e)
      (permission-denied-exception? e)))

(def __git-executable
  (delay-atomic
   (let ((path-env (getenv "PATH" #f))
         (sep (if (os-visualc?) #\; #\:))
         (exe (if (os-visualc?) "git.exe" "git")))
     (and (string? path-env)
          (let loop ((dirs (string-split path-env sep)))
            (if (null? dirs)
              #f
              (let ((dir (car dirs)))
                (if (> (string-length dir) 0)
                  (let ((cand (path-expand exe dir)))
                    (if (with-catch
                          (lambda (e)
                            (if (__os-or-fs-exception? e) #f (raise e)))
                          (lambda ()
                            (and (file-exists? cand)
                                 (let ((fi (file-info cand #t)))
                                   (and (eq? (file-info-type fi) 'regular)
                                        (if (os-visualc?)
                                          #t
                                          (not (zero? (fxand (file-info-mode fi) #o111)))))))))
                      cand
                      (loop (cdr dirs))))
                  (loop (cdr dirs))))))))))

;; Lock-free bounded per-cwd cache for `git rev-parse --show-toplevel` so each
;; working directory forks `git` at most once per process.
(def __git-toplevel-cache-cell
  (vector '()))

(def (__trim-list-32 lst)
  (let loop ((rest lst) (n 0) (acc '()))
    (if (or (null? rest) (fx>= n 32))
      (reverse acc)
      (loop (cdr rest) (fx+ n 1) (cons (car rest) acc)))))

(def (__strip-line-endings s)
  (let loop ((len (string-length s)))
    (if (and (fx> len 0)
             (let ((ch (string-ref s (fx- len 1))))
               (or (char=? ch #\newline)
                   (char=? ch #\return))))
      (loop (fx- len 1))
      (substring s 0 len))))

(def (__probe-git-toplevel dir)
  (let ((git-bin (force __git-executable)))
    (and git-bin
         (with-catch
          (lambda (e)
            (if (__os-or-fs-exception? e) #f (raise e)))
          (lambda ()
            (let ((p (open-process
                      [path: git-bin
                       arguments: '("rev-parse" "--show-toplevel")
                       directory: dir
                       stdin-redirection: #f
                       stdout-redirection: #t
                       stderr-redirection: #t])))
              (let* ((line (read-line p))
                     (_ (close-port p))
                     (st (process-status p)))
                (if (and (zero? st) (string? line))
                  (let ((top (__strip-line-endings line)))
                    (and (fx> (string-length top) 0)
                         (file-exists? top)
                         (path-strip-trailing-directory-separator (path-normalize top))))
                  #f))))))))

(def (__git-toplevel dir)
  (let* ((cache (__atomic-slot-load __git-toplevel-cache-cell 0 (__memory-order-code acquire)))
         (hit (assoc dir cache)))
    (if hit
      (cdr hit)
      (let* ((top (__probe-git-toplevel dir))
             (next (__trim-list-32 (cons (cons dir top) cache))))
        (__atomic-slot-exchange! __git-toplevel-cache-cell 0 next (__memory-order-code release))
        top))))

(def (gerbil-path)
  (let ((env (getenv "GERBIL_PATH" #f)))
    (if (and (string? env) (fx> (string-length env) 0))
      env
      (let* ((cwd (with-catch
                    (lambda (e)
                      (if (__os-or-fs-exception? e) #f (raise e)))
                    (lambda () (path-normalize (current-directory)))))
             (top (and cwd (__git-toplevel cwd))))
        (if top
          (path-expand ".gerbil" top)
          (path-expand "~/.gerbil"))))))

(def __smp?
  (delay-atomic
   (and (member "--enable-smp" (string-split (configure-command-string) #\'))
        #t)))

(def (gerbil-runtime-smp?)
  (force __smp?))

(def __system-os-string
  (delay-atomic
   (let* ((st (system-type))
          (os (and (pair? st) (pair? (cdr st)) (pair? (cddr st)) (caddr st))))
     (if (symbol? os) (symbol->string os) ""))))

(def (os-darwin?)
  (string-prefix? "darwin" (force __system-os-string)))

(def (os-linux?)
  (string-prefix? "linux" (force __system-os-string)))

(def (os-visualc?)
  (let ((s (force __system-os-string)))
    (or (string-prefix? "visualc" s)
        (string-prefix? "mingw" s)
        (string-prefix? "msvc" s)
        (string-prefix? "msys" s)
        (string-prefix? "win" s))))

(def __DEBUG
  (getenv "GERBIL_DEBUG" #f))
