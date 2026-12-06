;;; -*- Gerbil -*-
;;; © vyzo
;;; DB implementation
(import :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/sync/atomic
        ./interface)
(export new-db)

;; Immutable atomic snapshot of the open driver and cached transaction statements.
;; Readers take a single wait-free acquire load; writers serialize under `database.mx`
;; and release-publish a fresh `%DbSnap` (or `+closed-db-snap+` on close).
(defstruct %DbSnap (driver begin commit abort)
  final: #t)

(def +closed-db-snap+ (%DbSnap #f #f #f #f))

(defstruct database
  ((mx   :- :mutex)
   (snap :- %DbSnap))
  final: #t
  transparent: #f)

(def (new-db (driver : Driver))
  => DB
  (DB (database (make-mutex 'database) (%DbSnap driver #f #f #f))))

(defrule (%db-snapshot self)
  (:- (struct-atomic-ref database self snap acquire) %DbSnap))

(def (db-close (self : database))
  (let ((old +closed-db-snap+))
    (do-with-lock self.mx
      (set! old (%db-snapshot self))
      (when (&%DbSnap-driver old)
        (struct-atomic-set! database self snap +closed-db-snap+ release)))
    (let ((driver (&%DbSnap-driver old))
          (begin-stmt (&%DbSnap-begin old))
          (commit-stmt (&%DbSnap-commit old))
          (abort-stmt (&%DbSnap-abort old)))
      (when begin-stmt
        (ignore-errors (Closer-close begin-stmt)))
      (when commit-stmt
        (ignore-errors (Closer-close commit-stmt)))
      (when abort-stmt
        (ignore-errors (Closer-close abort-stmt)))
      (when driver
        (report-errors (Closer-close driver))))))

(defrule (snapshot-driver! where self)
  (let ((driver (&%DbSnap-driver (%db-snapshot self))))
    (unless driver
      (raise-contract-violation where "db has been closed"))
    (:- driver Driver)))

(def (db-prepare (self : database)
                 (sql  : :string))
  => Statement
  (let ((driver (snapshot-driver! db-prepare self)))
    (Driver-prepare driver sql)))

(def (db-exec! (self : database)
               (sql  : :string)
               (args : :list))
  => :void
  (let* ((driver (snapshot-driver! db-exec! self))
         (stmt (Driver-prepare driver sql)))
    (try
     (unless (null? args)
       (Statement-bind! stmt args))
     (Statement-exec! stmt)
     (finally
      (ignore-errors (Statement-close stmt))))))

(def (db-query (self : database)
               (sql  : :string)
               (args : :list))
  => :list
  (let* ((driver (snapshot-driver! db-query self))
         (stmt (Driver-prepare driver sql))
         (q #f))
    (try
     (unless (null? args)
       (Statement-bind! stmt args))
     (set! q (Statement-query stmt))
     (for/collect (row q)
       row)
     (finally
      (when q (ignore-errors (Query-close q)))
      (ignore-errors (Statement-close stmt))))))

(defrule (db-txn-do where self sql getf rebuild)
  (let* ((snap (%db-snapshot self))
         (driver (&%DbSnap-driver snap))
         (cached (getf snap)))
    (unless driver
      (raise-contract-violation where "db has been closed"))
    (if cached
      (Statement-exec! (:- cached Statement))
      (let ((stmt (Driver-prepare (:- driver Driver) sql))
            (use-stmt #f)
            (close-extra? #f)
            (closed? #f))
        (do-with-lock (database-mx self)
          (let ((cur (%db-snapshot self)))
            (cond
             ((not (&%DbSnap-driver cur))
              (set! closed? #t)
              (set! close-extra? #t))
             ((getf cur)
              => (lambda (existing)
                   (set! use-stmt existing)
                   (set! close-extra? #t)))
             (else
              (struct-atomic-set! database self snap (rebuild cur stmt) release)
              (set! use-stmt stmt)))))
        (when close-extra?
          (ignore-errors (Statement-close stmt)))
        (when closed?
          (raise-contract-violation where "db has been closed"))
        (Statement-exec! (:- use-stmt Statement))))))

(def (db-begin! (self : database))
  => :void
  (db-txn-do db-begin! self "BEGIN TRANSACTION" &%DbSnap-begin
             (lambda (s st) (%DbSnap (&%DbSnap-driver s) st (&%DbSnap-commit s) (&%DbSnap-abort s)))))

(def (db-commit! (self : database))
  => :void
  (db-txn-do db-commit! self "COMMIT" &%DbSnap-commit
             (lambda (s st) (%DbSnap (&%DbSnap-driver s) (&%DbSnap-begin s) st (&%DbSnap-abort s)))))

(def (db-abort! (self : database))
  => :void
  (db-txn-do db-abort! self "ROLLBACK" &%DbSnap-abort
             (lambda (s st) (%DbSnap (&%DbSnap-driver s) (&%DbSnap-begin s) (&%DbSnap-commit s) st))))

(implement
  (Closer
   (database
    (close __db-close)))
  (Driver
   (database
    (prepare __db-prepare)))
  (DB
   (database
    (exec!   __db-exec!)
    (query   __db-query)
    (begin!  __db-begin!)
    (commit! __db-commit!)
    (abort!  __db-abort!))))
