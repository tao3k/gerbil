;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil module loader
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "hash" "thread")

;; The source hook in expander/init passes generated Scheme through while loading.
(def __scheme-source
  (make-parameter #f))

(def (load-scheme path)
  (parameterize ((__scheme-source path))
    (load path)))

(def __modules (make-hash-table))
(def __load-mx (make-mutex 'loader))
(def __load-cv (make-condition-variable 'loader))
(def __load-path []
  : (List :string))
(def __load-order (make-hash-table))
(def __load-order-next 1
  : :integer)

(def (load-path)
  => (List :string)
  __load-path)

(def (add-load-path! . paths)
  (set! __load-path (append paths __load-path)))

(def (set-load-path! (paths : (List :string)))
  (set! __load-path paths))

(def (load-module (modpath : :string))
  (mutex-lock! __load-mx)
  (cond
   ((hash-get __modules modpath)
    => (lambda (state)
         (cond
          ((or (eq? 'builtin state) (string? state))
           (mutex-unlock! __load-mx)
           state)
          ((eq? 'loading state)
           (mutex-unlock! __load-mx __load-cv)
           (load-module modpath))
          ((and (pair? state) (eq? (car state) 'error))
           (mutex-unlock! __load-mx)
           (raise (cadr state)))
          (else
           (mutex-unlock! __load-mx)
           (error "inernal error; unexpected loading state" state)))))
   ((__find-library-module modpath)
    => (lambda (path)
         (hash-put! __modules modpath 'loading)
         (mutex-unlock! __load-mx)
         (with-catch
             (lambda (exn)
               (mutex-lock! __load-mx)
               (hash-put! __modules modpath `(error ,exn))
               (condition-variable-broadcast! __load-cv)
               (mutex-unlock! __load-mx)
               (raise exn))
           (lambda ()
             (let (loaded-path (load-scheme path))
               (mutex-lock! __load-mx)
               (hash-put! __modules modpath loaded-path)
               (unless (hash-get __load-order modpath)
                 (hash-put! __load-order modpath __load-order-next)
                 (set! __load-order-next (1+ __load-order-next)))
               (condition-variable-broadcast! __load-cv)
               (mutex-unlock! __load-mx)
               loaded-path)))))
   (else
    (mutex-unlock! __load-mx)
    (error "module not found" modpath))))

(def (reload-module! (modpath : :string))
  (mutex-lock! __load-mx)
  (cond
   ((hash-get __modules modpath)
    => (lambda (state)
         (cond
          ((eq? state 'builtin)
           (mutex-unlock! __load-mx)
           (error "cannot reload builtin module" modpath))
          ((eq? 'loading state)
           (mutex-unlock! __load-mx __load-cv)
           (error "module is still loading"))
          ((string? state)
           (let (latest-path (__find-library-module modpath))
             (if (or (equal? (path-extension state) ".scm")
                     (not (equal? state latest-path)))
               (begin
                 (hash-remove! __modules modpath)
                 (mutex-unlock! __load-mx)
                 (load-module modpath))
               (mutex-unlock! __load-mx))))
          ((and (pair? state) (eq? (car state) 'error))
           (hash-remove! __modules modpath)
           (mutex-unlock! __load-mx)
           (load-module modpath))
          (else
           (mutex-unlock! __load-mx)
           (error "inernal error; unexpected loading state" state)))))
    (else
     (mutex-unlock! __load-mx)
     (load-module modpath))))

(def (__find-library-module modpath)
  (def (find-compiled-file npath)
    (let (basepath (##string-append npath ".o"))
      (let lp ((n 1 :- :fixnum) (current #f))
        (let (next (string-append basepath (number->string n)))
          (if (file-exists? next)
            (lp (+ n 1) next)
            current)))))

  (def (find-source-file npath)
    (let ((spath (##string-append npath ".scm")))
      (and (##file-exists? spath) spath)))

  (let lp ((rest (load-path)))
    (match rest
      ([dir . rest]
       (let* ((npath (path-expand modpath (path-expand dir)))
              (native (find-compiled-file npath))
              (source (find-source-file npath)))
         (cond
          ((and source (or (not native) (file-newer? source native)))
           (path-normalize source))
          (native (path-normalize native))
          (else (lp rest)))))
      (else #f))))

(def (list-modules)
  => (:- (AList :string :t))
  (mutex-lock! __load-mx)
  (let (result (hash->list __modules))
    (mutex-unlock! __load-mx)
    result))

(def (module-load-order (modpath : :string))
  => :integer
  (mutex-lock! __load-mx)
  (let (ord
        (cond
         ((eq? (hash-get __modules modpath) 'builtin) 0)
         ((hash-get __load-order modpath))
         (else #f)))
    (mutex-unlock! __load-mx)
    (if (exact-integer? ord)
      ord
      (abort! (error "unknown module load order" module: modpath)))))
