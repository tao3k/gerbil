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
| [`sqlite3_close`](#sqlite3_close) | Close the database, or defer closing until its statements are finalized. |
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
| [`sqlite3_errmsg`](#sqlite3_errmsg) | Return the message of the last failed call on a database handle. |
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

These are low-level bindings to the SQLite C API. Most return a SQLite result
code: `SQLITE_OK` (0) on success, or an error code such as `SQLITE_RANGE` or
`SQLITE_MISUSE`. A failed SQLite call raises no Gerbil error; pass the code to
`sqlite3_errstr` for its message. An argument that does not convert to its C
type, such as an integer too large for a C `int`, raises the FFI's conversion
error. The database and statement handles have no
finalizer. Close every database with `sqlite3_close` and finalize every
statement with `sqlite3_finalize`. The pointer holders are freed when they
are collected, but the handle they contain is not.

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
(def (sqlite3_bind_blob stmt col (data : :u8vector)) => :integer)
```

Bind the bytes of a `u8vector` as a BLOB at a one-based parameter index. This
calls `sqlite3_bind_blob` with `SQLITE_TRANSIENT`, so SQLite copies the bytes
and the vector can change afterwards. Return the SQLite result code; an index out of range
gives `SQLITE_RANGE`.

#### sqlite3_bind_double

```scheme def
(def-C-lambda sqlite3_bind_double (sqlite3_stmt* int double) int)
(def (sqlite3_bind_double %sqlite3_stmt* %int %double) => :integer)
```

Bind a flonum at a one-based parameter index with `sqlite3_bind_double`.
Return the SQLite result code.

#### sqlite3_bind_int

```scheme def
(def-C-lambda sqlite3_bind_int (sqlite3_stmt* int int) int)
(def (sqlite3_bind_int %sqlite3_stmt* %int %int) => :integer)
```

Bind a C `int` at a one-based parameter index with `sqlite3_bind_int`. The
value must fit in a C `int`; use `sqlite3_bind_int64` for larger integers.
Return the SQLite result code.

#### sqlite3_bind_int64

```scheme def
(def-C-lambda sqlite3_bind_int64 (sqlite3_stmt* int int64) int)
(def (sqlite3_bind_int64 %sqlite3_stmt* %int %int) => :integer)
```

Bind a signed 64-bit integer at a one-based parameter index with
`sqlite3_bind_int64`. The C argument is `int64`. Return the SQLite result code.

#### sqlite3_bind_null

```scheme def
(def-C-lambda sqlite3_bind_null (sqlite3_stmt* int) int)
(def (sqlite3_bind_null %sqlite3_stmt* %int) => :integer)
```

Bind SQL NULL at a one-based parameter index with `sqlite3_bind_null`. Return
the SQLite result code.

#### sqlite3_bind_parameter_count

```scheme def
(def-C-lambda sqlite3_bind_parameter_count (sqlite3_stmt*) int)
(def (sqlite3_bind_parameter_count %sqlite3_stmt*) => :integer)
```

Return the largest parameter index in the statement, or zero when it has no
parameters. This wraps `sqlite3_bind_parameter_count`.

#### sqlite3_bind_text

```scheme def
(def-C-lambda sqlite3_bind_text (sqlite3_stmt* int UTF-8-string) int)
(def (sqlite3_bind_text %sqlite3_stmt* %int %UTF-8-string) => :integer)
```

Bind a string as UTF-8 text at a one-based parameter index. This calls
`sqlite3_bind_text` with `SQLITE_TRANSIENT`, so SQLite keeps its own copy. The
length comes from `strlen`, so the text ends at the first NUL character. Return
the SQLite result code.

#### sqlite3_bind_zeroblob

```scheme def
(def-C-lambda sqlite3_bind_zeroblob (sqlite3_stmt* int int) int)
(def (sqlite3_bind_zeroblob %sqlite3_stmt* %int %int) => :integer)
```

Bind a BLOB of the given byte length filled with zeros, with
`sqlite3_bind_zeroblob`. Return the SQLite result code.

#### sqlite3_clear_bindings

```scheme def
(def-C-lambda sqlite3_clear_bindings (sqlite3_stmt*) int)
(def (sqlite3_clear_bindings %sqlite3_stmt*) => :integer)
```

Set every parameter of the statement to SQL NULL with
`sqlite3_clear_bindings`. `sqlite3_reset` does not do this. Return the SQLite
result code.

#### sqlite3_close

```scheme def
(def-C-lambda sqlite3_close (sqlite3*) int)
(def (sqlite3_close %sqlite3*) => :integer)
```

Close the database with `sqlite3_close_v2` and return the SQLite result code.
If statements are still unfinalized, the call still returns `SQLITE_OK`.
SQLite keeps the connection alive until the last statement is finalized and
then frees it. Do not use the handle after this call.

#### sqlite3_column_blob

```scheme def
(def (sqlite3_column_blob stmt col (bytes : :u8vector)) => :void)
```

Copy the current row's BLOB column into the start of `bytes`. Use
`sqlite3_column_bytes` to size it. It copies at most the length of `bytes`, and
leaves the rest of a longer vector unchanged; it copies nothing for an empty or
NULL BLOB.

#### sqlite3_column_bytes

```scheme def
(def-C-lambda sqlite3_column_bytes (sqlite3_stmt* int) int)
(def (sqlite3_column_bytes %sqlite3_stmt* %int) => :integer)
```

Return the size in bytes of the zero-based column of the current row, as a
BLOB or as UTF-8 text, with `sqlite3_column_bytes`. The terminating NUL of text
is not counted. Use it to size the buffer for `sqlite3_column_blob`.

#### sqlite3_column_count

```scheme def
(def-C-lambda sqlite3_column_count (sqlite3_stmt*) int)
(def (sqlite3_column_count %sqlite3_stmt*) => :integer)
```

Return the number of result columns of the prepared statement with
`sqlite3_column_count`. A statement that returns no data, such as an `UPDATE`,
has zero columns.

#### sqlite3_column_decltype

```scheme def
(def-C-lambda sqlite3_column_decltype (sqlite3_stmt* int) UTF-8-string)
```

Return the declared SQL type of the underlying column when one is available.

#### sqlite3_column_double

```scheme def
(def-C-lambda sqlite3_column_double (sqlite3_stmt* int) double)
(def (sqlite3_column_double %sqlite3_stmt* %int) => :flonum)
```

Read the zero-based column of the current row as a flonum with
`sqlite3_column_double`. SQLite converts other storage classes; SQL NULL reads
as `0.0`.

#### sqlite3_column_int

```scheme def
(def-C-lambda sqlite3_column_int (sqlite3_stmt* int) int)
(def (sqlite3_column_int %sqlite3_stmt* %int) => :integer)
```

Read the zero-based column of the current row as a C `int` with
`sqlite3_column_int`. SQLite converts other storage classes and truncates
larger values to their low 32 bits. SQL NULL reads as `0`.

#### sqlite3_column_int64

```scheme def
(def-C-lambda sqlite3_column_int64 (sqlite3_stmt* int) int64)
(def (sqlite3_column_int64 %sqlite3_stmt* %int) => :integer)
```

Read the zero-based column of the current row as a signed 64-bit integer with
`sqlite3_column_int64`. SQL NULL reads as `0`.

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
(def (sqlite3_column_type %sqlite3_stmt* %int) => :integer)
```

Return the storage class of the zero-based column in the current row with
`sqlite3_column_type`: `SQLITE_INTEGER`, `SQLITE_FLOAT`, `SQLITE_TEXT`,
`SQLITE_BLOB` or `SQLITE_NULL`. Ask before reading the column. A read that
converts the value can change the type reported afterwards.

#### sqlite3_data_count

```scheme def
(def-C-lambda sqlite3_data_count (sqlite3_stmt*) int)
(def (sqlite3_data_count %sqlite3_stmt*) => :integer)
```

Return the number of columns in the current result row with
`sqlite3_data_count`. It is zero when the last `sqlite3_step` did not return
`SQLITE_ROW`.

#### sqlite3_errmsg

```scheme def
(def-C-lambda sqlite3_errmsg (sqlite3*) UTF-8-string)
```

Return the English message of the last failed call on the database handle, with
`sqlite3_errmsg`. It names the cause, such as `no such access mode: bogus`, where
`sqlite3_errstr` only names the code. SQLite owns the message and the next call
on the handle replaces it; the binding returns a copy.

#### sqlite3_errstr

```scheme def
(def-C-lambda sqlite3_errstr (int) UTF-8-string)
```

Look up the message associated with a SQLite result code.

#### sqlite3_finalize

```scheme def
(def-C-lambda sqlite3_finalize (sqlite3_stmt*) int)
(def (sqlite3_finalize %sqlite3_stmt*) => :integer)
```

Destroy the prepared statement with `sqlite3_finalize`. Return `SQLITE_OK`,
or the error code of the most recent failed `sqlite3_step` of the statement.
The statement is destroyed either way; do not use the handle again.

#### sqlite3_open

```scheme def
(def-C-lambda sqlite3_open (sqlite3** UTF-8-string int) int)
(def (sqlite3_open %sqlite3** %UTF-8-string %int) => :integer)
```

Open the database named by the path with `sqlite3_open_v2`, using the
`SQLITE_OPEN_*` flags, and store the handle in the holder. Read it with
`sqlite3_ptr`. Return the SQLite result code. As in SQLite, a failed open
usually leaves a handle in the holder, which only serves to read the message
with `sqlite3_errmsg`; the caller then closes it with `sqlite3_close`. When
SQLite cannot allocate a handle, the holder has `#f`, and `sqlite3_errstr` of
the code is the only message.

#### sqlite3_prepare

```scheme def
(def-C-lambda sqlite3_prepare (sqlite3_stmt** sqlite3* UTF-8-string int) int)
(def (sqlite3_prepare %sqlite3_stmt** %sqlite3* %UTF-8-string %int) => :integer)
```

Compile the first SQL statement in the string with `sqlite3_prepare_v3`, using
the `SQLITE_PREPARE_*` flags, and store the statement handle in the holder.
Read it with `sqlite3_stmt_ptr`. Text after the first statement is ignored.
Return the SQLite result code. On failure the binding finalizes the statement
and stores a null pointer. A string with no SQL statement, such as blank text,
returns `SQLITE_OK` with a null statement, so `sqlite3_stmt_ptr` returns `#f`.

#### sqlite3_ptr

```scheme def
(def-C-lambda sqlite3_ptr (sqlite3**) sqlite3*)
```

Extract the database handle from the holder passed to `sqlite3_open`.

#### sqlite3_reset

```scheme def
(def-C-lambda sqlite3_reset (sqlite3_stmt*) int)
(def (sqlite3_reset %sqlite3_stmt*) => :integer)
```

Rewind the statement with `sqlite3_reset` so that the next `sqlite3_step`
starts it again. The bindings are kept; clear them with
`sqlite3_clear_bindings`. Return `SQLITE_OK`, or the error code of the most
recent failed `sqlite3_step`.

#### sqlite3_step

```scheme def
(def-C-lambda sqlite3_step (sqlite3_stmt*) int)
(def (sqlite3_step %sqlite3_stmt*) => :integer)
```

Run the statement until it produces a row or finishes, with `sqlite3_step`.
`SQLITE_ROW` makes a row available to the `sqlite3_column_*` readers. Call it
again for the next row. `SQLITE_DONE` marks successful completion. Any other
value is an error code, such as `SQLITE_BUSY` or `SQLITE_CONSTRAINT`. Reset the
statement before stepping it again after `SQLITE_DONE` or an error.

```scheme
(def dbs (make_sqlite3_ptr_ptr))
(sqlite3_open dbs ":memory:" (fxior SQLITE_OPEN_READWRITE SQLITE_OPEN_CREATE)) ; => 0
(def db (sqlite3_ptr dbs))
(def stmts (make_sqlite3_stmt_ptr_ptr))
(sqlite3_prepare stmts db "SELECT ?1 + 1, ?2" 0) ; => 0
(def stmt (sqlite3_stmt_ptr stmts))
(sqlite3_bind_int stmt 1 41)         ; => 0
(sqlite3_bind_text stmt 2 "hello")   ; => 0
(= (sqlite3_step stmt) SQLITE_ROW)   ; => #t
(sqlite3_column_int stmt 0)          ; => 42
(sqlite3_column_text stmt 1)         ; => "hello"
(= (sqlite3_step stmt) SQLITE_DONE)  ; => #t
(sqlite3_finalize stmt)              ; => 0
(sqlite3_close db)                   ; => 0
```

#### sqlite3_stmt?

```scheme def
(sqlite3_stmt? value)
```

Test whether the value wraps a native SQLite statement pointer.

#### sqlite3_stmt_busy

```scheme def
(def-C-lambda sqlite3_stmt_busy (sqlite3_stmt*) bool)
(def (sqlite3_stmt_busy %sqlite3_stmt*) => :boolean)
```

Test with `sqlite3_stmt_busy` whether the statement has been stepped but has
not yet returned `SQLITE_DONE` or been reset.

#### sqlite3_stmt_ptr

```scheme def
(def-C-lambda sqlite3_stmt_ptr (sqlite3_stmt**) sqlite3_stmt*)
```

Extract the prepared statement from its pointer holder.

#### sqlite3_stmt_readonly

```scheme def
(def-C-lambda sqlite3_stmt_readonly (sqlite3_stmt*) bool)
(def (sqlite3_stmt_readonly %sqlite3_stmt*) => :boolean)
```

Test with `sqlite3_stmt_readonly` whether the statement makes no direct changes
to the database contents.
