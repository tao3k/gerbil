;;; -*- Gerbil -*-
;;; © vyzo
;;; SQLite3 DB ffi driver
(import :std/ffi)
(export #t)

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
static int ffi_sqlite3_open (sqlite3** db, const char *path, int flags)
{
 if (!db || !path) {
  return SQLITE_MISUSE;
 }
 *db = NULL;
 int r = sqlite3_open_v2 (path, db, flags, NULL);
 if (r != SQLITE_OK) {
  if (*db) {
   sqlite3_close_v2 (*db);
   *db = NULL;
  }
 }
 return r;
}

static int ffi_sql_tail_is_empty (const char *tail)
{
 if (!tail) {
  return 1;
 }
 const unsigned char *p = (const unsigned char *)tail;
 while (*p) {
  if (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n' || *p == '\f' || *p == '\v' || *p == ';') {
   p++;
  } else if (p[0] == '-' && p[1] == '-') {
   p += 2;
   while (*p && *p != '\n') p++;
  } else if (p[0] == '/' && p[1] == '*') {
   p += 2;
   while (*p && !(p[0] == '*' && p[1] == '/')) p++;
   if (!*p) return 0;
   p += 2;
  } else {
   return 0;
  }
 }
 return 1;
}

static int ffi_sqlite3_prepare (sqlite3_stmt** stmt, sqlite3* db, const char *sql, int prepFlags)
{
 if (!stmt || !db || !sql) {
  return SQLITE_MISUSE;
 }
 size_t slen = strlen (sql);
 if (slen > (size_t)INT_MAX) {
  return SQLITE_TOOBIG;
 }
 *stmt = NULL;
 const char *tail = NULL;
 int r = sqlite3_prepare_v3 (db, sql, (int)slen, prepFlags, stmt, &tail);
 if (r != SQLITE_OK) {
  if (*stmt) {
   sqlite3_finalize (*stmt);
   *stmt = NULL;
  }
  return r;
 }
 if (!ffi_sql_tail_is_empty (tail)) {
  if (*stmt) {
   sqlite3_finalize (*stmt);
   *stmt = NULL;
  }
  return SQLITE_MISUSE;
 }
 return r;
}

static int ffi_sqlite3_bind_blob (sqlite3_stmt* stmt, int col, ___SCMOBJ data)
{
 ___SCMOBJ ___temp;
 if (!stmt || !___U8VECTORP (data)) {
  return SQLITE_MISUSE;
 }
 size_t dlen = (size_t)U8_LEN (data);
 if (dlen > (size_t)INT_MAX) {
  return SQLITE_TOOBIG;
 }
 return sqlite3_bind_blob (stmt, col, U8_DATA (data), (int)dlen, SQLITE_TRANSIENT);
}

static int ffi_sqlite3_bind_text (sqlite3_stmt* stmt, int col, const char *str)
{
 if (!stmt || !str) {
  return SQLITE_MISUSE;
 }
 size_t slen = strlen (str);
 if (slen > (size_t)INT_MAX) {
  return SQLITE_TOOBIG;
 }
 return sqlite3_bind_text (stmt, col, str, (int)slen, SQLITE_TRANSIENT);
}

static int ffi_sqlite3_bind_text_bytes (sqlite3_stmt* stmt, int col, ___SCMOBJ data)
{
 ___SCMOBJ ___temp;
 if (!stmt || !___U8VECTORP (data)) {
  return SQLITE_MISUSE;
 }
 size_t dlen = (size_t)U8_LEN (data);
 if (dlen > (size_t)INT_MAX) {
  return SQLITE_TOOBIG;
 }
 const char *p = (dlen > 0) ? (const char *)U8_DATA (data) : "";
 return sqlite3_bind_text (stmt, col, p, (int)dlen, SQLITE_TRANSIENT);
}

static void ffi_sqlite3_column_blob (sqlite3_stmt* stmt, int col, ___SCMOBJ bytes)
{
 ___SCMOBJ ___temp;
 if (!stmt || !___U8VECTORP (bytes)) {
  return;
 }
 const void *blob = sqlite3_column_blob (stmt, col);
 int blen = sqlite3_column_bytes (stmt, col);
 size_t dst = (size_t)U8_LEN (bytes);
 size_t n = (blob && blen > 0) ? ((size_t)blen < dst ? (size_t)blen : dst) : 0;
 if (n > 0) {
  memcpy (U8_DATA (bytes), blob, n);
 }
 if (dst > n) {
  memset (U8_DATA (bytes) + n, 0, dst - n);
 }
}

static void ffi_sqlite3_column_text_bytes (sqlite3_stmt* stmt, int col, ___SCMOBJ bytes)
{
 ___SCMOBJ ___temp;
 if (!stmt || !___U8VECTORP (bytes)) {
  return;
 }
 const unsigned char *txt = sqlite3_column_text (stmt, col);
 int tlen = sqlite3_column_bytes (stmt, col);
 size_t dst = (size_t)U8_LEN (bytes);
 size_t n = (txt && tlen > 0) ? ((size_t)tlen < dst ? (size_t)tlen : dst) : 0;
 if (n > 0) {
  memcpy (U8_DATA (bytes), txt, n);
 }
 if (dst > n) {
  memset (U8_DATA (bytes) + n, 0, dst - n);
 }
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
(def-C-const SQLITE_MISUSE)
(def-C-const SQLITE_TOOBIG)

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
  "___return ((sqlite3**)calloc (1, sizeof (sqlite3*)));")
(def-C-lambda sqlite3_ptr (sqlite3**) sqlite3*
  "___return (___arg1 ? *___arg1 : NULL);")
(def-C-lambda make_sqlite3_stmt_ptr_ptr () sqlite3_stmt**
  "___return ((sqlite3_stmt**)calloc (1, sizeof (sqlite3_stmt*)));")
(def-C-lambda sqlite3_stmt_ptr (sqlite3_stmt**) sqlite3_stmt*
  "___return (___arg1 ? *___arg1 : NULL);")
(def-C-lambda sqlite3_errstr (int) UTF-8-string
  "___return ((char*)sqlite3_errstr (___arg1));")
(def-C-lambda sqlite3_open (sqlite3** char-string int) int
  "ffi_sqlite3_open")
(def-C-lambda sqlite3_close (sqlite3*) int
  "sqlite3_close_v2")
(def-C-lambda sqlite3_prepare (sqlite3_stmt** sqlite3* UTF-8-string int) int
  "ffi_sqlite3_prepare")
(def-C-lambda sqlite3_stmt_readonly (sqlite3_stmt*) bool
  "sqlite3_stmt_readonly")
(def-C-lambda sqlite3_stmt_busy (sqlite3_stmt*) bool
  "sqlite3_stmt_busy")
(def-C-lambda sqlite3_bind_blob (sqlite3_stmt* int scheme-object) int
  "ffi_sqlite3_bind_blob")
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
(def-C-lambda sqlite3_bind_text_bytes (sqlite3_stmt* int scheme-object) int
  "ffi_sqlite3_bind_text_bytes")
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
(def-C-lambda sqlite3_column_blob (sqlite3_stmt* int scheme-object) void
  "ffi_sqlite3_column_blob")
(def-C-lambda sqlite3_column_text (sqlite3_stmt* int) UTF-8-string
  "___return ((char*)sqlite3_column_text (___arg1, ___arg2));")
(def-C-lambda sqlite3_column_text_bytes (sqlite3_stmt* int scheme-object) void
  "ffi_sqlite3_column_text_bytes")
(def-C-lambda sqlite3_column_int (sqlite3_stmt* int) int
  "sqlite3_column_int")
(def-C-lambda sqlite3_column_int64 (sqlite3_stmt* int) int64
  "sqlite3_column_int64")
(def-C-lambda sqlite3_column_double (sqlite3_stmt* int) double
  "sqlite3_column_double")
(def-C-lambda sqlite3_finalize (sqlite3_stmt*) int
  "sqlite3_finalize")
(def-C-lambda sqlite3_reset (sqlite3_stmt*) int
  "sqlite3_reset")
