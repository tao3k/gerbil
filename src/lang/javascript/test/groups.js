#lang :javascript
// Assignments one after the other to properties of the same object are done at once if possible
function keys(o) { return Object.getOwnPropertyNames(o).map(k => k + "=" + (typeof o[k] === "function" ? "f()" : JSON.stringify(o[k]))).join(" "); }
function attempt(f) { try { return f(); } catch (e) { return e.name; } }
const log = [];

class P { constructor(x, y) { this.x = x; this.y = y; this.sum = 0; this.list = []; this.map = {}; this.f = () => this.x; this.n = null; this.u = undefined; } }
for (let i = 0; i < 3; i++) { const p = new P(i, "s" + i); p.list.push(i); p.map.k = i; console.log(keys(p), p.f(), p.f.name === ""); }
console.log(new P(1, 2).list === new P(1, 2).list);
class Q extends P { constructor(x) { super(x, 1); this.z = x; this.y = 5; this.w = this.z; this.v = 1; } }
for (let i = 0; i < 3; i++) console.log(keys(new Q(i)));
class Early extends P { constructor() { this.a = 1; this.b = 2; super(); } }
console.log(attempt(() => new Early()), attempt(() => new Early()));

// the same place with other objects
function init(o, a, b) { o.a = a; o.b = b; o.c = 1; return o; }
const setter = { set b(v) { log.push("set b " + v); } }, readonly = Object.freeze({ a: 1 });
const kinds = [() => ({}), () => ({ a: 0 }), () => ({ c: 0, b: 0 }), () => ({ z: 1 }), () => Object.create(null), () => Object.create(setter), () => [1, 2],
  () => new P(1, 2), () => class { }, () => Object.create(Object.create({ a: 9 })), () => new Proxy({}, { set(t, k, v) { log.push("proxy " + k); t[k] = v; return true; } }),
  () => Object.create(readonly), () => Object.freeze({}), () => Object.freeze({ a: 1, b: 2, c: 3 }), () => Object.preventExtensions({ a: 1 }), () => Object.seal({ a: 1, b: 2, c: 3 }),
  () => null, () => undefined, () => 5, () => "s", () => new Uint8Array(2), () => new Map()];
for (let round = 0; round < 3; round++) kinds.forEach((make, i) => { const o = make(); const r = attempt(() => keys(init(o, 1, "b"))); console.log(round, i, r, o === null || typeof o !== "object" ? "" : keys(o)); });
console.log(log.join()); log.length = 0;

// a prototype that changes between two objects
function T() { this.p = 1; this.q = 2; }
const made = [new T(), new T()]; T.prototype.q = 7; made.push(new T());
Object.defineProperty(T.prototype, "q", { set(v) { log.push("q " + v); }, get() { return "got"; }, configurable: true }); made.push(new T());
delete T.prototype.q; made.push(new T()); Object.defineProperty(Object.prototype, "p", { set(v) { log.push("p " + v); }, configurable: true }); made.push(new T());
delete Object.prototype.p; made.push(new T()); Object.defineProperty(T.prototype, "p", { value: 3, configurable: true }); console.log(attempt(() => new T()));
Object.setPrototypeOf(T.prototype, null); delete T.prototype.p; made.push(new T()); T.prototype = { other: 1 }; made.push(new T());
console.log(made.map(o => Object.keys(o).join("") + o.q).join(), log.join()); log.length = 0;

// a setter that changes the variables
{
  let target = { set first(v) { target = other; value = "new"; log.push(v); } }, other = {}, value = "old";
  const before = target; target.first = value; target.second = value; target.third = 1.5;
  console.log(keys(other), Object.keys(before).join(), log.join());
}
// the same key twice, special keys, and values that do something
{
  const o = {}; o.a = 1; o.b = 2; o.a = 3; o.c = 4; console.log(keys(o));
  const p = {}; p.x = 1; p.__proto__ = setter; p.y = 2; p.z = 3; console.log(keys(p), Object.getPrototypeOf(p) === setter);
  const q = []; q.a = 1; q.length = 0; q.b = 2; q.c = 3; console.log(q.length, Object.keys(q).join());
  const r = {}; r.a = 1; r.b = r.a + 1; r.c = r.b + 1; r.d = r; r.e = 2; console.log(r.b, r.c, r.d === r, r.e);
  let n = 1, f = 0.5; const s = {}; s.a = n + 1; s.b = n * f; s.c = -1; s.d = f < 1; s.e = n; n = 5; console.log(keys(s));
  const g = {}; console.log(attempt(() => { g.a = 1; g.b = later; g.c = 2; let later = 1; }), keys(g));
  const h = {}; (h.a = 1), (h.b = 2); h.run = function () { return this.a; }; h.K = class { }; h.go = function named() { return named.name; }; console.log(keys(h), h.run(), h.run.name, h.go());
}
function many(o) { o.a = 1; o.b = 2; o.c = 3; return o; }
for (const size of [61, 62, 63, 64, 70]) { const o = {}; for (let i = 0; i < size; i++) o["k" + i] = i; many(o); many(o); const p = {}; for (let i = 0; i < size; i++) p["k" + i] = i; many(p); console.log(Object.keys(p).length, p.a + p.b + p.c, p.k3, Object.keys(p).slice(-3).join()); }

// methods that are in the prototype
class A { m() { return "A"; } k() { return "k"; } } class B extends A { } class C extends A { m() { return "C" + super.m(); } }
const call = o => attempt(() => o.m()), objects = [new A(), new B(), new C(), new A(), { m() { return "own"; } }, { m: 1 }, {}];
console.log(objects.map(call).join(), objects.map(call).join());
const a = new A(); console.log(call(a)); A.prototype.m = () => "changed"; console.log(call(a)); a.m = () => "mine"; console.log(call(a)); delete a.m; console.log(call(a));
Object.defineProperty(A.prototype, "m", { get() { return () => "getter"; }, configurable: true }); console.log(call(a), call(a)); delete A.prototype.m; console.log(call(a), call(new B()), call(new C()));
A.prototype.m = 5; console.log(call(a)); Object.setPrototypeOf(a, { m() { return "other"; } }); console.log(call(a), call(new A()));
