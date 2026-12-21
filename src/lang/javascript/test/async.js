#lang :javascript
const log = (...a) => console.log(...a); const sleep = (ms, v) => new Promise(r => setTimeout(r, ms, v));
log("1"); setTimeout(() => log("timeout"), 0); Promise.resolve().then(() => log("micro 1")).then(() => log("micro 2")); queueMicrotask(() => log("queue")); (async () => { log("2"); await null; log("after await"); })(); log("3");
log(await sleep(5, "slept")); log(await Promise.all([1, sleep(5, 2), Promise.resolve(3)]), await Promise.race([sleep(50, "slow"), sleep(5, "fast")]), await Promise.allSettled([Promise.reject(1), 2]), await Promise.any([Promise.reject(1), sleep(1, "any")]));
try { await Promise.reject(new Error("no")); } catch (e) { log("caught", e.message); }
async function f(x) { try { return await g(x); } catch (e) { return "f:" + e; } finally { log("fin"); } } async function g(x) { if (x) throw x; return "ok"; } log(await f(0), await f("err"));
async function loop() { let s = 0; for (let i = 0; i < 5; i++) { s += await sleep(0, i); } return s; } log(await loop());
const thenable = { then(r) { r("thenable"); } }; log(await thenable);
await Promise.reject(1).catch(x => log("catch", x)).finally(() => log("finally")); for await (const x of [sleep(2, "a"), "b"]) log(x);
function* fib() { let [a, b] = [0, 1]; while (true) { yield a;[a, b] = [b, a + b]; } } const out = []; for (const x of fib()) { if (x > 50) break; out.push(x); } log(out.join());
function* two() { const x = yield 1; log("got", x); try { yield 2; } catch (e) { log("in gen", e); yield 3; } finally { log("gen finally"); } return 4; } const t = two(); log(t.next("ignored"), t.next("hello"), t.throw("boom"), t.next(), t.next());
const u = two(); u.next(); u.next(); log(u.return("early"), u.next()); function* del() { const r = yield* inner(); log("r", r); } function* inner() { yield "i"; return "ret"; } log([...del()]);
const iv = await new Promise(r => { let n = 0; const id = setInterval(() => { if (++n == 3) { clearInterval(id); r(n); } }, 1); }); log(iv); log(Promise.resolve(1), new Promise(() => { }), [1].values().next());
const obj = { async m() { return this.v; }, v: 8, *g() { yield this.v; } }; log(await obj.m(), [...obj.g()]); const { promise, resolve } = Promise.withResolvers(); setTimeout(resolve, 1, "wr"); log(await promise);
const r = await Promise.all([3, 1, 2].map(async n => { await sleep(n); return n * 2; })); log(r); await new Promise((_, rej) => rej("x")).then(null, e => log("rejected", e)); log("end");
