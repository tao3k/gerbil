#lang :javascript
const log = []; const p = new Proxy({ a: 1, b: 2 }, {
  get(t, k, r) { log.push("get " + String(k)); return Reflect.get(t, k, r); }, has(t, k) { log.push("has " + String(k)); return k in t; },
  set(t, k, v, r) { log.push("set " + String(k)); t[k] = v; return true; }, deleteProperty(t, k) { log.push("delete " + String(k)); return delete t[k]; },
  ownKeys(t) { log.push("ownKeys"); return Reflect.ownKeys(t); }, getOwnPropertyDescriptor(t, k) { log.push("gopd " + String(k)); return Reflect.getOwnPropertyDescriptor(t, k); },
  defineProperty(t, k, d) { log.push("define " + String(k)); return Reflect.defineProperty(t, k, d); } });
p.a; p.c = 3; "a" in p; delete p.b; console.log(Object.keys(p), log.join("|")); log.length = 0; Object.defineProperty(p, "z", { value: 1, enumerable: true }); const { a, ...rest } = p; console.log(a, rest, JSON.stringify(p), Object.hasOwn(p, "a")); console.log(log.includes("define z"));
const neg = new Proxy([1, 2, 3], { get: (t, k, r) => typeof k === "string" && /^-\d+$/.test(k) ? t[t.length + +k] : Reflect.get(t, k, r) }); console.log(neg[-1], neg[0], neg.length, neg.map(x => x * 2), [...neg], Array.isArray(neg));
const fp = new Proxy(function add(a, b) { return a + b; }, { apply(t, th, args) { return t(...args) * 10; }, construct(t, args) { return { made: args }; } }); console.log(fp(1, 2), new fp(1, 2), typeof fp, fp.name, fp.length, fp.call(null, 3, 4));
const inherits = Object.create(new Proxy({}, { get: (t, k) => "dflt " + String(k) })); inherits.own = 1; console.log(inherits.own, inherits.other);
const { proxy, revoke } = Proxy.revocable({}, {}); revoke(); try { proxy.x; } catch (e) { console.log(e.name); } try { new Proxy({}, { set: () => false }).x = 1; } catch (e) { console.log(e.name); } try { Proxy({}, {}); } catch (e) { console.log(e.name); }
console.log(Reflect.has({ x: 1 }, "x"), Reflect.ownKeys({ b: 1, 1: 1, [Symbol.iterator]: 1 }), Reflect.apply(Math.max, null, [1, 2]), Reflect.construct(Date, [0]).getTime(), Reflect.getPrototypeOf([]) === Array.prototype, Reflect.defineProperty(Object.freeze({}), "x", { value: 1 }), Reflect.set(Object.freeze({ a: 1 }), "a", 2));
class A { constructor() { this.t = new.target.name; } } class B { } console.log(Reflect.construct(A, [], B).t, Reflect.construct(A, [], B) instanceof B);
console.log(Reflect.get({ get x() { return this.y; } }, "x", { y: 5 }), Reflect.isExtensible({}), Reflect.deleteProperty({ a: 1 }, "a"), Reflect.getOwnPropertyDescriptor({ a: 1 }, "a"));
console.log(encodeURIComponent("a b&c/é€😀'"), encodeURI("http://x.y/a b?q=é&r#h"), decodeURIComponent("%E2%82%AC%20%F0%9F%98%80"), decodeURI("%2Fa%20b%23"));
for (const s of ["%", "%E2%82", "%C0%80", "%zz", "%FF", "%ED%A0%80"]) try { decodeURIComponent(s); console.log("no error"); } catch (e) { console.log(e.name, e instanceof URIError); }
const c = { d: new Date(0), m: new Map([[1, { x: [1] }]]), s: new Set([1]), r: /x/gi, a: [1, , 3].fill(2, 1, 2), u: new Uint8Array([1, 2]), n: null }; c.self = c; const q = structuredClone(c);
console.log(q !== c, q.self === q, q.m.get(1), q.m.get(1) !== c.m.get(1), q.s, q.r, q.a, q.u, q.d, q.n); try { structuredClone(() => 1); } catch (e) { console.log(e.name); }
console.log(globalThis.Math === Math, typeof globalThis.setTimeout, globalThis.globalThis === globalThis, "Array" in globalThis); globalThis.mine = 4; console.log(globalThis.mine, typeof performance.now());
const ag = new AggregateError([new TypeError("x")], "many"); console.log(ag.name, ag.message, ag.errors.length, ag instanceof Error, new URIError("u").name, new EvalError("e") instanceof Error);
console.log(Array.prototype.map.call("abc", x => x + x), Array.prototype.slice.call({ length: 2, 0: "a", 1: "b" }), Array.prototype.join.call({ length: 2, 0: 1 }, "+")); const al = { length: 1, 0: "q" }; Array.prototype.push.call(al, "r"); console.log(al);
(function () { console.log(Array.prototype.slice.call(arguments, 1), arguments.length); })(1, 2, 3);
