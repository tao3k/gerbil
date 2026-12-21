#lang :javascript
const get = (o, k) => o[k], set = (o, k, v) => { const r = (o[k] = v); return r === v || r !== r; };
const attempt = f => { try { return f(); } catch (e) { return e.constructor.name; } };
const a = [10, 20, 30];
console.log([0, 2, 3, -1, 1.5, 4 / 2, 2.0000000001, "1", "01", "length", "-1", NaN, 1e10, null, true].map(k => String(get(a, k))).join());
console.log(set(a, 1, 21), set(a, 3, 40), a.length, set(a, "4", 50), a.length, set(a, 8, 90), a.length, a[6], set(a, -1, "minus"), a["-1"], set(a, 0.5, "half"), a[0.5], a.length, Object.keys(a).slice(-3).join());
a.length = 2; console.log(get(a, 1), get(a, 2), attempt(() => set(Object.freeze([1]), 0, 2)), attempt(() => set(Object.freeze([1]), 1, 2)), get(Object.freeze([7]), 0));
const fs = [function () { return this === undefined; }, () => 1, class { }]; console.log(get(fs, 0)(), fs[0](), get(fs, 1)(), typeof get(fs, 2), set(fs, 1, function () { return this; }), fs[1]() === fs, fs[1] === fs[1]);
console.log([..."aé€"].map((c, i) => get("aé€", i) === c).join(), get("abc", 3), get("abc", -1), get("abc", "1"), get("abc", "length"), attempt(() => get(null, 0)), attempt(() => set(undefined, 0, 1)), attempt(() => set("abc", 0, "x")));
const o = { 0: "zero", a: 1 }; console.log(get(o, 0), get(o, "0"), get(o, "a"), set(o, 1, "one"), o["1"], get(() => 1, "length"), get(5, "x"));
let n = 0; const arr = [1, 2, 3]; arr[n++] += 10; arr[n++]++; arr[n++] **= 2; console.log(arr.join(), n, arr[5] ??= "new", arr.length);
arr[(arr.length = 1, 0)] = "cut"; console.log(arr.join(), arr.length); const grow = [1]; for (let i = 0; i < grow.length && i < 20; i++) if (i < 9) grow[i + 1] = i; console.log(grow.join());
for (const T of [Int8Array, Uint8Array, Uint8ClampedArray, Int16Array, Uint16Array, Int32Array, Uint32Array, Float32Array, Float64Array]) {
  const t = new T(4), all = [0, 1, -1, 127, 128, 255, 256, 300.7, -300.7, 32768, 65535, 65536, 2147483648, 4294967295, 4294967296.5, 1e300, NaN, -0, Infinity, "12", "x", null, undefined, true, 0.1, 2.5, 3.5];
  console.log(T.name, all.map(x => { set(t, 1, x); return Object.is(get(t, 1), -0) ? "-0" : get(t, 1); }).join(" "), get(t, 0), get(t, 2), get(t, 4), get(t, -1), set(t, 4, 1), set(t, -1, 1), set(t, 1.5, 1), t.length, Object.keys(t).join(""), attempt(() => set(t, 0, 1n)), attempt(() => set(t, 9, Symbol())));
  const b = new ArrayBuffer(32), w = new T(b, 8, 2); w[0] = 5; w[1] = -3; console.log(new Uint8Array(b).join(" "), w.subarray(1)[0], new T([9, 8, 7])[2]);
}
const big = new BigInt64Array(2), ubig = new BigUint64Array(big.buffer); big[0] = -1n; console.log(ubig[0], big[0], big[1], big[2], attempt(() => { big[0] = 1; }));
const gone = new Uint8Array(4), other = new Float64Array(gone.buffer.slice(0), 0, 0); gone[0] = 1; gone.buffer.transfer(); console.log(gone[0], gone.length, set(gone, 0, 1), other[0]);
const late = new Uint8Array(2); late[0] = { valueOf() { late.buffer.transfer(); return 1; } }; console.log(late[0]);
const px = new Proxy([1, 2], { get: (t, k) => typeof k + k }); console.log(px[0], px[5]);
const self = { m: [function () { return this; }], s(x) { return x; } }; console.log(self.m[0]() === self.m, self.m[0](self.s(1)) === self.m, self.m.at(0)() === undefined, self.m[0](...[1]) === self.m, self.m?.[0]() === self.m, [function () { return this.length; }, 1, 2].slice(0)[0]());
