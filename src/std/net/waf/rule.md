# The firewall's rules

`:std/net/waf/rule` compiles the directives of ModSecurity's rule language (SecLang) into a
firewall, and runs a phase of its rules over a transaction, as OWASP Coraza v3.8.1 does. It is
the core of the web application firewall [`:std/net/waf`](../waf.md), which loads a
configuration with it and calls it at each step of a request. This module is the engine's
internals: most programs import only `:std/net/waf`. Import this one to read what a rule is when
the firewall's `log:` procedure is given one, to look a rule up by its id, or to build and run a
firewall from directives without `:std/net/waf`'s request steps (as its tests do).

```scheme
(import :std/net/waf/rule)
```

## Overview

```scheme
(import :std/net/waf :std/net/waf/seclang :std/net/waf/rule)

(def w (compile-waf (read-seclang "SecRuleEngine On
SecRule ARGS \"@rx (?i)<script\" \"id:100,phase:1,deny,status:403,msg:'script in %{MATCHED_VAR_NAME}',severity:CRITICAL,tag:xss,t:urlDecodeUni,t:lowercase,log\"
")))
(def tx (waf-transaction w "doc-1"))
(process-connection! tx "192.0.2.7" 40000 "192.0.2.1" 80)
(process-uri! tx "/search?q=%3CScRiPt%3Ealert(1)" "GET" "HTTP/1.1")
(evaluate-phase! tx 1)

> (transaction-interruption tx)
#<interruption #6 rule-id: 100 action: "deny" status: 403 data: "">
> (def md (car (cdar (transaction-matched tx))))
> (list (match-data-variable md) (match-data-key md) (match-data-value md) (match-data-message md))
("ARGS" "q" "<script>alert(1)" "script in ARGS:q")
> (severity-name (rule-severity (waf-rule w 100)))
"critical"
```

