#lang :javascript
import { "make-point" as Point, "Point::t" as PointType, "make-color" as Color, table, "call-me" as callMe, boom } from "./interop";
import { "hash-ref" as hashRef, "string-append" as sa, iota, "vector-length" as vl } from ":gerbil/core";
const p = Point(3, 4); console.log(p.x, p.norm(), p.add(Point(1, 1)).y, p instanceof PointType);
p.x = 10; console.log(p.x); const q = new Point(5, 12); console.log(q.norm());
const c = new Color(1, 2, 3); console.log(c.g, hashRef(table, "a"), sa("x", "y"), iota(3));
for (const [k, v] of table) console.log(k, v); for (const i of iota(3)) console.log(i);
console.log(callMe((a, b) => a + b));
try { boom(); } catch (e) { console.log(e.message, e instanceof Error, String(e)); }
export class Account { #balance = 0; constructor(owner) { this.owner = owner; } deposit(n) { this.#balance += n; return this; } get balance() { return this.#balance; } }
export const total = xs => { let t = 0; for (const x of xs) t += x; return t; };
export async function slow(x) { await new Promise(r => setTimeout(r, 5)); if (x) throw new TypeError("late"); return "done"; }
export const config = { name: "cfg", list: [1, 2, 3] };
