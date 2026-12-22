# SQLite native driver

Work directly with SQLite database and statement handles. A prepared statement
can yield several rows from successive calls to `sqlite3_step`. Its owner is
responsible for finalizing the statement even if the caller stops after the
first row.

For ordinary queries, the [SQLite driver](sqlite.md) manages this lifecycle
behind Gerbil's database interfaces.

```scheme
(import :std/db/sqlite-driver)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Native constants](#native-constants) | Identify SQLite storage classes, result codes and open or prepare flags. |
| [`make_sqlite3_ptr_ptr`](#make_sqlite3_ptr_ptr) | Allocate a holder for the database pointer that `sqlite3_open` writes on return. |
| [`make_sqlite3_stmt_ptr_ptr`](#make_sqlite3_stmt_ptr_ptr) | Allocate a holder for the statement pointer produced by `sqlite3_prepare`. |
| [`sqlite3?`](#sqlite3) | Test whether the value wraps a native SQLite database pointer. |
| [`sqlite3_bind_blob`](#sqlite3_bind_blob) | Bind bytes as a BLOB at a one-based parameter index. |
| [`sqlite3_bind_double`](#sqlite3_bind_double) | Bind a floating-point value at a one-based parameter index. |
| [`sqlite3_bind_int`](#sqlite3_bind_int) | Bind a native integer at a one-based parameter index. |
| [`sqlite3_bind_int64`](#sqlite3_bind_int64) | Bind a signed 64-bit integer at a one-based parameter index. |
| [`sqlite3_bind_null`](#sqlite3_bind_null) | Bind SQL NULL at a one-based parameter index. |
| [`sqlite3_bind_parameter_count`](#sqlite3_bind_parameter_count) | Return the largest parameter index in the statement, or zero when it has no parameters. |
| [`sqlite3_bind_text`](#sqlite3_bind_text) | Bind a UTF-8 string at a one-based parameter index. |
| [`sqlite3_bind_zeroblob`](#sqlite3_bind_zeroblob) | Bind a zero-filled BLOB of the requested byte length. |
| [`sqlite3_clear_bindings`](#sqlite3_clear_bindings) | Replace all current parameter bindings with SQL NULL. |
| [`sqlite3_close`](#sqlite3_close) | Attempt to close the database and return its status. |
| [`sqlite3_column_blob`](#sqlite3_column_blob) | Copy the current row's BLOB column into the supplied buffer. |
| [`sqlite3_column_bytes`](#sqlite3_column_bytes) | Return the byte length of the selected column's text or BLOB representation. |
| [`sqlite3_column_count`](#sqlite3_column_count) | Return the number of result columns in the prepared statement. |
| [`sqlite3_column_decltype`](#sqlite3_column_decltype) | Return the declared SQL type of the underlying column when one is available. |
| [`sqlite3_column_double`](#sqlite3_column_double) | Read the zero-based column of the current row as a floating-point value. |
| [`sqlite3_column_int`](#sqlite3_column_int) | Read the zero-based column of the current row as a native integer. |
| [`sqlite3_column_int64`](#sqlite3_column_int64) | Read the zero-based column of the current row as a signed 64-bit integer. |
| [`sqlite3_column_name`](#sqlite3_column_name) | Return the result column's label, including an alias specified by the query. |
| [`sqlite3_column_text`](#sqlite3_column_text) | Read the zero-based column of the current row as UTF-8 text. |
| [`sqlite3_column_type`](#sqlite3_column_type) | Return the SQLite storage class of the value in the current row. |
| [`sqlite3_data_count`](#sqlite3_data_count) | Return the number of columns in the current result row, or zero outside a row. |
| [`sqlite3_errstr`](#sqlite3_errstr) | Look up the message associated with a SQLite result code. |
| [`sqlite3_finalize`](#sqlite3_finalize) | Destroy the prepared statement and return its final status. |
| [`sqlite3_open`](#sqlite3_open) | Open the database with the supplied flags and store its handle in the pointer holder. |
| [`sqlite3_prepare`](#sqlite3_prepare) | Compile SQL and place the statement handle in the supplied holder. |
| [`sqlite3_ptr`](#sqlite3_ptr) | Extract the database handle from the holder passed to `sqlite3_open`. |
| [`sqlite3_reset`](#sqlite3_reset) | Rewind the statement for another execution while preserving its bindings. |
| [`sqlite3_step`](#sqlite3_step) | Advance execution. |
| [`sqlite3_stmt?`](#sqlite3_stmt) | Test whether the value wraps a native SQLite statement pointer. |
| [`sqlite3_stmt_busy`](#sqlite3_stmt_busy) | Test whether execution has started and still has work outstanding. |
| [`sqlite3_stmt_ptr`](#sqlite3_stmt_ptr) | Extract the prepared statement from its pointer holder. |
| [`sqlite3_stmt_readonly`](#sqlite3_stmt_readonly) | Test whether the statement makes no direct changes to database contents. |

See also [SQL databases](../db.md).

## Reference

### Constants

#### Native constants

`SQLITE_BLOB`, `SQLITE_DONE`, `SQLITE_FLOAT`, `SQLITE_INTEGER`,
`SQLITE_NULL`, `SQLITE_OK`, `SQLITE_OPEN_CREATE`, `SQLITE_OPEN_FULLMUTEX`,
`SQLITE_OPEN_MEMORY`, `SQLITE_OPEN_NOMUTEX`, `SQLITE_OPEN_PRIVATECACHE`,
`SQLITE_OPEN_READONLY`, `SQLITE_OPEN_READWRITE`, `SQLITE_OPEN_SHAREDCACHE`,
`SQLITE_OPEN_URI`, `SQLITE_PREPARE_NO_VTAB`, `SQLITE_PREPARE_NORMALIZE`,
`SQLITE_PREPARE_PERSISTENT`, `SQLITE_ROW`, `SQLITE_TEXT`.

### Procedures

#### make_sqlite3_ptr_ptr

```scheme def
(def-C-lambda make_sqlite3_ptr_ptr () sqlite3**)
```

Allocate a holder for the database pointer that `sqlite3_open` writes on return.

#### make_sqlite3_stmt_ptr_ptr

```scheme def
(def-C-lambda make_sqlite3_stmt_ptr_ptr () sqlite3_stmt**)
```

Allocate a holder for the statement pointer produced by `sqlite3_prepare`.

#### sqlite3?

```scheme def
(sqlite3? value)
```

Test whether the value wraps a native SQLite database pointer.

#### sqlite3_bind_blob

```scheme def
(def-C-lambda sqlite3_bind_blob (sqlite3_stmt* int scheme-object) int)
```

Bind bytes as a BLOB at a one-based parameter index.

#### sqlite3_bind_double

```scheme def
(def-C-lambda sqlite3_bind_double (sqlite3_stmt* int double) int)
```

Bind a floating-point value at a one-based parameter index.

#### sqlite3_bind_int

```scheme def
(def-C-lambda sqlite3_bind_int (sqlite3_stmt* int int) int)
```

Bind a native integer at a one-based parameter index.

#### sqlite3_bind_int64

```scheme def
(def-C-lambda sqlite3_bind_int64 (sqlite3_stmt* int int64) int)
```

Bind a signed 64-bit integer at a one-based parameter index.

#### sqlite3_bind_null

```scheme def
(def-C-lambda sqlite3_bind_null (sqlite3_stmt* int) int)
```

Bind SQL NULL at a one-based parameter index.

#### sqlite3_bind_parameter_count

```scheme def
(def-C-lambda sqlite3_bind_parameter_count (sqlite3_stmt*) int)
```

Return the largest parameter index in the statement, or zero when it has no
parameters.

#### sqlite3_bind_text

```scheme def
(def-C-lambda sqlite3_bind_text (sqlite3_stmt* int UTF-8-string) int)
```

Bind a UTF-8 string at a one-based parameter index.

#### sqlite3_bind_zeroblob

```scheme def
(def-C-lambda sqlite3_bind_zeroblob (sqlite3_stmt* int int) int)
```

Bind a zero-filled BLOB of the requested byte length.

#### sqlite3_clear_bindings

```scheme def
(def-C-lambda sqlite3_clear_bindings (sqlite3_stmt*) int)
```

Replace all current parameter bindings with SQL NULL.

#### sqlite3_close

```scheme def
(def-C-lambda sqlite3_close (sqlite3*) int)
```

Attempt to close the database and return its status. Outstanding statements can
keep the database busy.

#### sqlite3_column_blob

```scheme def
(def-C-lambda sqlite3_column_blob (sqlite3_stmt* int scheme-object) void)
```

Copy the current row's BLOB column into the supplied buffer. Use
`sqlite3_column_bytes` to size it.

#### sqlite3_column_bytes

```scheme def
(def-C-lambda sqlite3_column_bytes (sqlite3_stmt* int) int)
```

Return the byte length of the selected column's text or BLOB representation.

#### sqlite3_column_count

```scheme def
(def-C-lambda sqlite3_column_count (sqlite3_stmt*) int)
```

Return the number of result columns in the prepared statement.

#### sqlite3_column_decltype

```scheme def
(def-C-lambda sqlite3_column_decltype (sqlite3_stmt* int) UTF-8-string)
```

Return the declared SQL type of the underlying column when one is available.

#### sqlite3_column_double

```scheme def
(def-C-lambda sqlite3_column_double (sqlite3_stmt* int) double)
```

Read the zero-based column of the current row as a floating-point value.

#### sqlite3_column_int

```scheme def
(def-C-lambda sqlite3_column_int (sqlite3_stmt* int) int)
```

Read the zero-based column of the current row as a native integer.

#### sqlite3_column_int64

```scheme def
(def-C-lambda sqlite3_column_int64 (sqlite3_stmt* int) int64)
```

Read the zero-based column of the current row as a signed 64-bit integer.

#### sqlite3_column_name

```scheme def
(def-C-lambda sqlite3_column_name (sqlite3_stmt* int) UTF-8-string)
```

Return the result column's label, including an alias specified by the query.

#### sqlite3_column_text

```scheme def
(def-C-lambda sqlite3_column_text (sqlite3_stmt* int) UTF-8-string)
```

Read the zero-based column of the current row as UTF-8 text.

#### sqlite3_column_type

```scheme def
(def-C-lambda sqlite3_column_type (sqlite3_stmt* int) int)
```

Return the SQLite storage class of the value in the current row.

#### sqlite3_data_count

```scheme def
(def-C-lambda sqlite3_data_count (sqlite3_stmt*) int)
```

Return the number of columns in the current result row, or zero outside a row.

#### sqlite3_errstr

```scheme def
(def-C-lambda sqlite3_errstr (int) UTF-8-string)
```

Look up the message associated with a SQLite result code.

#### sqlite3_finalize

```scheme def
(def-C-lambda sqlite3_finalize (sqlite3_stmt*) int)
```

Destroy the prepared statement and return its final status. The statement handle
cannot be reused.

#### sqlite3_open

```scheme def
(def-C-lambda sqlite3_open (sqlite3** UTF-8-string int) int)
```

Open the database with the supplied flags and store its handle in the pointer
holder. Return the SQLite status.

#### sqlite3_prepare

```scheme def
(def-C-lambda sqlite3_prepare (sqlite3_stmt** sqlite3* UTF-8-string int) int)
```

Compile SQL and place the statement handle in the supplied holder. Return the
SQLite status.

#### sqlite3_ptr

```scheme def
(def-C-lambda sqlite3_ptr (sqlite3**) sqlite3*)
```

Extract the database handle from the holder passed to `sqlite3_open`.

#### sqlite3_reset

```scheme def
(def-C-lambda sqlite3_reset (sqlite3_stmt*) int)
```

Rewind the statement for another execution while preserving its bindings.

#### sqlite3_step

```scheme def
(def-C-lambda sqlite3_step (sqlite3_stmt*) int)
```

Advance execution. `SQLITE_ROW` makes a row available and `SQLITE_DONE` marks
successful completion.

#### sqlite3_stmt?

```scheme def
(sqlite3_stmt? value)
```

Test whether the value wraps a native SQLite statement pointer.

#### sqlite3_stmt_busy

```scheme def
(def-C-lambda sqlite3_stmt_busy (sqlite3_stmt*) bool)
```

Test whether execution has started and still has work outstanding.

#### sqlite3_stmt_ptr

```scheme def
(def-C-lambda sqlite3_stmt_ptr (sqlite3_stmt**) sqlite3_stmt*)
```

Extract the prepared statement from its pointer holder.

#### sqlite3_stmt_readonly

```scheme def
(def-C-lambda sqlite3_stmt_readonly (sqlite3_stmt*) bool)
```

Test whether the statement makes no direct changes to database contents.