[`read-seclang`](seclang.md#read-seclang) reads the text into directives, and [`compile-waf`](#compile-waf)
compiles them into a [`waf`](#waf): every rule with its variables, operator
([`:std/net/waf/operator`](operator.md)), transformations
([`:std/net/waf/transform`](transform.md)) and actions, sorted into the five phases.
[`evaluate-phase!`](#evaluate-phase) runs one phase's rules over a transaction, whose variables
the request steps of `:std/net/waf` have filled; `process-request-headers!` and the others call
it for you. A firewall doesn't change once compiled, and any number of transactions may run
under it at once, each in one thread.

### Directives

`compile-waf` takes the directives in order, as Coraza does, so a directive that changes rules
changes only the rules before it.

| Directive | What `compile-waf` does |
| --- | --- |
| `SecRule VARIABLES OPERATOR ACTIONS` | A rule. |
| `SecAction ACTIONS` | A rule with no variables and no operator, which always matches. |
| `SecMarker NAME` | A marker, the place a `skipAfter:NAME` goes to. |
| `SecDefaultAction ACTIONS` | The actions each later rule of its phase starts from (its `phase:` is required; see below). |
| `SecRuleUpdateTargetById IDS VARIABLES` | Add the variables to the rules read so far with those ids (numbers and `low-high` ranges); a `!VAR:key` excludes a key from the rules' variable of that name. |
| `SecRuleRemoveById IDS` | Take out the rules read so far with those ids: numbers and `low-high` ranges, several on a line. |
| `SecRuleRemoveByTag TAG` | Take out the rules read so far that have the tag (`tag:`), exactly. |
| `SecRuleRemoveByMsg MSG` | Take out the rules read so far whose `msg:` is exactly the text, as it was written, macros and all (`%{TX.0}`). |
| `SecResponseBodyMimeTypesClear` | Forget the `SecResponseBodyMimeType` setting. |
| any other | A setting: its arguments, kept under its name in lower case (`waf-settings`). |

The settings are for whoever runs the firewall: `:std/net/waf` reads `SecRuleEngine`,
`SecRequestBodyAccess`, `SecResponseBodyAccess`, `SecArgumentsLimit`,
`SecRequestBodyJsonDepthLimit` and `SecResponseBodyMimeType`, and leaves the rest (the audit
log's, the body limits) to its caller. `compile-waf` checks the switches it can: `SecRuleEngine`
must be `On`, `Off` or `DetectionOnly`, and `SecRequestBodyAccess` and `SecResponseBodyAccess`
`On` or `Off`. A directive given twice keeps its last arguments. `read-seclang` refuses the directives the
engine can't honour (`SecRuleUpdateTargetByTag`, `SecRuleUpdateActionById`, `SecDataset`,
`SecRemoteRules`) and those it doesn't know.

A rule's phase is its `phase:` action, 2 when it has none. `phase:request` is phase 2, as in
ModSecurity, not 1; `response` is 4 and `logging` 5. A `SecDefaultAction` for phase 2 is there
from the start, `log,auditlog,pass`. A rule takes its phase's default actions first, then its
own; its own disruptive action wins, except `block`, which means the default's disruptive action.

### Actions

The actions that `compile-waf` knows, in any case:

| Action | What it does |
| --- | --- |
| `id:n` | The rule's number; a rule in a chain after the first has none (0). |
| `phase:n` | Its phase, 1 to 5, or `request`, `response`, `logging`. |
| `msg:text`, `logdata:text` | Its message and data, with macros (`%{MATCHED_VAR}`), expanded when it matches. |
| `severity:s` | 0 to 7, or a name: `emergency`, `alert`, `critical`, `error`, `warning`, `notice`, `info`, `debug`. |
| `tag:text`, `rev:`, `ver:`, `maturity:n`, `accuracy:n` | Metadata, kept on the rule. |
| `t:name` | A transformation, after the ones before; `t:none` removes those before it. |
| `capture` | `@rx`, `@pm` and `@detectSQLi` write what they found into `TX:0` to `TX:9`. |
| `multiMatch` | Test the value, then the result of each transformation that changed it. |
| `chain` | The next rule is part of this one: all must match. |
| `log`, `nolog`, `auditlog`, `noauditlog` | Whether a match is given to the firewall's `log:` procedure, and whether it asks for the audit log. |
| `setvar:tx.name=value` | Set, add to (`=+n`), take from (`=-n`) or delete (`!tx.name`) a variable, with macros. |
| `ctl:name=value` | Change the transaction from this point (see below). |
| `skip:n` | Skip the next `n` rules of the phase; a count left at the end of the phase is dropped. |
| `skipAfter:NAME` | Skip to the `SecMarker` called `NAME`. |
| `deny` | Stop the transaction with the rule's `status:`, 403 by default. |
| `drop` | Stop it, for the caller to close the connection; the status is the rule's, else 0. |
| `redirect:url` | Stop it with a redirect: 302, or the rule's `status:` when it is 301, 302, 303 or 307. |
| `allow`, `allow:phase`, `allow:request` | Skip every later rule; those of this phase only; those of phases 1 and 2. |
| `pass` | Carry on. |
| `block` | The default action's disruptive action. |
| `status:n` | The status for `deny`, `drop` and `redirect`. |

`setenv`, `initcol`, `expirevar`, `exec`, `setuid`, `setsid`, `deprecatevar`,
`sanitiseMatched`, `append` and `prepend` are accepted and do nothing; any other action is
refused.

The disruptive actions (`deny`, `drop`, `redirect`) stop the transaction only when the rule
engine is `On`. When it is `DetectionOnly`, every rule still runs, and the first interruption is
kept as the transaction's `detected` instead; `allow` then does nothing.

`ctl:` knows `ruleRemoveById=id` (or `low-high`), `ruleRemoveByTag=tag`, `ruleRemoveByMsg=msg`,
`ruleRemoveTargetById=id;VAR:key`, `ruleRemoveTargetByTag=tag;VAR:key`,
`ruleRemoveTargetByMsg=msg;VAR:key` (the key may be `/regex/`, or left out for every key),
`ruleEngine=On|Off|DetectionOnly`, `requestBodyProcessor=…` and `responseBodyProcessor=…` (before
their body is read), `requestBodyAccess=On|Off`, `responseBodyAccess=On|Off` and
`forceRequestBodyVariable=On|Off`. `auditEngine`, `auditLogParts`, `requestBodyLimit`,
`responseBodyLimit`, `forceResponseBodyVariable`, `hashEngine`, `hashEnforcement` and
`debugLogLevel` are accepted and do nothing. These change the one transaction, not the firewall.

### How a phase runs

[`evaluate-phase!`](#evaluate-phase) takes the phase's rules in their order. It passes over a
rule that a `ctl:ruleRemove…` took out, the rules a `skip:` or `skipAfter:` asked to skip, and
stops at an `allow`, or at an interruption in any phase but 5. For each other rule, it takes each
value of each variable (less its exclusions), applies the transformations, and calls the
operator. A value that matches (or that doesn't, with `!@`) runs the rule's non-disruptive
actions (`setvar:` and `ctl:`) at once, sets `MATCHED_VAR`, `MATCHED_VAR_NAME` and
`MATCHED_VARS`, and makes a [`match-data`](#match-data).

When a rule has matched, and its chain after it has too, its flow and disruptive actions run,
the transaction's `HIGHEST_SEVERITY` takes its severity if lower, and the rule and its matches
are added to `transaction-matched` (newest first); then a rule with `log` is given to the
firewall's `log:` procedure. A chain's later rules see the variables the earlier ones matched.

```scheme
(def w2 (compile-waf (read-seclang "SecRuleEngine On
SecRule ARGS:a \"@streq 1\" \"id:2,phase:1,pass,nolog,chain\"
  SecRule ARGS:b \"@streq 2\" \"chain\"
    SecRule ARGS:c \"@streq 3\" \"setvar:tx.abc=1\"
SecRule ARGS|!ARGS:token \"@contains x\" \"id:3,phase:1,pass,log\"
SecRuleUpdateTargetById 3 \"!ARGS:safe\"
")))
(def tx2 (waf-transaction w2 "doc-2"))
(process-uri! tx2 "/?a=1&b=2&c=3&token=x&safe=x&q=x" "GET" "HTTP/1.1")
(evaluate-phase! tx2 1)

> (reverse (map (lambda (m) (cons (rule-id (car m))
                                  (map (lambda (d) (list (match-data-key d) (match-data-chain-level d)))
                                       (cdr m))))
                (transaction-matched tx2)))
((2 ("a" 0) ("b" 1) ("c" 2)) (3 ("q" 0)))
```

Transformed values are kept for the rest of the phase, by the value and the transformations
applied so far, so rules that share their first transformations (as most of the Core Rule
Set's do) work them out once. `TX`'s values, which change as rules run, are never kept.

## Exports

| Binding | Description |
| --- | --- |
| [`match-data`](#match-data) | One value a rule matched; `match-data-variable`, `match-data-key`, `match-data-value`, `match-data-message`, … |
| [`rule`](#rule) | A compiled rule; `rule-id`, `rule-phase`, `rule-msg`, `rule-tags`, `rule-severity`, … |
| [`rule-variable`](#rule-variable) | A variable of a rule; `rule-variable-name`, `rule-variable-key`, … |
| [`waf`](#waf) | A compiled firewall; `waf-rules`, `waf-settings`, `waf-log`, … |
| [`compile-waf`](#compile-waf) | The firewall of SecLang's directives. |
| [`evaluate-phase!`](#evaluate-phase) | Run a phase's rules over a transaction. |
| [`severity-name`](#severity-name) | The name of a severity, 0 to 7. |
| [`waf-rule`](#waf-rule) | The rule of an id. |

## Reference

### Types and templates

Each of these is exported with `struct-out`: its constructor, predicate, accessors and setters.
Make a `waf` with [`compile-waf`](#compile-waf) only, and change none of them: the engine relies
on what it compiled.

#### match-data

```scheme def
(defstruct match-data
  ((variable    :- :string)
   (key         :- :string)
   (value       :- :string)
   (chain-level :- :fixnum)
   (message     :- :t)
   (data        :- :t))
  final: #t)
```

One value that matched: the variable's name (`"ARGS"`; `"UNKNOWN"` for a `SecAction`), the key
in its original case (`"q"`, `"User-Agent"`, or `""`), the value after the transformations, and
the place of the rule in its chain, 0 for the first. `message` and `data` are the rule's `msg:`
and `logdata:` expanded when it matched, as octet strings, or `#f` when it has none. For a chain,
they are those of the first rule, on its first match.

#### rule

```scheme def
(defstruct rule
  ((id           :- :fixnum)
   (parent-id    :- :fixnum)
   (phase        :- :fixnum)
   (secmark      :- :t)         ; a marker's name, or #f
   (variables    :- :list)      ; rule-variables
   (operator     :- :t)         ; (lambda (tx value)), or #f for an action or a marker
   (negated?     :- :boolean)
   (transforms   :- :list)      ; the transformation procedures, in order
   (prefix-ids   :- :list)      ; the cache's number for each prefix of the transformations
   (msg          :- :t)         ; a macro, or #f
   (logdata      :- :t)         ; a macro, or #f
   (severity     :- :t)         ; 0 to 7, or #f
   (tags         :- :list)
   (rev          :- :string)
   (ver          :- :string)
   (maturity     :- :fixnum)
   (accuracy     :- :fixnum)
   (status       :- :t)         ; for deny and redirect, or #f
   (capture?     :- :boolean)
   (multi-match? :- :boolean)
   (log?         :- :boolean)
   (audit?       :- :boolean)
   (has-chain?   :- :boolean)
   (actions      :- :list)      ; nondisruptive: (lambda (tx rule))s, in order
   (flow         :- :list)      ; flow and disruptive: (lambda (tx rule))s, in order
   (disruptive   :- :t)         ; the disruptive action's name, or #f
   (chain        :- :t)         ; the next rule of the chain, or #f
   (source       :- :t)
   (line         :- :t)
   (id-text      :- :t))        ; RULE:id, once evaluated
  final: #t)
```

A compiled `SecRule`, `SecAction` or `SecMarker`. The accessors a log procedure needs:

```scheme
(rule-id r)          ; => its id; 0 for a chain's later rule, whose rule-parent-id is the first's
(rule-phase r)       ; => 1 to 5; 0 for a marker and a chain's later rule
(rule-msg r)         ; => its msg: as a compiled macro (a string, or a list of strings and
                     ;    macro-refs), or #f; match-data-message has it expanded
(rule-tags r)        ; => its tags, strings, in order
(rule-severity r)    ; => 0 to 7, or #f; see severity-name
(rule-disruptive r)  ; => "deny", "drop", "redirect", "allow", "pass", "block", or #f
(rule-status r)      ; => its status: action, or #f
(rule-chain r)       ; => the next rule of its chain, or #f
(rule-source r)      ; => the file it was read from (read-seclang's source:)
(rule-line r)        ; => its line there
```

```scheme
> (def r (waf-rule w 100))
> (list (rule-phase r) (rule-severity r) (rule-tags r) (rule-disruptive r) (rule-status r))
(1 2 ("xss") "deny" 403)
> (rule-msg r)
("script in " #<macro-ref #7 variable: 8 key: "" text: "MATCHED_VAR_NAME">)
```

#### rule-variable

```scheme def
(defstruct rule-variable
  ((index      :- :fixnum)
   (name       :- :string)
   (key        :- :string)
   (key-rx     :- :t)
   (exceptions :- :list)
   (count?     :- :boolean))
  final: #t)
```

One of a rule's variables: its number and name (`ARGS`), its key, or `""` for all of them, a
compiled regular expression when the key was `/regex/`, the keys excluded (`(key . regex)`
pairs), and `count?` for `&VAR`. Keys are kept in lower case, but for those of `ARGS`, `ARGS_GET`,
`ARGS_POST` and their `_NAMES`, whose case counts as in Coraza. A key's regular expression is put
in lower case too, escapes and all, as Coraza does (so `\S` becomes `\s`).

```scheme
> (map (lambda (v) (list (rule-variable-name v) (rule-variable-key v) (rule-variable-exceptions v)))
       (rule-variables (waf-rule w2 3)))
(("ARGS" "" (("token" . #f) ("safe" . #f))))
```

#### waf

```scheme def
(defstruct waf
  ((rules      :- :list)        ; every top-level rule and marker, in order
   (phases     :- :vector)      ; the rules each phase runs (its own and phase 0's), by phase
   (by-id      :- :t)           ; id -> rule
   (settings   :- :t)           ; directive name, lowered -> its arguments
   (prefix-ids :- :t)           ; "t1+t2..." -> a number, for the transformation cache
   (log        :- :t))          ; #f, or (lambda (tx rule matches)) for each rule that logs
  final: #t)
```

A compiled firewall. `waf-rules` lists its top-level rules and markers, in order (a chain's later
rules hang from the first's `rule-chain`); `waf-settings` is a hash table of its other
directives, by their names in lower case, each to its list of arguments; `waf-log` is the `log:`
procedure it was compiled with.

### Procedures

#### compile-waf

```scheme def
(def (compile-waf (directives : :list) log: (log #f))
  => waf)
```

Return the firewall of `directives`, as [`read-seclang`](seclang.md#read-seclang) and `read-seclang-file`
return them; see [Directives](#directives) and [Actions](#actions). `log:` is `#f`, or a
procedure called as `(log tx rule matches)` each time a rule with `log` matches, `matches` being
its [`match-data`](#match-data) list; it runs inside the phase, so it should be quick.

A directive that doesn't compile raises an `IOError` from `compile-waf` that says where the
directive is: its message starts with the directive's source and line (`read-seclang`'s
`source:`, `"seclang"` by default), and its irritants say what was expected and what was given.
That is so for an action, variable, transformation, `ctl:` or operator that the engine doesn't
know, an argument it can't read (a phase, a severity, an id, an `@rx` pattern), and a setting
with a value it refuses:

```scheme
> (compile-waf (read-seclang "SecRule ARGS \"@rx a\" \"id:1,phase:1,frobnicate\""))
*** ERROR IN compile-waf [IOError]: seclang:1: contract violation
--- irritants: compile-waf expectation: "a known action" "frobnicate"
> (compile-waf (read-seclang "SecRule NONESUCH \"@rx a\" \"id:1,phase:1\""))
*** ERROR IN compile-waf [IOError]: seclang:1: contract violation
--- irritants: compile-waf expectation: "a known variable" "NONESUCH"
> (compile-waf (read-seclang "SecRule ARGS \"@rx a\" \"id:1,phase:7\""))
*** ERROR IN compile-waf [IOError]: seclang:1: contract violation
--- irritants: compile-waf expectation: "a phase" "7"
> (compile-waf (read-seclang "SecRuleEngine Maybe"))
*** ERROR IN compile-waf [IOError]: seclang:1: contract violation
--- irritants: compile-waf expectation: "On, Off or DetectionOnly" "Maybe"
```

A `log` procedure that writes each match:

```scheme
(def w3 (compile-waf (read-seclang "SecRuleEngine DetectionOnly
SecRule ARGS:id \"!@rx ^\\d+$\" \"id:10,phase:1,deny,log,msg:'id is not a number'\"")
         log: (lambda (tx r ms)
                (display (list 'logged (rule-id r) (map match-data-value ms)))
                (newline))))
(def tx3 (waf-transaction w3 "doc-3"))
(process-uri! tx3 "/?id=12x" "GET" "HTTP/1.1")

> (process-request-headers! tx3)
(logged 10 (12x))
#f
> (interruption-rule-id (transaction-detected tx3))
10
```

#### evaluate-phase! {#evaluate-phase}

```scheme def
(def (evaluate-phase! (tx : transaction) (phase : :fixnum))
  => :void)
```

Run the rules of `phase`, 1 to 5, over the transaction `tx`, as [How a phase runs](#how-a-phase-runs)
says. The results are in the transaction: `transaction-interruption`, `transaction-detected`,
`transaction-matched` and its variables. It doesn't check the order of phases, nor whether the
rule engine is `Off`: `:std/net/waf`'s `process-…` procedures do, and are the way to run a
request; call this one only to run a phase again on purpose, or in tests.

#### severity-name

```scheme def
(def (severity-name (s : (Maybe :fixnum)))
  => (:- :string))
```

Return the name of the severity `s`, 0 to 7: `"emergency"`, `"alert"`, `"critical"`, `"error"`,
`"warning"`, `"notice"`, `"info"` or `"debug"`; `"unknown"` for `#f`.

```scheme
> (severity-name 2)
"critical"
> (severity-name #f)
"unknown"
```

#### waf-rule

```scheme def
(def (waf-rule (w : waf) (id : :fixnum))
  => (:- (Maybe rule)))
```

Return the rule of `w` whose id is `id`, or `#f`. A rule that a `SecRuleRemove…` took out is no
longer there.

```scheme
> (rule-id (waf-rule w 100))
100
> (waf-rule w 999)
#f
```
