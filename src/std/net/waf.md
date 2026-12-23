# A web application firewall

`:std/net/waf` reads ModSecurity's rule language, SecLang, and runs the rules over HTTP requests and
responses as [OWASP Coraza](https://coraza.io) v3.8.1 runs them. Its purpose is the
[OWASP Core Rule Set](https://coreruleset.org) (CRS): the rule set's own files, read as they are,
give the same matches, the same scores and the same refusals as they do in Coraza.

```scheme
(import :std/net/waf)
```

The module is the firewall alone: it doesn't read from sockets or answer requests. A server gives
it each request's parts as they arrive and is told whether to go on. Gerbil's HTTP server does that
with a handler; this page is for that handler's authors, and for anyone running rules over requests
of their own.

## Overview

A firewall is loaded once from its configuration, a SecLang file. Here the example writes its own,
`firewall.conf` in the current directory:

```scheme
(def rules #<<END
SecRuleEngine On
SecRequestBodyAccess On

SecRule REQUEST_HEADERS:User-Agent "@contains sqlmap" \
    "id:1001,phase:1,deny,status:403,log,msg:'A scanner'"
SecRule ARGS "@detectSQLi" \
    "id:1002,phase:2,deny,status:403,log,severity:CRITICAL,tag:'attack-sqli',\
     msg:'SQL injection',logdata:'%{MATCHED_VAR_NAME}: %{MATCHED_VAR}'"
END
)
(call-with-output-file "firewall.conf" (lambda (port) (display rules port)))
```

Each request then gets a *transaction*, fed the request's parts in order. Each phase answers `#f`
to go on, or the [interruption](#interruption) that stops the request:

```scheme
(def firewall
  (load-waf "firewall.conf"
            log: (lambda (tx rule matches) (displayln (error-log-line tx rule matches)))))

(def tx (waf-transaction firewall "r2"))      ; "r2": the request's id, for the log
(process-connection! tx "203.0.113.5" 51234 "192.0.2.1" 443)
(process-uri! tx "/search?q=1'+or+'1'='1" "GET" "HTTP/1.1")
(add-request-header! tx "Host" "example.com")
(add-request-header! tx "User-Agent" "curl/8")

> (process-request-headers! tx)                ; phase 1
#f
> (process-request-body! tx "")                ; phase 2
[client "203.0.113.5"] Coraza: Access denied (phase 2). SQL injection [file ".../firewall.conf"] [line "6"] [id "1002"] [rev ""] [msg "SQL injection"] [data "ARGS:q: 1' or '1'='1"] [severity "critical"] [ver ""] [maturity "0"] [accuracy "0"] [tag "attack-sqli"] [hostname "192.0.2.1"] [uri "/search?q=1'+or+'1'='1"] [unique_id "r2"]
#<interruption #6 rule-id: 1002 action: "deny" status: 403 data: "">
> (interruption-status (transaction-interruption tx))
403
```

The server answers 403 and doesn't pass the request on. A request the rules don't stop goes through
every phase: the response's headers (phase 3) and body (phase 4) can be checked too, and
[`process-logging!`](#process-logging) (phase 5) runs last, whatever happened.

### A transaction, step by step

The steps are Coraza's, in Coraza's order. Each is called once per transaction:

| Step | Gives the rules | Phase |
| --- | --- | --- |
| [`process-connection!`](#process-connection) | `REMOTE_ADDR`, `REMOTE_PORT`, `SERVER_ADDR`, `SERVER_PORT` | |
| [`process-uri!`](#process-uri) | `REQUEST_LINE`, `REQUEST_METHOD`, `REQUEST_URI`, `REQUEST_FILENAME`, `QUERY_STRING`, `ARGS_GET`, … | |
| [`add-request-header!`](#add-request-header), each header | `REQUEST_HEADERS`, `REQUEST_COOKIES`, the body processor | |
| [`set-server-name!`](#set-server-name) (optional) | `SERVER_NAME` | |
| [`process-request-headers!`](#process-request-headers) | | 1 |
| [`process-request-body!`](#process-request-body) | `REQUEST_BODY`, `ARGS_POST`, `FILES`, … | 2 |
| [`add-response-header!`](#add-response-header), each header | `RESPONSE_HEADERS`, `RESPONSE_CONTENT_TYPE` | |
| [`process-response-headers!`](#process-response-headers) | `RESPONSE_STATUS`, `RESPONSE_PROTOCOL` | 3 |
| [`process-response-body!`](#process-response-body) | `RESPONSE_BODY` | 4 |
| [`process-logging!`](#process-logging) | | 5 |

A phase runs its rules in the order of the configuration, with rules of phase 0 in none. A step
called again, or out of order, doesn't run its phase twice: it answers the interruption the
transaction already has, or `#f`. Once a transaction is interrupted, every later step answers that
interruption and runs nothing more, but [`process-logging!`](#process-logging), which runs phase 5
regardless.

The body steps take the whole body at once. Reading it, and limiting its size, is the server's job
(`SecRequestBodyLimit` is read by the server, not here). When `SecRequestBodyAccess` isn't `On`, or
the body is empty, phase 2 still runs, over the request's other variables.

### The engine's three modes

`SecRuleEngine` says what an interruption does:

- `On`: the first `deny`, `drop` or `redirect` that matches interrupts the transaction, and the
  steps answer it. `allow` interrupts nothing: it stops the rules, for the phase or the request,
  and the request goes on.
- `DetectionOnly`, the default: every rule runs and nothing is interrupted. The steps answer `#f`;
  the first interruption the rules would have made is kept in
  [`transaction-detected`](waf/transaction.md#transaction), for the log. This is the mode to try a rule
  set in.
- `Off`: no rule runs; the steps answer `#f`.

[`waf-engine`](#waf-engine) gives the mode as a symbol: `'on`, `'detection-only` or `'off`. A
transaction starts in the firewall's mode; a rule's `ctl:ruleEngine` may change it for that
transaction.

### What the firewall reads

`load-waf` reads the directives of Coraza's configurations:

- the rules: `SecRule`, `SecAction`, `SecDefaultAction` and `SecMarker`;
- the changes to rules read before them: `SecRuleUpdateTargetById` (adds variables or exceptions),
  and `SecRuleRemoveById` (ids and ranges, `942100 949000-949999`), `SecRuleRemoveByTag` and
  `SecRuleRemoveByMsg`, which take rules out;
- `Include`, relative to the file that has it, with a glob in its last part (`rules/*.conf`, read in
  name order);
- Coraza's other directives, kept as settings by name for whoever runs the firewall:
  [`waf-setting`](#waf-setting) gives them. The engine itself reads `SecRuleEngine`,
  `SecRequestBodyAccess`, `SecResponseBodyAccess`, `SecResponseBodyMimeType` (and its `…Clear`),
  `SecArgumentsLimit` and `SecRequestBodyJsonDepthLimit`; the server reads the body limits. Those
  Coraza itself ignores (`SecArgumentSeparator`, `SecCookieFormat`, `SecRuleScript`, …) do nothing
  here either.

A directive Coraza doesn't know is refused, and so are the four that change rules in ways this
engine doesn't: `SecRuleUpdateTargetByTag`, `SecRuleUpdateActionById`, `SecDataset` and
`SecRemoteRules`. A rule is never silently skipped.

The Core Rule Set's documented setup loads as it is:

```
Include /etc/waf/coraza.conf-recommended
Include /etc/waf/crs-setup.conf
Include /etc/waf/site.conf          # the site's own exceptions
Include /etc/waf/rules/*.conf
```

Likewise a variable, operator, transformation or action the engine doesn't know is an error when
the configuration is loaded, with its file and line. The operators, transformations and actions are listed on the pages of
[`:std/net/waf/operator`](waf/operator.md), [`:std/net/waf/transform`](waf/transform.md) and
[`:std/net/waf/rule`](waf/rule.md).

### How close to Coraza

The behaviour is Coraza v3.8.1's, down to its parsing: the URI is split as Go's `net/url` splits it
([`:std/net/waf/url`](waf/url.md)), bodies are read as Coraza's processors read them
([`:std/net/waf/body`](waf/body.md)), `@rx` uses [`:std/text/rx`](../text/rx.md), which reads
RE2's syntax as Go's regexp does, and `@detectSQLi` and `@detectXSS` are
[`:std/net/waf/libinjection`](waf/libinjection.md). A difference from Coraza on a rule set is a
bug.

Behind Gerbil's HTTP server, against the Core Rule Set v4.30.0's own regression tests (go-ftw
v2.3.0, 5,237 tests at paranoia level 4), it passes 5,215: every one of the 5,199 that Caddy with
Coraza v3.8.1 passes, and 16 that it fails. Several of the tests no firewall passes or fails alone:
they need the server to refuse or keep a malformed request as Go's server does.

What it doesn't have: the audit log (`SecAuditLog`; a matching rule's `auditlog` is noted in the
transaction, for whoever writes one), persistent collections (`IP`, `SESSION`), and Lua. The
actions that would need them (`initcol`, `expirevar`, `deprecatevar`, `exec`, `setenv`, …) are
accepted and do nothing.

### Text is octet strings

Everything given to a transaction is an *octet string*: a string whose characters are bytes, codes 0
to 255, as the request arrived. A server reading a request as bytes should pass them as they came,
not decode them as UTF-8 first: the rules look for byte sequences, overlong UTF-8 among them.
`:std/net/waf/transform` has `string->octets` and `octets->string` for strings of other
characters.

### The log

`load-waf`'s `log:` is called for each rule that matches and logs (`log`, or a disruptive action
without `nolog`), as `(log tx rule matches)`, while the phase runs. [`error-log-line`](#error-log-line)
makes Coraza's error log line from those three: the format tools such as go-ftw read. A `log:` of
`#f`, the default, logs nothing.

`transaction-matched` holds every rule that matched, logged or not, for a summary once the
transaction ends.

### Threads

A firewall, once loaded, is only read: any number of threads may run transactions under it at
once. A transaction belongs to one request and isn't safe to share between threads.

### Licence

The engine is translated from OWASP Coraza v3.8.1 (Apache License 2.0), with parts of Go's libraries
(BSD) and of tidwall/gjson (MIT). It is distributed under Gerbil's licences (LGPL or Apache 2.0) and
keeps their notices, as their licences ask: `waf/NOTICE` names each, with its licence
and copyright.

## Exports

| Binding | Description |
| --- | --- |
| [`load-waf`](#load-waf) | Load a firewall from its configuration file. |
| [`waf-transaction`](#waf-transaction) | A new transaction for one request. |
| [`process-connection!`](#process-connection) | Give the client's and the server's addresses. |
| [`process-uri!`](#process-uri) | Give the request line. |
| [`add-request-header!`](#add-request-header) | Give one request header. |
| [`set-server-name!`](#set-server-name) | Give the host name the request was for. |
| [`process-request-headers!`](#process-request-headers) | Run phase 1. |
| [`process-request-body!`](#process-request-body) | Read the request body and run phase 2. |
| [`add-response-header!`](#add-response-header) | Give one response header. |
| [`process-response-headers!`](#process-response-headers) | Give the status and run phase 3. |
| [`response-body-processable?`](#response-body-processable-p) | Whether the response's body is for the rules. |
| [`process-response-body!`](#process-response-body) | Give the response body and run phase 4. |
| [`process-logging!`](#process-logging) | Run phase 5. |
| [`interruption`](#interruption) | What stopped a transaction; `interruption?`, `interruption-rule-id`, `interruption-action`, `interruption-status`, `interruption-data`. |
| `transaction-interruption` | The transaction's interruption, or `#f` ([`transaction`](waf/transaction.md#transaction)). |
| `transaction-detected` | In detection only, what would have interrupted it, or `#f`. |
| `transaction-matched` | The rules that matched, newest first, each `(rule . matches)`. |
| `transaction-request-body-access?` | Whether the rules see the request body (`ctl` may change it). |
| `transaction-response-body-access?` | Whether the rules see the response body. |
| [`waf-engine`](#waf-engine) | The firewall's mode: `'on`, `'detection-only` or `'off`. |
| [`waf-setting`](#waf-setting) | A setting's first argument. |
| [`error-log-line`](#error-log-line) | Coraza's error log line for a matching rule. |

The `transaction-…` accessors are re-exported from [`:std/net/waf/transaction`](waf/transaction.md),
where the transaction is described; a firewall is the `waf` of [`:std/net/waf/rule`](waf/rule.md).

## Reference

### Types and templates

#### interruption

```scheme def
(defstruct interruption (rule-id action status data) final: #t)
```

What stopped a transaction, or in detection only would have: the id of the rule (a fixnum; a
chain's first rule), its disruptive action (`"deny"`, `"drop"` or `"redirect"`), the status it gave
(a fixnum: `deny`'s `status:`, else 403; for `redirect` 301, 302, 303 or 307 as `status:` says,
else 302; 0 for `drop`, which closes the connection without an answer), and the action's data (a
`redirect`'s URL, else `""`). Re-exported from `:std/net/waf/transaction`.

```scheme
> (interruption-action (transaction-interruption tx))
"deny"
```

### Procedures

#### load-waf

```scheme def
(def (load-waf (path : :string) log: (log #f))
  => waf)
```

Read the configuration file `path` and the files it includes, and compile its rules into a
firewall. `log`, when given, is called as `(log tx rule matches)` for each matching rule that logs
([The log](#the-log)).

Raises an `IOError` whose message begins with the file and line (`rules/x.conf:12: …`) for a
directive that doesn't read or isn't known, and for a rule that doesn't compile (an unknown
operator, variable, transformation or action, a bad regular expression). A file that can't be read
raises as `call-with-input-file` does.

#### waf-transaction

```scheme def
(def (waf-transaction (w : waf) (id : :string))
  => transaction)
```

A new transaction under the firewall `w`, for one request. `id` is its `UNIQUE_ID`, shown in the
log; any string that tells requests apart.

#### process-connection!

```scheme def
(def (process-connection! (tx : transaction) (client : :string) (client-port : :fixnum)
                          (server : :string) (server-port : :fixnum))
  => :void)
```

Give the client's address and port and the server's, as `REMOTE_ADDR`, `REMOTE_PORT`,
`SERVER_ADDR` and `SERVER_PORT`. Addresses are text, as `"203.0.113.5"` or `"2001:db8::1"`.

#### process-uri!

```scheme def
(def (process-uri! (tx : transaction) (uri : :string) (method : :string) (protocol : :string))
  => :void)
```

Give the request line: its target `uri` as it came (`"/search?q=1"`, or an absolute URL), the
`method` and the `protocol` (`"HTTP/1.1"`). The target is split as Go's `net/url` splits a request
target: `REQUEST_FILENAME` the path, `REQUEST_BASENAME` its last part, `QUERY_STRING` the query,
and the query's arguments into `ARGS_GET`, decoded, up to `SecArgumentsLimit` (1000 by default;
beyond it `ARGUMENTS_LIMIT_REACHED` is 1). A fragment (`#…`) is dropped. A target Go's parser refuses
sets `URI_PARSE_ERROR` to 1 and is split at its first `?` instead.

```scheme
(process-uri! tx "/a/b.php?id=1&id=2&x=%41" "GET" "HTTP/1.1")
;; REQUEST_FILENAME "/a/b.php", REQUEST_BASENAME "b.php",
;; QUERY_STRING "id=1&id=2&x=%41", ARGS_GET id: "1" "2", x: "A"
```

#### add-request-header!

```scheme def
(def (add-request-header! (tx : transaction) (key : :string) (value : :string))
  => :void)
```

Give one request header; a header that comes more than once is given each time. Names are
matched in any case, as in SecLang. The first `Content-Type` chooses the body processor
(`URLENCODED` for a form, `MULTIPART` for `multipart/form-data`; a rule's `ctl:requestBodyProcessor`
may choose `JSON` or `XML`), and each `Cookie` header's cookies go to `REQUEST_COOKIES`. An empty
name is ignored.

#### set-server-name!

```scheme def
(def (set-server-name! (tx : transaction) (name : :string))
  => :void)
```

Give `SERVER_NAME`, the host the request was for: the `Host` header's, or the TLS server name.

#### process-request-headers!

```scheme def
(def (process-request-headers! (tx : transaction))
  => (Maybe interruption))
```

Run phase 1, the request's headers. Returns `#f` to go on, or the interruption that stops the
request. A firewall `Off` returns `#f` and runs nothing.

#### process-request-body!

```scheme def
(def (process-request-body! (tx : transaction) (body : :string))
  => (Maybe interruption))
```

Read the request's whole body, an octet string, with the body processor its `Content-Type` chose,
and run phase 2. The body is read only when `SecRequestBodyAccess` is `On` (or a rule's `ctl` turned
it on) and isn't empty. A body its processor can't read isn't refused here: it sets `REQBODY_ERROR`
and `REQBODY_PROCESSOR_ERROR` to 1, with their messages, for the rules to refuse (the CRS's 200002).
Returns `#f` before phase 1 has run, and the interruption if the transaction has one.

```scheme
(def tx (waf-transaction firewall "r3"))      ; a new request: the one above was stopped
(process-uri! tx "/login" "POST" "HTTP/1.1")
(add-request-header! tx "Content-Type" "application/x-www-form-urlencoded")
> (process-request-headers! tx)
#f
> (interruption-rule-id (process-request-body! tx "user=admin'--&pass=x"))
[client ""] Coraza: Access denied (phase 2). SQL injection [file ".../firewall.conf"] [line "6"] [id "1002"] ... [data "ARGS:user: admin'--"] ... [unique_id "r3"]
1002
```

#### add-response-header!

```scheme def
(def (add-response-header! (tx : transaction) (key : :string) (value : :string))
  => :void)
```

Give one header of the response. `Content-Type`, without its parameters, is also
`RESPONSE_CONTENT_TYPE`.

#### process-response-headers!

```scheme def
(def (process-response-headers! (tx : transaction) (code : :fixnum) (protocol : :string))
  => (Maybe interruption))
```

Give the response's status `code` and `protocol`, and run phase 3. Returns `#f`, or the
interruption: the server then sends the interruption's status instead of the response.

#### response-body-processable? {#response-body-processable-p}

```scheme def
(def (response-body-processable? (tx : transaction))
  => :boolean)
```

Whether the response's body is for the rules: its `RESPONSE_CONTENT_TYPE` is one that
`SecResponseBodyMimeType` names. A server that streams responses can pass the others through
without keeping them. Whether the rules see bodies at all is
`transaction-response-body-access?`.

```scheme
(add-response-header! tx "Content-Type" "image/png")
> (response-body-processable? tx)
#f
```

#### process-response-body!

```scheme def
(def (process-response-body! (tx : transaction) (body : :string))
  => (Maybe interruption))
```

Give the response's body, an octet string, and run phase 4. The body is kept in `RESPONSE_BODY`
only when response bodies are read (`SecResponseBodyAccess On`) and its type is
[processable](#response-body-processable-p); phase 4 runs either way. Returns `#f` before phase 3
has run. An interruption here comes once the response's headers may already be sent: the server
can only cut the response short.

#### process-logging!

```scheme def
(def (process-logging! (tx : transaction))
  => :void)
```

Run phase 5, whatever happened before: the rules that count and report (the CRS's anomaly
summary). Call it once the response is sent, or once the request is refused.

#### waf-engine

```scheme def
(def (waf-engine (w : waf))
  => :symbol)
```

The firewall's mode, from `SecRuleEngine`: `'on`, `'detection-only` (also when the setting isn't
given) or `'off`.

```scheme
> (waf-engine firewall)
on
```

#### waf-setting

```scheme def
(def (waf-setting (w : waf) (name : :string) (default #f)))
```

The first argument of the setting `name`, a directive such as `SecRequestBodyLimit` (in any case),
as the configuration gave it, a string; `default` when the configuration doesn't give it. The last
of several gives the value.

```scheme
> (waf-setting firewall "secruleengine")
"On"
> (waf-setting firewall "SecAuditEngine" "Off")
"Off"
```

#### error-log-line

```scheme def
(def (error-log-line (tx : transaction) (r : rule) (matches : :pair))
  => :string)
```

The line Coraza's error log has for the rule `r` matching in `tx`, with `matches`, as `load-waf`'s
`log:` receives them: the client, whether the rule refused the request (`Access denied`, …) or
only warns, the message, then the rule's file, line, id, message, data, severity, tags, the server,
the URI and the transaction's id, each in brackets, text quoted as Go's `%q` quotes it; messages
and data are cut at 280 bytes. A chain's later links add `[msg_match_N …]` and `[data_match_N …]`.
The example is in the [Overview](#overview).
