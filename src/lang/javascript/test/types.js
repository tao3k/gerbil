#lang :javascript
// Variables that are always numbers get faster code, which mustn't change what the program does
function show(name, ...values) {
  console.log(name, ...values.map(v => Object.is(v, -0) ? "-0" : typeof v + " " + String(v)));
}

// counters and sums
function sum(n) { let s = 0; for (let i = 0; i < n; i++) s += i; return s; }
show("sum", sum(1000), sum(0));
function floats(n) { let s = 0.5, t = 0; for (let i = 0; i < n; i++) { s = s * 1.5 + i; t = t + s / 2; } return s + t; }
show("floats", floats(10));
function down(n) { let r = []; for (let i = 5; i >= -2; i -= 2) r.push(i); for (let i = 3; i--;) r.push(i); return r.join(); }
show("down", down());
function bits(n) { let h = 0x811c9dc5; for (let i = 0; i < n; i++) { h = h ^ i; h = h * 16777619; h = h >>> 0; } return h; }
show("bits", bits(50), 0xffffffff & -1, 0xffffffff | 0, 0xffffffff >>> 0, 1e15 + 0.5);

// the end of the exact integers
{
  let a = 9007199254740991; const b = a; let c = b + 1; let d = c + 1; let e = -b - 1;
  show("large", a, c, d, e, e - 1, b * b, b - -b, c === d);
  let f = 4503599627370496; f += f; show("double", f, f + 1);
  let g = 9007199254740990; g++; g++; g++; show("over", g > 9007199254740990);
}
// a step past 2^53 rounds, though a fixnum has the bits for the exact sum
function stepped() { let x = 9007199254740990; x += 3; return x - 9007199254740990; }
function counted() { let x = 9007199254740990; x++; x++; x++; return x - 9007199254740990; }
function downward() { let x = -9007199254740990; x -= 3; let y = -9007199254740990; y--; y--; y--; return [x + 9007199254740990, y + 9007199254740990].join(); }
function looped() { let n = 0, last = 0; for (let i = 9007199254740989; n < 5; i++) { n++; last = i; } return last - 9007199254740989; }
function bounded() { const n = 9007199254740990; let c = 0, last = 0, top = 0; for (let i = 9007199254740985; i < n; i++) { c++; last = i; } for (let i = 9007199254740986; i <= 9007199254740990; i++) top = i; for (let i = 5; 0 < i; i--) c++; var j; for (j = 9007199254740988; j < n; j++) c++; return [c, last - n, top - n, j - n].join(); }
function reentered() { var i; const n = 9007199254740990; function r(d) { for (i = 9007199254740989; i < n; i++) if (d > 0) r(d - 1); } r(3); return i - n; }
show("rounded", stepped(), counted(), downward(), looped(), bounded(), reentered());

// -0
{
  let z = 0, n = -z, m = z * -5, f = -0.0, k = 5 % 5, l = -5 % 5;
  show("zero", z, n, m, f, k, l, 1 / n, n === z, n + z, f + f, f - z, 0 - z);
  let w = 1.5; w = -w; show("negative", w, -w, +w, ~w, ~z);
  let q = -0; show("minus zero", q, 1 / q, q + 0, q - 0);
}

// NaN and the infinities
{
  let nan = 0 / 0, inf = 1 / 0, x = 1.5;
  show("nan", nan, inf, nan === nan, nan !== nan, nan == nan, nan != nan, nan < x, nan >= x, !(nan < x), x < inf, -inf < x, inf - inf);
  let i = 7; show("mixed", i < x, i > x, i + x, i - x, i * x, i / x, i / 2, i / 7, i === 7.0, x + 0.5 === 2, (x + 0.5) | 0, i % 4, -i % 4, i ** 2, x ** 2);
  let h = x + 0.5; const arr = [10, 20, 30]; show("index", arr[h], [1.5, 2][x - 1.5], arr[x * 2 - 1]);
  let o = {}; o[h] = "two"; show("key", Object.keys(o)[0], o[2], `${h}`, h + "", JSON.stringify([h, x - x]));
  switch (h) { case 2: show("switch", h); break; default: show("switch none"); }
  show("same", Object.is(h, 2), new Map([[2, "a"]]).get(h), [1, 2].indexOf(h), [2].includes(h));
}

