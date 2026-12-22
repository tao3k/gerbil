# The C Interface

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Gerbil’s C backend uses Gambit’s foreign types and calling conventions. For Gerbil bindings, start with [Calling C from Gerbil](../guide/ffi.md) and the [std/ffi reference](../std/ffi.md). The forms and build commands in this chapter use Gambit syntax.

## C-interface

The Gambit Scheme system offers a mechanism for interfacing Scheme code
and C code called the “C-interface”.  A Scheme program indicates which
C functions it needs to have access to and which Scheme procedures can
be called from C, and the C interface automatically constructs the
corresponding Scheme procedures and C functions.  The conversions needed
to transform data from the Scheme representation to the C representation
(and back), are generated automatically in accordance with the argument
and result types of the C function or Scheme procedure.

The C-interface places some restrictions on the types of data that can
be exchanged between C and Scheme.  The mapping of data types between C
and Scheme is discussed in the next section.  The remaining sections of
this chapter describe each special form of the C-interface.

### The mapping of types between C and Scheme

Scheme and C do not provide the same set of built-in data types so it is
important to understand which Scheme type is compatible with which C
type and how values get mapped from one environment to the other.  To
improve compatibility a new type is added to Scheme, the `foreign`
object type, and the following data types are added to C:

- `scheme-object`: denotes the universal type of Scheme objects
  (type `___SCMOBJ` defined in `gambit.h`)
- `bool`: denotes the C++ `bool` type or the C `int` type
  (type `___BOOL` defined in `gambit.h`)
- `int8`: 8 bit signed integer (type `___S8` defined in `gambit.h`)
- `unsigned-int8`: 8 bit unsigned integer (type `___U8` defined in `gambit.h`)
- `int16`: 16 bit signed integer (type `___S16` defined in `gambit.h`)
- `unsigned-int16`: 16 bit unsigned integer (type `___U16` defined in `gambit.h`)
- `int32`: 32 bit signed integer (type `___S32` defined in `gambit.h`)
- `unsigned-int32`: 32 bit unsigned integer (type `___U32` defined in `gambit.h`)
- `int64`: 64 bit signed integer (type `___S64` defined in `gambit.h`)
- `unsigned-int64`: 64 bit unsigned integer (type `___U64` defined in `gambit.h`)
- `float32`: 32 bit floating point number (type `___F32` defined in `gambit.h`)
- `float64`: 64 bit floating point number (type `___F64` defined in `gambit.h`)
- `ISO-8859-1`: denotes ISO-8859-1 encoded characters
  (8 bit unsigned integer, type `___ISO_8859_1` defined in `gambit.h`)
- `UCS-2`: denotes UCS-2 encoded characters
  (16 bit unsigned integer, type `___UCS_2` defined in `gambit.h`)
- `UCS-4`: denotes UCS-4 encoded characters
  (32 bit unsigned integer, type `___UCS_4` defined in `gambit.h`)
- `char-string`: denotes the C `char*` type when used as a null terminated string
- `nonnull-char-string`: denotes the nonnull C `char*` type when used as a null terminated string
- `nonnull-char-string-list`: denotes an array of nonnull C `char*` terminated with a null pointer
- `ISO-8859-1-string`: denotes ISO-8859-1 encoded strings
  (null terminated string of 8 bit unsigned integers, i.e. `___ISO_8859_1*`)
- `nonnull-ISO-8859-1-string`: denotes nonnull ISO-8859-1 encoded strings
  (null terminated string of 8 bit unsigned integers, i.e. `___ISO_8859_1*`)
- `nonnull-ISO-8859-1-stringlist`: denotes an array of nonnull ISO-8859-1 encoded strings terminated with a null pointer
- `UTF-8-string`: denotes UTF-8 encoded strings
  (null terminated string of `char`, i.e. `char*`)
- `nonnull-UTF-8-string`: denotes nonnull UTF-8 encoded strings
  (null terminated string of `char`, i.e. `char*`)
- `nonnull-UTF-8-string-list`: denotes an array of nonnull UTF-8 encoded strings terminated with a null pointer
- `UTF-16-string`: denotes UTF-16 encoded strings
  (null terminated string of `char`, i.e. `char*`)
- `nonnull-UTF-16-string`: denotes nonnull UTF-16 encoded strings
  (null terminated string of `char`, i.e. `char*`)
- `nonnull-UTF-16-string-list`: denotes an array of nonnull UTF-16 encoded strings terminated with a null pointer
- `UCS-2-string`: denotes UCS-2 encoded strings
  (null terminated string of 16 bit unsigned integers, i.e. `___UCS_2*`)
- `nonnull-UCS-2-string`: denotes nonnull UCS-2 encoded strings
  (null terminated string of 16 bit unsigned integers, i.e. `___UCS_2*`)
- `nonnull-UCS-2-string-list`: denotes an array of nonnull UCS-2 encoded strings terminated with a null pointer
- `UCS-4-string`: denotes UCS-4 encoded strings
  (null terminated string of 32 bit unsigned integers, i.e. `___UCS_4*`)
- `nonnull-UCS-4-string`: denotes nonnull UCS-4 encoded strings
  (null terminated string of 32 bit unsigned integers, i.e. `___UCS_4*`)
- `nonnull-UCS-4-string-list`: denotes an array of nonnull UCS-4 encoded strings terminated with a null pointer
- `wchar_t-string`: denotes `wchar_t` encoded strings
  (null terminated string of `wchar_t`, i.e. `wchar_t*`)
- `nonnull-wchar_t-string`: denotes nonnull `wchar_t` encoded strings
  (null terminated string of `wchar_t`, i.e. `wchar_t*`)
- `nonnull-wchar_t-string-list`: denotes an array of nonnull `wchar_t` encoded strings terminated with a null pointer

To specify a particular C type inside the `c-lambda`,
`c-define` and `c-define-type` forms, the following “Scheme
notation” is used:

