# Prelude macro index

This index covers the transformers and aliases exported by `:gerbil/core`.
Phase 0 is ordinary source, phase 1 is the transformer of that source
and phase 2 is a transformer used one level further up. The surrounding
context determines whether a form belongs in an expression, an import,
an export or a declaration.

The [root forms](core-expander-syntax.md) are inherited from the expander.
For procedure names, see [runtime bindings](runtime-bindings.md).
Types beginning with a colon are syntax bindings too. Their predicates
and descriptors are listed under [system classes](objects.md#system-classes).

| Name | Phases | Binding |
| --- | --- | --- |
| [`%%app`](expansion.md#applications) | 0, 1 | Transformer |
| [`%%app-dotted`](expansion.md#applications) | 0, 1 | Transformer |
| [`%%ref`](expansion.md#applications) | 0, 1 | Transformer |
| [`%%ref-dotted`](expansion.md#applications) | 0, 1 | Transformer |
| [`%%set-dotted!`](expansion.md#applications) | 0, 1 | Transformer |
| [`:`](contracts.md#checked) | 0, 1 | Transformer |
| [`:-`](contracts.md#assert) | 0, 1 | Transformer |
| [`::-`](contracts.md#assert) | 0, 1 | Transformer |
| [`:=`](contracts.md#default) | 0, 1 | Transformer |
| [`:>`](templates.md#select) | 0, 1 | Transformer |
| [`:?`](contracts.md#nullable) | 0, 1 | Transformer |
| [`:^`](contracts.md#soft) | 0, 1 | Transformer |
| [`:absent`](objects.md#system-classes) | 0, 1 | System class |
| [`:address-info`](objects.md#system-classes) | 0, 1 | System class |
| [`:atom`](objects.md#system-classes) | 0, 1 | System class |
| [`:bignum`](objects.md#system-classes) | 0, 1 | System class |
| [`:boolean`](objects.md#system-classes) | 0, 1 | System class |
| [`:box`](objects.md#system-classes) | 0, 1 | System class |
| [`:builtin`](objects.md#system-classes) | 0, 1 | System class |
| [`:byte-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:char`](objects.md#system-classes) | 0, 1 | System class |
| [`:character-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:class`](objects.md#system-classes) | 0, 1 | System class |
| [`:condvar`](objects.md#system-classes) | 0, 1 | System class |
| [`:continuation`](objects.md#system-classes) | 0, 1 | System class |
| [`:cpxnum`](objects.md#system-classes) | 0, 1 | System class |
| [`:deleted`](objects.md#system-classes) | 0, 1 | System class |
| [`:device-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:directory-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:dssl-key`](objects.md#system-classes) | 0, 1 | System class |
| [`:dssl-optional`](objects.md#system-classes) | 0, 1 | System class |
| [`:dssl-rest`](objects.md#system-classes) | 0, 1 | System class |
| [`:dssl-token`](objects.md#system-classes) | 0, 1 | System class |
| [`:eof`](objects.md#system-classes) | 0, 1 | System class |
| [`:event-queue-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:f32vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:f64vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:false`](objects.md#system-classes) | 0, 1 | System class |
| [`:file-info`](objects.md#system-classes) | 0, 1 | System class |
| [`:fixnum`](objects.md#system-classes) | 0, 1 | System class |
| [`:flonum`](objects.md#system-classes) | 0, 1 | System class |
| [`:foreign`](objects.md#system-classes) | 0, 1 | System class |
| [`:frame`](objects.md#system-classes) | 0, 1 | System class |
| [`:haflonum`](objects.md#system-classes) | 0, 1 | System class |
| [`:hvector`](objects.md#system-classes) | 0, 1 | System class |
| [`:immediate`](objects.md#system-classes) | 0, 1 | System class |
| [`:integer`](objects.md#system-classes) | 0, 1 | System class |
| [`:keyword`](objects.md#system-classes) | 0, 1 | System class |
| [`:list`](contracts.md#list-alist-and-plist) | 0, 1 | Transformer |
| [`:mutex`](objects.md#system-classes) | 0, 1 | System class |
| [`:null`](objects.md#system-classes) | 0, 1 | System class |
| [`:number`](objects.md#system-classes) | 0, 1 | System class |
| [`:object`](objects.md#system-classes) | 0, 1 | System class |
| [`:object-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:pair`](objects.md#system-classes) | 0, 1 | System class |
| [`:port`](objects.md#system-classes) | 0, 1 | System class |
| [`:procedure`](objects.md#system-classes) | 0, 1 | System class |
| [`:processor`](objects.md#system-classes) | 0, 1 | System class |
| [`:promise`](objects.md#system-classes) | 0, 1 | System class |
| [`:ratnum`](objects.md#system-classes) | 0, 1 | System class |
| [`:raw-device-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:readenv`](objects.md#system-classes) | 0, 1 | System class |
| [`:readtable`](objects.md#system-classes) | 0, 1 | System class |
| [`:real`](objects.md#system-classes) | 0, 1 | System class |
| [`:return`](objects.md#system-classes) | 0, 1 | System class |
| [`:s16vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:s32vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:s64vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:s8vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:sequence`](objects.md#system-classes) | 0, 1 | System class |
| [`:socket-info`](objects.md#system-classes) | 0, 1 | System class |
| [`:special`](objects.md#system-classes) | 0, 1 | System class |
| [`:stflonum`](objects.md#system-classes) | 0, 1 | System class |
| [`:string`](objects.md#system-classes) | 0, 1 | System class |
| [`:string-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:structure`](objects.md#system-classes) | 0, 1 | System class |
| [`:subtyped`](objects.md#system-classes) | 0, 1 | System class |
| [`:symbol`](objects.md#system-classes) | 0, 1 | System class |
| [`:symbolic`](objects.md#system-classes) | 0, 1 | System class |
| [`:t`](objects.md#system-classes) | 0, 1 | System class |
| [`:table`](objects.md#system-classes) | 0, 1 | System class |
| [`:tcp-server-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:thread`](objects.md#system-classes) | 0, 1 | System class |
| [`:thread-group`](objects.md#system-classes) | 0, 1 | System class |
| [`:time`](objects.md#system-classes) | 0, 1 | System class |
| [`:true`](objects.md#system-classes) | 0, 1 | System class |
| [`:u16vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:u32vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:u64vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:u8vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:u8vector-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:udp-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:unbound`](objects.md#system-classes) | 0, 1 | System class |
| [`:unbound2`](objects.md#system-classes) | 0, 1 | System class |
| [`:unused`](objects.md#system-classes) | 0, 1 | System class |
| [`:values`](objects.md#system-classes) | 0, 1 | System class |
| [`:vector`](objects.md#system-classes) | 0, 1 | System class |
| [`:vector-port`](objects.md#system-classes) | 0, 1 | System class |
| [`:vm`](objects.md#system-classes) | 0, 1 | System class |
| [`:void`](objects.md#system-classes) | 0, 1 | System class |
| [`:weak`](objects.md#system-classes) | 0, 1 | System class |
| [`:writeenv`](objects.md#system-classes) | 0, 1 | System class |
| [`:~`](contracts.md#predicate) | 0, 1 | Transformer |
| [`<...>`](data.md#cut) | 0, 1 | Transformer |
| [`<>`](data.md#cut) | 0, 1 | Transformer |
| [`?`](patterns.md#predicate) | 0, 1 | Transformer |
| [`@`](objects.md#slot-access) | 0, 1 | Transformer |
| [`@-set!`](objects.md#slot-access) | 0, 1 | Transformer |
| [`@bytes`](data.md#bytes) | 0, 1 | Transformer |
| [`@call-meta-object`](expansion.md#metadata) | 1, 2 | Transformer |
| [`@eval`](transformers.md#eval-and-eval-when-compile) | 0, 1 | Transformer |
| [`@list`](data.md#list) | 0, 1 | Transformer |
| [`@method`](objects.md#method) | 0, 1 | Transformer |
| [`@template`](data.md#template) | 0, 1 | Transformer |
| [`abort!`](expansion.md#results) | 0, 1 | Transformer |
| [`accessor-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`alet`](control.md#alet-alet-and-and-let) | 0, 1 | Transformer |
| [`alet*`](control.md#alet-alet-and-and-let) | 0, 1 | Transformer |
| [`alet*/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`alet/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`AList`](contracts.md#list-alist-and-plist) | 0, 1 | Transformer |
| [`and`](control.md#logical) | 0, 1 | Transformer |
| [`and-let*`](control.md#alet-alet-and-and-let) | 0, 1 | Alias |
| [`and-let*/c`](expansion.md#typed) | 0, 1 | Alias |
| [`assume-template-inputs`](expansion.md#inputs) | 0, 1 | Transformer |
| [`begin0`](control.md#begin0) | 0, 1 | Transformer |
| [`Box`](contracts.md#pair-vector-and-box) | 0, 1 | Transformer |
| [`box-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`call/parameters`](runtime-bindings.md#aliases) | 0, 1, 2 | Alias |
| [`call/values`](runtime-bindings.md#aliases) | 0, 1, 2 | Alias |
| [`car-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`case`](control.md#case) | 0, 1 | Transformer |
| [`case-lambda`](definitions.md#lambda-and-case-lambda) | 0, 1 | Transformer |
| [`case-lambda/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`catch`](control.md#try-catch-and-finally) | 0, 1 | Transformer |
| [`cdr-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`check-nil!`](expansion.md#results) | 0, 1 | Transformer |
| [`check-procedure-result`](expansion.md#results) | 0, 1 | Transformer |
| [`check-structural-type`](expansion.md#results) | 0, 1 | Transformer |
| [`check-union`](expansion.md#results) | 0, 1 | Transformer |
| [`checked-erased-type`](expansion.md#results) | 0, 1 | Transformer |
| [`class`](templates.md#deftemplate-struct-and-class) | 0, 1 | Transformer |
| [`class-type-info`](expansion.md#metadata) | 1 | Transformer |
| [`compilation-target?`](transformers.md#compilation-target-and-include-js) | 0, 1 | Transformer |
| [`cond`](control.md#cond) | 0, 1 | Transformer |
| [`cond/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`construction-result`](expansion.md#metadata) | 1, 2 | Transformer |
| [`contract-violation!`](expansion.md#results) | 0, 1 | Transformer |
| [`cut`](data.md#cut) | 0, 1 | Transformer |
| [`declare-class/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`def`](definitions.md#def) | 0, 1 | Transformer |
| [`def*`](definitions.md#def-star) | 0, 1 | Transformer |
| [`def*/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`def/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`defalias`](core-expander-syntax.md#define-syntax-and-define-alias) | 0, 1 | Alias |
| [`default-type-constructor-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`defclass`](objects.md#defclass) | 0, 1 | Transformer |
| [`defclass-type`](objects.md#defclass-type-and-defstruct-type) | 0, 1 | Transformer |
| [`defclass/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`defconst`](definitions.md#defconst) | 0, 1 | Transformer |
| [`defdispatch-rule`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`define`](definitions.md#define) | 0, 1 | Transformer |
| [`define-class`](objects.md#define-class-and-define-struct) | 0, 1 | Alias |
| [`define-rules`](transformers.md#defrules-and-define-rules) | 0, 1 | Alias |
| [`define-struct`](objects.md#define-class-and-define-struct) | 0, 1 | Alias |
| [`definline`](definitions.md#definline) | 0, 1 | Transformer |
| [`definstance`](templates.md#definstance) | 0, 1 | Transformer |
| [`definterface-extension-method`](interfaces.md#definterface-extension-method) | 0, 1 | Transformer |
| [`definterface-method`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`defmethod`](objects.md#defmethod) | 0, 1 | Transformer |
| [`defmethod-for-meta`](expansion.md#metadata) | 1, 2 | Transformer |
| [`defmethod/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`defmutable`](definitions.md#defmutable-and-defmutable) | 0, 1 | Transformer |
| [`defmutable*`](definitions.md#defmutable-and-defmutable) | 0, 1 | Transformer |
| [`defrule`](transformers.md#defrule) | 0, 1 | Transformer |
| [`defrules`](transformers.md#defrules-and-define-rules) | 0, 1 | Transformer |
| [`defrules-for-match`](patterns.md#defsyntax-for-match-and-defrules-for-match) | 0, 1 | Transformer |
| [`defspecializer`](contracts.md#defspecializer) | 0, 1 | Transformer |
| [`defstruct`](objects.md#defstruct) | 0, 1 | Transformer |
| [`defstruct-type`](objects.md#defclass-type-and-defstruct-type) | 0, 1 | Transformer |
| [`defstruct/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`defsyntax`](transformers.md#defsyntax-and-defsyntax) | 0, 1 | Transformer |
| [`defsyntax%`](transformers.md#defsyntax-and-defsyntax) | 0, 1 | Transformer |
| [`defsyntax-case`](transformers.md#syntax-case-and-defsyntax-case) | 0, 1 | Transformer |
| [`defsyntax-for-export`](modules.md#defsyntax-for-import-defsyntax-for-export-and-defsyntax-for-import-export) | 0 | Transformer |
| [`defsyntax-for-import`](modules.md#defsyntax-for-import-defsyntax-for-export-and-defsyntax-for-import-export) | 0 | Transformer |
| [`defsyntax-for-import-export`](modules.md#defsyntax-for-import-defsyntax-for-export-and-defsyntax-for-import-export) | 0 | Transformer |
| [`defsyntax-for-match`](patterns.md#defsyntax-for-match-and-defrules-for-match) | 0, 1 | Transformer |
| [`defsyntax-for-type`](contracts.md#deftype-and-defsyntax-for-type) | 0, 1 | Transformer |
| [`deftemplate`](templates.md#deftemplate-struct-and-class) | 0, 1 | Transformer |
| [`deftype`](contracts.md#deftype-and-defsyntax-for-type) | 0, 1 | Transformer |
| [`defvalues`](definitions.md#defvalues) | 0, 1 | Transformer |
| [`delay`](data.md#delay-and-delay-atomic) | 0, 1 | Transformer |
| [`delay-atomic`](data.md#delay-and-delay-atomic) | 0, 1 | Transformer |
| [`dispatch-result`](expansion.md#results) | 0, 1 | Transformer |
| [`do`](control.md#do-and-do-while) | 0, 1 | Transformer |
| [`do-loop-result`](expansion.md#typed) | 0, 1 | Transformer |
| [`do-loop-step`](expansion.md#typed) | 0, 1 | Transformer |
| [`do-while`](control.md#do-and-do-while) | 0, 1 | Transformer |
| [`do-while/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`do-with-lock`](expansion.md#typed) | 0, 1 | Transformer |
| [`do/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`eval-when-compile`](transformers.md#eval-and-eval-when-compile) | 0, 1 | Transformer |
| [`except-from-out`](modules.md#except-out-and-except-from-out) | 0 | Export |
| [`except-in`](modules.md#only-in-and-except-in) | 0 | Import |
| [`except-out`](modules.md#except-out-and-except-from-out) | 0 | Export |
| [`f32vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`f64vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`finally`](control.md#try-catch-and-finally) | 0, 1 | Transformer |
| [`Fn`](contracts.md#fn) | 0, 1 | Transformer |
| [`fn-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`for-syntax`](modules.md#for-syntax-and-for-template) | 0 | Import and export |
| [`for-template`](modules.md#for-syntax-and-for-template) | 0 | Import and export |
| [`group-in`](modules.md#group-in) | 0 | Import |
| [`hash`](data.md#hash-hash-eq-and-hash-eqv) | 0, 1 | Transformer |
| [`hash-eq`](data.md#hash-hash-eq-and-hash-eqv) | 0, 1 | Transformer |
| [`hash-eqv`](data.md#hash-hash-eq-and-hash-eqv) | 0, 1 | Transformer |
| [`identifier-rules`](transformers.md#syntax-rules-and-identifier-rules) | 1 | Transformer |
| [`in-range-inclusive?`](contracts.md#in-range-and-in-range-inclusive) | 0, 1 | Transformer |
| [`in-range?`](contracts.md#in-range-and-in-range-inclusive) | 0, 1 | Transformer |
| [`include-js`](transformers.md#compilation-target-and-include-js) | 0, 1 | Transformer |
| [`instance-predicate-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`instantiated-interface-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`interface`](interfaces.md#interface) | 0, 1 | Transformer |
| [`interface-dispatch-method`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`interface-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`interface-method-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`interface-out`](interfaces.md#interface-out) | 0, 1 | Export |
| [`interface-satisfiability-predicate-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`lambda`](definitions.md#lambda-and-case-lambda) | 0, 1 | Transformer |
| [`lambda-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`lambda/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`let`](definitions.md#let-and-let) | 0, 1 | Transformer |
| [`let*`](definitions.md#let-and-let) | 0, 1 | Transformer |
| [`let*-values`](definitions.md#let-values) | 0, 1 | Transformer |
| [`let*/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`let/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`let/cc`](control.md#letcc) | 0, 1 | Transformer |
| [`letrec`](definitions.md#letrec-and-letrec) | 0, 1 | Transformer |
| [`letrec*`](definitions.md#letrec-and-letrec) | 0, 1 | Transformer |
| [`letrec*/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`letrec/c`](expansion.md#typed) | 0, 1 | Transformer |
| [`List`](contracts.md#list-alist-and-plist) | 0, 1 | Transformer |
| [`macro-object`](expansion.md#metadata) | 1 | Transformer |
| [`match`](patterns.md#match) | 0, 1 | Transformer |
| [`match*`](patterns.md#match-star) | 0, 1 | Transformer |
| [`match-macro`](expansion.md#metadata) | 1, 2 | Transformer |
| [`Maybe`](contracts.md#u-and-maybe) | 0, 1 | Transformer |
| [`maybe`](contracts.md#maybe-and-one-of) | 0, 1 | Transformer |
| [`meta-object`](expansion.md#metadata) | 1 | Transformer |
| [`mop-procedure-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`mutator-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`nil-dereference!`](expansion.md#results) | 0, 1 | Transformer |
| [`one-of`](contracts.md#maybe-and-one-of) | 0, 1 | Transformer |
| [`only-in`](modules.md#only-in-and-except-in) | 0 | Import |
| [`or`](control.md#logical) | 0, 1 | Transformer |
| [`Pair`](contracts.md#pair-vector-and-box) | 0, 1 | Transformer |
| [`parameterize`](control.md#parameterize) | 0, 1 | Transformer |
| [`PList`](contracts.md#list-alist-and-plist) | 0, 1 | Transformer |
| [`predicate-formal-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`predicate-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`prefix-in`](modules.md#rename-in-and-prefix-in) | 0 | Import |
| [`prefix-out`](modules.md#rename-out-and-prefix-out) | 0 | Export |
| [`procedure-arm-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`procedure-formal-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`procedure-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`Promise`](contracts.md#promise) | 0, 1 | Transformer |
| [`qq-append`](expansion.md#helpers) | 0, 1 | Transformer |
| [`qq-list`](expansion.md#helpers) | 0, 1 | Transformer |
| [`qq-list*`](expansion.md#helpers) | 0, 1 | Transformer |
| [`qq-quote`](expansion.md#helpers) | 0, 1 | Transformer |
| [`quantified-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`quasiquote`](data.md#quasiquote) | 0, 1 | Transformer |
| [`quasisyntax`](transformers.md#syntax-and-syntaxloc) | 1 | Transformer |
| [`random-bytes`](runtime-bindings.md#aliases) | 0, 1, 2 | Alias |
| [`random-source-make-bytes`](runtime-bindings.md#aliases) | 0, 1, 2 | Alias |
| [`rec`](definitions.md#rec) | 0, 1 | Transformer |
| [`rename-in`](modules.md#rename-in-and-prefix-in) | 0 | Import |
| [`rename-out`](modules.md#rename-out-and-prefix-out) | 0 | Export |
| [`require`](modules.md#require) | 0 | Transformer |
| [`return-contract`](expansion.md#results) | 0, 1 | Transformer |
| [`runtime-contract-violation!`](expansion.md#results) | 0, 1 | Transformer |
| [`runtime-type-info`](expansion.md#metadata) | 1 | Transformer |
| [`s16vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`s32vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`s64vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`s8vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`scoped-signature`](expansion.md#metadata) | 1, 2 | Transformer |
| [`set!`](definitions.md#set) | 0, 1 | Transformer |
| [`setf-macro`](expansion.md#metadata) | 1, 2 | Transformer |
| [`setq-macro`](expansion.md#metadata) | 1, 2 | Transformer |
| [`source-fn-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`spawn!`](control.md#spawn) | 0, 1 | Transformer |
| [`string-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`struct`](templates.md#deftemplate-struct-and-class) | 0, 1 | Transformer |
| [`struct-out`](modules.md#struct-out-and-interface-out) | 0 | Export |
| [`syntax`](transformers.md#syntax-and-syntaxloc) | 1, 2 | Transformer |
| [`syntax-case`](transformers.md#syntax-case-and-defsyntax-case) | 1, 2 | Transformer |
| [`syntax-error`](transformers.md#syntax-error) | 0, 1 | Transformer |
| [`syntax-rules`](transformers.md#syntax-rules-and-identifier-rules) | 1, 2 | Transformer |
| [`syntax/loc`](transformers.md#syntax-and-syntaxloc) | 1, 2 | Transformer |
| [`template-argument`](expansion.md#inputs) | 0, 1 | Transformer |
| [`template-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`template-input-check`](expansion.md#inputs) | 0, 1 | Transformer |
| [`template-interface-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`try`](control.md#try-catch-and-finally) | 0, 1 | Transformer |
| [`type-application-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`type-constructor-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`type-macro`](expansion.md#metadata) | 1, 2 | Transformer |
| [`type-operation`](expansion.md#metadata) | 1, 2 | Transformer |
| [`type-parameter-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`type-reference`](expansion.md#metadata) | 1, 2 | Transformer |
| [`U`](contracts.md#u-and-maybe) | 0, 1 | Transformer |
| [`u16vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`u32vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`u64vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`u8vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`union-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`unless`](control.md#when-and-unless) | 0, 1 | Transformer |
| [`until`](control.md#while-and-until) | 0, 1 | Transformer |
| [`unwind-protect`](control.md#unwind-protect-and-unwind-protect) | 0, 1 | Transformer |
| [`unwind-protect!`](control.md#unwind-protect-and-unwind-protect) | 0, 1 | Transformer |
| [`using`](contracts.md#using-and-with-contract) | 0, 1 | Transformer |
| [`Values`](contracts.md#values) | 0, 1 | Transformer |
| [`values-set!`](definitions.md#values-set) | 0, 1 | Transformer |
| [`values-type-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`variadic-parameter-info`](expansion.md#metadata) | 1, 2 | Transformer |
| [`Vector`](contracts.md#pair-vector-and-box) | 0, 1 | Transformer |
| [`vector-ref-set!`](runtime-bindings.md#setters) | 0, 1, 2 | Alias |
| [`when`](control.md#when-and-unless) | 0, 1 | Transformer |
| [`while`](control.md#while-and-until) | 0, 1 | Transformer |
| [`with`](patterns.md#with-and-with) | 0, 1 | Transformer |
| [`with*`](patterns.md#with-and-with) | 0, 1 | Transformer |
| [`with-contract`](contracts.md#using-and-with-contract) | 0, 1 | Transformer |
| [`with-dispatch-arguments`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`with-formal-bindings`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`with-id`](transformers.md#with-id) | 0, 1 | Transformer |
| [`with-identifier`](transformers.md#with-identifier-and-with-identifiers) | 1 | Transformer |
| [`with-identifiers`](transformers.md#with-identifier-and-with-identifiers) | 1 | Transformer |
| [`with-interface-checked-method-signature`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`with-interface-method-signature`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`with-interface-unchecked-method-signature`](expansion.md#dispatch) | 0, 1 | Transformer |
| [`with-procedure-contract`](expansion.md#typed) | 0, 1 | Transformer |
| [`with-procedure-signature`](expansion.md#typed) | 0, 1 | Transformer |
| [`with-procedure-unchecked-contract`](expansion.md#typed) | 0, 1 | Transformer |
| [`with-receiver`](expansion.md#typed) | 0, 1 | Transformer |
| [`with-syntax`](transformers.md#with-syntax-and-with-syntax) | 1, 2 | Transformer |
| [`with-syntax*`](transformers.md#with-syntax-and-with-syntax) | 1, 2 | Transformer |
| [`with-template-inputs`](expansion.md#inputs) | 0, 1 | Transformer |
| [`wrap-procedure-result`](expansion.md#results) | 0, 1 | Transformer |
| [`~alet`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~alet*`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~case`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~case-dispatch`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~case-dispatch*`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~case-dispatch-bsearch`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~case-test`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~cond`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~cond-receive`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~hash-table`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~let`](expansion.md#helpers) | 0, 1 | Transformer |
| [`~template`](expansion.md#helpers) | 0, 1 | Transformer |
