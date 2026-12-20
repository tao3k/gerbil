;;; -*- Gerbil -*-
;;; © vyzo
;;; DB statement cache
(import ./interface)
(export (struct-out unchecked: #t StatementCache)
        statement-cache-get
        statement-cache-put
        statement-cache-close)

(definstance StatementTable (Table :string Statement))

(defstruct StatementCache
  ((db    : DB)
   (table : StatementTable))
  constructor: :init!
  final: #t)

(defmethod {:init! StatementCache}
  (lambda (self (db : DB))
    (set! self.db db)
    (set! self.table (:> StatementTable (make-hash-table-string)))))

;; Borrow an idle statement without resetting it. A cache miss prepares a new
;; statement; every borrowed statement must be returned with statement-cache-put.
;; The caller serializes access to the cache and its database connection.
(def (statement-cache-get (self : StatementCache)
                          (sql  : :string))
  => Statement
  (cond
   ((self.table.ref sql #f)
    => (lambda (stmt)
         (self.table.delete! sql)
         stmt))
   (else
    (self.db.prepare sql))))

;; Return a borrowed statement after resetting execution and clearing bindings.
;; Keep one idle statement per SQL string, closing any displaced cached statement.
(def (statement-cache-put (self : StatementCache)
                          (sql  : :string)
                          (stmt : Statement))
  => :void
  (stmt.reset!)
  (stmt.clear!)
  (cond
   ((self.table.ref sql #f) => (lambda (old) (old.close))))
  (self.table.set! sql stmt))

;; Close cached statements. All borrowed statements must have been returned first.
(def (statement-cache-close (self : StatementCache))
  => :void
  (self.table.for-each (lambda (_ (stmt :- Statement)) (stmt.close)))
  (self.table.clear!))