- `Scheme notation`: C type
- `void`: `void`
- `bool`: `bool`
- `char`: `char`  (may be signed or unsigned depending on the C compiler)
- `signed-char`: `signed char`
- `unsigned-char`: `unsigned char`
- `ISO-8859-1`: `ISO-8859-1`
- `UCS-2`: `UCS-2`
- `UCS-4`: `UCS-4`
- `wchar_t`: `wchar_t`
- `size_t`: `size_t` (type `___SIZE_T` defined in `gambit.h`)
- `ssize_t`: `ssize_t` (type `___SSIZE_T` defined in `gambit.h`)
- `ptrdiff_t`: `ptrdiff_t` (type `___PTRDIFF_T` defined in `gambit.h`)
- `short`: `short`
- `unsigned-short`: `unsigned short`
- `int`: `int`
- `unsigned-int`: `unsigned int`
- `long`: `long`
- `unsigned-long`: `unsigned long`
- `long-long`: `long long`
- `unsigned-long-long`: `unsigned long long`
- `float`: `float`
- `double`: `double`
- `int8`: `int8`
- `unsigned-int8`: `unsigned-int8`
- `int16`: `int16`
- `unsigned-int16`: `unsigned-int16`
- `int32`: `int32`
- `unsigned-int32`: `unsigned-int32`
- `int64`: `int64`
- `unsigned-int64`: `unsigned-int64`
- `float32`: `float32`
- `float64`: `float64`
- `(struct "c-struct-id" [tags [release-function]])`: `struct c-struct-id`  (where *c-struct-id* is the name of a
  C structure; see below for the meaning of *tags* and *release-function*)
- `(union "c-union-id" [tags [release-function]])`: `union c-union-id`  (where *c-union-id* is the name of a
  C union; see below for the meaning of *tags* and *release-function*)
- `(type "c-type-id" [tags [release-function]])`: `c-type-id`  (where *c-type-id* is an identifier naming a
  C type; see below for the meaning of *tags* and *release-function*)
- `(pointer type [tags [release-function]])`: `T*`  (where *T* is the C equivalent of *type*
  which must be the Scheme notation of a C type; see below for the meaning
  of *tags* and *release-function*)
- `(nonnull-pointer type [tags [release-function]])`: same as `(pointer type [tags [release-function]])`
  except the `NULL` pointer is not allowed
- `(function (type1…) result-type)`: function with the given argument types and result type
- `(nonnull-function (type1…) result-type)`: same as `(function (type1…) result-type)`
  except the `NULL` pointer is not allowed
- `char-string`: `char-string`
- `nonnull-char-string`: `nonnull-char-string`
- `nonnull-char-string-list`: `nonnull-char-string-list`
- `ISO-8859-1-string`: `ISO-8859-1-string`
- `nonnull-ISO-8859-1-string`: `nonnull-ISO-8859-1-string`
- `nonnull-ISO-8859-1-string-list`: `nonnull-ISO-8859-1-string-list`
- `UTF-8-string`: `UTF-8-string`
- `nonnull-UTF-8-string`: `nonnull-UTF-8-string`
- `nonnull-UTF-8-string-list`: `nonnull-UTF-8-string-list`
- `UTF-16-string`: `UTF-16-string`
- `nonnull-UTF-16-string`: `nonnull-UTF-16-string`
- `nonnull-UTF-16-string-list`: `nonnull-UTF-16-string-list`
- `UCS-2-string`: `UCS-2-string`
- `nonnull-UCS-2-string`: `nonnull-UCS-2-string`
- `nonnull-UCS-2-string-list`: `nonnull-UCS-2-string-list`
- `UCS-4-string`: `UCS-4-string`
- `nonnull-UCS-4-string`: `nonnull-UCS-4-string`
- `nonnull-UCS-4-string-list`: `nonnull-UCS-4-string-list`
- `wchar_t-string`: `wchar_t-string`
- `nonnull-wchar_t-string`: `nonnull-wchar_t-string`
- `nonnull-wchar_t-string-list`: `nonnull-wchar_t-string-list`
- `scheme-object`: `scheme-object`
- `name`: appropriate translation of *name* (where *name*
  is a C type defined with `c-define-type`)
- `"c-type-id"`: *c-type-id* (this form is equivalent to `(type "c-type-id")`)

The `struct`, `union`, `type`, `pointer` and
`nonnull-pointer` types are “foreign types” and they are
represented on the Scheme side as “foreign objects”.  A foreign object
is internally represented as a pointer.  This internal pointer is
identical to the C pointer being represented in the case of the
`pointer` and `nonnull-pointer` types.

In the case of the `struct`, `union` and `type` types,
the internal pointer points to a copy of the C data type being
represented.  When an instance of one of these types is converted from C
to Scheme, a block of memory is allocated from the C heap and
initialized with the instance and then a foreign object is allocated
from the Scheme heap and initialized with the pointer to this copy.
This approach may appear overly complex, but it allows the conversion of
C++ classes that do not have a zero parameter constructor or an
assignment method (i.e. when compiling with a C++ compiler an instance
is copied using `new type (instance)`, which calls the
copy-constructor of *type* if it is a class; *type*'s assignment
operator is never used).  Conversion from Scheme to C simply
dereferences the internal pointer (no allocation from the C heap is
performed).  Deallocation of the copy on the C heap is under the control
of the release function attached to the foreign object (see below).

The optional *tags* field of foreign type specifications is used
for type checking on the Scheme side.  The *tags* field must be
`#f`, a symbol or a non-empty list of symbols.  When it is not
specified the *tags* field defaults to a symbol whose name, as
returned by `symbol->string`, is the C type declaration for that
type.  For example the symbol `char**` is the default for the
type `(pointer (pointer char))`.  A *tags* field that is a
single symbol is equivalent to a list containing only that symbol.
The first symbol in the list of tags is the primary tag.  For example
the primary tag of the type `(pointer char)` is `char*` and
the primary tag of the type `(pointer char (foo bar))` is
`foo`.

Type compatibility between two foreign types depends on their tags.
An instance of a foreign type *T* can be used where a foreign type
*E* is expected if and only if

- *T*'s *tags* field is `#f`, or
- *E*'s *tags* field is `#f`, or
- *T*'s primary tag is a member of *E*'s tags.

For the safest code a *tags* field of `#f` should be used
sparingly, as it completely bypasses type checking.  The external
representation of Scheme foreign objects (used by the `write`
procedure) contains the primary tag (if the *tags* field is not
`#f`), and the hexadecimal address denoted by the internal
pointer, for example `#<char** #2 0x2AAC535C>`.  Note that the
hexadecimal address is in C notation, which can be easily transferred
to a C debugger with a “cut-and-paste”.

