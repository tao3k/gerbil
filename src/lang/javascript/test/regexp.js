#lang :javascript
console.log("2026-12-16".match(/(\d+)-(\d+)-(\d+)/), "x".match(/y/), "aBc".replace(/b/i, "[$&]"), "a1b22".replace(/\d+/g, n => n * 2));
console.log("2026-12-16".replace(/(?<y>\d+)-(?<m>\d+)/, "$<m>/$<y>"), "John Smith".replace(/(\w+)\s(\w+)/, "$2, $1"), "aaa".replace(/a/g, "$$"), "abc".replace(/(z)?b/, "[$1]"));
console.log("a, b;c".split(/[,;]\s*/), "abc".split(/(b)/), "abc".split(/(?:)/), "".split(/x/), "a1b2c3".split(/\d/, 2));
const re = /a(b)?/g; console.log(re.exec("ab a"), re.lastIndex, re.exec("ab a"), re.exec("ab a"), re.lastIndex);
console.log([..."a1b2".matchAll(/([a-z])(\d)/g)].map(m => m[1] + m[2] + m.index), "xay".search(/a/), /^b/m.test("a\nb"), /^b/.test("a\nb"), /a.b/s.test("a\nb"), /a.b/.test("a\nb"));
console.log(/(a+)+b/.test("aaaaaaaaaaaaaaaaab"), /(?<=\$)\d+/.exec("cost $42")[0], /(?<!\$)\b\d+/.exec("$42 43")[0], /(?=a)\w/.test("a"), /q(?!u)/.exec("quit qat").index);
console.log(/(\w)\1/.exec("hello")[0], /(?<c>.)\k<c>/.exec("abccd")[0], /^(?:\+|-)?\d+$/.test("-12"), /\bfoo\b/.test("a foo b"), /[^\w\s]/.exec("hi there!")[0], /[\d-x]+/.exec("a1-x")[0]);
console.log(/a{2,3}/.exec("aaaa")[0], /a{2,3}?/.exec("aaaa")[0], /a{2}/.exec("aaa")[0], /<.+?>/.exec("<a><b>")[0], /<.+>/.exec("<a><b>")[0], /(a|ab)(c|bcd)(d*)/.exec("abcd").slice());
console.log(/(z)((a+)?(b+)?(c))*/.exec("zaacbbbcac").slice(), /(?:)/.source, new RegExp("a/b", "gi"), String(/x/y), new RegExp("\\d+").test("12"), /[/]\//.source, new RegExp("/").source);
console.log(/\u{1F600}/u.test("😀"), /\p{Lu}/u.exec("abC")[0], /^\p{L}+$/u.test("héllo"), /\p{Script=Greek}/u.test("α"), /[\p{L}--[a-z]]/v.exec("abcD")[0], /^\p{Emoji_Presentation}$/u.test("😀"), /ſ/i.test("s"), /ſ/iu.test("s"));
console.log(/(?<year>\d{4})/.exec("in 2026").groups.year, /(?<year>\d{4})/.exec("in 2026").groups, /a/dg.exec("ba").indices[0]);
try { new RegExp("("); } catch (e) { console.log(e.name); } console.log(/a/gimsuy.flags, /a/ instanceof RegExp, typeof /a/, Object.prototype.toString.call(/a/), [/a/g, { r: /b/ }]);
const st = /foo/y; st.lastIndex = 3; console.log(st.test("barfoo"), st.lastIndex, st.test("barfoo"), "aXbX".lastIndexOf("X"), "a.b.c".replaceAll(".", "-"), "x1y2".replaceAll(/\d/g, d => `<${d}>`));
console.log("The Quick Brown".replace(/quick/i, m => m.toUpperCase()), "camelCaseString".replace(/([A-Z])/g, " $1").toLowerCase(), "  a  b ".trim().split(/\s+/), "a\tb\\c".replace(/[\t\\]/g, "_"), /\0/.test("\0"), /[\b]/.test("\b"), /\cA/.test("\x01"));
