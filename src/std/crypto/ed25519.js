// Ed25519 (RFC 8032) for evp.ss, which includes this file as an expression: a function of evp.js.
// It accepts the same signatures as openssl. The steps don't depend on the key, but the time
// that the engine needs for a bigint can.
(evp) => {
  const P = 2n ** 255n - 19n;
  const L = 2n ** 252n + 27742317777372353535851937790883648493n;
  const mod = (x, m = P) => { const r = x % m; return r < 0n ? r + m : r; };
  const power = (x, n) => {
    let r = 1n;
    for (; n; n >>= 1n) { if (n & 1n) r = r * x % P; x = x * x % P; }
    return r;
  };
  const invert = (x) => power(x, P - 2n);
  const D = mod(-121665n * invert(121666n)), D2 = 2n * D % P;
  const ROOT = power(2n, (P - 1n) / 4n);                   // of -1

  const toNumber = (bytes) => {
    let hex = '0x';
    for (let i = bytes.length; i--;) hex += bytes[i].toString(16).padStart(2, '0');
    return BigInt(hex);
  };
  const toBytes = (n) => {
    const hex = n.toString(16).padStart(64, '0');
    return Uint8Array.from({ length: 32 }, (item, i) => parseInt(hex.substr(62 - 2 * i, 2), 16));
  };
  const hash = (...parts) =>
    evp.final(parts.reduce((c, part) => evp.update(c, part), evp.init({}, evp.digests.sha512)));

  // Points are [X, Y, Z, T], with x = X/Z, y = Y/Z and xy = T/Z. This is right for all of them.
  const ZERO = [0n, 1n, 1n, 0n];
  const add = ([X1, Y1, Z1, T1], [X2, Y2, Z2, T2]) => {
    const a = (Y1 - X1) * (Y2 - X2) % P, b = (Y1 + X1) * (Y2 + X2) % P;
    const c = T1 * T2 % P * D2 % P, d = 2n * Z1 * Z2 % P;
    const e = b - a, f = d - c, g = d + c, h = b + a;
    return [mod(e * f), mod(g * h), mod(f * g), mod(e * h)];
  };
  const negate = ([X, Y, Z, T]) => [mod(-X), Y, Z, mod(-T)];
  // 4 bits at a time
  const table = (point) => {
    const points = [ZERO];
    for (let i = 1; i < 16; i++) points.push(add(points[i - 1], point));
    return points;
  };
  const multiply = (points, n) => {
    let r = ZERO;
    for (let shift = 252n; shift >= 0n; shift -= 4n) {
      for (let i = 0; i < 4; i++) r = add(r, r);
      r = add(r, points[Number(n >> shift & 15n)]);
    }
    return r;
  };
  const encode = ([X, Y, Z]) => {
    const z = invert(Z);
    return toBytes(Y * z % P | (X * z % P & 1n) << 255n);
  };
  // => undefined when it isn't a point
  const decode = (bytes) => {
    const n = toNumber(bytes), y = (n & 2n ** 255n - 1n) % P;
    const u = mod(y * y - 1n), v = mod(D * y * y + 1n);
    let x = u * power(v, 3n) % P * power(u * power(v, 7n) % P, (P - 5n) / 8n) % P;
    const square = v * x % P * x % P;
    if (square !== u) {
      if (square !== mod(-u)) return undefined;
      x = x * ROOT % P;
    }
    if ((x & 1n) !== n >> 255n) x = mod(-x);
    return [x, y, 1n, x * y % P];
  };

  let base;                     // the table of the base point
  const multiplyBase = (n) => {
    base ??= table(decode(toBytes(4n * invert(5n) % P)));
    return multiply(base, n);
  };
  const expand = (seed) => {
    const h = hash(seed);
    h[0] &= 248; h[31] = h[31] & 127 | 64;
    return { secret: toNumber(h.subarray(0, 32)), prefix: h.subarray(32) };
  };

  // Keys are { secret?, public }, with the 32 bytes of each
  const privateKey = (seed) => ({ secret: seed, public: encode(multiplyBase(expand(seed).secret)) });
  return {
    generate: () => privateKey(globalThis.crypto.getRandomValues(new Uint8Array(32))),
    privateKey: (bytes) => bytes.length === 32 ? privateKey(bytes.slice()) : undefined,
    publicKey: (bytes) => bytes.length === 32 ? { public: bytes.slice() } : undefined,
    sign(key, message) {
      const { secret, prefix } = expand(key.secret);
      const r = toNumber(hash(prefix, message)) % L;
      const R = encode(multiplyBase(r));
      const k = toNumber(hash(R, key.public, message)) % L;
      const signature = new Uint8Array(64);
      signature.set(R);
      signature.set(toBytes((r + k * secret) % L), 32);
      return signature;
    },
    verify(key, message, signature) {
      if (signature.length !== 64) return false;
      const R = signature.subarray(0, 32), s = toNumber(signature.subarray(32));
      const A = decode(key.public);
      if (s >= L || !A) return false;
      const k = toNumber(hash(R, key.public, message)) % L;
      const expected = encode(add(multiplyBase(s), multiply(table(negate(A)), k)));
      return expected.every((byte, i) => byte === R[i]);
    },
  };
}
