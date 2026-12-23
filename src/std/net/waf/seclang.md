# Reading SecLang

`:std/net/waf/seclang` reads SecLang, the rule language of ModSecurity and the OWASP Coraza web
application firewall, into data: a list of directives, in their order, each with the file and line
it came from. It reads the text as Coraza v3.8.1 does, so a rule set such as the OWASP Core Rule Set
reads as it does in Coraza. It decides nothing about what a rule means: that is the work of
[`:std/net/waf/rule`](rule.md), which compiles the directives into a firewall.

This module is one of the internals of [`:std/net/waf`](../waf.md), which reads rule files itself.
Import it to work on rule sets as data: a tool that lists, checks or rewrites a rule set, or a test
that builds rules from text.

```scheme
(import :std/net/waf/seclang)
```

## Overview

```scheme
(def conf "SecRuleEngine On
SecRule ARGS:id \"!@rx ^\\d+$\" \\
    \"id:100,phase:2,deny,status:403,msg:'Not a number'\"
SecMarker END")

> (def ds (read-seclang conf source: "example.conf"))
> (map directive-line ds)
(1 2 4)
> (secsetting-arguments (car ds))
("On")
> (def r (cadr ds))
> (secvariable-key (car (secrule-variables r)))
"id"
> (secoperator-name (secrule-operator r))
"rx"
> (secoperator-argument (secrule-operator r))
"^\\d+$"
> (secoperator-negated? (secrule-operator r))
#t
> (secrule-actions r)
(("id" . "100") ("phase" . "2") ("deny" . #f) ("status" . "403") ("msg" . "Not a number"))
> (secmarker-name (caddr ds))
"END"
```

