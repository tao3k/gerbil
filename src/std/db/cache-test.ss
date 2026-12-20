;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Prepared statement checkout and return tests
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/iter
          ./interface
          ./db
          ./sqlite
          ./cache)
  (export cache-test)

  (defstruct counting-driver ((driver : Driver) (prepares :- :fixnum := 0)) final: #t)
  (implement Driver counting-driver
    (prepare
     (lambda (self sql)
       (set! self.prepares (fx1+ self.prepares))
       (self.driver.prepare sql)))
    (close
     (lambda (self)
       (self.driver.close))))

  (def cache-test
    (test-suite "statement cache"
      (test-case "cached DB reuses statements, clears bindings and discards failures"
        (let* ((driver (counting-driver driver: (sqlite-open ":memory:")))
               (db (new-cached-db (Driver driver)))
               (sql "SELECT ?"))
          (using (db : DB)
            (unwind-protect!
              (begin
                (check (db.query sql [42]) => [42])
                (check (db.query sql []) => [#f])
                (check (counting-driver-prepares driver) => 1)
                (db.exec! "CREATE TABLE t (n INTEGER UNIQUE)" [])
                (db.exec! "INSERT INTO t VALUES (?)" [1])
                (db.exec! "INSERT INTO t VALUES (?)" [2])
                (check (counting-driver-prepares driver) => 3)
                (check-exception (db.exec! "INSERT INTO t VALUES (?)" [2]) SQLError?)
                (db.exec! "INSERT INTO t VALUES (?)" [3])
                (check (counting-driver-prepares driver) => 4))
              (db.close)))))
      (test-case "put resets and clears; get exclusively borrows"
        (let* ((db (new-db (sqlite-open ":memory:")))
               (cache (StatementCache db))
               (sql "SELECT ?")
               (first #f) (second #f))
          (unwind-protect
            (begin
              (set! first (statement-cache-get cache sql))
              (Statement-bind! first [42])
              (check (for/collect (value (Statement-query first)) value) => [42])
              (statement-cache-put cache sql first)
              (let (reused (statement-cache-get cache (string-copy sql)))
                (check (eq? reused first) => #t)
                (check (hash-length (StatementCache-table cache)) => 0)
                ;; SQLite treats an unbound parameter as NULL: put cleared 42.
                (check (for/collect (value (Statement-query reused)) value) => [#f]))
              (set! second (statement-cache-get cache sql))
              (check (eq? first second) => #f)
              (statement-cache-put cache sql first)
              (statement-cache-put cache sql second)
              ;; Returning another instance of the same SQL closes the displaced one.
              (check-exception (Statement-bind! first [1]) ContractViolation?)
              (let (reused (statement-cache-get cache sql))
                (check (eq? reused second) => #t)
                (statement-cache-put cache sql reused)))
            (begin
              (when first (Statement-close first))
              (when second (Statement-close second))
              (statement-cache-close cache)
              (DB-close db)))))))))
