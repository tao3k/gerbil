#lang :javascript
class A { #x = 1; #secret() { return this.#x * 10; } get x() { return this.#x; } set x(v) { this.#x = v; } secret() { return this.#secret(); } static #n = 5; static n() { return A.#n++; } static has(o) { return #x in o; } static { this.ready = "yes"; } }
const a = new A(); a.x = 4; a.x++; console.log(a.x, a.secret(), A.n(), A.n(), A.has(a), A.has({}), A.ready);
class B extends A { constructor(y) { super(); this.y = y; } toString() { return `B(${this.y})`; } get [`z${1}`]() { return super.x + 1; } static create() { return new this(7); } ["computed" + 1] = 3; static s = B.name + "!"; }
const b = B.create(); console.log(`${b}`, b.z1, b.computed1, B.s, b.constructor.name, b);
console.log(Object.getPrototypeOf(B) === A, B.prototype instanceof A, typeof B);
try { A(); } catch (e) { console.log(e instanceof TypeError, e.name); }
try { new (class extends A { constructor() { this.x = 1; } })(); } catch (e) { console.log(e.name); }
class MyError extends Error { constructor(m, code) { super(m); this.name = "MyError"; this.code = code; } }
try { throw new MyError("bad", 42); } catch (e) { console.log(String(e), e.code, e instanceof MyError, e instanceof Error, e.message); }
class Stack extends Array { top() { return this[this.length - 1]; } }
const s = new Stack(); s.push(1, 2, 3); console.log(s.top(), s.length, s instanceof Stack, Array.isArray(s));
const o = { __proto__: { hi() { return "hi " + this.n; } }, n: 1, hi() { return super.hi() + "!"; } }; console.log(o.hi());
function Old(a) { if (!new.target) return new Old(a); this.a = a; } Old.prototype.show = function () { return "old " + this.a; };
console.log(Old(3).show(), new Old(4).show(), Old.prototype.constructor === Old);
class C { static f = () => this.name; g = () => this.v; v = 9 } console.log(C.f(), (0, new C().g)());
const { g } = new C(); console.log(g());
let C2 = class Inner { who() { return Inner.name; } }; console.log(new C2().who(), C2.name, (class { }).name === "");
class E1 { constructor() { return { other: 1 }; } } console.log(new E1().other);
console.log(Object.getOwnPropertyNames(A.prototype).join(), Object.keys(b).join());
class G { *[Symbol.iterator]() { yield 1; yield* [2, 3]; } } console.log([...new G()], Math.max(...new G()));
class D { static async go() { return await 5; } } D.go().then(x => console.log("async", x));
console.log([A, B].map(c => c.name).join());
class Temp { constructor(c) { this.c = c; } [Symbol.toPrimitive](hint) { return hint === "string" ? this.c + "C" : this.c; } } const t = new Temp(20); console.log(`${t}`, t + 1, t * 2, t > 10);