[`read-seclang`](#read-seclang) reads a string, and [`read-seclang-file`](#read-seclang-file) a
file with the files it includes. Each directive becomes a structure:

| Directive | Structure |
|---|---|
| `SecRule` | [`secrule`](#secrule): variables, an operator, actions |
| `SecAction` | [`secaction`](#secaction): actions alone |
| `SecDefaultAction` | [`secdefault`](#secdefault): actions |
| `SecMarker` | [`secmarker`](#secmarker): a name |
| `SecRuleUpdateTargetById` | [`secupdate`](#secupdate): rule ids, variables, a replacement |
| any other Coraza directive | [`secsetting`](#secsetting): its name and its arguments, as strings |

Directive names are read in any case (`secrule`, `SECRULE`). A `secsetting` keeps its name as it
was written, so compare it with `string-ci=?`.

Every directive of Coraza v3.8.1 reads, but not every one is supported:

- `SecRuleUpdateTargetByTag`, `SecRuleUpdateActionById`, `SecDataset` and `SecRemoteRules` are
  refused, with an error that says so.
- The other settings (`SecRuleEngine`, `SecRequestBodyLimit`, `SecRuleRemoveById`, the audit log's,
  `SecCookieFormat`…) are each a `secsetting`, whether anything acts on them or not. The compiler
  and `:std/net/waf` act on the ones they implement (`SecRuleEngine`, `SecRequestBodyAccess`,
  `SecArgumentsLimit`, `SecRuleRemoveById`, `…ByTag` and `…ByMsg`, `SecResponseBodyMimeType`,
  `SecResponseBodyMimeTypesClear`…); some others only
  Coraza's logging or its server reads, and some Coraza itself accepts and ignores
  (`SecArgumentSeparator`, `SecRuleScript`).
- A name that isn't a Coraza directive is refused: `unknown directive`, with its name.

So a misspelt directive fails where it is written, not later.

Every structure has the directive's `source` (the name given to `read-seclang`, or the file's path)
and its `line`; [`directive-source`](#directive-source) and [`directive-line`](#directive-line) read
them from any of the six.

A chain is not nested: the rule after one with the `chain` action is the next directive in the
list, and the compiler joins them.

### Lines

The text is read in logical lines:

- A line that ends in `\` goes on with the next one. The `\` is dropped and nothing else: the next
  line's leading spaces stay, inside a quoted argument too. The directive's line is its first.
- A line whose first character other than a space is `#` is a comment. A `#` later in a line is not
  a comment: it is part of an argument.
- Blank lines are left out, and a `\r` before a newline is dropped.

```scheme
> (def text "# rules\n\nSecAction \\\n  \"id:1,\\\n  pass\"\nSecMarker A")
> (map directive-line (read-seclang text))
(3 6)
> (secaction-actions (car (read-seclang text)))
(("id" . "1") ("pass" . #f))
```

A line's words are separated by spaces. A word in double quotes may hold spaces, and `\"` in it is
a quote; any other backslash is kept as it is, so a pattern's `\d` reaches the operator unchanged.

### Variables

A rule's first argument is its variables, joined by `|`. Each is a
[`secvariable`](#secvariable): a name, upper-cased, and a key:

| Written | Name | Key | Other |
|---|---|---|---|
| `ARGS` | `"ARGS"` | `#f` | |
| `ARGS:id` | `"ARGS"` | `"id"` | |
| `ARGS:'a\|b'` | `"ARGS"` | `"a\|b"` | a `\|` in quotes doesn't split |
| `ARGS:/^id_/` | `"ARGS"` | `(regex: "^id_")` | a regular expression |
| `!ARGS:id` | `"ARGS"` | `"id"` | `exclude?` is `#t` |
| `&ARGS` | `"ARGS"` | `#f` | `count?` is `#t` |
| `XML:/order/id` | `"XML"` | `"/order/id"` | an XPath, never a regular expression |

```scheme
(def (variables text)
  (map (lambda (v)
         (list (secvariable-name v) (secvariable-key v)
               (secvariable-exclude? v) (secvariable-count? v)))
       (secrule-variables (car (read-seclang text)))))

> (variables "SecRule args:id|!ARGS:safe|&REQUEST_HEADERS:Host \"@gt 0\"")
(("ARGS" "id" #f #f) ("ARGS" "safe" #t #f) ("REQUEST_HEADERS" "Host" #f #t))
> (variables "SecRule REQUEST_COOKIES:/^sess_[a|b]/|ARGS:'a|b'|XML:/order/id \"@gt 0\"")
(("REQUEST_COOKIES" (regex: "^sess_[a|b]") #f #f) ("ARGS" "a|b" #f #f) ("XML" "/order/id" #f #f))
```

Only the name is upper-cased: the key keeps the case it was written in, and the collection it is
looked up in decides whether case matters. A `|` inside a regular expression doesn't split it, and
in a regular expression `\` escapes the character after it (`\/` is a slash, not its end).

### Operators

A rule's second argument is its operator, a [`secoperator`](#secoperator): `@name` and its
argument, everything after the first space. A `!` before the `@`, with or without a space after
it, negates it. An argument with no `@` is a regular expression, `@rx`:

```scheme
(def (operator text)
  (let (op (secrule-operator (car (read-seclang text))))
    (list (secoperator-name op) (secoperator-argument op) (secoperator-negated? op))))

> (operator "SecRule ARGS \"@pm select union\"")
("pm" "select union" #f)
> (operator "SecRule ARGS \"! @streq admin\"")
("streq" "admin" #t)
> (operator "SecRule ARGS \"attack\"")
("rx" "attack" #f)
> (operator "SecRule ARGS \"@unconditionalMatch\"")
("unconditionalMatch" "" #f)
> (operator "SecRule ARGS \"@rx say \\\"hi\\\"\"")
("rx" "say \"hi\"" #f)
```

The name is kept as written, without the `@`; the argument is not expanded or compiled here.

### Actions

The actions of `SecRule`, `SecAction` and `SecDefaultAction` are a list of pairs, `(name . value)`,
in the order they were written: the value is a string, or `#f` for an action without one (`deny`,
`log`). An action may appear more than once (`t:none,t:lowercase`), so read the list, not just its
first match.

Actions are separated by commas. A value in single quotes may hold commas, and `\'` in it is a
quote; the quotes are taken off. Spaces around a name and its value are dropped. A `\` keeps the
character after it from ending a value or a quote, but stays in the value.

```scheme
(def (actions text) (secrule-actions (car (read-seclang text))))

> (actions "SecRule ARGS \"@rx x\" \"id:1,t:none,t:lowercase,msg:'it\\'s, here',tag:'a,b',log\"")
(("id" . "1") ("t" . "none") ("t" . "lowercase") ("msg" . "it's, here") ("tag" . "a,b") ("log" . #f))
> (actions "SecRule ARGS \"@rx x\"")
()
> (secaction-actions (car (read-seclang "SecAction id:900,pass,nolog")))
(("id" . "900") ("pass" . #f) ("nolog" . #f))
```

A `SecRule` with no actions has the empty list. The values are text: `"100"` is a string, and
macros such as `%{MATCHED_VAR}` in a `msg` are left for the compiler.

### Includes

`Include path` reads another file's directives in its place. [`read-seclang`](#read-seclang) has no
files: it calls its `include:` procedure with the path, the source and the line of the `Include`,
and takes the list of directives it returns. Without one, an `Include` is refused.

```scheme
> (map directive-source
       (read-seclang "Include crs-setup.conf\nSecMarker END"
                     include: (lambda (name source line)
                                (read-seclang "SecAction \"id:900000,pass,nolog\""
                                              source: name))))
("crs-setup.conf" "seclang")
```

[`read-seclang-file`](#read-seclang-file) reads the files themselves, each path relative to the
directory of the file that names it. The last part of a path may hold a `*`, as Coraza allows
(`rules/*.conf`): the files whose names match are read in the order of their names, and a pattern
that matches nothing reads nothing.

### Errors

A text that can't be read raises an `IOError` whose message starts with the source and the line:
a directive that isn't Coraza's, or that Coraza has and this firewall doesn't support, an argument a
directive needs and doesn't have, a double quote or an action's single quote not closed, an empty
variable, an `Include` with nowhere to read it from.

```scheme
> (read-seclang "SecRule ARGS" source: "my.conf")
*** ERROR IN read-seclang [IOError]: my.conf:1: SecRule needs more arguments
> (read-seclang "SecRule ARGS \"@rx a\" \"id:1,msg:'oops\"" source: "my.conf")
*** ERROR IN read-seclang [IOError]: my.conf:1: a closing quote in the actions
--- irritants: "id:1,msg:'oops"
> (read-seclang "Include crs-setup.conf")
*** ERROR IN read-seclang [IOError]: seclang:1: an Include with nowhere to read it from
> (read-seclang "SecRuleEngin On" source: "my.conf")
*** ERROR IN read-seclang [IOError]: my.conf:1: unknown directive SecRuleEngin
> (read-seclang "SecRuleUpdateTargetByTag attack-sqli !ARGS:q" source: "my.conf")
*** ERROR IN read-seclang [IOError]: my.conf:1: SecRuleUpdateTargetByTag is not supported
```

Nothing else is checked here: an unknown action, a bad regular expression, a rule without an `id`
all read, and are the compiler's to refuse. `:std/net/waf/rule`'s `compile-waf` raises an `IOError`
of the same form, `source:line: …`, for a rule or directive that doesn't compile, so a rule set's
errors point at their lines either way.

## Exports

| Binding | Description |
| --- | --- |
| [`directive-line`](#directive-line) | The line a directive starts on. |
| [`directive-source`](#directive-source) | The source a directive came from. |
| [`read-seclang`](#read-seclang) | The directives of a string. |
| [`read-seclang-file`](#read-seclang-file) | The directives of a file and the files it includes. |
| [`secaction`](#secaction) | A `SecAction`. |
| [`secdefault`](#secdefault) | A `SecDefaultAction`. |
| [`secmarker`](#secmarker) | A `SecMarker`. |
| [`secoperator`](#secoperator) | A rule's operator. |
| [`secrule`](#secrule) | A `SecRule`. |
| [`secsetting`](#secsetting) | Any other directive. |
| [`secupdate`](#secupdate) | A `SecRuleUpdateTargetById`. |
| [`secvariable`](#secvariable) | One of a rule's variables. |

Each structure is exported with its constructor `make-…`, its predicate `…?`, its accessors and
their setters.

## Reference

### Types and templates

#### secaction

```scheme def
(defstruct secaction (actions source line) final: #t)
```

A `SecAction`: a rule with no variables, which always matches. `secaction-actions` is its list of
actions, `(name . value)` pairs (see [Actions](#actions)).

#### secdefault

```scheme def
(defstruct secdefault (actions source line) final: #t)
```

A `SecDefaultAction`: the actions each later rule of its phase starts from. `secdefault-actions` is
the list, as for a rule.

```scheme
> (secdefault-actions (car (read-seclang "SecDefaultAction \"phase:2,log,auditlog,pass\"")))
(("phase" . "2") ("log" . #f) ("auditlog" . #f) ("pass" . #f))
```

#### secmarker

```scheme def
(defstruct secmarker (name source line) final: #t)
```

A `SecMarker`: a place in the rules that `skipAfter` goes to. `secmarker-name` is its name, the
directive's first argument, as written.

#### secoperator

```scheme def
(defstruct secoperator (name argument negated?) final: #t)
```

A rule's operator (see [Operators](#operators)):

```scheme
(secoperator-name op)      ; => the name without its @, as written: "rx", "pm", "detectSQLi"
(secoperator-argument op)  ; => its argument, a string, "" for none
(secoperator-negated? op)  ; => #t for !@name
```

#### secrule

```scheme def
(defstruct secrule (variables operator actions source line) final: #t)
```

A `SecRule`:

```scheme
(secrule-variables r)  ; => its variables, a list of secvariable, in their order
(secrule-operator r)   ; => its operator, a secoperator
(secrule-actions r)    ; => its actions, a list of (name . value), possibly empty
```

#### secsetting

```scheme def
(defstruct secsetting (name arguments source line) final: #t)
```

Any other directive of Coraza's that is supported: `SecRuleEngine`, `SecRequestBodyLimit`,
`SecRuleRemoveById`, `SecComponentSignature`… (see [Overview](#overview)). `secsetting-name` is its
name as written, and `secsetting-arguments` its words, strings with their quotes taken off. The
arguments are not checked here, but by whatever reads the setting: `compile-waf` refuses a
`SecRuleEngine` other than `On`, `Off` or `DetectionOnly`, for one.

```scheme
> (map secsetting-name (read-seclang "secruleengine On\nSecRequestBodyLimit 13107200"))
("secruleengine" "SecRequestBodyLimit")
> (secsetting-arguments (car (read-seclang "SecComponentSignature \"OWASP_CRS/4.0\" x")))
("OWASP_CRS/4.0" "x")
```

#### secupdate

```scheme def
(defstruct secupdate (ids variables replacement source line) final: #t)
```

A `SecRuleUpdateTargetById`: variables added to the rules already read, or taken from them with
`!`. `secupdate-ids` is the first argument as written, a string (an id, a range `942100-942199`, or
several), `secupdate-variables` the variables, read as a rule's, and `secupdate-replacement` the
third argument, a string, or `#f` when there is none.

```scheme
(def u (car (read-seclang "SecRuleUpdateTargetById 942100 !ARGS:password")))

> (secupdate-ids u)
"942100"
> (map secvariable-exclude? (secupdate-variables u))
(#t)
> (secupdate-replacement u)
#f
```

#### secvariable

```scheme def
(defstruct secvariable (name key exclude? count?) final: #t)
```

One of a rule's variables (see [Variables](#variables)):

```scheme
(secvariable-name v)      ; => its name, upper-cased: "ARGS", "REQUEST_HEADERS"
(secvariable-key v)       ; => #f, a string, or (regex: pattern) for NAME:/pattern/
(secvariable-exclude? v)  ; => #t for !NAME:key, a key left out of the rule
(secvariable-count? v)    ; => #t for &NAME, the number of values rather than the values
```

### Procedures

#### directive-line

```scheme def
(def (directive-line d)
  => (:- :fixnum))
```

Return the line that the directive `d` starts on, counted from 1. `d` must be one of the six
structures; anything else raises.

#### directive-source

```scheme def
(def (directive-source d)
  => (:- :string))
```

Return where the directive `d` came from: the `source:` given to [`read-seclang`](#read-seclang),
or the full path of the file that [`read-seclang-file`](#read-seclang-file) read it from. `d` must
be one of the six structures; anything else raises.

#### read-seclang

```scheme def
(def (read-seclang (text : :string)
                   source: (source "seclang")
                   include: (include #f))
  => (:- :list))
```

Return the directives of `text`, in their order (see the [Overview](#overview)).

- `source:` names the text in each directive and in error messages, `"seclang"` by default.
- `include:` is called as `(include path source line)` for each `Include`, and returns the list of
  directives to put in its place. It may call `read-seclang` again, with the included text's own
  `source:`. Without it, an `Include` raises.

A text that can't be read raises an `IOError` (see [Errors](#errors)).

#### read-seclang-file

```scheme def
(def (read-seclang-file (path : :string) include: (include #f))
  => (:- :list))
```

Return the directives of the file at `path`, with those of the files it includes in their place
(see [Includes](#includes)). Each directive's source is the full path of its file.

`include:` takes over for the paths it knows: it is called as `(include path source line)` with
the path as the `Include` wrote it, and returns a list of directives for it, or `#f` to read the
file. It lets a program give some files from memory, or leave one out (by returning `[]`).

Given `main.conf` holding a directive and then `Include rules/*.conf`, and two files in `rules/`, which
the example writes:

```scheme
(def (write-file path text) (call-with-output-file path (lambda (port) (display text port) (newline port))))
(unless (file-exists? "rules") (create-directory "rules"))
(write-file "main.conf" "SecRuleEngine On\nInclude rules/*.conf")
(write-file "rules/10-setup.conf" "SecRequestBodyAccess On")
(write-file "rules/20-attacks.conf" "SecRule ARGS \"@detectSQLi\" \"id:1002,phase:2,deny\"")

> (map path-strip-directory (map directive-source (read-seclang-file "main.conf")))
("main.conf" "10-setup.conf" "20-attacks.conf")
> (map directive-line (read-seclang-file "main.conf"))
(1 1 1)
```

A file that can't be opened raises the error of `call-with-input-file`. As in Coraza, at most 100
`Include`s are read, in all: one more raises an `IOError`, `more than 100 files included`, with the
source and line of that `Include`. A file that includes itself, directly or through others, fails
that way rather than reading on.
