# Grammar language

Start a grammar module with `#lang :std/text/parser/ebnf/lang`. The module
reader translates lexer and parser sections into Gerbil definition forms.

A separate grammar module is convenient when a program has several consumers
of the same language. A command and an editor can import the same parser and
handle the result differently.

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/parser/base`](../base.md) | [`display-location`](../base.md#display-location), [`location`](../base.md#location), [`location->source-location`](../base.md#location-source-location), [`location-delta`](../base.md#location-delta), [`location-delta*`](../base.md#location-delta-binding), [`parse-error?`](../base.md#parse-error), [`ParseError`](../base.md#parseerror), [`raise-parse-error`](../base.md#raise-parse-error), [`token`](../base.md#token) |
| [`:std/text/parser/base`](../base.md) | [`token->syntax`](../base.md#token-syntax), [`unwrap-ast`](../base.md#unwrap-ast), [`wrap-ast`](../base.md#wrap-ast), [`wrap-identity`](../base.md#wrap-identity) |
| [`:std/text/parser/ebnf/deflexer`](deflexer.md) | [`deflexer`](deflexer.md#deflexer) |
| [`:std/text/parser/ebnf/defparser`](defparser.md) | [`!`](defparser.md#cut), [`$-`](defparser.md#-), [`%`](defparser.md#terminal), [`@eq`](defparser.md#eq), [`defparser`](defparser.md#defparser), [`parser-fail`](defparser.md#parser-fail), [`parser-input-stream`](defparser.md#parser-input-stream), [`parser-parse`](defparser.md#parser-parse), [`parser-rewind`](defparser.md#parser-rewind) |
| [`:std/text/parser/ebnf/lang-reader`](lang-reader.md) | [`read-module-body`](lang-reader.md#read-module-body) |
| [`:std/text/parser/ebnf/lexer`](lexer.md) | [`$`](lexer.md#ignored-token), [`$$`](lexer.md#end-token), [`$$?`](lexer.md#end-token-p), [`$?`](lexer.md#ignored-token-p), [`lex`](lexer.md#lex), [`lex-chars`](lexer.md#lex-chars), [`token-stream-close`](lexer.md#token-stream-close), [`token-stream-get`](lexer.md#token-stream-get), [`token-stream-loc`](lexer.md#token-stream-loc) |
| [`:std/text/parser/ebnf/lexer`](lexer.md) | [`token-stream-next`](lexer.md#token-stream-next), [`token-stream-peek`](lexer.md#token-stream-peek), [`token-stream-unget`](lexer.md#token-stream-unget) |
| [`:std/text/parser/ebnf/rlang`](rlang.md) | [`@alt`](rlang.md#alt), [`@cat`](rlang.md#cat), [`@char`](rlang.md#char), [`@charset`](rlang.md#charset), [`@dot`](rlang.md#dot), [`@eps`](rlang.md#eps), [`@eps?`](rlang.md#eps-p), [`@maybe`](rlang.md#maybe), [`@negset`](rlang.md#negset) |
| [`:std/text/parser/ebnf/rlang`](rlang.md) | [`@nul`](rlang.md#nul), [`@nul?`](rlang.md#nul-p), [`@rep*`](rlang.md#rep), [`@rep+`](rlang.md#rep-binding), [`delta`](rlang.md#delta), [`deriv`](rlang.md#deriv), [`recognizes?`](rlang.md#recognizes) |

See also [Lexer and parser generators](../ebnf.md).
