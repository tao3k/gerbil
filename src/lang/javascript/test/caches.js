#lang :javascript
// each function is one place in the program, which sees objects that change
const read = o => o.x, write = (o, v) => { o.x = v; return o.x; }, call = (o, ...a) => o.m(1), size = o => o.length;
const attempt = f => { try { return f(); } catch (e) { return e.constructor.name; } };
const twice = f => [f(), f(), f()].join();
// values that look like a miss
console.log([{ x: false }, { x: undefined }, { x: null }, { x: 0 }, {}].map(o => twice(() => String(read(o)))));
// own, inherited, shadowed, deleted
class A { m(n) { return "A" + n + this.x; } } class B extends A { } class C extends B { m(n) { return "C" + super.m(n); } }
const a = new A, b = new B, c = new C;
console.log(twice(() => call(a)), twice(() => call(b)), twice(() => call(c)));
B.prototype.m = function (n) { return "B" + n; }; console.log(call(a), call(b), call(c));
delete B.prototype.m; console.log(call(a), call(b), call(c));
A.prototype.m = n => "new" + n; console.log(call(a), call(b), call(c));
b.m = () => "own"; console.log(call(b), call(new B)); delete b.m; console.log(call(b));
// the prototype is replaced, and a property that wasn't there comes
const p1 = { x: 1 }, p2 = { x: 2 }, q = Object.create(p1);
console.log(twice(() => read(q))); Object.setPrototypeOf(q, p2); console.log(read(q)); p2.x = 3; console.log(read(q));
const none = Object.create(Object.create(null)); console.log(twice(() => read(none)));
Object.getPrototypeOf(none).x = "now"; console.log(read(none));
const plain = {}; console.log(read(plain)); Object.prototype.x = "all"; console.log(read(plain), read([]), read("s"), read(1), read(() => 1)); delete Object.prototype.x; console.log(read(plain));
// getters and setters
let log = []; const g = { get x() { log.push("get"); return 5; }, set x(v) { log.push("set" + v); } };
console.log(twice(() => read(g)), twice(() => write(g, 7)), log.join()); log = [];
const base = {}; const d1 = Object.create(base), d2 = Object.create(base), d3 = Object.create(base);
write(d1, 1); Object.defineProperty(base, "x", { set(v) { log.push("base" + v); }, get() { return "g"; }, configurable: true });
console.log(write(d2, 2), write(d1, 3), log.join(), Object.keys(d2).length);
Object.defineProperty(base, "x", { value: "fixed", writable: false }); console.log(attempt(() => write(d3, 3)), write(d1, 4));
// frozen, sealed, not extensible, with one shape
const mk = () => ({ y: 1 }), full = () => ({ x: 1 });
write(mk(), 1); console.log(attempt(() => write(Object.freeze(mk()), 2)), attempt(() => write(Object.preventExtensions(mk()), 2)), write(mk(), 3));
write(full(), 1); console.log(attempt(() => write(Object.freeze(full()), 2)), write(Object.seal(full()), 2), write(Object.preventExtensions(full()), 9));
const ro = full(); Object.defineProperty(ro, "x", { writable: false }); console.log(attempt(() => write(ro, 2)), read(ro));
// exotic objects at the same place
const px = new Proxy({}, { get: (t, k) => "proxy " + String(k), set(t, k, v) { log.push("trap " + v); t[k] = v; return true; } });
console.log([{}, [], px, new Uint8Array(2), Object.create([]), Object.create(px)].map(o => [read(o), size(o)].join()));
for (const o of [{}, [], px, {}, new Map]) write(o, 8); console.log(log.at(-1));
const arr = [1, 2]; write(arr, "named"); console.log(size(arr), read(arr), arr.length = 1, size(arr), size({ length: 9 }), size("four"), size((a, b) => 1), attempt(() => size(null)), attempt(() => read(undefined)));
// functions are objects too
function F() { } const fs = [F, class { static x = 1; }, () => 2]; for (const f of fs) console.log(read(f), write(f, "f"), read(f), typeof f.prototype);
class S1 { static m(n) { return "static" + n; } } class S2 extends S1 { } console.log(call(S1), call(S2), call(S2)); S1.m = () => "changed"; console.log(call(S2));
// many shapes
let sum = 0; for (let i = 0; i < 300; i++) { const o = {}; o["k" + i] = 1; o.x = i; sum += read(o) + write(o, 1); } console.log(sum);
const big = {}; for (let i = 0; i < 100; i++) big["k" + i] = i; big.x = "big"; console.log(twice(() => read(big)), write(big, 2), big.k99);
// new
function Old(v) { this.x = v; } Old.prototype.m = function () { return "old" + this.x; }; const make = (K, v) => new K(v);
console.log(call(make(Old, 1)), call(make(Old, 2))); Old.prototype = { m: () => "other" }; console.log(call(make(Old, 3)), make(Old, 4) instanceof Old);
console.log(make(Array, 3).length, make(Map).size, make(A) instanceof A, make(C) instanceof B, attempt(() => make(x => x)), attempt(() => make(false)), attempt(() => make(parseInt)), make(function () { return { x: "r" }; }).x);
class V { constructor(n) { if (n > 0) this.next = new V(n - 1); this.n = n; for (let i = 0; i < n; i++) this["f" + i] = i; } } for (let i = 0; i < 3; i++) console.log(JSON.stringify(new V(i)));
class W extends Array { x = "w"; } const w = new W; w.push(1); console.log(size(w), read(w), read(new W), w instanceof W);
console.log(Reflect.construct(A, [], C) instanceof C, Reflect.construct(V, [0], B) instanceof B);
// fields and private names, where a class is evaluated more than once
const K = () => class { #p = 1; q = 2; inc() { this.#p += this.q; return this.#p; } static has(o) { return #p in o; } static get(o) { return o.#p; } #h() { return this.#p * 100; } h() { return this.#h(); } };
const K1 = K(), K2 = K(), k1 = new K1, k2 = new K2; console.log(twice(() => k1.inc()), k2.inc(), k1.h(), k2.h(), K1.has(k2), K1.get(k1), attempt(() => K1.get(k2)), attempt(() => K1.get(Object.create(k1))), attempt(() => k1.inc.call({ q: 1 })));
class G { #v = 0; get v() { return this.#v; } set v(n) { this.#v = n; } get #w() { return "w" + this.#v; } w() { return this.#w; } } const gg = new G; gg.v = 4; gg.v++; console.log(gg.v, gg.w(), gg.w());
class N { x = 1; } class M extends N { x = super.toString === undefined; y = this.x; } console.log(JSON.stringify([new M, new M]));
// literals
let t = 0; const lit = n => ({ a: ++t, b: n, "c d": ++t, f() { return this.b; }, e: ++t, a: "again", ...{ z: t }, ["k" + n]: n, get h() { return this.a; } }); for (let i = 0; i < 3; i++) { const l = lit(i); console.log(Object.keys(l).join(), l.a, l.f(), l.h, l["c d"]); }
const l1 = { f: function () { return this.v; }, v: 1 }, l2 = { f: l1.f, v: 2 }; console.log(l1.f(), l2.f(), { f: l1.f }.f(), l2.f === l1.f, l1.f.name, { __proto__: A.prototype, x: 1 } instanceof A);
// nested calls, order of evaluation
const o1 = { m(...a) { return "(" + a.join() + ")"; } }; console.log(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(o1.m(1, 2)))))))))))));
const seq = []; const s = n => { seq.push(n); return n; }; const oo = { x: 1, m: (...a) => a.length }; (seq.push("o"), oo).m(s(1), s(2), (oo.m = () => "late", s(3))); (seq.push("p"), oo).x = s(4); oo.x += s(5); console.log(seq.join(), oo.x, oo.m());
oo.x ??= s(6); oo.n ??= s(7); oo.x &&= 0; oo.x ||= "or"; console.log(oo.x, oo.n, seq.length, oo?.x, oo.none?.x, oo?.m?.());