// variables that only look like numbers
function shadow() {
  let i = 1; const r = [];
  { let i = "a"; r.push(i + 1); i += 1; r.push(i); }
  (function (i) { r.push(i + 1); i++; r.push(i); })("5");
  for (const i of ["x"]) r.push(i + 1);
  try { throw "e"; } catch (i) { r.push(i + 1); }
  r.push(((i) => i + i)("z")); r.push([1].map(function i() { return typeof i; })[0]);
  i++; r.push(i); return r.join();
}
show("shadow", shadow());
function later() { let i = 1; const set = v => { i = v; }; const a = i + 1; set("s"); return a + i + 1; }
show("later", later());
function pattern() { let a = 1, b = 2; [a, b] = ["p", "q"]; let c = 3; ({ c } = { c: "r" }); let d = 4; ({ x: d = 5 } = {}); let e = 1; ({ y: [e] } = { y: ["s"] }); return a + 1 + b + 1 + c + 1 + d + 1 + e + 1; }
show("pattern", pattern());
function ofs() { let k = 0; for (k of ["a", "b"]); let m = 0; for (m in { key: 1 }); let [p] = [1, 2]; p += "x"; return k + 1 + m + 1 + p; }
show("of", ofs());
function empty() { let a; let b = 1; var c = 2; if (b > 5) a = 1; var c; b = b + c; return [a + 1, typeof a, b].join(); }
show("empty", empty());
function vars(n) { if (n) { var v = 1; } v = v + 1; for (var i = 0; i < 3; i++); for (var i = 0; i < 5; i++); return [v, i].join(); }
show("vars", vars(0), vars(1));
function args(a, b) { let x = 1; x += a; let y = 2; y = y * b; let z = 3; z -= a; let s = 1; s = s & b; return [x, y, z, s].map(v => typeof v + v).join(); }
show("args", args("7", "8"), args(1.5, 2), args(null, true), args({ valueOf() { return 4; } }, [3]));
function choose(c) { let a = c ? 1 : 2.5, b = c ? 1 : "s", d = (c, 5), e = c && 3, f = c || 4, g = null ?? 6; a += 1; b += 1; d += 1; e += 1; f += 1; g += 1; return [a, b, d, e, f, g].join(); }
show("choose", choose(true), choose(false), choose(0), choose("t"));
function logical() { let a = 0; a ||= 5; let b = 1; b &&= "x"; let c = 1; c ??= "y"; let d = 1; d ||= "n"; return [a + 1, b + 1, c + 1, d + 1].join(); }
show("logical", logical());

// BigInt
{
  let a = 1n; a++; let b = 5n; b += 2n; b = b * a; --b; show("bigint", a, b, -a, a & 3n, b / 2n, ~b);
  let i = 1; for (const f of [() => i + 1n, () => i & 1n, () => 1.5 * 2n, () => { i -= 1n; }, () => +a]) { try { f(); show("no error"); } catch (e) { show("error", e.name); } }
  show("compared", i < 2n, i == 1n, i === 1n, 1.5 > 1n);
}

// the order of evaluation and the values of updates
{
  let i = 1, f = 1.5; const r = [i + i++, i++ + i, i-- - --i, (i = 5) + i, i + (i = 2) * i, f + (f = 2.5), f++ + f, i += i++ + ++i, i];
  show("order", ...r); let t = 0; const g = () => { t = t + 1; return t; }; show("calls", t + g(), g() + t, t - g(), g() * t, t < g());
}

// closures, generators and async functions
function counters() { const fs = []; for (let i = 0; i < 3; i++) fs.push(() => i++ + 0.5); fs[0](); return fs.map(f => f()).join(); }
show("closures", counters());
function* gen() { let i = 0, f = 0.5; while (i < 3) { f = f * 2; const x = yield i + f; i++; if (x) i = i + 1; } return f; }
show("generator", [...gen()].join());
class Acc { total = 0; add(n) { let t = 0; for (let j = 0; j < n; j++) t += j * 0.5; this.total += t; return t; } }
show("class", new Acc().add(4), new Acc().add(0));
const K = 3, HALF = 0.5, NEG = -1; const useK = n => n * K + HALF * NEG;
show("constants", useK(2), K + HALF, K * K, K < HALF);
let top = 1; function setTop() { top = "changed"; } top++; setTop(); show("top", top + 1);
label: for (let i = 0; ; i++) { for (let j = 0; j < 5; j++) { if (j === 3) continue label; if (i === 2) { show("label", i, j); break label; } } }
(async () => { let i = 0; let f = 0.25; while (i < 3) { await null; f = f + i; i++; } show("async", i, f); })();
// numbers too large for an index
{
  const big = [1], o = {}; big[4294967296] = "a"; o[4294967296] = "b"; o[2 ** 40] = "c"; let k = 4294967295; k++;
  console.log(big.length, big[4294967296], big["4294967296"], big[k], o["4294967296"], o[k], o["1099511627776"], Object.keys(o).join(), k in o, delete o[k], o[k]);
}