A *release-function* can also be specified within a foreign type
specification.  The *release-function* must be `#f` or a string
naming a C function with a single parameter of type `void*` (in
which the internal pointer is passed) and with a result of type
`___SCMOBJ` (for returning an error code).  When the
*release-function* is not specified or is `#f` a default
function is constructed by the C-interface.  This default function does
nothing in the case of the `pointer` and `nonnull-pointer`
types (deallocation is not the responsibility of the C-interface) and
returns the fixnum `___FIX(___NO_ERR)` to indicate no error.  In
the case of the `struct`, `union` and `type` types, the
default function reclaims the copy on the C heap referenced by the
internal pointer (when using a C++ compiler this is done using
`delete (type*)internal-pointer`, which calls the
destructor of *type* if it is a class) and returns
`___FIX(___NO_ERR)`.  In many situations the default
*release-function* will perform the appropriate cleanup for the
foreign type.  However, in certain cases special operations (such as
decrementing a reference count, removing the object from a table, etc)
must be performed.  For such cases a user supplied
*release-function* is needed.

The *release-function* is invoked at most once for any foreign
object.  After the *release-function* is invoked, the foreign
object is considered “released” and can no longer be used in a
foreign type conversion.  When the garbage collector detects that a
foreign object is no longer reachable by the program, it will invoke
the *release-function* if the foreign object is not yet released.
When there is a need to release the foreign object promptly, the
program can explicitly call `(foreign-release! obj)` which
invokes the *release-function* if the foreign object is not yet
released, and does nothing otherwise.  The call
`(foreign-released? obj)` returns a boolean indicating
whether the foreign object *obj* has been released yet or not.
The call `(foreign-address obj)` returns the address
denoted by the internal pointer of foreign object *obj* or 0 if it
has been released.  The call `(foreign? obj)` tests that
*obj* is a foreign object.  Finally the call `(foreign-tags obj)` returns the list of tags of foreign object *obj*, or
`#f`.

The following table gives the C types to which each Scheme type
can be converted:

- Scheme type: Allowed target C types
- boolean `#f`: `scheme-object`; `bool`;
  `pointer`;
  `function`;
  `char-string`;
  `ISO-8859-1-string`;
  `UTF-8-string`;
  `UTF-16-string`;
  `UCS-2-string`;
  `UCS-4-string`;
  `wchar_t-string`
- boolean `#t`: `scheme-object`; `bool`
- character: `scheme-object`; `bool`;
  \[`[un]signed`\] `char`; `ISO-8859-1`; `UCS-2`;
  `UCS-4`; `wchar_t`
- exact integer: `scheme-object`; `bool`; \[`unsigned-`\]
  `int8`/`int16`/`int32`/`int64`; \[`unsigned`\]
  `short`/`int`/`long`; `size_t`/`ssize_t`/`ptrdiff_t`
- inexact real: `scheme-object`; `bool`; `float`; `double`; `float32`; `float64`
- string: `scheme-object`; `bool`;
  `char-string`;
  `nonnull-char-string`;
  `ISO-8859-1-string`;
  `nonnull-ISO-8859-1-string`;
  `UTF-8-string`;
  `nonnull-UTF-8-string`;
  `UTF-16-string`;
  `nonnull-UTF-16-string`;
  `UCS-2-string`;
  `nonnull-UCS-2-string`;
  `UCS-4-string`;
  `nonnull-UCS-4-string`;
  `wchar_t-string`;
  `nonnull-wchar_t-string`
- foreign object: `scheme-object`; `bool`; `struct`/`union`/`type`/`pointer`/`nonnull-pointer` with the appropriate tags
- vector: `scheme-object`; `bool`
- symbol: `scheme-object`; `bool`
- procedure: `scheme-object`; `bool`;
  `function`;
  `nonnull-function`
- other objects: `scheme-object`; `bool`

The following table gives the Scheme types to which each C type
will be converted:

- C type: Resulting Scheme type
- scheme-object: the Scheme object encoded
- bool: boolean
- \[`[un]signed`\] `char`; `ISO-8859-1`; `UCS-2`; `UCS-4`; `wchar_t`: character
- \[`unsigned-`\] `int8`/`int16`/`int32`/`int64`; \[`unsigned`\] `short`/`int`/`long`; `size_t`/`ssize_t`/`ptrdiff_t`: exact integer
- `float`; `double`; `float32`; `float64`: inexact real
- `char-string`; `ISO-8859-1-string`; `UTF-8-string`; `UTF-16-string`; `UCS-2-string`; `UCS-4-string`; `wchar_t-string`: string or `#f` if it is equal to `NULL`
- `nonnull-char-string`; `nonnull-ISO-8859-1-string`; `nonnull-UTF-8-string`; `nonnull-UTF-16-string`; `nonnull-UCS-2-string`; `nonnull-UCS-4-string`; `nonnull-wchar_t-string`: string
- `struct`/`union`/`type`/`pointer`/`nonnull-pointer`: foreign object with the appropriate tags
  or `#f` in the case of a `pointer` equal to `NULL`
- `function`: procedure or `#f` if it is equal to `NULL`
- `nonnull-function`: procedure
- `void`: void object

All Scheme types are compatible with the C types `scheme-object`
and `bool`.  Conversion to and from the C type
`scheme-object` is the identity function on the object encoding.
This provides a low-level mechanism for accessing Scheme's object
representation from C (with the help of the macros in the
`gambit.h` header file).  When a C `bool` type is expected,
an extended Scheme boolean can be passed (`#f` is converted to 0
and all other values are converted to 1).

The Scheme boolean `#f` can be passed to the C environment where
a `char-string`, `ISO-8859-1-string`, `UTF-8-string`,
`UTF-16-string`, `UCS-2-string`, `UCS-4-string`,
`wchar_t-string`, `pointer` or `function` type is
expected.  In this case, `#f` is converted to the `NULL`
pointer.  C `bool`s are extended booleans so any value different
from 0 represents true.  Thus, a C `bool` passed to the Scheme
environment is mapped as follows: 0 to `#f` and all other values
to `#t`.

