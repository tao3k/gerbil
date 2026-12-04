;;; -*- Gerbil -*-
;;; © vyzo
;;; DB statement cache
(import :std/error
        :std/iter
        ./interface)
(export #t)

(defstruct StatementCache
  ((db      : DB)
   (table   : HashTable)
   (mx      : :mutex)
   (closed? : :boolean))
  constructor: :init!
  final: #t)

(defmethod {:init! StatementCache}
  (lambda (self (db : DB))
    (set! self.db db)
    (set! self.table (make-hash-table-string))
    (set! self.mx (make-mutex 'statement-cache))
    (set! self.closed? #f)))

;; Borrow an idle statement without resetting it. A cache miss prepares a new
;; statement; every borrowed statement must be returned with statement-cache-put.
;; Thread-safe across concurrent SMP borrowers: each cached statement is lent to
;; at most one caller at a time.
(def (statement-cache-get (self : StatementCache)
                          (sql  : :string))
  => Statement
  (let ((cached
         (do-with-lock self.mx
           (when self.closed?
             (raise-io-closed statement-cache-get "statement cache has been closed"))
           (let ((stmt (self.table.ref sql #f)))
             (when stmt
               (self.table.delete! sql))
             stmt))))
    (if cached
      (:- cached Statement)
      (let ((stmt (self.db.prepare sql))
            (handed-off? #f))
        (:- (unwind-protect
              (begin
                (let ((closed? (do-with-lock self.mx self.closed?)))
                  (when closed?
                    (raise-io-closed statement-cache-get "statement cache has been closed")))
                (set! handed-off? #t)
                stmt)
              (unless handed-off?
                (ignore-errors (Statement-close stmt))))
            Statement)))))

;; Return a borrowed statement after resetting execution and clearing bindings.
;; Keep one idle statement per SQL string, closing any displaced cached statement
;; (or the returned statement if the cache has been closed).
(def (statement-cache-put (self : StatementCache)
                          (sql  : :string)
                          (stmt : Statement))
  => :void
  (let ((stored? #f)
        (displaced #f))
    (unwind-protect
      (begin
        (stmt.reset!)
        (stmt.clear!)
        (do-with-lock self.mx
          (if self.closed?
            (set! displaced stmt)
            (let ((prev (self.table.ref sql #f)))
              (unless (eq? prev stmt)
                (self.table.set! sql stmt)
                (set! displaced prev))
              (set! stored? #t)))))
      (begin
        (unless (or stored? (eq? displaced stmt))
          (ignore-errors (stmt.close)))
        (when displaced
          (ignore-errors (Statement-close displaced))))))
  #!void)

;; Close all cached statements atomically and mark the cache closed so future
;; puts close returned statements instead of leaking them.
(def (statement-cache-close (self : StatementCache))
  => :void
  (let ((stmts
         (do-with-lock self.mx
           (set! self.closed? #t)
           (let ((vals (hash-values self.table)))
             (self.table.clear!)
             vals))))
    (for (stmt stmts :- Statement)
      (ignore-errors (stmt.close))))
  #!void)
