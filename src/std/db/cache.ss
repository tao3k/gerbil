;;; -*- Gerbil -*-
;;; © vyzo
;;; DB statement cache
(import :std/error
        :std/sync/mutex-guard
        ./interface)
(export (struct-out unchecked: #t StatementCache)
        statement-cache-get
        statement-cache-put
        statement-cache-close)

(definstance StatementTable (Table :string Statement))

(defstruct StatementCache
  ((db      : DB)
   (table   : StatementTable)
   (mx      :- :mutex)
   (closed? :- :boolean))
  constructor: :init!
  final: #t)

(defmethod {:init! StatementCache}
  (lambda (self (db : DB))
    (set! self.db db)
    (set! self.table (:> StatementTable (make-hash-table-string)))
    (set! self.mx (make-mutex 'statement-cache))
    (set! self.closed? #f)))

;; Borrow an idle statement without resetting it. A cache miss prepares a new
;; statement; every borrowed statement must be returned with statement-cache-put.
(def (statement-cache-get (self : StatementCache)
                          (sql  : :string))
  => Statement
  (let (cached
        (with-deferred-mutex self.mx
          (when self.closed?
            (raise-io-closed statement-cache-get "statement cache has been closed"))
          (cond
           ((self.table.ref sql #f)
            => (lambda (stmt)
                 (self.table.delete! sql)
                 stmt))
           (else #f))))
    (if cached
      (:- cached Statement)
      (self.db.prepare sql))))

;; Return a borrowed statement after resetting execution and clearing bindings.
;; Keep one idle statement per SQL string, closing any displaced cached statement.
(def (statement-cache-put (self : StatementCache)
                          (sql  : :string)
                          (stmt : Statement))
  => :void
  (with-catch
   (lambda (e)
     (ignore-errors (stmt.close))
     (raise e))
   (lambda ()
     (stmt.reset!)
     (stmt.clear!)))
  (let (to-close
        (with-deferred-mutex self.mx
          (if self.closed?
            stmt
            (let (prev (self.table.ref sql #f))
              (if (eq? prev stmt)
                #f
                (begin
                  (self.table.set! sql stmt)
                  prev))))))
    (when to-close
      (ignore-errors (Statement-close (:- to-close Statement))))
    (void)))

;; Close cached statements. All borrowed statements must have been returned first.
(def (statement-cache-close (self : StatementCache))
  => :void
  (let (to-close
        (with-deferred-mutex self.mx
          (set! self.closed? #t)
          (let (stmts [])
            (self.table.for-each (lambda (_ (stmt :- Statement))
                                   (set! stmts (cons stmt stmts))))
            (self.table.clear!)
            stmts)))
    (for-each (lambda ((stmt :- Statement))
                (ignore-errors (stmt.close)))
              to-close)
    (void)))
