# Utility procedures

These procedures work with results, vectors, ports and files. Start with
[Multiple values](#multiple-values) to inspect the result of a call or
[Keyword dispatch](#keyword-dispatch) to see how a call passes named arguments.

Some of these operations also appear in generated code. For instance, a
keyword procedure can use a dispatcher to associate supplied keywords with the
positions expected by its implementation.

## Multiple values

```scheme def
(def (values-count obj)
  => (:- :fixnum))
(def (values-ref obj (k : :fixnum)))
(def (values->list obj)
  => (:- List))
```

`values-count` counts the values in a result. `values-ref` selects a
value by zero-based index. Supply an index below the count.
`values->list` collects all the values in order. A single ordinary
object counts as one value, even if it is itself a list.

```scheme
(def result (values 'ready 42))
(values-count result)                 ; 2
(values-ref result 1)                 ; 42
(values->list result)                 ; (ready 42)
(values->list [1 2])                  ; ((1 2))
```

## Mapping vectors

`(vector-map f v ...)` applies `f` to corresponding elements of one
or more vectors. The result is a vector as long as the shortest input.

```scheme
(vector-map + #(1 2 3) #(10 20))      ; #(11 22)
```

## Display

```scheme def
(def (display* . args)
  => :void)
(def (displayln . args)
  => :void)
```

Both procedures display each argument to the current output port in
order without a separator. `displayln` adds a final newline.

## Byte I/O

```scheme def
(def (read-u8vector (bytes : :u8vector)
                    (port  :~ __byte-input-port? :- :port)
                    (start :~ (in-range? 0 (u8vector-length bytes)) :- :fixnum
                           := 0)
                    (end   :~ (in-range-inclusive? start (u8vector-length bytes))  :- :fixnum
                           := (u8vector-length bytes)))
  => (:- :fixnum))
(def (write-u8vector (bytes : :u8vector)
                     (port  :~ __byte-output-port? :- :port)
                     (start :- :fixnum := 0)
                     (end   :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum
                            := (u8vector-length bytes)))
  => (:- :void))
```

The interval includes `start` and excludes `end`. A read fills the
specified region from a byte input port and returns the number of bytes
read. A write sends that region to a byte output port. For buffered
readers and writers see [Standard I/O](../../std/io.md).

## Files and directories

```scheme def
(def (file-newer? (file1 : :string)
                  (file2 : :string))
  => :boolean)
(def (create-directory* (dir   : :string)
                        (perms : :fixnum := #o755 ))
  => :void)
(def (move-file (src : :string) (dest : :string) (replace? : :boolean := #t))
  => :void)
```

`file-newer?` tests whether the first modification time is strictly
later. `create-directory*` creates missing parents and accepts an
existing directory. A path component that names a regular file is an
error. `move-file` allows replacement of the destination by default.
For compiled modules use the [module loader](loader.md).

## Keyword dispatch

```scheme def
(def (keyword-dispatch kwt K . all-args))
(def (keyword-rest kwt . drop))
```

The prelude uses `keyword-dispatch` for calls that require parsing a
mixed argument list. A vector specifies the accepted keyword set.
`#f` accepts arbitrary keywords. Duplicate keywords are errors.
`#!key` escapes one positional argument and `#!rest` ends keyword
processing.

The procedure `K` receives the raw keyword table followed by the
positional arguments in their original order. `keyword-rest` takes
that table and returns alternating keys and values, omitting the keys
listed in `drop`.