A Scheme character passed to the C environment where any C character
type is expected is converted to the corresponding character in the C
environment.  An error is signaled if the Scheme character does not fit
in the C character.  Any C character type passed to Scheme is converted
to the corresponding Scheme character.  An error is signaled if the C
character does not fit in the Scheme character.

A Scheme exact integer passed to the C environment where a C integer
type (other than `char`) is expected is converted to the
corresponding integral value.  An error is signaled if the value falls
outside of the range representable by that integral type.  C integer
values passed to the Scheme environment are mapped to the same Scheme
exact integer.  If the value is outside the fixnum range, a bignum is
created.

A Scheme inexact real passed to the C environment is converted to the
corresponding `float`, `double`, `float32` or
`float64` value.  C `float`, `double`, `float32` and
`float64` values passed to the Scheme environment are mapped to the
closest Scheme inexact real.

Scheme's rational numbers and complex numbers are not compatible with
any C numeric type.

A Scheme string passed to the C environment where any C string type is
expected is converted to a null terminated string using the appropriate
encoding.  The C string is a fresh copy of the Scheme string.  If the C
string was created for an argument of a `c-lambda`, the C string
will be reclaimed when the `c-lambda` returns.  If the C string was
created for returning the result of a `c-define` to C, the caller
is responsible for reclaiming the C string with a call to the
`___release_string` function (see below for an example).  Any C
string type passed to the Scheme environment causes the creation of a
fresh Scheme string containing a copy of the C string (unless the C
string is equal to `NULL`, in which case it is converted to
`#f`).

A foreign type passed to the Scheme environment causes the creation
and initialization of a Scheme foreign object with the appropriate
tags (except for the case of a `pointer` equal to `NULL`
which is converted to `#f`).  A Scheme foreign object can be
passed where a foreign type is expected, on the condition that the
tags are compatible and the Scheme foreign object is not yet released.
The value `#f` is also acceptable for a `pointer` type, and
is converted to `NULL`.

Scheme procedures defined with the `c-define` special form can be
passed where the `function` and `nonnull-function` types are
expected.  The value `#f` is also acceptable for a `function`
type, and is converted to `NULL`.  No other Scheme procedures are
acceptable.  Conversion from the `function` and
`nonnull-function` types to Scheme procedures is not currently
implemented.

### The c-declare special form

#### c-declare

```scheme def
(c-declare c-declaration)
```

Initially, the C file produced by `gsc` contains only an
`#include` of `gambit.h`.  This header file provides a
number of macro and procedure declarations to access the Scheme object
representation.  The special form `c-declare` adds
*c-declaration* (which must be a string containing the C
declarations) to the C file.  This string is copied to the C file on a
new line so it can start with preprocessor directives.  All types of C
declarations are allowed (including type declarations, variable
declarations, function declarations, `#include` directives,
`#define`s, and so on).  These declarations are visible to
subsequent `c-declare`s, `c-initialize`s, and
`c-lambda`s, and `c-define`s in the same module.  The most
common use of this special form is to declare the external functions
that are referenced in `c-lambda` special forms.  Such functions
must either be declared explicitly or by including a header file which
contains the appropriate C declarations.

The `c-declare` special form does not return a value.
This form can only appear where a `define` form is acceptable.

For example:

```scheme
(c-declare #<<c-declare-end

#include <stdio.h>

extern char *getlogin ();

#ifdef sparc
char *host = "sparc";
#else
char *host = "unknown";
#endif

FILE *tfile;

c-declare-end
)
```

### The c-initialize special form

#### c-initialize

```scheme def
(c-initialize c-code)
```

Just after the program is loaded and before control is passed to the
Scheme code, each C file is initialized by calling its associated
initialization function.  The body of this function is normally empty
but it can be extended by using the `c-initialize` form.  Each
occurrence of the `c-initialize` form adds code to the body of the
initialization function in the order of appearance in the source file.
*c-code* must be a string containing the C code to execute.  This
string is copied to the C file on a new line so it can start with
preprocessor directives.

The `c-initialize` special form does not return a value.
This form can only appear where a `define` form is acceptable.

For example:

```scheme
(c-initialize "tfile = tmpfile ();")
```

### The c-lambda special form

#### c-lambda

```scheme def
(c-lambda (type1 ...) result-type c-name-or-code)
```

The `c-lambda` special form makes it possible to create a Scheme
procedure that will act as a representative of some C function or C code
sequence.  The first subform is a list containing the type of each
argument.  The type of the function's result is given next.  Finally,
the last subform is a string that either contains the name of the C
function to call or some sequence of C code to execute.  Variadic C
functions are not supported.  The resulting Scheme procedure takes
exactly the number of arguments specified and delivers them in the same
order to the C function.  When the Scheme procedure is called, the
arguments will be converted to their C representation and then the C
function will be called.  The result returned by the C function will be
converted to its Scheme representation and this value will be returned
from the Scheme procedure call.  An error will be signaled if some
conversion is not possible.  The temporary memory allocated from the C
heap for the conversion of the arguments and result will be reclaimed
whether there is an error or not.

When *c-name-or-code* is not a valid C identifier, it is treated as
an arbitrary piece of C code.  Within the C code the variables
`___arg1`, `___arg2`, etc. can be referenced to access the
converted arguments.  Note that the C `return` statement can't be
used to return from the procedure.  Instead, the `___return`
macro must be used.  A procedure whose *result-type* is not
`void` must pass the procedure's result as the single argument to
the `___return` macro, for example `___return(123);` to
return the value 123.  When *result-type* is `void`, the
`___return` macro must be called without a parameter list, for
example `___return;`.

The C code is copied to the C file on a new line so it can start with
preprocessor directives.  Moreover the C code is always placed at the
head of a compound statement whose lifetime encloses the C to Scheme
conversion of the procedure's result.  Consequently, temporary storage
(strings in particular) declared at the head of the C code can be
returned with the `___return` macro.

In the *c-name-or-code*, the macro `___AT_END` may be defined
as the piece of C code to execute before control is returned to Scheme
but after the procedure's result is converted to its Scheme
representation.  This is mainly useful to deallocate temporary storage
contained in the result.

