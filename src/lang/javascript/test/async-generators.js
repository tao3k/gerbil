#lang :javascript
async function* count(n) { for (let i = 0; i < n; i++) { await null; const got = yield i; if (got) console.log("got", got); } return "end"; }
for await (const x of count(3)) console.log(x);
const c = count(2); console.log(await c.next(), await c.next("hi"), await c.next(), await c.next());
const d = count(5); await d.next(); console.log(await d.return("stop"), await d.next()); const e = count(5); await e.next(); try { await e.throw(new Error("in")); } catch (x) { console.log(x.message); }
async function* outer() { try { const r = yield* count(2); console.log("r", r); yield* [10, Promise.resolve(20)]; } finally { console.log("cleanup"); } } for await (const x of outer()) console.log("o", x);
for await (const x of outer()) { console.log("first", x); break; } const q = count(3); console.log(await Promise.all([q.next(), q.next(), q.next(), q.next()]));
class Src { async *[Symbol.asyncIterator]() { yield "a"; yield "b"; } async *m() { yield this.v; } v = 5 } const out = []; for await (const x of new Src()) out.push(x); for await (const x of new Src().m()) out.push(x); console.log(out);
async function* bad() { yield 1; throw new TypeError("bad"); } try { for await (const x of bad()) console.log(x); } catch (x) { console.log(x.name); }
console.log(Object.prototype.toString.call(count(1)), typeof count(1)[Symbol.asyncIterator]);
function* inner() { try { yield 1; yield 2; } finally { console.log("inner closed"); } } function* wrap() { yield* inner(); } for (const x of wrap()) break; const w = wrap(); w.next(); try { w.throw(new Error("t")); } catch (x) { console.log(x.message); }
