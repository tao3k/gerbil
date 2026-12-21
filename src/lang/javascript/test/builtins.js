#lang :javascript
console.log([3, 1, 2].sort(), [10, 9, 1].sort(), [3, 1, 2].sort((a, b) => b - a), ["b", undefined, "a"].sort());
console.log([1, 2, 3, 4].filter(x => x % 2).map(x => x * x).reduce((a, b) => a + b), [1, [2, [3, [4]]]].flat(Infinity), [1, 2].flatMap(x => [x, x * 10]));
const a = [1, 2, 3, 4, 5]; console.log(a.splice(1, 2, "x", "y", "z"), a, a.slice(-2), a.indexOf("y"), a.includes(NaN), [NaN].includes(NaN), [NaN].indexOf(NaN));
console.log([1, 2, 3].at(-1), Array.from({ length: 3 }, (_, i) => i * 2), Array.from("abc"), Array.of(7), new Array(3).fill(0), [..."hi"].reverse().join(""));
console.log([1, 2, 3].find(x => x > 1), [1, 2, 3].findLast(x => x < 3), [1].concat([2, 3], 4, [[5]]), [3, 2].toSorted(), [1, 2, 3].with(1, 9), [[1, 2], [3]].join(";"));
console.log([1, 2, 3].some(x => x > 2), [].every(x => false), [...[1, 2].entries()], [...[5, 6].keys()]);
const u = [1, 2, 3]; u.unshift(0); u.shift(); u.pop(); u.length = 1; u[3] = 4; console.log(u.length, u[3], u.lastIndexOf(4)); 
console.log("a-b-c".split("-"), "abc".split(""), "Hello".replace("l", "L"), "Hello".replaceAll("l", m => m.toUpperCase()), " x ".trim() + "|", "abc".padStart(5, "12"), "5".padEnd(3, "0"));
console.log("hello".charAt(1), "hello".charCodeAt(1), "hello".at(-1), "hello".slice(1, -1), "hello".substring(3, 1), "abcabc".lastIndexOf("b"), "x".repeat(3), "a,b,c".split(",", 2));
console.log("abc".startsWith("b", 1), "abc".endsWith("c"), "ab".localeCompare("ac"), String(null), String([1, [2, 3]]), String({}), "aXb".toLowerCase(), `${[1, 2]}`);
console.log(parseInt("42px"), parseInt("ff", 16), parseInt("0x1f"), parseInt("z"), parseFloat("3.14abc"), parseFloat(".5"), Number(""), Number("12a"), Number("0b101"), Number(true), Number([5]));
console.log((255).toString(16), (0.5).toString(2), (3.14159).toFixed(2), (1.005).toFixed(2), (1234.5678).toFixed(1), (0).toFixed(2), (1e21).toFixed(2), (123.456).toPrecision(4), (0.00001).toPrecision(1), (12345).toExponential(2), (1234567.891).toLocaleString());
console.log(Math.max(), Math.min(1, 2), Math.round(2.5), Math.round(-2.5), Math.round(0.49999999999999994), Math.floor(-1.5), Math.ceil(1.2), Math.trunc(-4.7), Math.sign(-3), Math.hypot(3, 4), Math.sqrt(16), Math.cbrt(27), Math.log2(8), Math.log10(1000), Math.sqrt(-1), Math.abs(-5), Math.fround(5.5), Math.clz32(1), Math.imul(3, 4), Math.atan2(1, 1), Math.pow(2, 0.5), Math.log(0));
console.log(JSON.stringify({ a: [1, "x", null, undefined, () => 1], b: undefined, c: { d: 1.5, e: NaN }, "f g": true }), JSON.stringify([]), JSON.stringify("a\"b\n\u0001"), JSON.stringify(undefined));
console.log(JSON.stringify({ a: [1, 2], b: {} }, null, 2)); console.log(JSON.stringify({ a: 1, b: 2, c: { a: 3 } }, ["a", "c"]), JSON.stringify({ a: 1, b: "x" }, (k, v) => typeof v === "number" ? v + 1 : v), JSON.stringify({ toJSON() { return "custom"; } }));
console.log(JSON.parse('{"a":[1,2.5,-3e2,{"b":null}],"c":"\\u0041\\n\\ud83d\\ude00","d":true}'), JSON.parse("[1,2,3]", (k, v) => Array.isArray(v) ? v : v * 2));
try { JSON.parse("{bad"); } catch (e) { console.log(e.name); }
const m = new Map([["a", 1], [1, "one"], [NaN, "nan"]]); m.set("b", 2).delete("a"); console.log(m.size, m.get(NaN), m.get("1"), [...m.keys()], m, new Map([["k", { v: [1] }]]));
const s = new Set([1, 2, 2, "2", 0, -0]); console.log(s.size, s.has("2"), s, [...s].length, new Set([1, 2]).union(new Set([2, 3])), new Set([1, 2, 3]).difference(new Set([2])));
const mm = new Map([[1, 1], [2, 2], [3, 3]]); for (const [k] of mm) { if (k == 1) { mm.delete(2); mm.set(4, 4); } console.log("m", k); }
console.log(Object.keys({ b: 1, a: 2, 1: 3, 0: 4 }), Object.values("ab"), Object.entries({ x: 1 }), Object.assign({}, { a: 1 }, null, { b: 2 }), { ...{ a: 1 }, b: 2, ...[9] }, Object.fromEntries([["q", 1]]));
const fr = Object.freeze({ a: 1, n: { b: 2 } }); try { fr.a = 2; } catch (e) { console.log(e.name, fr.a); } fr.n.b = 3; console.log(Object.isFrozen(fr), fr);
const dp = {}; Object.defineProperty(dp, "x", { value: 1, enumerable: false }); try { dp.x = 2; } catch (e) { console.log(e.name); } console.log(dp.x, Object.keys(dp), Object.getOwnPropertyDescriptor(dp, "x"), Object.getOwnPropertyDescriptor({ get a() { return 1; } }, "a").set);
console.log(Object.getPrototypeOf([]) === Array.prototype, Object.create({ z: 1 }).z, "x" in { x: 1 }, 0 in [1], Object.is(-0, 0), Object.hasOwn({ a: 1 }, "a"), Object.groupBy([1, 2, 3], x => x % 2 ? "odd" : "even").odd);
const sym = Symbol("d"); const so = { [sym]: 1, a: 2 }; console.log(sym.toString(), sym.description, so, Object.keys(so), so[sym], Symbol.for("a") === Symbol.for("a"));
console.log([undefined, null, 1.5, "s", true, () => 1, class K { }, { a: { b: { c: { d: 1 } } } }, [[[[1]]]], -0, "it's"]);
console.log({ a: "x", "k-k": 1, 5: 2, get g() { return 1; }, set g(v) { } }, [], {}, [[]], Object.create(null), new (class Foo { a = 1 })());
console.log("a".concat("b", 1), [1, 2, 3] + "", {} + "", [] + [], [] == false, null == undefined, null == 0, "1" == 1, NaN != NaN, "b" > "a", 1 < 2 < 3, "10" < "9", 10 < "9", null >= 0);
console.log(Function.prototype.call.call(function () { return this.z; }, { z: 3 }), Math.max.apply(null, [1, 5]), (function (a, b) { return this.k + a + b; }).bind({ k: 1 }, 2)(3));
const wm = new WeakMap(), key = {}; wm.set(key, 1); console.log(wm.get(key), wm.has({}), new WeakSet([key]).has(key));
console.log([1, 2, 3, 4].values().map(x => x * 2).filter(x => x > 2).take(2).toArray(), 0.1 * 3, 1 / 3, 100, 1e-7, 123456789012345680000, 5e-324, 0xff, 1_000, .5 + .1, 9007199254740993, 0.000001, 4.35 * 100, 1.1 + 2.2);
console.log(1 / 0, -1 % 1, 5 % 0, 2 ** -1, 7 / 2 | 0, -7 >> 1, -7 >>> 28, 1 << 33, 5 & 3, 5 | 3, 5 ^ 3, 0.1 + 0.7, 1e300 * 1e10, 4294967296 | 0, 2 ** 53 + 2, 2 ** 31 * 2 ** 31);
const long = { alpha: "aaaaaaaaaaaaaaaaaaaaaaa", beta: "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", gamma: ["ccccccccccccccccccc", 1] }; console.log(long);
