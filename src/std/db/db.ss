;;; -*- Gerbil -*-
;;; © vyzo
;;; DB implementation
(import :std/error
        :std/interface
        :std/io/interface
        :std/iter
        ./interface
        ./cache)
(export new-db new-cached-db)

(defclass database
  ((driver :- Driver)
   (cache  :? StatementCache := #f)
   (begin  :- Statement)
   (commit :- Statement)
   (abort  :- Statement))
  final: #t
  transparent: #f)

(def (new-db (driver : Driver))
  => DB
  (DB (database driver: driver)))

;; Cache the statements used by query and exec! for this physical connection.
;; Explicit prepare still hands ownership of a fresh statement to the caller.
(def (new-cached-db (driver : Driver))
  => DB
  (using (self (database driver: driver) : database)
    (let (db (DB self))
      (set! self.cache (StatementCache db))
      db)))

(def (db-close (self : database))
  (when self.driver
    (when self.cache
      (report-errors (statement-cache-close self.cache))
      (set! self.cache #f))
    (when self.begin
      (ignore-errors (self.begin.close))
      (set! self.begin #f))
    (when self.commit
      (ignore-errors (self.commit.close))
      (set! self.commit #f))
    (when self.abort
      (ignore-errors (self.abort.close))
      (set! self.abort #f))
    (report-errors (self.driver.close))
    (set! self.driver #f)))

(defrule (check! where self)
  (unless (database-driver self)
    (raise-contract-violation where "db has been closed")))

(def (db-prepare (self : database)
                 (sql  : :string))
  => Statement
  (check! db-prepare self)
  (self.driver.prepare sql))

;; A failed bind or execution discards the borrowed statement. Only a
;; successfully reset statement with cleared bindings can go back in the cache.
(defrule (with-db-statement (stmt self sql args) body)
  (let* ((cache (database-cache self))
         (stmt (if cache
                 (statement-cache-get cache sql)
                 (Driver-prepare (database-driver self) sql)))
         (returned? #f))
    (unwind-protect
      (begin
        (unless (null? args) (Statement-bind! stmt args))
        (begin0 body
          (when cache
            (statement-cache-put cache sql stmt)
            (set! returned? #t))))
      (unless returned? (ignore-errors (Statement-close stmt))))))

(def (db-exec! (self : database)
               (sql  : :string)
               (args : List))
  => :void
  (check! db-exec! self)
  (with-db-statement (stmt self sql args)
    (Statement-exec! stmt)))

(def (db-query (self : database)
               (sql  : :string)
               (args : List))
  => List
  (check! db-query self)
  (with-db-statement (stmt self sql args)
    (for/collect (row (Statement-query stmt)) row)))

(defrule (db-txn-do self sql getf)
  (cond
   ((getf self) => Statement-exec!)
   (else
    (let (stmt (Driver-prepare (database-driver self) sql))
      (set! (getf self) stmt)
      (Statement-exec! stmt)))))

(def (db-begin! (self : database))
  => :void
  (check! db-begin! self)
  (db-txn-do self "BEGIN TRANSACTION" database-begin))

(def (db-commit! (self : database))
  => :void
  (check! db-commit! self)
  (db-txn-do self "COMMIT" database-commit))

(def (db-abort! (self : database))
  => :void
  (check! db-abort! self)
  (db-txn-do self "ROLLBACK" database-abort))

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