When passed to the Scheme environment, the C `void` type is
converted to the void object.

For example:

```scheme
(define fopen
  (c-lambda (nonnull-char-string nonnull-char-string)
            (pointer "FILE")
   "fopen"))

(define fgetc
  (c-lambda ((pointer "FILE"))
            int
   "fgetc"))

(let ((f (fopen "datafile" "r")))
  (if f (write (fgetc f))))

(define char-code
  (c-lambda (char) int "___return(___arg1);"))

(define host
  ((c-lambda () nonnull-char-string "___return(host);")))

(define stdin
  ((c-lambda () (pointer "FILE") "___return(stdin);")))

((c-lambda () void
#<<c-lambda-end
  printf( "hello\n" );
  printf( "world\n" );
c-lambda-end
))

(define pack-1-char
  (c-lambda (char)
            nonnull-char-string
#<<c-lambda-end
   char *s = (char *)malloc (2);
   if (s != NULL) { s[0] = ___arg1; s[1] = 0; }
   ___return(s);
   #define ___AT_END if (s != NULL) free (s);
c-lambda-end
))

(define pack-2-chars
  (c-lambda (char char)
            nonnull-char-string
#<<c-lambda-end
   char s[3];
   s[0] = ___arg1;
   s[1] = ___arg2;
   s[2] = 0;
   ___return(s);
c-lambda-end
))
```

### The c-define special form

#### c-define

```scheme def
(c-define (variable define-formals) (type1 ...) result-type c-name scope body)
```

The `c-define` special form makes it possible to create a C
function that will act as a representative of some Scheme procedure.  A
C function named *c-name* as well as a Scheme procedure bound to the
variable *variable* are defined.  The parameters of the Scheme
procedure are *define-formals* and its body is at the end of the
form.  The type of each argument of the C function, its result type and
*c-name* (which must be a string) are specified after the parameter
specification of the Scheme procedure.  When the C function *c-name*
is called from C, its arguments are converted to their Scheme
representation and passed to the Scheme procedure.  The result of the
Scheme procedure is then converted to its C representation and the C
function *c-name* returns it to its caller.

The scope of the C function can be changed with the *scope*
parameter, which must be a string.  This string is placed immediately
before the declaration of the C function.  So if *scope* is the
string `"static"`, the scope of *c-name* is local to the module
it is in, whereas if *scope* is the empty string, *c-name* is
visible from other modules.

The `c-define` special form does not return a value.
It can only appear at top level.

For example:

```scheme
(c-define (proc x #!optional (y x) #!rest z) (int int char float) int "f" ""
  (write (cons x (cons y z)))
  (newline)
  (+ x y))

(proc 1 2 #\x 1.5) => 3 and prints (1 2 #\x 1.5)
(proc 1)           => 2 and prints (1 1)

; if f is called from C with the call  f (1, 2, 'x', 1.5)
; the value 3 is returned and (1 2 #\x 1.5) is printed.
; f has to be called with 4 arguments.
```

The `c-define` special form is particularly useful when the
driving part of an application is written in C and Scheme procedures
are called directly from C.  The Scheme part of the application is in
a sense a “server” that is providing services to the C part.  The
Scheme procedures that are to be called from C need to be defined
using the `c-define` special form.  Before it can be used, the
Scheme part must be initialized with a call to the function
`___setup`.  Before the program terminates, it must call the
function `___cleanup` so that the Scheme part may do final
cleanup.  A sample application is given in the file
`tests/server.scm`.

### The c-define-type special form

#### c-define-type

```scheme def
(c-define-type name type [c-to-scheme scheme-to-c [cleanup]])
```

This form associates the type identifier *name* to the C type
*type*.  The *name* must not clash with predefined types
(e.g. `char-string`, `ISO-8859-1`, etc.) or with types previously
defined with `c-define-type` in the same file.  The
`c-define-type` special form does not return a value.  It can only
appear at top level.

If only the two parameters *name* and *type* are supplied then
after this definition, the use of *name* in a type specification is
synonymous to *type*.

For example:

```scheme
(c-define-type FILE "FILE")
(c-define-type FILE* (pointer FILE))
(c-define-type time-struct-ptr (pointer (struct "tms")))
(define fopen (c-lambda (char-string char-string) FILE* "fopen"))
(define fgetc (c-lambda (FILE*) int "fgetc"))
```

Note that identifiers are not case-sensitive in standard Scheme but it
is good programming practice to use a *name* with the same case as
in C.

