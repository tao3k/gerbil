# Firewall transactions

`:std/net/waf/transaction` holds a firewall transaction: one request and its response, the
variables its rules look at, and what the rules have decided. It also has SecLang's macros
(`%{tx.score}`) and its `setvar` action, which read and change those variables. Both work as in
OWASP Coraza v3.8.1, so the OWASP Core Rule Set's scores come out the same.

This module is one of the internals of [`:std/net/waf`](../waf.md): a program that filters requests
makes its transactions with `waf-transaction` and feeds them with `process-uri!` and the rest, and
needs nothing here. Import it to reach a transaction's variables directly: in a body processor, an
operator or action, a tool that reports what a request set, or a test. The collections themselves
are [`:std/net/waf/collection`](collection.md)'s.

```scheme
(import :std/net/waf/transaction)
```

## Overview

```scheme
(import :std/net/waf/collection)

> (def tx (new-transaction #f "abc123" 'on))
> (tx-single tx "UNIQUE_ID")
"abc123"
> (tx-single tx "HIGHEST_SEVERITY")
"255"
> (begin (tx-single-set! tx "REMOTE_ADDR" "192.0.2.1") (tx-single tx "REMOTE_ADDR"))
"192.0.2.1"
> (def m (compile-macro "score %{tx.score} from %{REMOTE_ADDR}"))
> (run-setvar! tx (compile-setvar "tx.score=+5"))
> (run-setvar! tx (compile-setvar "tx.score=+5"))
> (expand-macro tx m)
"score 10 from 192.0.2.1"
> (cmap-get (tx-map tx "TX") "SCORE")
("10")
```

