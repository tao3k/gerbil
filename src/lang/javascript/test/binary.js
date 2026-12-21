#lang :javascript
const show = console.log, view = x => ArrayBuffer.isView(x) && !(x instanceof DataView) ? `${x.constructor.name} ${Array.from(x, y => Object.is(y, -0) ? "-0" : String(y))}` : Array.isArray(x) ? String(x) : x;
const log = (...xs) => show(...xs.map(view));
const u = new Uint8Array([1, 2, 300, -1, 1.9, "7", NaN]); log(u, u.length, u.byteLength, u[2], u[99], 99 in u, 2 in u);
const b = new ArrayBuffer(8), dv = new DataView(b), w = new Uint16Array(b, 2, 2); dv.setInt32(0, -2); dv.setUint16(4, 0x1234, true); log(new Uint8Array(b), w, dv.getInt32(0), dv.getUint32(0), dv.getUint8(4), dv.getInt16(4), dv.getUint16(4, true));
dv.setFloat64(0, Math.PI); log(dv.getFloat64(0), dv.getFloat64(0, true), dv.getFloat32(0)); dv.setFloat32(4, 1.1, true); log(dv.getFloat32(4, true)); dv.setBigInt64(0, -5n); log(dv.getBigInt64(0), dv.getBigUint64(0), dv.getInt8(7));
log(new Uint8ClampedArray([300, -5, 1.5, 2.5, 0.5, NaN, Infinity]), new Int8Array([200, 128, -129]), new Int16Array([40000]), new Uint32Array([-1]), new Int32Array([2 ** 31, 2 ** 32 + 5]), new Float32Array([1.1, 1e40, -0]), new Float64Array([1.1, NaN]), new BigInt64Array([2n ** 63n, -1n]), new BigUint64Array([-1n]));
const s = new Float64Array([3, NaN, -0, 0, -Infinity, 1]); log(s.sort(), s.toSorted((a, b) => b - a), s.toReversed(), s.with(0, 9));
log(u.map(x => x * 2), u.filter(x => x > 1), u.slice(1, 3), u.subarray(1, 3), u.indexOf(2), u.includes(255), u.join("-"), u.reduce((a, b) => a + b), [...u], u.at(-2), u.toString());
const sub = u.subarray(2, 5); sub[0] = 99; log(u[2], sub.byteOffset, sub.buffer === u.buffer, sub.fill(5), u); u.set([7, 8], 1); u.set(u.subarray(0, 3), 3); log(u, u.copyWithin(0, 3), u.reverse());
log(Uint8Array.from("123"), Uint8Array.from({ length: 3 }, (_, i) => i * i), Uint16Array.of(1, 2), Uint8Array.BYTES_PER_ELEMENT, new Uint8Array(3), new Uint8Array(new Set([1, 2])), new Uint8Array({ length: 2, 0: 5 }));
for (const f of [() => new Uint16Array(b, 1), () => new Uint8Array(b, 9), () => new Uint8Array(-1), () => dv.getInt32(6), () => Uint8Array(2), () => u.set([1], 99), () => new BigInt64Array([1]), () => { u.with(99, 1); }]) try { f(); log("no error"); } catch (e) { log(e.name); }
log(Object.prototype.toString.call(u), u instanceof Uint8Array, ArrayBuffer.isView(u), ArrayBuffer.isView(b), b.slice(6).byteLength, Object.keys(new Uint8Array(2)), JSON.stringify(new Uint8Array(2)), Object.getPrototypeOf(Uint8Array).name);
u.foo = 1; u["-1"] = 5; u[100] = 3; log(u, u["-1"], Object.entries(new Uint8Array([5, 6]))); const t = b.transfer(4); log(t.byteLength, b.byteLength, b.detached, w.length);
log([...new TextEncoder().encode("héllo €😀")], new TextDecoder().decode(new Uint8Array([104, 195, 169, 240, 159, 152, 128])));
class V extends Uint8Array { sum() { return this.reduce((a, b) => a + b, 0); } } log(new V([1, 2, 3]).sum(), new V(2).length); for (const [i, x] of new Uint8Array([4, 5]).entries()) log(i, x);
log(Math.abs(-3), [1, 2, 1].lastIndexOf(1, 1), [1, 2, 1].lastIndexOf(1, -3), [1, 2].includes(1, 1));
