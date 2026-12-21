#lang :javascript
const ops = { "&": (a, b) => a & b, "|": (a, b) => a | b, "^": (a, b) => a ^ b, "<<": (a, b) => a << b, ">>": (a, b) => a >> b, ">>>": (a, b) => a >>> b, "+": (a, b) => a + b, "-": (a, b) => a - b, "*": (a, b) => a * b, "/": (a, b) => a / b, "%": (a, b) => a % b, "<": (a, b) => a < b, ">=": (a, b) => a >= b };
const attempt = f => { try { return f(); } catch (e) { return e.constructor.name; } };
const show = x => Object.is(x, -0) ? "-0" : typeof x === "bigint" ? x + "n" : String(x);
const values = [0, -0, 1, -7, 31, 33, -1.5, 0.1, 2147483647, 2147483648, -2147483649, 4294967297, 94906267, 9007199254740991, 8999999999999999.5, 1e21, NaN, -Infinity, "3", "x", null, undefined, true, -5n];
for (const [name, f] of Object.entries(ops)) for (const a of values) console.log(name, show(a), values.map(b => show(attempt(() => f(a, b)))).join(" "));
console.log(values.map(a => show(attempt(() => ~a))).join(" ")); console.log(values.map(a => show(attempt(() => -a))).join(" "));
console.log({ valueOf() { return 6; } } & 3, { valueOf() { return 6; } } * "2", [5] | 0, [] << 1, "0x10" >>> 2);
// order: the left operand is converted first
const seen = []; const v = (n, x) => ({ valueOf() { seen.push(n); return x; } }); v(1, 1) | v(2, 2); v(3, 1) << v(4, 2); v(5, 1) * v(6, 2); console.log(seen.join());
