// The digests, HMAC and scrypt for evp.ss, which includes this file as an expression.
// Names can't start with an underscore, as those are names of gambit.
(() => {
  const rotl = (x, n) => x << n | x >>> 32 - n;
  const rotr = (x, n) => x >>> n | x << 32 - n;

  // The constants of SHA-2 are the first 64 bits of the fractions of roots of primes.
  const primes = [];
  for (let i = 2; primes.length < 80; i++) if (primes.every((p) => i % p)) primes.push(i);
  const fraction = (n, power) => {
    const scaled = BigInt(n) << 64n * BigInt(power);
    let root = 0n;
    for (let bit = 1n << 72n; bit; bit >>= 1n) if ((root + bit) ** BigInt(power) <= scaled) root += bit;
    return [Number(root >> 32n & 0xffffffffn) | 0, Number(root & 0xffffffffn) | 0];
  };
  const K512 = Int32Array.from(primes.flatMap((p) => fraction(p, 3)));
  const H512 = Int32Array.from(primes.slice(0, 8).flatMap((p) => fraction(p, 2)));
  const H384 = Int32Array.from(primes.slice(8, 16).flatMap((p) => fraction(p, 2)));
  const high = (pairs) => pairs.filter((item, i) => i % 2 === 0);
  const K256 = high(K512).slice(0, 64), H256 = high(H512);
  const H224 = H384.filter((item, i) => i % 2 === 1);

  const bigWord = (b, i) => b[i] << 24 | b[i + 1] << 16 | b[i + 2] << 8 | b[i + 3];
  const littleWord = (b, i) => b[i] | b[i + 1] << 8 | b[i + 2] << 16 | b[i + 3] << 24;
  const bigBytes = (h, size) => Uint8Array.from({ length: size }, (item, i) => h[i >> 2] >>> 24 - 8 * (i & 3));
  const littleBytes = (h, size) => Uint8Array.from({ length: size }, (item, i) => h[i >> 2] >>> 8 * (i & 3));

  // MD5, SHA-1, SHA-2 and RIPEMD-160 end with a 1 bit, zeros and the length in bits
  const finish = (big, lengthSize) => (c) => {
    const { block, compress, size } = c.md;
    const end = c.n + 1 + lengthSize > block ? 2 * block : block;
    const last = new Uint8Array(end);
    last.set(c.buffer.subarray(0, c.n));
    last[c.n] = 0x80;
    const low = c.length % 0x20000000 * 8, hi = Math.floor(c.length / 0x20000000);
    for (let i = 0; i < 4; i++) {
      last[big ? end - 1 - i : end - 8 + i] = low >>> 8 * i;
      last[big ? end - 5 - i : end - 4 + i] = hi >>> 8 * i;
    }
    for (let i = 0; i < end; i += block) compress(c.h, last, i);
    return (big ? bigBytes : littleBytes)(c.h, size);
  };

  const w = new Int32Array(80);

  const MD5K = Int32Array.from({ length: 64 }, (item, i) => Math.floor(Math.abs(Math.sin(i + 1)) * 0x100000000));
  const MD5S = [7, 12, 17, 22, 5, 9, 14, 20, 4, 11, 16, 23, 6, 10, 15, 21];
  const md5 = (h, b, at) => {
    for (let i = 0; i < 16; i++) w[i] = littleWord(b, at + 4 * i);
    let [A, B, C, D] = h;
    for (let i = 0; i < 64; i++) {
      const r = i >> 4;
      const f = r === 0 ? B & C | ~B & D : r === 1 ? D & B | ~D & C : r === 2 ? B ^ C ^ D : C ^ (B | ~D);
      const k = (r === 0 ? i : r === 1 ? 5 * i + 1 : r === 2 ? 3 * i + 5 : 7 * i) & 15;
      const t = A + f + MD5K[i] + w[k] | 0;
      A = D; D = C; C = B; B = B + rotl(t, MD5S[4 * r + (i & 3)]) | 0;
    }
    h[0] += A; h[1] += B; h[2] += C; h[3] += D;
  };

  const sha1 = (h, b, at) => {
    for (let i = 0; i < 16; i++) w[i] = bigWord(b, at + 4 * i);
    for (let i = 16; i < 80; i++) w[i] = rotl(w[i - 3] ^ w[i - 8] ^ w[i - 14] ^ w[i - 16], 1);
    let [A, B, C, D, E] = h;
    for (let i = 0; i < 80; i++) {
      const f = i < 20 ? (B & C | ~B & D) + 0x5a827999 : i < 40 ? (B ^ C ^ D) + 0x6ed9eba1 :
        i < 60 ? (B & C | B & D | C & D) + 0x8f1bbcdc : (B ^ C ^ D) + 0xca62c1d6;
      const t = rotl(A, 5) + f + E + w[i] | 0;
      E = D; D = C; C = rotl(B, 30); B = A; A = t;
    }
    h[0] += A; h[1] += B; h[2] += C; h[3] += D; h[4] += E;
  };

  const sha256 = (h, b, at) => {
    for (let i = 0; i < 16; i++) w[i] = bigWord(b, at + 4 * i);
    for (let i = 16; i < 64; i++) {
      const x = w[i - 15], y = w[i - 2];
      w[i] = w[i - 16] + (rotr(x, 7) ^ rotr(x, 18) ^ x >>> 3) + w[i - 7] + (rotr(y, 17) ^ rotr(y, 19) ^ y >>> 10);
    }
    let [A, B, C, D, E, F, G, H] = h;
    for (let i = 0; i < 64; i++) {
      const t1 = H + (rotr(E, 6) ^ rotr(E, 11) ^ rotr(E, 25)) + (E & F ^ ~E & G) + K256[i] + w[i] | 0;
      const t2 = (rotr(A, 2) ^ rotr(A, 13) ^ rotr(A, 22)) + (A & B ^ A & C ^ B & C) | 0;
      H = G; G = F; F = E; E = D + t1 | 0; D = C; C = B; B = A; A = t1 + t2 | 0;
    }
    h[0] += A; h[1] += B; h[2] += C; h[3] += D; h[4] += E; h[5] += F; h[6] += G; h[7] += H;
  };

  // 64-bit words are pairs of 32-bit words, the high one first in SHA-512
  const carry = (low) => Math.floor(low / 0x100000000);
  const w64 = new Int32Array(160);
  const sha512 = (h, b, at) => {
    const w = w64;
    for (let i = 0; i < 32; i++) w[i] = bigWord(b, at + 4 * i);
    for (let i = 32; i < 160; i += 2) {
      const xh = w[i - 30], xl = w[i - 29], yh = w[i - 4], yl = w[i - 3];
      const low = ((xl >>> 1 | xh << 31) ^ (xl >>> 8 | xh << 24) ^ (xl >>> 7 | xh << 25)) >>> 0;
      const low2 = ((yl >>> 19 | yh << 13) ^ (yh >>> 29 | yl << 3) ^ (yl >>> 6 | yh << 26)) >>> 0;
      const sum = low + low2 + (w[i - 31] >>> 0) + (w[i - 13] >>> 0);
      w[i + 1] = sum;
      w[i] = ((xh >>> 1 | xl << 31) ^ (xh >>> 8 | xl << 24) ^ xh >>> 7) + w[i - 32] + w[i - 14] +
        ((yh >>> 19 | yl << 13) ^ (yl >>> 29 | yh << 3) ^ yh >>> 6) + carry(sum);
    }
    let [Ah, Al, Bh, Bl, Ch, Cl, Dh, Dl, Eh, El, Fh, Fl, Gh, Gl, Hh, Hl] = h;
    for (let i = 0; i < 160; i += 2) {
      const l1 = (Hl >>> 0) + (((El >>> 14 | Eh << 18) ^ (El >>> 18 | Eh << 14) ^ (Eh >>> 9 | El << 23)) >>> 0) +
        ((El & Fl ^ ~El & Gl) >>> 0) + (K512[i + 1] >>> 0) + (w[i + 1] >>> 0);
      const h1 = Hh + ((Eh >>> 14 | El << 18) ^ (Eh >>> 18 | El << 14) ^ (El >>> 9 | Eh << 23)) +
        (Eh & Fh ^ ~Eh & Gh) + K512[i] + w[i] + carry(l1) | 0;
      const l2 = (((Al >>> 28 | Ah << 4) ^ (Ah >>> 2 | Al << 30) ^ (Ah >>> 7 | Al << 25)) >>> 0) +
        ((Al & Bl ^ Al & Cl ^ Bl & Cl) >>> 0);
      const h2 = ((Ah >>> 28 | Al << 4) ^ (Al >>> 2 | Ah << 30) ^ (Al >>> 7 | Ah << 25)) +
        (Ah & Bh ^ Ah & Ch ^ Bh & Ch) + carry(l2) | 0;
      Hh = Gh; Hl = Gl; Gh = Fh; Gl = Fl; Fh = Eh; Fl = El;
      const e = (Dl >>> 0) + (l1 >>> 0);
      Eh = Dh + h1 + carry(e) | 0; El = e | 0;
      Dh = Ch; Dl = Cl; Ch = Bh; Cl = Bl; Bh = Ah; Bl = Al;
      const a = (l1 >>> 0) + (l2 >>> 0);
      Ah = h1 + h2 + carry(a) | 0; Al = a | 0;
    }
    [Ah, Al, Bh, Bl, Ch, Cl, Dh, Dl, Eh, El, Fh, Fl, Gh, Gl, Hh, Hl].forEach((x, i, all) => {
      if (i % 2) return;
      const low = (h[i + 1] >>> 0) + (all[i + 1] >>> 0);
      h[i + 1] = low;
      h[i] += x + carry(low);
    });
  };

  const R1 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 7, 4, 13, 1, 10, 6, 15, 3, 12, 0, 9, 5, 2, 14, 11, 8,
              3, 10, 14, 4, 9, 15, 8, 1, 2, 7, 0, 6, 13, 11, 5, 12, 1, 9, 11, 10, 0, 8, 12, 4, 13, 3, 7, 15, 14, 5, 6, 2,
              4, 0, 5, 9, 7, 12, 2, 10, 14, 1, 3, 8, 11, 6, 15, 13];
  const R2 = [5, 14, 7, 0, 9, 2, 11, 4, 13, 6, 15, 8, 1, 10, 3, 12, 6, 11, 3, 7, 0, 13, 5, 10, 14, 15, 8, 12, 4, 9, 1, 2,
              15, 5, 1, 3, 7, 14, 6, 9, 11, 8, 12, 2, 10, 0, 4, 13, 8, 6, 4, 1, 3, 11, 15, 0, 5, 12, 2, 13, 9, 7, 10, 14,
              12, 15, 10, 4, 1, 5, 8, 7, 6, 2, 13, 14, 0, 3, 9, 11];
  const S1 = [11, 14, 15, 12, 5, 8, 7, 9, 11, 13, 14, 15, 6, 7, 9, 8, 7, 6, 8, 13, 11, 9, 7, 15, 7, 12, 15, 9, 11, 7, 13, 12,
              11, 13, 6, 7, 14, 9, 13, 15, 14, 8, 13, 6, 5, 12, 7, 5, 11, 12, 14, 15, 14, 15, 9, 8, 9, 14, 5, 6, 8, 6, 5, 12,
              9, 15, 5, 11, 6, 8, 13, 12, 5, 12, 13, 14, 11, 8, 5, 6];
  const S2 = [8, 9, 9, 11, 13, 15, 15, 5, 7, 7, 8, 11, 14, 14, 12, 6, 9, 13, 15, 7, 12, 8, 9, 11, 7, 7, 12, 7, 6, 15, 13, 11,
              9, 7, 15, 11, 8, 6, 6, 14, 12, 13, 5, 14, 13, 13, 7, 5, 15, 5, 8, 11, 14, 14, 6, 14, 6, 9, 12, 9, 12, 5, 15, 8,
              8, 5, 12, 9, 12, 5, 14, 6, 8, 13, 6, 5, 15, 13, 11, 11];
  const RK1 = [0, 0x5a827999, 0x6ed9eba1, 0x8f1bbcdc, 0xa953fd4e], RK2 = [0x50a28be6, 0x5c4dd124, 0x6d703ef3, 0x7a6d76e9, 0];
  const ripemd160 = (h, b, at) => {
    for (let i = 0; i < 16; i++) w[i] = littleWord(b, at + 4 * i);
    const f = (j, x, y, z) => j === 0 ? x ^ y ^ z : j === 1 ? x & y | ~x & z : j === 2 ? (x | ~y) ^ z :
      j === 3 ? x & z | y & ~z : x ^ (y | ~z);
    const line = (R, S, K, flip) => {
      let [A, B, C, D, E] = h;
      for (let i = 0; i < 80; i++) {
        const r = Math.floor(i / 16);
        const t = rotl(A + f(flip ? 4 - r : r, B, C, D) + w[R[i]] + K[r] | 0, S[i]) + E | 0;
        A = E; E = D; D = rotl(C, 10); C = B; B = t;
      }
      return [A, B, C, D, E];
    };
    const p = line(R1, S1, RK1, false), q = line(R2, S2, RK2, true);
    const t = h[1] + p[2] + q[3];
    h[1] = h[2] + p[3] + q[4]; h[2] = h[3] + p[4] + q[0]; h[3] = h[4] + p[0] + q[1]; h[4] = h[0] + p[1] + q[2];
    h[0] = t;
  };

  // Keccak: 25 words of 64 bits, the low half first
  const rounds = [];
  for (let i = 0, lfsr = 1; i < 24; i++) {
    const constant = [0, 0];
    for (let j = 0; j < 7; j++) {
      if (lfsr & 1) { const bit = (1 << j) - 1; constant[bit >> 5] ^= 1 << (bit & 31); }
      lfsr = lfsr << 1 ^ (lfsr >> 7) * 0x171;
    }
    rounds.push(constant);
  }
  const moves = [];             // rho and pi: [from, to, rotation]
  for (let t = 0, x = 1, y = 0; t < 24; t++) {
    const to = [y, (2 * x + 3 * y) % 5];
    moves.push([x + 5 * y, to[0] + 5 * to[1], (t + 1) * (t + 2) / 2 % 64]);
    [x, y] = to;
  }
  const a = new Int32Array(50), c5 = new Int32Array(10);
  const keccak = (s) => {
    for (const [low, hi] of rounds) {
      for (let x = 0; x < 10; x++) c5[x] = s[x] ^ s[x + 10] ^ s[x + 20] ^ s[x + 30] ^ s[x + 40];
      for (let x = 0; x < 5; x++) {
        const p = 2 * ((x + 4) % 5), n = 2 * ((x + 1) % 5);
        const dl = c5[p] ^ (c5[n] << 1 | c5[n + 1] >>> 31), dh = c5[p + 1] ^ (c5[n + 1] << 1 | c5[n] >>> 31);
        for (let y = 2 * x; y < 50; y += 10) { s[y] ^= dl; s[y + 1] ^= dh; }
      }
      a[0] = s[0]; a[1] = s[1];
      for (const [from, to, n] of moves) {
        let l = s[2 * from], h = s[2 * from + 1];
        if (n >= 32) [l, h] = [h, l];
        const m = n & 31;
        a[2 * to] = m ? l << m | h >>> 32 - m : l;
        a[2 * to + 1] = m ? h << m | l >>> 32 - m : h;
      }
      for (let y = 0; y < 50; y += 10) {
        for (let x = 0; x < 10; x++) s[y + x] = a[y + x] ^ ~a[y + (x + 2) % 10] & a[y + (x + 4) % 10];
      }
      s[0] ^= low; s[1] ^= hi;
    }
  };
  const absorb = (s, b, at, length) => {
    for (let i = 0; i < length; i += 4) s[i >> 2] ^= littleWord(b, at + i);
    keccak(s);
  };
  // SHAKE (suffix 0x1f) is an XOF: final squeezes any length, a block at a time
  const sha3 = (name, size, block, suffix) => ({
    name, size, block, xof: suffix === 0x1f, init: () => new Int32Array(50),
    compress: (s, b, at) => absorb(s, b, at, block),
    final(c, length = size) {
      c.buffer.fill(0, c.n);
      c.buffer[c.n] = suffix;
      c.buffer[block - 1] |= 0x80;
      absorb(c.h, c.buffer, 0, block);
      const out = new Uint8Array(length);
      for (let at = 0; at < length; at += block) {
        if (at > 0) keccak(c.h);
        out.set(littleBytes(c.h, Math.min(block, length - at)), at);
      }
      return out;
    },
  });

  const SIGMA = ['0123456789abcdef', 'ea489fd61c02b753', 'b8c052fdae367194', '7931dcbe265a40f8',
                 '905724afe1bc683d', '2c6a0b834d75fe19', 'c51fed4a0763928b', 'db7ec13950f4862a',
                 '6fe9b308c2d714a5', 'a2847615fb9e3cd0']
    .map((row) => Array.from(row, (digit) => parseInt(digit, 16)));
  const COLUMNS = [[0, 4, 8, 12], [1, 5, 9, 13], [2, 6, 10, 14], [3, 7, 11, 15], [0, 5, 10, 15], [1, 6, 11, 12], [2, 7, 8, 13], [3, 4, 9, 14]];

  // The last block of BLAKE2 is special, so it keeps a full buffer until there is more
  const blake2 = (name, size, block, words, compress) => ({
    name, size, block, lazy: true, compress: (h, b, at, c) => compress(h, b, at, c.length, false),
    init: () => words.map((x, i) => i === 0 ? x ^ 0x01010000 ^ size : x),
    final(c) {
      c.buffer.fill(0, c.n);
      compress(c.h, c.buffer, 0, c.length, true);
      return littleBytes(c.h, size);
    },
  });
  const blake2s = (h, b, at, length, last) => {
    const v = Int32Array.of(...h, ...H256);
    v[12] ^= length; v[13] ^= carry(length);
    if (last) v[14] = ~v[14];
    for (let i = 0; i < 16; i++) w[i] = littleWord(b, at + 4 * i);
    for (let r = 0; r < 10; r++) {
      COLUMNS.forEach(([a, b, c, d], i) => {
        for (const [k, n, m] of [[0, 16, 12], [1, 8, 7]]) {
          v[a] += v[b] + w[SIGMA[r][2 * i + k]]; v[d] = rotr(v[d] ^ v[a], n);
          v[c] += v[d]; v[b] = rotr(v[b] ^ v[c], m);
        }
      });
    }
    for (let i = 0; i < 8; i++) h[i] ^= v[i] ^ v[i + 8];
  };
  const IV = H512.map((item, i) => H512[i ^ 1]);          // the low half first
  const blake2b = (h, b, at, length, last) => {
    const v = Int32Array.of(...h, ...IV);
    v[24] ^= length; v[25] ^= carry(length);
    if (last) { v[28] = ~v[28]; v[29] = ~v[29]; }
    for (let i = 0; i < 32; i++) w[i] = littleWord(b, at + 4 * i);
    const add = (x, l, h) => {
      const low = (v[x] >>> 0) + (l >>> 0);
      v[x] = low; v[x + 1] += h + carry(low);
    };
    const xorRotate = (x, y, n) => {
      let l = v[x] ^ v[y], h = v[x + 1] ^ v[y + 1];
      if (n >= 32) [l, h] = [h, l];
      const m = n & 31;
      v[x] = m ? l >>> m | h << 32 - m : l; v[x + 1] = m ? h >>> m | l << 32 - m : h;
    };
    for (let r = 0; r < 12; r++) {
      COLUMNS.forEach((column, i) => {
        const [a, b, c, d] = column.map((x) => 2 * x);
        for (const [k, n, m] of [[0, 32, 24], [1, 16, 63]]) {
          const word = 2 * SIGMA[r % 10][2 * i + k];
          add(a, v[b], v[b + 1]); add(a, w[word], w[word + 1]); xorRotate(d, a, n);
          add(c, v[d], v[d + 1]); xorRotate(b, c, m);
        }
      });
    }
    for (let i = 0; i < 16; i++) h[i] ^= v[i] ^ v[i + 16];
  };

  const H160 = Int32Array.of(0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476, 0xc3d2e1f0);
  const classic = (name, size, block, words, compress, big = true) =>
    ({ name, size, block, compress, init: () => words.slice(), final: finish(big, block / 8) });
  const digests = {
    md5: classic('MD5', 16, 64, H160.slice(0, 4), md5, false),
    sha1: classic('SHA1', 20, 64, H160, sha1),
    sha224: classic('SHA224', 28, 64, H224, sha256),
    sha256: classic('SHA256', 32, 64, H256, sha256),
    sha384: classic('SHA384', 48, 128, H384, sha512),
    sha512: classic('SHA512', 64, 128, H512, sha512),
    ripemd160: classic('RIPEMD160', 20, 64, H160, ripemd160, false),
    blake2s256: blake2('BLAKE2s256', 32, 64, H256, blake2s),
    blake2b512: blake2('BLAKE2b512', 64, 128, IV, blake2b),
    sha3_224: sha3('SHA3-224', 28, 144, 6),
    sha3_256: sha3('SHA3-256', 32, 136, 6),
    sha3_384: sha3('SHA3-384', 48, 104, 6),
    sha3_512: sha3('SHA3-512', 64, 72, 6),
    shake128: sha3('SHAKE128', 16, 168, 0x1f),
    shake256: sha3('SHAKE256', 32, 136, 0x1f),
  };

  const init = (c, md) => Object.assign(c, { md, h: md.init(), buffer: new Uint8Array(md.block), n: 0, length: 0 });
  const update = (c, bytes, start = 0, end = bytes.length) => {
    const { block, compress, lazy } = c.md;
    while (start < end) {
      if (c.n === block) { compress(c.h, c.buffer, 0, c); c.n = 0; }
      const count = Math.min(block - c.n, end - start);
      c.buffer.set(bytes.subarray(start, start + count), c.n);
      c.n += count; c.length += count; start += count;
      if (c.n === block && !lazy) { compress(c.h, c.buffer, 0, c); c.n = 0; }
    }
    return c;
  };
  const final = (c) => c.md.final(c);
  const finalXOF = (c, length) => c.md.final(c, length);
  const copy = (to, from) => Object.assign(to, from, { h: from.h.slice(), buffer: from.buffer.slice() });
  const hmac = (md, key, bytes, start, end) => {
    const pad = new Uint8Array(md.block);
    pad.set(key.length > md.block ? final(update(init({}, md), key)) : key);
    const inner = final(update(update(init({}, md), pad.map((x) => x ^ 0x36)), bytes, start, end));
    return final(update(update(init({}, md), pad.map((x) => x ^ 0x5c)), inner));
  };
  const pbkdf2 = (md, password, salt, size) => {      // with one iteration, as in scrypt
    const out = new Uint8Array(size), message = new Uint8Array(salt.length + 4);
    message.set(salt);
    for (let i = 1, at = 0; at < size; i++, at += md.size) {
      for (let j = 0; j < 4; j++) message[salt.length + j] = i >>> 24 - 8 * j;
      out.set(hmac(md, password, message).subarray(0, size - at), at);
    }
    return out;
  };
  const QUARTERS = [[0, 4, 8, 12], [5, 9, 13, 1], [10, 14, 2, 6], [15, 3, 7, 11], [0, 1, 2, 3], [5, 6, 7, 4], [10, 11, 8, 9], [15, 12, 13, 14]].flat();
  // the words of the blocks in from, mixed into to
  const x = new Int32Array(16), y = new Int32Array(16);
  const blockMix = (from, to, r) => {
    x.set(from.subarray(32 * r - 16));
    for (let i = 0; i < 2 * r; i++) {
      for (let j = 0; j < 16; j++) y[j] = x[j] ^= from[16 * i + j];
      for (let round = 0; round < 4; round++) {
        for (let q = 0; q < 32; q += 4) {
          const a = QUARTERS[q], b = QUARTERS[q + 1], c = QUARTERS[q + 2], d = QUARTERS[q + 3];
          x[b] ^= rotl(x[a] + x[d] | 0, 7); x[c] ^= rotl(x[b] + x[a] | 0, 9);
          x[d] ^= rotl(x[c] + x[b] | 0, 13); x[a] ^= rotl(x[d] + x[c] | 0, 18);
        }
      }
      for (let j = 0; j < 16; j++) x[j] += y[j];
      to.set(x, 16 * ((i >> 1) + (i & 1) * r));
    }
  };
  // => false when the parameters aren't valid or need more than maxmem bytes, as in openssl
  const scrypt = (password, salt, out, N, r, p, maxmem) => {
    if (!(r > 0 && p > 0 && N > 1 && Number.isInteger(Math.log2(N)) && N < 2 ** (16 * r) && p * r < 2 ** 30)) return false;
    if (128 * r * p + 128 * r * (N + 2) > maxmem) return false;
    const { sha256 } = digests, words = 32 * r;
    const bytes = pbkdf2(sha256, password, salt, 4 * words * p);
    const V = new Int32Array(words * N);
    let X = new Int32Array(words), Y = new Int32Array(words);
    for (let at = 0; at < bytes.length; at += 4 * words) {
      for (let i = 0; i < words; i++) X[i] = littleWord(bytes, at + 4 * i);
      for (let i = 0; i < N; i++) { V.set(X, i * words); blockMix(X, Y, r); [X, Y] = [Y, X]; }
      for (let i = 0; i < N; i++) {
        const j = (X[words - 16] & N - 1) * words;
        for (let k = 0; k < words; k++) X[k] ^= V[j + k];
        blockMix(X, Y, r); [X, Y] = [Y, X];
      }
      bytes.set(littleBytes(X, 4 * words), at);
    }
    out.set(pbkdf2(sha256, password, bytes, out.length));
    return true;
  };
  return { digests, init, update, final, finalXOF, copy, hmac, scrypt };
})()
