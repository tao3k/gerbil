;;; -*- Gerbil -*-
;;; © vyzo
;;; SQLite3 DB ffi driver
(export (except-out #t %sqlite3_bind_blob %sqlite3_column_blob))

(cond-expand
  (,(compilation-target? C)
(import :std/ffi)
(C-ffi-macrology)
(C-include "<limits.h>"
           "<stdlib.h>"
           "<stdio.h>"
           "<string.h>"
           "<sqlite3.h>")

(C-initialize #<<END-C
if (sqlite3_initialize () != SQLITE_OK) {
  fprintf (stderr, "Warning: error initializing sqlite3 library\n");
}
END-C
)

(C-declare #<<END-C
/* A failed open leaves the handle, if SQLite could allocate one, so that the caller can
   read its message with sqlite3_errmsg; the caller closes it. */
static int ffi_sqlite3_open (sqlite3** db, const char *path, int flags)
{
 if (!db || !path) {
  return SQLITE_MISUSE;
 }
 *db = NULL;
 return sqlite3_open_v2 (path, db, flags, NULL);
}

static int ffi_sqlite3_prepare (sqlite3_stmt** stmt, sqlite3* db, const char *sql, int prepFlags)
{
 if (!stmt || !db || !sql) {
  return SQLITE_MISUSE;
 }
 *stmt = NULL;
 size_t len = strlen (sql);
 if (len > (size_t)INT_MAX) {
  return SQLITE_TOOBIG;
 }
 int r = sqlite3_prepare_v3 (db, sql, (int)len, (unsigned int)prepFlags, stmt, NULL);
 if (r != SQLITE_OK) {
  sqlite3_finalize (*stmt);
  *stmt = NULL;
 }
 return r;
}

static int ffi_sqlite3_bind_blob (sqlite3_stmt* stmt, int col, ___SCMOBJ data)
{
 ___SCMOBJ ___temp;
 if (!stmt || !___U8VECTORP (data)) {
  return SQLITE_MISUSE;
 }
 return sqlite3_bind_blob64 (stmt, col, U8_DATA (data), (sqlite3_uint64)U8_LEN (data), SQLITE_TRANSIENT);
}

static int ffi_sqlite3_bind_text (sqlite3_stmt* stmt, int col, const char *str)
{
 if (!stmt || !str) {
  return SQLITE_MISUSE;
 }
 size_t len = strlen (str);
 if (len > (size_t)INT_MAX) {
  return SQLITE_TOOBIG;
 }
 return sqlite3_bind_text (stmt, col, str, (int)len, SQLITE_TRANSIENT);
}

static void ffi_sqlite3_column_blob (sqlite3_stmt* stmt, int col, ___SCMOBJ bytes)
{
 ___SCMOBJ ___temp;
 if (!stmt || !___U8VECTORP (bytes)) {
  return;
 }
 /* sqlite3_column_bytes after sqlite3_column_blob, so that it counts the blob's bytes */
 const void *blob = sqlite3_column_blob (stmt, col);
 int size = sqlite3_column_bytes (stmt, col);
 size_t len = (size_t)U8_LEN (bytes);
 if (blob != NULL && size > 0)
  memcpy (U8_DATA (bytes), blob, (size_t)size < len ? (size_t)size : len);
}
END-C
)

(def-C-const SQLITE_OPEN_READONLY)
(def-C-const SQLITE_OPEN_READWRITE)
(def-C-const SQLITE_OPEN_CREATE)
(def-C-const SQLITE_OPEN_URI)
(def-C-const SQLITE_OPEN_MEMORY)
(def-C-const SQLITE_OPEN_NOMUTEX)
(def-C-const SQLITE_OPEN_FULLMUTEX)
(def-C-const SQLITE_OPEN_SHAREDCACHE)
(def-C-const SQLITE_OPEN_PRIVATECACHE)

(def-C-const SQLITE_OK)
(def-C-const SQLITE_ROW)
(def-C-const SQLITE_DONE)

(def-C-const SQLITE_INTEGER)
(def-C-const SQLITE_FLOAT)
(def-C-const SQLITE_BLOB)
(def-C-const SQLITE_NULL)
(def-C-const SQLITE_TEXT)

(def-C-const SQLITE_PREPARE_PERSISTENT)
(def-C-const SQLITE_PREPARE_NORMALIZE)
(def-C-const SQLITE_PREPARE_NO_VTAB)

(def-C-type/pointer sqlite3)
(def-C-type sqlite3**
  (pointer sqlite3* (sqlite3**) "ffi_free"))
(def-C-type/pointer sqlite3_stmt)
(def-C-type sqlite3_stmt**
  (pointer sqlite3_stmt* (sqlite3_stmt**) "ffi_free"))

(def-C-lambda make_sqlite3_ptr_ptr () sqlite3**
  "___return ((sqlite3**)malloc (sizeof (sqlite3*)));")
(def-C-lambda sqlite3_ptr (sqlite3**) sqlite3*
  "___return (*___arg1);")
(def-C-lambda make_sqlite3_stmt_ptr_ptr () sqlite3_stmt**
  "___return ((sqlite3_stmt**)malloc (sizeof (sqlite3_stmt*)));")
(def-C-lambda sqlite3_stmt_ptr (sqlite3_stmt**) sqlite3_stmt*
  "___return (*___arg1);")
(def-C-lambda sqlite3_errstr (int) UTF-8-string
  "___return ((char*)sqlite3_errstr (___arg1));")
(def-C-lambda sqlite3_errmsg (sqlite3*) UTF-8-string
  "___return ((char*)sqlite3_errmsg (___arg1));")
(def-C-lambda sqlite3_open (sqlite3** UTF-8-string int) int
  "ffi_sqlite3_open")
(def-C-lambda sqlite3_close (sqlite3*) int
  "sqlite3_close_v2")
(def-C-lambda sqlite3_prepare (sqlite3_stmt** sqlite3* UTF-8-string int) int
  "ffi_sqlite3_prepare")
(def-C-lambda sqlite3_stmt_readonly (sqlite3_stmt*) bool
  "sqlite3_stmt_readonly")
(def-C-lambda sqlite3_stmt_busy (sqlite3_stmt*) bool
  "sqlite3_stmt_busy")
(def-C-lambda %sqlite3_bind_blob (sqlite3_stmt* int scheme-object) int
  "ffi_sqlite3_bind_blob")
;; the C side reads the object as a u8vector
(def (sqlite3_bind_blob stmt col (data : :u8vector))
  => :integer
  (%sqlite3_bind_blob stmt col data))
(def-C-lambda sqlite3_bind_int (sqlite3_stmt* int int) int
  "sqlite3_bind_int")
(def-C-lambda sqlite3_bind_int64 (sqlite3_stmt* int int64) int
  "sqlite3_bind_int64")
(def-C-lambda sqlite3_bind_double (sqlite3_stmt* int double) int
  "sqlite3_bind_double")
(def-C-lambda sqlite3_bind_null (sqlite3_stmt* int) int
  "sqlite3_bind_null")
(def-C-lambda sqlite3_bind_text (sqlite3_stmt* int UTF-8-string) int
  "ffi_sqlite3_bind_text")
(def-C-lambda sqlite3_bind_zeroblob (sqlite3_stmt* int int) int
  "sqlite3_bind_zeroblob")
(def-C-lambda sqlite3_bind_parameter_count (sqlite3_stmt*) int
  "sqlite3_bind_parameter_count")
(def-C-lambda sqlite3_clear_bindings (sqlite3_stmt*) int
  "sqlite3_clear_bindings")
(def-C-lambda sqlite3_column_count (sqlite3_stmt*) int
  "sqlite3_column_count")
(def-C-lambda sqlite3_column_name (sqlite3_stmt* int) UTF-8-string
  "___return ((char*)sqlite3_column_name (___arg1, ___arg2));")
(def-C-lambda sqlite3_column_decltype (sqlite3_stmt* int) UTF-8-string
  "___return ((char*)sqlite3_column_decltype (___arg1, ___arg2));")
(def-C-lambda sqlite3_step (sqlite3_stmt*) int
  "sqlite3_step")
(def-C-lambda sqlite3_data_count (sqlite3_stmt*) int
  "sqlite3_data_count")
(def-C-lambda sqlite3_column_type (sqlite3_stmt* int) int
  "sqlite3_column_type")
(def-C-lambda sqlite3_column_bytes (sqlite3_stmt* int) int
  "sqlite3_column_bytes")
(def-C-lambda %sqlite3_column_blob (sqlite3_stmt* int scheme-object) void
  "ffi_sqlite3_column_blob")

;; the C side writes the object as a u8vector, at most its length
(def (sqlite3_column_blob stmt col (bytes : :u8vector))
  => :void
  (%sqlite3_column_blob stmt col bytes))
(def-C-lambda sqlite3_column_text (sqlite3_stmt* int) UTF-8-string
  "___return ((char*)sqlite3_column_text (___arg1, ___arg2));")
(def-C-lambda sqlite3_column_int (sqlite3_stmt* int) int
  "sqlite3_column_int")
(def-C-lambda sqlite3_column_int64 (sqlite3_stmt* int) int64
  "sqlite3_column_int64")
(def-C-lambda sqlite3_column_double (sqlite3_stmt* int) double
  "sqlite3_column_double")
(def-C-lambda sqlite3_finalize (sqlite3_stmt*) int
  "sqlite3_finalize")
(def-C-lambda sqlite3_reset (sqlite3_stmt*) int
  "sqlite3_reset"))

  (,(compilation-target? js)
   (import :std/error)

   (def sqlite
     (##inline-host-expression
      "@host2foreign@(@foreign2host@(@1@)(@os_fs@))" (include-js "sqlite.js")))

   (def SQLITE_OPEN_READONLY 1)
   (def SQLITE_OPEN_READWRITE 2)
   (def SQLITE_OPEN_CREATE 4)
   (def SQLITE_OPEN_URI 64)
   (def SQLITE_OPEN_MEMORY 128)
   (def SQLITE_OPEN_NOMUTEX 32768)
   (def SQLITE_OPEN_FULLMUTEX 65536)
   (def SQLITE_OPEN_SHAREDCACHE 131072)
   (def SQLITE_OPEN_PRIVATECACHE 262144)
   (def SQLITE_OK 0)
   (def SQLITE_ROW 100)
   (def SQLITE_DONE 101)
   (def SQLITE_INTEGER 1)
   (def SQLITE_FLOAT 2)
   (def SQLITE_TEXT 3)
   (def SQLITE_BLOB 4)
   (def SQLITE_NULL 5)
   (def SQLITE_PREPARE_PERSISTENT 1)
   (def SQLITE_PREPARE_NORMALIZE 2)
   (def SQLITE_PREPARE_NO_VTAB 4)

   ;; This loads SQLite the first time; only the current thread waits.
   (def (make_sqlite3_ptr_ptr)
     (let (message (load-sqlite))
       (when message
         (raise-context-error sqlite-open "cannot load @sqlite.org/sqlite-wasm" message)))
     (make-pointer))
   (def (make_sqlite3_stmt_ptr_ptr)
     (make-pointer))
   (def load-sqlite
     (##inline-host-expression
      "@host2scm@(() => @foreign2host@(@1@).load())" sqlite))
   (def (make-pointer)
     (##inline-host-expression "@host2foreign@({})"))

   ;; => #f for a null pointer
   (def (sqlite3_ptr target)
     (##inline-host-expression
      "((ptr) => ptr ? @host2foreign@({ ptr }) : @host2scm@(false))(@foreign2host@(@1@).ptr)" target))
   (def sqlite3_stmt_ptr sqlite3_ptr)

   (def (sqlite3_errstr code)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).errstr(@scm2host@(@2@)))"
      sqlite code))
   (def (sqlite3_errmsg db)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).errmsg(@foreign2host@(@2@)))"
      sqlite db))
   (def (sqlite3_open target path flags)
     (open-database target
                    (if (or (string-empty? path)
                            (string-prefix? ":" path)
                            (string-prefix? "file:" path))
                      path
                      (path-expand path))
                    flags))
   (def (open-database target path flags)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).open(@foreign2host@(@2@), @scm2host@(@3@), @scm2host@(@4@)))"
      sqlite target path flags))
   (def (sqlite3_close db)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).close(@foreign2host@(@2@)))"
      sqlite db))
   (def (sqlite3_prepare target db sql flags)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).prepare(@foreign2host@(@2@), @foreign2host@(@3@), @scm2host@(@4@), @scm2host@(@5@)))"
      sqlite target db sql flags))
   (def (sqlite3_stmt_readonly stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).readonly(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_stmt_busy stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).busy(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_bind_blob stmt index (bytes : :u8vector))
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindBlob(@foreign2host@(@2@), @scm2host@(@3@), @4@.@elems@))"
      sqlite stmt index bytes))
   (def (sqlite3_bind_int stmt index value)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindInt(@foreign2host@(@2@), @scm2host@(@3@), @scm2host@(@4@)))"
      sqlite stmt index value))
   (def (sqlite3_bind_int64 stmt index integer)
     (unless (<= (- (expt 2 63)) integer (- (expt 2 63) 1))
       (raise-bad-argument sqlite3_bind_int64 "64 bit integer" integer))
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindInt64(@foreign2host@(@2@), @scm2host@(@3@), @scm2host@(@4@)))"
      sqlite stmt index (number->string integer)))
   (def (sqlite3_bind_double stmt index value)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindDouble(@foreign2host@(@2@), @scm2host@(@3@), @scm2host@(@4@)))"
      sqlite stmt index value))
   (def (sqlite3_bind_null stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindNull(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_bind_text stmt index string)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindText(@foreign2host@(@2@), @scm2host@(@3@), @scm2host@(@4@)))"
      sqlite stmt index string))
   (def (sqlite3_bind_zeroblob stmt index size)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).bindZeroblob(@foreign2host@(@2@), @scm2host@(@3@), @scm2host@(@4@)))"
      sqlite stmt index size))
   (def (sqlite3_bind_parameter_count stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).parameterCount(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_clear_bindings stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).clearBindings(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_column_count stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnCount(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_column_name stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnName(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_column_decltype stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnDecltype(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_step stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).step(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_data_count stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).dataCount(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_column_type stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnType(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_column_bytes stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnBytes(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_column_blob stmt index (bytes : :u8vector))
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnBlob(@foreign2host@(@2@), @scm2host@(@3@), @4@.@elems@))"
      sqlite stmt index bytes))
   (def (sqlite3_column_text stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnText(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_column_int stmt index)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).columnInt(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_column_int64 stmt index)
     (string->number (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).columnInt64(@foreign2host@(@2@), @scm2host@(@3@)))"
       sqlite stmt index)))
   (def (sqlite3_column_double stmt index)
     (##inline-host-expression
      "new @Flonum@(@foreign2host@(@1@).columnDouble(@foreign2host@(@2@), @scm2host@(@3@)))"
      sqlite stmt index))
   (def (sqlite3_finalize stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).finalize(@foreign2host@(@2@)))"
      sqlite stmt))
   (def (sqlite3_reset stmt)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).reset(@foreign2host@(@2@)))"
      sqlite stmt))))