A transaction made by [`new-transaction`](#new-transaction) has a collection for each of Coraza's
variables, by number: [`variable-index`](#variable-index) turns a name into its number, and
[`tx-variable`](#tx-variable) takes either. [`tx-single`](#tx-single) reads a variable of one value
and [`tx-map`](#tx-map) gives a map, to read and change with `:std/net/waf/collection`.

The waf it is made for is only kept: a transaction made with `#f`, as here, has all its variables
and no rules. To run rules, make it with `:std/net/waf`'s `waf-transaction`.

### The variables

Each of [`variable-names`](#variable-names)' 110 names has its number, its place in that vector.
A new transaction's collections are:

- a single, `""`, for `REQUEST_URI`, `QUERY_STRING`, `REMOTE_ADDR`, `MATCHED_VAR` and the others
  of one value; `"0"` for the counts and error flags (`REQUEST_BODY_LENGTH`, `REQBODY_ERROR`,
  `URLENCODED_ERROR`, `FILES_COMBINED_SIZE`…), `"255"` for `HIGHEST_SEVERITY`, and the id for
  `UNIQUE_ID`;
- an empty map for `ARGS_GET`, `ARGS_POST`, `ARGS_PATH`, `REQUEST_HEADERS`, `REQUEST_COOKIES`,
  `RESPONSE_HEADERS`, `MATCHED_VARS`, `FILES`, `GEO`, `ENV`… and `TX`, which holds `"0"` to `"10"`
  with the value `""`, as Coraza starts it;
- the names of a map for each `…_NAMES`; `ARGS` and `ARGS_NAMES` the concatenation of the three
  maps, or their names; `ARGS_COMBINED_SIZE` the size of `ARGS_GET` and `ARGS_POST`;
- `XML` the same map as `REQUEST_XML`, and `RULE` a computed map, filled by the engine for the rule
  being evaluated;
- `#f` for the 19 that Coraza v3.8.1 has no collection for either: `UNKNOWN`, `JSON`,
  `AUTH_TYPE`, `FULL_REQUEST`, `PATH_INFO`, `SESSIONID`, `USERID`, `IP` and most of the
  `MULTIPART_…` flags.

```scheme
> (tx-single tx "request_body_length")
"0"
> (map car (cmap-entries (tx-map tx "TX")))
("0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "10" "score")
> (tx-variable tx "JSON")
#f
```

A name is found in any case. A name that isn't one of the 110 raises, from `vector-ref`: check it
first with [`variable-index`](#variable-index) when it comes from outside.

### Macros

A macro is text with `%{VARIABLE}` or `%{VARIABLE.key}` in it, as in a rule's `msg`, `logdata`,
a `setvar` or an operator's argument. [`compile-macro`](#compile-macro) reads it once, when the rule
is compiled; [`expand-macro`](#expand-macro) fills it in for a transaction:

- the variable's name is read in any case, and must be one of the 110;
- the key is lowered, and looked up as [`collection-get`](collection.md#collection-get) looks it
  up: the first value under it, the value of a single whatever the key;
- a reference that finds no value stands for its own text, without `%{` and `}`, as in Coraza:

```scheme
> (expand-macro tx (compile-macro "%{tx.missing}"))
"tx.missing"
> (expand-macro tx (compile-macro "[%{REQUEST_URI}]"))
"[]"
```

A single with the value `""` is a value, so it expands to nothing, not to its name.

### setvar

`setvar` is the action that changes `TX`. [`compile-setvar`](#compile-setvar) reads its argument,
and [`run-setvar!`](#run-setvar) runs it on a transaction:

| Argument | Does |
|---|---|
| `tx.key=value` | makes `value` the key's only value |
| `tx.key` | makes `""` its only value |
| `!tx.key` | removes the key |
| `tx.key=+N`, `tx.key=-N` | adds `N` to its value, or takes it away |

The key and the value are both macros, expanded when it runs; the key is then lowered. A value that
starts with `+` or `-` is arithmetic when the rest is a whole number, as Go's `strconv.Atoi` reads
it ([`go-atoi`](#go-atoi)); the key's value, `""` or missing counting as 0, must be one too, or
nothing changes. So `tx.limit=-2` subtracts 2: to store a negative number, there is no way but to
subtract it from 0. When the rest isn't a number, the value is stored as it is (`+drew`), unless the
rest starts with `tx.`: that is a macro that found nothing, and nothing changes.

```scheme
(def (tx-get key) (cmap-get (tx-map tx "TX") key))

> (run-setvar! tx (compile-setvar "tx.limit=5"))
> (run-setvar! tx (compile-setvar "TX.Limit=-2"))
> (tx-get "limit")
("3")
> (run-setvar! tx (compile-setvar "tx.limit=+%{tx.nothing}"))
> (tx-get "limit")
("3")
> (run-setvar! tx (compile-setvar "tx.name=+drew"))
> (tx-get "name")
("+drew")
> (run-setvar! tx (compile-setvar "tx.name=+1"))
> (tx-get "name")
("+drew")
> (begin (run-setvar! tx (compile-setvar "!tx.name")) (tx-get "name"))
()
```

Only `TX` can be set: Coraza's persistent collections (`IP`, `SESSION`, `USER`) are not.

### Captures

An operator of a rule with the `capture` action puts what it matched into `TX:0` to `TX:9`, with
[`capture-field!`](#capture-field). It does so only while the transaction's `capture?` is true,
which the engine sets for each rule from its `capture` action.

## Exports

| Binding | Description |
| --- | --- |
| [`HIGHEST_SEVERITY-var`](#variable-constants) | The number of `HIGHEST_SEVERITY`. |
| [`MATCHED_VAR-var`](#variable-constants) | The number of `MATCHED_VAR`. |
| [`MATCHED_VAR_NAME-var`](#variable-constants) | The number of `MATCHED_VAR_NAME`. |
| [`MATCHED_VARS-var`](#variable-constants) | The number of `MATCHED_VARS`. |
| [`RULE-var`](#variable-constants) | The number of `RULE`. |
| [`TX-var`](#variable-constants) | The number of `TX`. |
| [`capture-field!`](#capture-field) | Set `TX:0` to `TX:9` from a match. |
| [`compile-macro`](#compile-macro) | Read a macro. |
| [`compile-setvar`](#compile-setvar) | Read a `setvar` argument. |
| [`expand-macro`](#expand-macro) | Fill in a macro for a transaction. |
| [`go-atoi`](#go-atoi) | Go's `strconv.Atoi`. |
| [`interruption`](#interruption) | What stopped a transaction. |
| [`macro-ref`](#macro-ref) | A `%{…}` in a compiled macro. |
| [`macro-text?`](#macro-text-p) | Whether a compiled macro has nothing to expand. |
| [`new-transaction`](#new-transaction) | A new transaction. |
| [`reset-captures!`](#reset-captures) | Empty `TX:0` to `TX:9`. |
| [`run-setvar!`](#run-setvar) | Run a `setvar` on a transaction. |
| [`transaction`](#transaction) | A transaction. |
| [`tx-map`](#tx-map) | A transaction's map, by variable. |
| [`tx-single`](#tx-single) | The value of a transaction's single, by variable. |
| [`tx-single-set!`](#tx-single-set) | Change the value of a transaction's single. |
| [`tx-variable`](#tx-variable) | A transaction's collection, by variable. |
| [`variable-index`](#variable-index) | A variable's number, from its name. |
| [`variable-lname`](#variable-lname) | A variable's name, lowered. |
| [`variable-name`](#variable-name) | A variable's name, from its number. |
| [`variable-names`](#variable-names) | Every variable's name, by number. |

## Reference

### Types and templates

#### interruption

```scheme def
(defstruct interruption (rule-id action status data) final: #t)
```

What stopped a transaction, or would have when the engine only detects:

```scheme
(interruption-rule-id i)  ; => the id of the rule, a fixnum
(interruption-action i)   ; => its disruptive action: "deny", "drop", "redirect"...
(interruption-status i)   ; => the HTTP status to answer with, a fixnum
(interruption-data i)     ; => the action's data (redirect's URL), or #f
```

`:std/net/waf` exports it too, for whoever reads `transaction-interruption`.

```scheme
> (let (i (interruption 942100 "deny" 403 #f))
    (list (interruption-rule-id i) (interruption-action i) (interruption-status i)))
(942100 "deny" 403)
```

#### macro-ref

```scheme def
(defstruct macro-ref ((variable :- :fixnum) (key :- :string) (text :- :string)) final: #t)
```

One `%{…}` of a compiled macro: the variable's number, its key lowered (`""` for none), and the
text between the braces, as written, which it stands for when it finds nothing.

```scheme
> (let (r (car (compile-macro "%{TX.Anomaly_Score}")))
    (list (macro-ref-variable r) (macro-ref-key r) (macro-ref-text r)))
(66 "anomaly_score" "TX.Anomaly_Score")
```

#### transaction

```scheme def
(defstruct transaction
  ((waf                   :- :t)        ; the rules and settings it runs under
   (id                    :- :string)   ; its UNIQUE_ID
   (variables             :- :vector)   ; its collections, by number
   (engine                :- :symbol)   ; on, detection-only or off
   (capture?              :- :boolean)  ; the rule being evaluated captures
   (last-phase            :- :fixnum)   ; the last phase evaluated, 0 before any
   (skip                  :- :fixnum)   ; rules left to skip
   (skip-after            :- :t)        ; the marker to skip to, or #f
   (allow                 :- :t)        ; #f, phase, request or all
   (remove-ids            :- :t)        ; rule ids removed by ctl: id -> #t
   (remove-ranges         :- :list)     ; rule id ranges removed by ctl: (low . high)s
   (remove-targets        :- :t)        ; variables removed from rules by ctl: id -> exceptions
   (interruption          :- :t)        ; #f, or what stopped it
   (detected              :- :t)        ; detecting only: #f, or what would have stopped it
   (matched               :- :list)     ; the rules that matched, newest first
   (cache                 :- :t)        ; transformed values for the phase being evaluated
   (audit?                :- :boolean)  ; a matching rule asked for the audit log
   (request-body-access?  :- :boolean)  ; ctl may change these
   (force-request-body?   :- :boolean)
   (response-body-access? :- :boolean)
   (data                  :- :t)        ; for whoever runs it
   (rule                  :- :t))       ; the rule being evaluated
  final: #t)
```

A transaction, made by [`new-transaction`](#new-transaction). Every field has its accessor
(`transaction-interruption`) and setter (`transaction-interruption-set!`). Most are the engine's
state while it runs the rules, and only the engine should set them. The ones to read:

- `transaction-engine`: `'on`, `'detection-only` or `'off`, from `SecRuleEngine` (or `ctl`);
- `transaction-interruption`: `#f`, or the [`interruption`](#interruption) that stopped it;
- `transaction-detected`: with `'detection-only`, `#f` or the first interruption a rule would have
  made;
- `transaction-matched`: the rules that matched, the newest first;
- `transaction-last-phase`: the last phase evaluated, from 1 to 5, 0 before any;
- `transaction-data`: a field for the program that runs the transaction, `#f` at first, never
  touched by the engine.

```scheme
> (transaction-engine tx)
on
> (transaction-interruption tx)
#f
> (transaction-request-body-access? tx)
#t
```

### Procedures

#### capture-field!

```scheme def
(def (capture-field! (tx : transaction) (i : :fixnum) (value : :string))
  => :void)
```

Make `value` the only value of `TX:i`, for `i` from 0 to 9, when the transaction's `capture?` is
true; else do nothing. An `i` out of that range raises.

```scheme
> (capture-field! tx 1 "abc")
> (cmap-get (tx-map tx "TX") "1")
("")
> (begin (transaction-capture?-set! tx #t) (capture-field! tx 1 "abc"))
> (cmap-get (tx-map tx "TX") "1")
("abc")
```

#### compile-macro

```scheme def
(def (compile-macro (input : :string)))
```

Read the macro `input` (see [Macros](#macros)): return `input` itself, a string, when it has
nothing to expand, and otherwise a list of strings and [`macro-ref`](#macro-ref)s, in their order.
[`macro-text?`](#macro-text-p) tells the two apart.

```scheme
> (compile-macro "no macro here")
"no macro here"
> (length (compile-macro "a %{tx.a} b"))
3
> (compile-macro "100%")
"100%"
```

A malformed macro raises a `ContractViolation`: a name that isn't a variable, a `.` with no key,
a character other than letters, digits, `.`, `_`, `-`, `[` and `]` between the braces, or no
closing brace:

```scheme
> (compile-macro "%{nosuch.x}")
*** ERROR IN "std/net/waf/transaction.ss"@259.37-259.50 [ContractViolation]: contract violation
--- irritants: compile-macro expectation: "a known variable" "nosuch"
> (compile-macro "%{tx.}")
*** ERROR IN "std/net/waf/transaction.ss"@252.35-252.48 [ContractViolation]: contract violation
--- irritants: compile-macro expectation: "a variable's name" "%{tx.}"
> (compile-macro "%{tx a}")
*** ERROR IN "std/net/waf/transaction.ss"@263.33-263.46 [ContractViolation]: contract violation
--- irritants: compile-macro expectation: "a well-formed variable" "%{tx a}"
> (compile-macro "%{tx.a")
*** ERROR IN "std/net/waf/transaction.ss"@265.33-265.46 [ContractViolation]: contract violation
--- irritants: compile-macro expectation: "closing braces" "%{tx.a"
```

As in Coraza, a `%{` at the very end is dropped without an error: `"100%{"` is `"100"`.

#### compile-setvar

```scheme def
(def (compile-setvar (data : :string))
  => setvar)
```

Read the argument of a `setvar` action (see [setvar](#setvar)), for
[`run-setvar!`](#run-setvar). The result is a structure of its own, not exported. The collection
must be `TX`, in any case, and the key not blank; a malformed macro in the key or the value raises
as in [`compile-macro`](#compile-macro).

```scheme
> (compile-setvar "ip.reputation=1")
*** ERROR IN "std/net/waf/transaction.ss"@309.27-309.41 [ContractViolation]: contract violation
--- irritants: compile-setvar expectation: "the collection TX" "ip.reputation=1"
> (compile-setvar "tx. =1")
*** ERROR IN "std/net/waf/transaction.ss"@311.27-311.41 [ContractViolation]: contract violation
--- irritants: compile-setvar expectation: "TX.{key}={value}" "tx. =1"
```

#### expand-macro

```scheme def
(def (expand-macro tx m)
  => (:- :string))
```

Return the compiled macro `m` filled in from the transaction `tx` (see [Macros](#macros)). A string
is returned as it is.

#### go-atoi

```scheme def
(def (go-atoi (s : :string)))
```

Read `s` as Go's `strconv.Atoi` does, and return two values: the number and `#t`, or `0` and `#f`
when `s` isn't a whole number, an optional sign then decimal digits only, with no spaces. A number
beyond a 64-bit integer gives the nearest one and `#f`. The engine reads every number of a rule set
with it (`status`, `skip`, `@gt`'s argument), so they read as they do in Coraza.

```scheme
> (go-atoi "42")
42
#t
> (call-with-values (lambda () (go-atoi "-3")) list)
(-3 #t)
> (call-with-values (lambda () (go-atoi " 4")) list)
(0 #f)
> (call-with-values (lambda () (go-atoi "99999999999999999999")) list)
(9223372036854775807 #f)
```

#### macro-text? {#macro-text-p}

```scheme def
(def (macro-text? m)
  => :boolean)
```

Return `#t` when the compiled macro `m` has nothing to expand: it is a string, and
[`expand-macro`](#expand-macro) would return it as it is.

```scheme
> (macro-text? (compile-macro "plain"))
#t
> (macro-text? (compile-macro "%{tx.a}"))
#f
```

#### new-transaction

```scheme def
(def (new-transaction waf id engine
                       request-body-access?: (request-body-access? #t)
                       response-body-access?: (response-body-access? #f))
  => transaction)
```

Return a new transaction for the firewall `waf`, with the id `id`, a string, as its `UNIQUE_ID`, and
`engine`, `'on`, `'detection-only` or `'off`, its variables as [The variables](#the-variables) has
them. The body options say whether the request's and the response's bodies are read, as
`SecRequestBodyAccess` and `SecResponseBodyAccess` set them; a rule's `ctl` may change them later.

`:std/net/waf`'s `waf-transaction` calls it with the firewall's settings; nothing checks `waf` or
`engine` here.

#### reset-captures!

```scheme def
(def (reset-captures! (tx : transaction))
  => :void)
```

Make `""` the only value of each of `TX:0` to `TX:9`, whatever `capture?` is.

#### run-setvar!

```scheme def
(def (run-setvar! (tx : transaction) (s : setvar))
  => :void)
```

Run the compiled `setvar` `s` on the transaction `tx` (see [setvar](#setvar)).

#### tx-map

```scheme def
(def (tx-map (tx : transaction) v)
  => (:- cmap))
```

Return the transaction's collection for the variable `v`, a number or a name, as a map. Nothing
checks that it is one: use it for the variables that are maps (`TX`, `ARGS_GET`,
`REQUEST_HEADERS`…).

#### tx-single

```scheme def
(def (tx-single (tx : transaction) v)
  => :string)
```

Return the value of the transaction's single for the variable `v`, a number or a name. A variable
that isn't a single raises.

```scheme
> (tx-single tx 12)
"192.0.2.1"
```

#### tx-single-set!

```scheme def
(def (tx-single-set! (tx : transaction) v (value : :string))
  => :void)
```

Make `value` the value of the transaction's single for the variable `v`, a number or a name. A
variable that isn't a single raises.

#### tx-variable

```scheme def
(def (tx-variable (tx : transaction) v)
  => :t)
```

Return the transaction's collection for the variable `v`, a number or a name in any case: a
collection of `:std/net/waf/collection`, or `#f` for a variable that has none (see
[The variables](#the-variables)). A name that isn't a variable's raises.

```scheme
> (eq? (tx-variable tx "XML") (tx-variable tx "REQUEST_XML"))
#t
```

#### variable-index

```scheme def
(def (variable-index (name : :string))
  => (:- (Maybe :fixnum)))
```

Return the number of the variable `name`, in any case, or `#f` when there is none.

```scheme
> (variable-index "args")
41
> (variable-index "NOPE")
#f
```

#### variable-lname

```scheme def
(def (variable-lname (i : :fixnum))
  => :string)
```

Return the name of the variable numbered `i`, lowered, as a key of `MATCHED_VARS` has it: the same
string each time.

```scheme
> (variable-lname 41)
"args"
```

#### variable-name

```scheme def
(def (variable-name (i : :fixnum))
  => (:- :string))
```

Return the name of the variable numbered `i`, upper case: the string of
[`variable-names`](#variable-names), the same each time. A number out of range raises.

```scheme
> (variable-name 41)
"ARGS"
```

### Constants

#### variable-names

```scheme def
(def variable-names
  #("UNKNOWN" "RESPONSE_CONTENT_TYPE" "UNIQUE_ID" "ARGS_COMBINED_SIZE" ...))
```

Every variable's name, upper case, at its number: Coraza v3.8.1's 110 variables in Coraza's order,
`UNKNOWN` at 0. Don't change it.

#### Variable constants

```scheme def
(def TX-var (variable-index "TX"))
(def RULE-var (variable-index "RULE"))
(def MATCHED_VARS-var (variable-index "MATCHED_VARS"))
(def MATCHED_VAR-var (variable-index "MATCHED_VAR"))
(def MATCHED_VAR_NAME-var (variable-index "MATCHED_VAR_NAME"))
(def HIGHEST_SEVERITY-var (variable-index "HIGHEST_SEVERITY"))
```

The numbers of the variables the engine uses on every rule, so it needn't look them up.

```scheme
> (list TX-var RULE-var MATCHED_VARS-var MATCHED_VAR-var MATCHED_VAR_NAME-var HIGHEST_SEVERITY-var)
(66 67 54 7 8 36)
```
