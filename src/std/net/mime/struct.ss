(import :gerbil/runtime/util
        :std/error
        :std/interface
        :std/sync/mutex-guard
        (for-syntax :std/string/misc
                    :std/text/pregexp))
(export #t)

;;* Mime Types

(defstruct mime-type (name extensions)
  transparent: #t
  constructor: :init!)

(defmethod {:init! mime-type}
  (lambda (self name . exts)
    (set! self.name name)
    (set! self.extensions exts)))

;; Immutable CoW snapshot of MIME tables published atomically via `__mime-cell`:
;;   - Lookups (`lookup-mime-type`, `lookup-mime-extension`, and reads through the
;;     `mime-types` / `mime-extensions` HashTable views) are 100% wait-free
;;     (single acquire load + read-only `make-hash-table-string` probe).
;;   - Updates (`add-mime-type`, `add-mime-types!`, and mutations through the
;;     views) serialize under owned `with-owned-mutex-wait` (`__mime-mx`), clone
;;     via `hash-copy`, and release-publish a fresh `%MimeSnapshot`.
(defstruct %MimeSnapshot
  ((by-name :- HashTable)
   (by-ext  :- HashTable))
  final: #t)

(def __mime-mx   (make-mutex 'mime-types))
(def __mime-cell
  (vector (%MimeSnapshot (make-hash-table-string) (make-hash-table-string))))

(defrule (%mime-snapshot)
  (:- (__atomic-slot-load __mime-cell 0 (__memory-order-code acquire)) %MimeSnapshot))

(def (lookup-mime-type name)
  (if (string? name)
    (&HashTable-ref (&%MimeSnapshot-by-name (%mime-snapshot)) name #f)
    #f))

(def (lookup-mime-extension ext)
  (if (string? ext)
    (&HashTable-ref (&%MimeSnapshot-by-ext (%mime-snapshot)) ext #f)
    #f))

(def (mime-types-list)
  (hash->list (&%MimeSnapshot-by-name (%mime-snapshot))))

(def (mime-extensions-list)
  (hash->list (&%MimeSnapshot-by-ext (%mime-snapshot))))

(defrule (%check-mime-key! where key)
  (unless (string? key)
    (raise-bad-argument where "string" key)))

(def (add-mime-type name . exts)
  (%check-mime-key! add-mime-type name)
  (for-each (lambda (ext) (%check-mime-key! add-mime-type ext)) exts)
  (def mt (apply make-mime-type name exts))
  (with-owned-mutex-wait __mime-mx
    (let* ((cur (%mime-snapshot))
           (by-name (hash-copy (&%MimeSnapshot-by-name cur)))
           (by-ext  (hash-copy (&%MimeSnapshot-by-ext cur))))
      (hash-put! by-name name mt)
      (for-each (cut hash-put! by-ext <> mt) exts)
      (__atomic-slot-exchange! __mime-cell 0
                               (%MimeSnapshot by-name by-ext)
                               (__memory-order-code release))))
  mt)

(def (add-mime-types! entries)
  (for-each
    (lambda (entry)
      (unless (pair? entry)
        (raise-bad-argument add-mime-types! "pair of (name . exts)" entry))
      (%check-mime-key! add-mime-types! (car entry))
      (for-each (lambda (ext) (%check-mime-key! add-mime-types! ext)) (cdr entry)))
    entries)
  (with-owned-mutex-wait __mime-mx
    (let* ((cur (%mime-snapshot))
           (by-name (hash-copy (&%MimeSnapshot-by-name cur)))
           (by-ext  (hash-copy (&%MimeSnapshot-by-ext cur))))
      (for-each
        (lambda (entry)
          (let* ((name (car entry))
                 (exts (cdr entry))
                 (mt   (apply make-mime-type name exts)))
            (hash-put! by-name name mt)
            (for-each (cut hash-put! by-ext <> mt) exts)))
        entries)
      (__atomic-slot-exchange! __mime-cell 0
                               (%MimeSnapshot by-name by-ext)
                               (__memory-order-code release))))
  (void))

;; Wait-free CoW HashTable view over `__mime-cell` for backward-compatible
;; `mime-types` and `mime-extensions` bindings.
(defstruct %MimeTableView ((kind :- :symbol))
  final: #t)

(def (%mime-view-table (self :- %MimeTableView) (snap :- %MimeSnapshot))
  => HashTable
  (if (eq? self.kind 'by-name)
    (&%MimeSnapshot-by-name snap)
    (&%MimeSnapshot-by-ext snap)))

(def (%mime-view-update! (self :- %MimeTableView) (proc : :procedure))
  => :void
  (with-owned-mutex-wait __mime-mx
    (let* ((cur (%mime-snapshot))
           (by-name (if (eq? self.kind 'by-name)
                      (hash-copy (&%MimeSnapshot-by-name cur))
                      (&%MimeSnapshot-by-name cur)))
           (by-ext  (if (eq? self.kind 'by-ext)
                      (hash-copy (&%MimeSnapshot-by-ext cur))
                      (&%MimeSnapshot-by-ext cur))))
      (proc (if (eq? self.kind 'by-name) by-name by-ext))
      (__atomic-slot-exchange! __mime-cell 0
                               (%MimeSnapshot by-name by-ext)
                               (__memory-order-code release))))
  (void))

(implement HashTable %MimeTableView
  (ref
   (lambda (self key default)
     (if (string? key)
       (&HashTable-ref (%mime-view-table self (%mime-snapshot)) key default)
       default)))
  (set!
   (lambda (self key val)
     (%check-mime-key! %MimeTableView-set! key)
     (%mime-view-update! self (cut hash-put! <> key val))))
  (update!
   (lambda (self key proc default)
     (%check-mime-key! %MimeTableView-update! key)
     (%mime-view-update! self (cut hash-update! <> key proc default))))
  (delete!
   (lambda (self key)
     (when (string? key)
       (%mime-view-update! self (cut hash-remove! <> key)))))
  (for-each
   (lambda (self proc)
     (hash-for-each proc (%mime-view-table self (%mime-snapshot)))
     (void)))
  (copy
   (lambda (self)
     (hash-copy (%mime-view-table self (%mime-snapshot)))))
  (new
   (lambda (self size-hint)
     (if size-hint
       (make-hash-table-string size: size-hint)
       (make-hash-table-string))))
  (clear!
   (lambda (self)
     (with-owned-mutex-wait __mime-mx
       (let ((cur (%mime-snapshot)))
         (__atomic-slot-exchange!
          __mime-cell 0
          (if (eq? self.kind 'by-name)
            (%MimeSnapshot (make-hash-table-string) (&%MimeSnapshot-by-ext cur))
            (%MimeSnapshot (&%MimeSnapshot-by-name cur) (make-hash-table-string)))
          (__memory-order-code release))))
     (void)))
  (length
   (lambda (self)
     (hash-length (%mime-view-table self (%mime-snapshot))))))

(def mime-types      (HashTable (%MimeTableView 'by-name)))
(def mime-extensions (HashTable (%MimeTableView 'by-ext)))

(defsyntax (define-mime-types stx)
  (def (read-mime.types (path "/etc/mime.types") (make list))
    (def (tylin? line) (not (or (equal? "" line) (equal? (string-ref line 0) #\#))))
    (def (maker line)
      (with ([_ name extstrlst ...] (pregexp-match "([^\t]*)(.*)" line))
        (def exts (and (not (null? extstrlst))
                       (string-split (string-trim (car extstrlst)) #\space)))
        (apply make name exts)))
    (map maker (filter tylin? (read-file-string-list path))))

  (def (expand-specs specs)
    (let loop ((rest specs) (chunks []))
      (syntax-case rest ()
        (()
         (reverse chunks))
        ((filename . more)
         (stx-string? #'filename)
         (let* ((file (stx-e #'filename))
                (locat (stx-source stx))
                (con (##locat-container locat))
                (path (##container->path con))
                (dir (if path (path-directory path) (current-directory)))
                (lst (read-mime.types (path-expand file dir))))
           (with-syntax ((mts lst))
             (loop #'more (cons #''mts chunks)))))
        (((name exts ...) . more)
         (loop #'more (cons #'(list (list name exts ...)) chunks))))))

  (syntax-case stx ()
    ((_) #'(void))
    ((_ spec ...)
     (with-syntax (((chunk ...) (expand-specs #'(spec ...))))
       #'(add-mime-types! (append chunk ...))))))