If four or more parameters are supplied, then *type* must be a
string naming the C type, *c-to-scheme* and *scheme-to-c* must
be strings suffixing the C macros that convert data of that type between
C and Scheme.  If *cleanup* is supplied it must be a boolean
indicating whether it is necessary to perform a cleanup operation (such
as freeing memory) when data of that type is converted from Scheme to C
(it defaults to `#t`).  The cleanup information is used when the C
stack is unwound due to a continuation invocation (see
[continuations](#continuations-the-c-interface-and-threads)).  Although it is safe to always specify `#t`,
it is more efficient in time and space to specify `#f` because the
unwinding mechanism can skip C-interface frames which only contain
conversions of data types requiring no cleanup.  Two pairs of C macros
need to be defined for conversions performed by `c-lambda` forms
and two pairs for conversions performed by `c-define` forms:

```text
___BEGIN_CFUN_scheme-to-c(___SCMOBJ, type, int)
___END_CFUN_scheme-to-c(___SCMOBJ, type, int)

___BEGIN_CFUN_c-to-scheme(type, ___SCMOBJ)
___END_CFUN_c-to-scheme(type, ___SCMOBJ)

___BEGIN_SFUN_c-to-scheme(type, ___SCMOBJ, int)
___END_SFUN_c-to-scheme(type, ___SCMOBJ, int)

___BEGIN_SFUN_scheme-to-c(___SCMOBJ, type)
___END_SFUN_scheme-to-c(___SCMOBJ, type)
```

The macros prefixed with `___BEGIN` perform the conversion and
those prefixed with `___END` perform any cleanup necessary (such as
freeing memory temporarily allocated for the conversion).  The macro
`___END_CFUN_scheme-to-c` must free the result of the
conversion if it is memory allocated, and
`___END_SFUN_scheme-to-c` must not (i.e. it is the
responsibility of the caller to free the result).

The first parameter of these macros is the C variable that contains the
value to be converted, and the second parameter is the C variable in
which to store the converted value.  The third parameter, when present,
is the index (starting at 1) of the parameter of the `c-lambda` or
`c-define` form that is being converted (this is useful for
reporting precise error information when a conversion is impossible).

To allow for type checking, the first three `___BEGIN` macros must
expand to an unterminated compound statement prefixed by an `if`,
conditional on the absence of type check error:

```text
if ((___err = conversion_operation) == ___FIX(___NO_ERR)) {
```

The last `___BEGIN` macro must expand to an unterminated compound
statement:

```text
{ ___err = conversion_operation;
```

If type check errors are impossible then a `___BEGIN` macro can
simply expand to an unterminated compound statement performing the
conversion:

```text
{ conversion_operation;
```

The `___END` macros must expand to a statement, or to nothing if no
cleanup is required, followed by a closing brace (to terminate the
compound statement started at the corresponding `___BEGIN` macro).

The *conversion_operation* is typically a function call that returns
an error code value of type `___SCMOBJ` (the error codes are defined in
`gambit.h`, and the error code `___FIX(___UNKNOWN_ERR)` is available
for generic errors).  *conversion_operation* can also set the
variable `___errdata` of type `___SCMOBJ` to a specific Scheme
string error message.

Below is a simple example showing how to interface to an `EBCDIC`
character type.  Memory allocation is not needed for conversion and type
check errors are impossible when converting EBCDIC to Scheme characters,
but they are possible when converting from Scheme characters to EBCDIC
since Gambit supports Unicode characters.

```scheme
(c-declare #<<c-declare-end

typedef char EBCDIC; /* EBCDIC encoded characters */

void put_char (EBCDIC c) { ... } /* EBCDIC I/O functions */
EBCDIC get_char (void) { ... }

char EBCDIC_to_ISO_8859_1[256] = { ... }; /* conversion tables */
char ISO_8859_1_to_EBCDIC[256] = { ... };

___SCMOBJ SCMOBJ_to_EBCDIC (___SCMOBJ src, EBCDIC *dst)
{
  int x = ___INT(src); /* convert from Scheme character to int */
  if (x > 255) return ___FIX(___UNKNOWN_ERR);
  *dst = ISO_8859_1_to_EBCDIC[x];
  return ___FIX(___NO_ERR);
}

#define ___BEGIN_CFUN_SCMOBJ_to_EBCDIC(src,dst,i) \
if ((___err = SCMOBJ_to_EBCDIC (src, &dst)) == ___FIX(___NO_ERR)) {
#define ___END_CFUN_SCMOBJ_to_EBCDIC(src,dst,i) }

#define ___BEGIN_CFUN_EBCDIC_to_SCMOBJ(src,dst) \
{ dst = ___CHR(EBCDIC_to_ISO_8859_1[src]);
#define ___END_CFUN_EBCDIC_to_SCMOBJ(src,dst) }

#define ___BEGIN_SFUN_EBCDIC_to_SCMOBJ(src,dst,i) \
{ dst = ___CHR(EBCDIC_to_ISO_8859_1[src]);
#define ___END_SFUN_EBCDIC_to_SCMOBJ(src,dst,i) }

#define ___BEGIN_SFUN_SCMOBJ_to_EBCDIC(src,dst) \
{ ___err = SCMOBJ_to_EBCDIC (src, &dst);
#define ___END_SFUN_SCMOBJ_to_EBCDIC(src,dst) }

c-declare-end
)

(c-define-type EBCDIC "EBCDIC" "EBCDIC_to_SCMOBJ" "SCMOBJ_to_EBCDIC" #f)

(define put-char (c-lambda (EBCDIC) void "put_char"))
(define get-char (c-lambda () EBCDIC "get_char"))

(c-define (write-EBCDIC c) (EBCDIC) void "write_EBCDIC" ""
  (write-char c))

(c-define (read-EBCDIC) () EBCDIC "read_EBCDIC" ""
  (read-char))
```

Below is a more complex example that requires memory allocation when
converting from C to Scheme.  It is an interface to a 2D `point`
type which is represented in Scheme by a pair of integers. The
conversion of the `x` and `y` components is done by calls to
the conversion macros for the `int` type (defined in
`gambit.h`).  Note that no cleanup is necessary when converting
from Scheme to C (i.e. the last parameter of the `c-define-type` is
`#f`).

```scheme
(c-declare #<<c-declare-end

typedef struct { int x, y; } point;

void line_to (point p) { ... }
point get_mouse (void) { ... }
point add_points (point p1, point p2) { ... }

___SCMOBJ SCMOBJ_to_POINT (___PSD ___SCMOBJ src, point *dst, int arg_num)
{
  ___SCMOBJ ___err = ___FIX(___NO_ERR);
  if (!___PAIRP(src))
    ___err = ___FIX(___UNKNOWN_ERR);
  else
    {
      ___SCMOBJ car = ___CAR(src);
      ___SCMOBJ cdr = ___CDR(src);
      ___BEGIN_CFUN_SCMOBJ_TO_INT(car,dst->x,arg_num)
      ___BEGIN_CFUN_SCMOBJ_TO_INT(cdr,dst->y,arg_num)
      ___END_CFUN_SCMOBJ_TO_INT(cdr,dst->y,arg_num)
      ___END_CFUN_SCMOBJ_TO_INT(car,dst->x,arg_num)
    }
  return ___err;
}

___SCMOBJ POINT_to_SCMOBJ (___processor_state ___ps, point src, ___SCMOBJ *dst, int arg_num)
{
  ___SCMOBJ ___err = ___FIX(___NO_ERR);
  ___SCMOBJ x_scmobj;
  ___SCMOBJ y_scmobj;
  ___BEGIN_SFUN_INT_TO_SCMOBJ(src.x,x_scmobj,arg_num)
  ___BEGIN_SFUN_INT_TO_SCMOBJ(src.y,y_scmobj,arg_num)
  *dst = ___EXT(___make_pair) (___ps, x_scmobj, y_scmobj);
  if (___FIXNUMP(*dst))
    ___err = *dst; /* return allocation error */
  ___END_SFUN_INT_TO_SCMOBJ(src.y,y_scmobj,arg_num)
  ___END_SFUN_INT_TO_SCMOBJ(src.x,x_scmobj,arg_num)
  return ___err;
}

#define ___BEGIN_CFUN_SCMOBJ_to_POINT(src,dst,i) \
if ((___err = SCMOBJ_to_POINT (___PSP src, &dst, i)) == ___FIX(___NO_ERR)) {
#define ___END_CFUN_SCMOBJ_to_POINT(src,dst,i) }

#define ___BEGIN_CFUN_POINT_to_SCMOBJ(src,dst) \
if ((___err = POINT_to_SCMOBJ (___ps, src, &dst, ___RETURN_POS)) == ___FIX(___NO_ERR)) {
#define ___END_CFUN_POINT_to_SCMOBJ(src,dst) \
___EXT(___release_scmobj) (dst); }

#define ___BEGIN_SFUN_POINT_to_SCMOBJ(src,dst,i) \
if ((___err = POINT_to_SCMOBJ (___ps, src, &dst, i)) == ___FIX(___NO_ERR)) {
#define ___END_SFUN_POINT_to_SCMOBJ(src,dst,i) \
___EXT(___release_scmobj) (dst); }

#define ___BEGIN_SFUN_SCMOBJ_to_POINT(src,dst) \
{ ___err = SCMOBJ_to_POINT (___PSP src, &dst, ___RETURN_POS);
#define ___END_SFUN_SCMOBJ_to_POINT(src,dst) }

c-declare-end
)

(c-define-type point "point" "POINT_to_SCMOBJ" "SCMOBJ_to_POINT" #f)

(define line-to (c-lambda (point) void "line_to"))
(define get-mouse (c-lambda () point "get_mouse"))
(define add-points (c-lambda (point point) point "add_points"))

(c-define (write-point p) (point) void "write_point" ""
  (write p))

(c-define (read-point) () point "read_point" ""
  (read))
```

Note that the pair is allocated using the `___make_pair` runtime
library function.  The prototype of this function is

```text
___SCMOBJ ___make_pair(___processor_state ___ps, ___SCMOBJ car, ___SCMOBJ cdr);
```

The fields of the pair are initialized to the `car` and
`cdr` parameters.  The `___ps` parameter indicates how the
pair is allocated.  A `NULL` `___ps` parameter will allocate
the pair permanently (i.e. the pair will only be deallocated when
`___cleanup` is called).  Otherwise a “still” object is
allocated and the `___ps` parameter indicates the processor in
whose heap the object is allocated (this is to support multithreaded
execution).  Still objects are reference counted and initially have a
reference count equal to 1.  The call to `___release_scmobj` in
the macros `___END_CFUN_POINT_to_SCMOBJ` and
`___END_SFUN_POINT_to_SCMOBJ` decrement this reference count.  A
still object whose reference count is zero will be deallocated when a
garbage collection is performed and there are no references to it from
the Scheme world.  Note that the use of the `___PSD` macro
in the parameter list of `SCMOBJ_to_POINT` and the `___PSP` macro
in the calls of `SCMOBJ_to_POINT`, are necessary to propagate the
current processor state to that function.

An example that requires memory allocation when converting from C to
Scheme and Scheme to C is shown below.  It is an interface to a
“null-terminated array of strings” type which is represented in Scheme
by a list of strings.  Note that some cleanup is necessary when
converting from Scheme to C.

```scheme
(c-declare #<<c-declare-end

#include <stdlib.h>
#include <unistd.h>

extern char **environ;

char **get_environ (void) { return environ; }

void free_strings (char **strings)
{
  char **ptr = strings;
  while (*ptr != NULL)
    {
      ___EXT(___release_string) (*ptr);
      ptr++;
    }
  free (strings);
}

___SCMOBJ SCMOBJ_to_STRINGS (___PSD ___SCMOBJ src, char ***dst, int arg_num)
{
  /*
   * Src is a list of Scheme strings.  Dst will be a null terminated
   * array of C strings.
   */

  int i;
  ___SCMOBJ lst = src;
  int len = 4; /* start with a small result array */
  char **result = (char**) malloc (len * sizeof (char*));

  if (result == NULL)
    return ___FIX(___HEAP_OVERFLOW_ERR);

  i = 0;
  result[i] = NULL; /* always keep array null terminated */

  while (___PAIRP(lst))
    {
      ___SCMOBJ scm_str = ___CAR(lst);
      char *c_str;
      ___SCMOBJ ___err;

      if (i >= len-1) /* need to grow the result array? */
        {
          char **new_result;
          int j;

          len = len * 3 / 2;
          new_result = (char**) malloc (len * sizeof (char*));
          if (new_result == NULL)
            {
              free_strings (result);
              return ___FIX(___HEAP_OVERFLOW_ERR);
            }
          for (j=i; j>=0; j--)
            new_result[j] = result[j];
          free (result);
          result = new_result;
        }

      ___err = ___EXT(___SCMOBJ_to_CHARSTRING) (___PSP scm_str, &c_str, arg_num);

      if (___err != ___FIX(___NO_ERR))
        {
          free_strings (result);
          return ___err;
        }

      result[i++] = c_str;
      result[i] = NULL;
      lst = ___CDR(lst);
    }

  if (!___NULLP(lst))
    {
      free_strings (result);
      return ___FIX(___UNKNOWN_ERR);
    }

  /*
   * Note that the caller is responsible for calling free_strings
   * when it is done with the result.
   */

  *dst = result;
  return ___FIX(___NO_ERR);
}

___SCMOBJ STRINGS_to_SCMOBJ (___processor_state ___ps, char **src, ___SCMOBJ *dst, int arg_num)
{
  ___SCMOBJ ___err = ___FIX(___NO_ERR);
  ___SCMOBJ result = ___NUL; /* start with the empty list */
  int i = 0;

  while (src[i] != NULL)
    i++;

  /* build the list of strings starting at the tail */

  while (--i >= 0)
    {
      ___SCMOBJ scm_str;
      ___SCMOBJ new_result;

      /*
       * Invariant: result is either the empty list or a ___STILL pair
       * with reference count equal to 1.  This is important because
       * it is possible that ___CHARSTRING_to_SCMOBJ and ___make_pair
       * will invoke the garbage collector and we don't want the
       * reference in result to become invalid (which would be the
       * case if result was a ___MOVABLE pair or if it had a zero
       * reference count).
       */

      ___err = ___EXT(___CHARSTRING_to_SCMOBJ) (___ps, src[i], &scm_str, arg_num);

      if (___err != ___FIX(___NO_ERR))
        {
          ___EXT(___release_scmobj) (result); /* allow GC to reclaim result */
          return ___FIX(___UNKNOWN_ERR);
        }

      /*
       * Note that scm_str will be a ___STILL object with reference
       * count equal to 1, so there is no risk that it will be
       * reclaimed or moved if ___make_pair invokes the garbage
       * collector.
       */

      new_result = ___EXT(___make_pair) (___ps, scm_str, result);

      /*
       * We can zero the reference count of scm_str and result (if
       * not the empty list) because the pair now references these
       * objects and the pair is reachable (it can't be reclaimed
       * or moved by the garbage collector).
       */

      ___EXT(___release_scmobj) (scm_str);
      ___EXT(___release_scmobj) (result);

      result = new_result;

      if (___FIXNUMP(result))
        return result; /* allocation failed */
    }

  /*
   * Note that result is either the empty list or a ___STILL pair
   * with a reference count equal to 1.  There will be a call to
   * ___release_scmobj later on (in ___END_CFUN_STRINGS_to_SCMOBJ
   * or ___END_SFUN_STRINGS_to_SCMOBJ) that will allow the garbage
   * collector to reclaim the whole list of strings when the Scheme
   * world no longer references it.
   */

  *dst = result;
  return ___FIX(___NO_ERR);
}

#define ___BEGIN_CFUN_SCMOBJ_to_STRINGS(src,dst,i) \
if ((___err = SCMOBJ_to_STRINGS (___PSP src, &dst, i)) == ___FIX(___NO_ERR)) {
#define ___END_CFUN_SCMOBJ_to_STRINGS(src,dst,i) \
free_strings (dst); }

#define ___BEGIN_CFUN_STRINGS_to_SCMOBJ(src,dst) \
if ((___err = STRINGS_to_SCMOBJ (___ps, src, &dst, ___RETURN_POS)) == ___FIX(___NO_ERR)) {
#define ___END_CFUN_STRINGS_to_SCMOBJ(src,dst) \
___EXT(___release_scmobj) (dst); }

#define ___BEGIN_SFUN_STRINGS_to_SCMOBJ(src,dst,i) \
if ((___err = STRINGS_to_SCMOBJ (___ps, src, &dst, i)) == ___FIX(___NO_ERR)) {
#define ___END_SFUN_STRINGS_to_SCMOBJ(src,dst,i) \
___EXT(___release_scmobj) (dst); }

#define ___BEGIN_SFUN_SCMOBJ_to_STRINGS(src,dst) \
{ ___err = SCMOBJ_to_STRINGS (___PSP src, &dst, ___RETURN_POS);
#define ___END_SFUN_SCMOBJ_to_STRINGS(src,dst) }

c-declare-end
)

(c-define-type char** "char**" "STRINGS_to_SCMOBJ" "SCMOBJ_to_STRINGS" #t)

(define execv (c-lambda (char-string char**) int "execv"))
(define get-environ (c-lambda () char** "get_environ"))

(c-define (write-strings x) (char**) void "write_strings" ""
  (write x))

(c-define (read-strings) () char** "read_strings" ""
  (read))
```

### Continuations, the C-interface and threads

The C-interface allows C to Scheme calls to be nested.  This means
that during a call from C to Scheme another call from C to Scheme
can be performed.  This case occurs in the following program:

```scheme
(c-declare #<<c-declare-end

int p (char *); /* forward declarations */
int q (void);

int a (char *x) { return 2 * p (x+1); }
int b (short y) { return y + q (); }

c-declare-end
)

(define a (c-lambda (char-string) int "a"))
(define b (c-lambda (short) int "b"))

(c-define (p z) (char-string) int "p" ""
  (+ (b 10) (string-length z)))

(c-define (q) () int "q" ""
  123)

(write (a "hello"))
```

In this example, the main Scheme program calls the C function `a`
which calls the Scheme procedure `p` which in turn calls the C
function `b` which finally calls the Scheme procedure `q`.

Gambit maintains the Scheme continuation separately from the C stack,
thus allowing the Scheme continuation to be unwound independently from
the C stack.  The C stack frame created for the C function `f` is
only removed from the C stack when control returns from `f` or when
control returns to a C function “above” `f`.  Special care is
required for programs which escape to Scheme (using first-class
continuations) from a Scheme to C (to Scheme) call because the C stack
frame will remain on the stack.  The C stack may overflow if this
happens in a loop with no intervening return to a C function.  To avoid
this problem make sure the C stack gets cleaned up by executing a normal
return from a Scheme to C call.

This approach to manage Scheme to C to Scheme calls may cause problems
when used with Scheme threads because context switching is implemented
with continuations.  If a Scheme thread T1 is in the middle of a
Scheme to C to Scheme call and a second thread T2 does a Scheme to C
to Scheme call and there is a Scheme thread context switch back to T1
which completes its call, the C stack frames of T2 will get removed,
preventing T2 (when it gets resumed) to complete its call correctly.
This situation can be avoided by having only one Scheme thread that
does Scheme to C to Scheme calls.  Other Scheme threads are limited to
simple Scheme to C calls that don't call back to Scheme.

---

This page is made from the manual of [Gambit](https://gambitscheme.org), adapted for Gerbil with additions by the
Gerbil contributors.
Copyright © 1994-2026 Marc Feeley.

Permission is granted to make and distribute verbatim copies of this manual provided the copyright notice and this
permission notice are preserved on all copies.

Permission is granted to copy and distribute modified versions of this manual under the conditions for verbatim
copying, provided that the entire resulting derived work is distributed under the terms of a permission notice
identical to this one.

Permission is granted to copy and distribute translations of this manual into another language, under the above
conditions for modified versions, except that this permission notice may be stated in a translation approved by the
copyright holder.
