#lang :javascript
function f(n) { for (;;) { if (n > 5) break; n++; if (n == 3) continue; } return n; } console.log(f(0));
function nested() { for (let i = 0; i < 3; i++) { for (const j of [1, 2, 3]) { if (j === 2) continue; if (i === 1) return [i, j]; } } } console.log(nested());
function fin() { try { return "try"; } finally { console.log("finally runs"); } } console.log(fin());
function fin2() { try { throw 1; } catch (e) { return "c" + e; } finally { return "override"; } } console.log(fin2());
function fin3() { for (const i of [1, 2, 3]) { try { if (i == 2) continue; if (i == 3) break; console.log("i", i); } finally { console.log("f", i); } } return "end"; } console.log(fin3());
function fin4() { outer: while (true) { try { try { break outer; } finally { console.log("inner"); } } finally { console.log("outer"); } } return 1; } console.log(fin4());
try { try { throw new Error("a"); } finally { console.log("cleanup"); } } catch (e) { console.log(e.message); }
const it = { i: 0, [Symbol.iterator]() { return this; }, next() { return { value: this.i++, done: this.i > 5 }; }, return() { console.log("closed"); return {}; } };
for (const x of it) { if (x == 2) break; } const [p, q] = it; console.log(p, q);
try { for (const x of it) throw "inside"; } catch (e) { console.log("caught", e); }
var v = 1; function hoist() { console.log(v); var v = 2; return v; } console.log(hoist());
console.log(typeof later, later()); function later() { return "hoisted"; }
try { tdz; let tdz = 1; } catch (e) { console.log(e.name); }
{ function inner() { return "block"; } console.log(inner()); }
const fns = []; for (let i = 0, n = 3; i < n; i++) { fns.push(() => i); i += 0; } console.log(fns.map(f => f()));
const fns2 = []; for (var i = 0; i < 3; i++) fns2.push(() => i); console.log(fns2.map(f => f()));
let w = 0; do { w++; if (w == 2) continue; if (w > 4) break; } while (w < 10); console.log(w);
switch (3) { case 1: console.log("no"); default: console.log("default"); case 2: console.log("through"); break; case 4: console.log("no"); }
function sw(x) { switch (true) { case x < 0: return "neg"; case x === 0: { let y = "zero"; return y; } default: return "pos"; } } console.log(sw(-1), sw(0), sw(1));
for (const i of [1, 2, 3]) { switch (i) { case 2: continue; } console.log("sw", i); }
lbl: { console.log("in"); if (w) break lbl; console.log("never"); } console.log("after");
for (const [k, { a = "def" }] of Object.entries({ x: { a: 1 }, y: {} })) console.log(k, a);
let s = ""; for (const c of "héllo") s = c + s; console.log(s);
let i1 = 0, arr = [0, 0, 0]; arr[i1++] = i1++; console.log(arr, i1);
const order = []; const ob = { get a() { order.push("a"); return (x, y) => x + y; } }; const id = x => (order.push(x), x); console.log(ob.a(id(1), id(2)), order);
let a1 = null; a1 ??= 5; a1 &&= 6; let b1 = 0; b1 ||= 7; console.log(a1, b1);
let cc = (1, 2, 3); console.log(cc, void 0, !0, +"12", -"3", ~5, typeof undefined, typeof (() => 1), typeof Symbol(), typeof 1n);
if (0) console.log("x"); else if ("") console.log("y"); else console.log("z");
const big = 2n ** 100n; console.log(big, big % 7n, -big / 3n, 5n > 4, 2n == 2, 1n + 2n);
(function () { console.log(arguments.length, arguments[1], [...arguments].join("-")); })(1, 2, 3);
const fact = function me(n) { return n ? n * me(n - 1) : 1; }; console.log(fact(5));
const def = (a, b = a + 1, { c, d = b } = {}, ...r) => [a, b, c, d, r]; console.log(def(1), def(1, 2, { c: 3 }, 4, 5));
console.log(((a, b) => a)(), (() => ({ a: 1 }))());
{ let x = 1; { let x = 2; console.log(x); } console.log(x); }
let count = 0; const bump = () => ++count; bump(); bump(); console.log(count, count++ + ++count, count);

// a call of what isn't a function is an error when it runs, and not before
{
  const notOne = 5;
  let later;
  try { notOne(); } catch (e) { console.log(e instanceof TypeError); }
  try { later(); } catch (e) { console.log(e instanceof TypeError); }
  later = () => "now";
  console.log(later());
}
