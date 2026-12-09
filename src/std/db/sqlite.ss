;;; -*- Gerbil -*-
;;; © vyzo
;;; SQLite3 DB driver wrapper
(import :std/ffi
        :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/sync/atomic
        :std/sync/rwlock
        ./interface
        ./query
        ./sqlite-driver)
(export sqlite-open)

(defstruct sqlite-pointer
  ((ptr :- :foreign))
  transparent: #f)
(defstruct (sqlite-driver sqlite-pointer)
  ((rw :- RWLock)))
(defstruct (sqlite-statement sqlite-pointer)
  ((mx           :- :mutex)
   (driver       :- sqlite-driver)
   (active-query :- :t)))
(defstruct sqlite-query
  ((stmt :- sqlite-statement)
   (this :- Query))
  transparent: #f)

(def +sqlite-int32-min+ -2147483648)
(def +sqlite-int32-max+  2147483647)
(def +sqlite-int64-min+ -9223372036854775808)
(def +sqlite-int64-max+  9223372036854775807)

(defraise/context (raise-sqlite-error where err irritants ...)
  (SQLError (sqlite3_errstr err) irritants: [irritants ...]))

(defsyntax-case with-sqlite-error ()
  ((_ (prim arg ...))
   (with-syntax ((($arg ...) (gentemps #'(arg ...))))
     #'(let (($arg arg) ...)
         (let (result (prim $arg ...))
           (unless (eq? result SQLITE_OK)
             (raise-sqlite-error prim result ['prim $arg ...])))))))

(def (sqlite-open (file  : :string)
                  (flags : :fixnum
                         := (fxior SQLITE_OPEN_READWRITE
                                   SQLITE_OPEN_CREATE
                                   SQLITE_OPEN_FULLMUTEX)))
  => Driver
  ;; Ensure serialized thread-safety (SQLITE_OPEN_FULLMUTEX) unless the caller
  ;; explicitly opted into SQLITE_OPEN_NOMUTEX; macOS libsqlite3 defaults to
  ;; SQLITE_THREADSAFE=2 (multi-thread), which disables db->mutex without it.
  (let* ((open-flags
          (if (fx= (fxand flags (fxior SQLITE_OPEN_NOMUTEX SQLITE_OPEN_FULLMUTEX)) 0)
            (fxior flags SQLITE_OPEN_FULLMUTEX)
            flags))
         (ptr (check-pointer sqlite-open (make_sqlite3_ptr_ptr)))
         (db-ptr #f)
         (owned? #f))
    (:- (unwind-protect
          (begin
            (with-sqlite-error (sqlite3_open ptr file open-flags))
            (set! db-ptr (check-pointer sqlite-open (sqlite3_ptr ptr)))
            (let (driver (sqlite-driver db-ptr (make-rwlock 'sqlite-driver)))
              (let ()
                (declare (not interrupts-enabled))
                (make-will driver __sqlite-driver-close)
                (set! owned? #t))
              (Driver driver)))
          (unwind-protect
            (unless owned?
              (let ((raw (or db-ptr (sqlite3_ptr ptr))))
                (when raw
                  (unwind-protect
                    (ignore-errors (sqlite3_close raw))
                    (foreign-release! raw)))))
            (foreign-release! ptr)))
        Driver)))

(defrule (check! where self)
  (unless (sqlite-pointer-ptr self)
    (raise-contract-violation where "sqlite pointer has been released")))

(def (sqlite-driver-close (self : sqlite-driver))
  => :void
  (do-with-write-lock self.rw
    (let ((ptr self.ptr))
      (when ptr
        (set! self.ptr #f)
        (unwind-protect
          (sqlite3_close ptr)
          (foreign-release! ptr))))))

(def (sqlite-driver-prepare (self : sqlite-driver)
                            (sql  : :string))
  => Statement
  (:- (do-with-read-lock self.rw
        (begin
          (check! sqlite-driver-prepare self)
          (let ((ptr (check-pointer sqlite-driver-prepare (make_sqlite3_stmt_ptr_ptr)))
                (stmt-ptr #f)
                (owned? #f))
            (unwind-protect
              (begin
                (with-sqlite-error (sqlite3_prepare ptr self.ptr sql 0))
                (let ((raw (sqlite3_stmt_ptr ptr)))
                  (unless raw
                    (raise-bad-argument sqlite-driver-prepare "non-empty SQL statement" sql))
                  (set! stmt-ptr raw)
                  (let (stmt (sqlite-statement stmt-ptr (make-mutex 'sqlite-stmt) self #f))
                    (let ()
                      (declare (not interrupts-enabled))
                      (make-will stmt __sqlite-statement-close)
                      (set! owned? #t))
                    (Statement stmt))))
              (unwind-protect
                (unless owned?
                  (let ((raw (or stmt-ptr (sqlite3_stmt_ptr ptr))))
                    (when raw
                      (unwind-protect
                        (ignore-errors (sqlite3_finalize raw))
                        (foreign-release! raw)))))
                (foreign-release! ptr))))))
      Statement))

(def (sqlite-statement-close (self : sqlite-statement))
  => :void
  (do-with-lock self.mx
    (set! self.active-query #f)
    (let ((ptr self.ptr))
      (when ptr
        (set! self.ptr #f)
        (unwind-protect
          (sqlite3_finalize ptr)
          (foreign-release! ptr))))))

(def (sqlite-statement-bind! (self : sqlite-statement)
                             (args : :list))
  => :void
  (do-with-lock self.mx
    (check! sqlite-statement-bind! self)
    (let (params (sqlite3_bind_parameter_count self.ptr))
      (unless (fx= params (length args))
        (raise-bad-argument sqlite-bind! "bind parameters do not match statement count" args params))
      (for ((arg args)
            (param (in-range-inclusive 1 params)))
        (cond
         ((not arg)
          (with-sqlite-error (sqlite3_bind_null self.ptr param)))
         ((number? arg)
          (cond
           ((exact-integer? arg)
            (cond
             ((<= +sqlite-int32-min+ arg +sqlite-int32-max+)
              (with-sqlite-error (sqlite3_bind_int self.ptr param arg)))
             ((<= +sqlite-int64-min+ arg +sqlite-int64-max+)
              (with-sqlite-error (sqlite3_bind_int64 self.ptr param arg)))
             (else
              (raise-bad-argument sqlite-bind! "integer out of 64-bit SQLite range" arg))))
           ((real? arg)
            (with-sqlite-error (sqlite3_bind_double self.ptr param (exact->inexact arg))))
           (else
            (raise-bad-argument sqlite-bind! "unknown number conversion" arg))))
         ((string? arg)
          (with-sqlite-error (sqlite3_bind_text_bytes self.ptr param (string->utf8 arg))))
         ((u8vector? arg)
          (with-sqlite-error (sqlite3_bind_blob self.ptr param arg)))
         (else
          (raise-bad-argument sqlite "unknown bind conversion" arg)))))))

(def (sqlite-statement-exec! (self : sqlite-statement))
  => :void
  (do-with-lock self.mx
    (check! sqlite-statement-exec! self)
    (unwind-protect
      (let (r (sqlite3_step self.ptr))
        (unless (or (eq? r SQLITE_DONE)
                    (eq? r SQLITE_ROW))
          (raise-sqlite-error sqlite-statement-exec! r)))
      (sqlite3_reset self.ptr))
    #!void))

(def (sqlite-statement-reset! (self : sqlite-statement))
  => :void
  (do-with-lock self.mx
    (check! sqlite-statement-reset! self)
    (set! self.active-query #f)
    (sqlite3_reset self.ptr)
    #!void))

(def (sqlite-statement-clear! (self : sqlite-statement))
  => :void
  (do-with-lock self.mx
    (check! sqlite-statement-clear! self)
    (with-sqlite-error (sqlite3_clear_bindings self.ptr))
    #!void))

(def (sqlite-statement-query (self : sqlite-statement))
  => Query
  (do-with-lock self.mx :- Query
    (check! sqlite-statement-query self)
    ;; Only one live Query may own a sqlite3_stmt cursor at a time (Model 62).
    (when self.active-query
      (raise-contract-violation sqlite-statement-query
                                "statement already has an active query" self))
    (let* ((query (sqlite-query self #f))
           (this (Query query)))
      (set! (sqlite-query-this query) this)
      (set! self.active-query query)
      this)))

(def (sqlite-query-close (self : sqlite-query))
  => :void
  (let ((stmt (struct-atomic-swap! sqlite-query self stmt #f acquire-release)))
    (when stmt
      (using (stmt stmt :- sqlite-statement)
        (do-with-lock stmt.mx
          (when (eq? stmt.active-query self)
            (set! stmt.active-query #f)
            (when stmt.ptr
              (ignore-errors (sqlite3_reset stmt.ptr)))))))))

(def (sqlite-query-start (self : sqlite-query))
  #!void)

(def (sqlite-query-fetch! (self : sqlite-query))
  (let ((stmt (struct-atomic-ref sqlite-query self stmt acquire)))
    (if stmt
      (using (stmt stmt :- sqlite-statement)
        (do-with-lock stmt.mx
          (if (and (eq? (struct-atomic-ref sqlite-query self stmt acquire) stmt)
                   (eq? stmt.active-query self))
            (begin
              (check! sqlite-query-fetch! stmt)
              (let (r (sqlite3_step stmt.ptr))
                (cond
                 ((eq? r SQLITE_ROW) #!void)
                 ((eq? r SQLITE_DONE) #!eof)
                 (else
                  (raise-sqlite-error sqlite-query-fetch r)))))
            #!eof)))
      #!eof)))

(def (sqlite-query-row (self : sqlite-query))
  (def (column-e ptr col)
    (let (t (sqlite3_column_type ptr col))
      (cond
       ((eq? t SQLITE_INTEGER)
        (sqlite3_column_int64 ptr col))
       ((eq? t SQLITE_FLOAT)
        (sqlite3_column_double ptr col))
       ((eq? t SQLITE_TEXT)
        (let ((count (sqlite3_column_bytes ptr col)))
          (if (fx= count 0)
            ""
            (let ((bytes (make-u8vector count)))
              (sqlite3_column_text_bytes ptr col bytes)
              (utf8->string bytes)))))
       ((eq? t SQLITE_NULL)
        #f)
       ((eq? t SQLITE_BLOB)
        (let* ((count (sqlite3_column_bytes ptr col))
               (bytes (make-u8vector count)))
          (sqlite3_column_blob ptr col bytes)
          bytes))
       (else
        (BUG sqlite-query-row "Unexpected column type" t)))))

  (let ((stmt (struct-atomic-ref sqlite-query self stmt acquire)))
    (if stmt
      (using (stmt stmt :- sqlite-statement)
        (do-with-lock stmt.mx
          (unless (and (eq? (struct-atomic-ref sqlite-query self stmt acquire) stmt)
                       (eq? stmt.active-query self))
            (raise-contract-violation sqlite-query-row "query has been closed"))
          (check! sqlite-query-row stmt)
          (let* ((ptr stmt.ptr)
                 (count (sqlite3_column_count ptr)))
            (when (and (fx> count 0) (fx<= (sqlite3_data_count ptr) 0))
              (raise-contract-violation sqlite-query-row "no active row; call fetch! first"))
            (case count
              ((0) #!void)
              ((1) (column-e ptr 0))
              (else
               (let (result (make-vector count))
                 (for (x (in-range count))
                   (vector-set! result x (column-e ptr x)))
                 result))))))
      (raise-contract-violation sqlite-query-row "query has been closed"))))

(def (sqlite-query-columns (self : sqlite-query))
  (let ((stmt (struct-atomic-ref sqlite-query self stmt acquire)))
    (if stmt
      (using (stmt stmt :- sqlite-statement)
        (do-with-lock stmt.mx
          (unless (eq? (struct-atomic-ref sqlite-query self stmt acquire) stmt)
            (raise-contract-violation sqlite-query-columns "query has been closed"))
          (check! sqlite-query-columns stmt)
          (let* ((ptr stmt.ptr)
                 (count (sqlite3_column_count ptr)))
            (case count
              ((0) #!void)
              ((1) (sqlite3_column_name ptr 0))
              (else
               (let (result (make-vector count))
                 (for (x (in-range count))
                   (vector-set! result x (sqlite3_column_name ptr x)))
                 result))))))
      (raise-contract-violation sqlite-query-columns "query has been closed"))))

(def (sqlite-query-iter (self : sqlite-query))
  => Iterator
  (if (struct-atomic-ref sqlite-query self stmt acquire)
    (new-query-iterator self.this)
    (raise-contract-violation sqlite-query-iter "query has been closed")))

(implement
  (Closer
   (sqlite-driver
    (close __sqlite-driver-close))
   (sqlite-statement
    (close __sqlite-statement-close))
   (sqlite-query
    (close __sqlite-query-close)))
  (Driver
   (sqlite-driver
    (prepare __sqlite-driver-prepare)))
  (Statement
   (sqlite-statement
    (bind!  __sqlite-statement-bind!)
    (exec!  __sqlite-statement-exec!)
    (query  __sqlite-statement-query)
    (reset! __sqlite-statement-reset!)
    (clear! __sqlite-statement-clear!)))
  (Iterable
   (sqlite-query
    (iter  __sqlite-query-iter)))
  (Query
   (sqlite-query
    (start! __sqlite-query-start)
    (fetch! __sqlite-query-fetch!)
    (row    __sqlite-query-row)
    (columns __sqlite-query-columns))))
