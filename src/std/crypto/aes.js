// AES in the modes ECB, CBC, CFB, OFB and CTR for evp.ss, which includes this file as an expression.
// It uses tables, so other programs that share the processor's cache could learn about the key.
(() => {
  const double = (x) => x << 1 ^ (x >> 7) * 0x11b;
  const S = new Uint8Array(256), inverse = new Uint8Array(256);
  for (let p = 1, q = 1, i = 0; i < 255; i++) {
    p = p ^ double(p);                                     // p * 3 and q / 3
    q ^= q << 1; q ^= q << 2; q ^= q << 4; q &= 255; if (q & 128) q ^= 9;
    const x = q | q << 8;
    S[p] = x ^ x >> 7 ^ x >> 6 ^ x >> 5 ^ x >> 4 ^ 0x63;
  }
  S[0] = 0x63;
  S.forEach((s, i) => { inverse[s] = i; });
  // SubBytes and MixColumns of one byte of a column, then of the others by rotation
  const tables = (box, [a, b, c, d]) => {
    const times = (x, n) => { let r = 0; for (; n; n >>= 1, x = double(x)) if (n & 1) r ^= x; return r; };
    const first = Int32Array.from(box, (x) => times(x, a) << 24 | times(x, b) << 16 | times(x, c) << 8 | times(x, d));
    return [0, 8, 16, 24].map((n) => first.map((x) => n ? x >>> n | x << 32 - n : x));
  };
  const [E0, E1, E2, E3] = tables(S, [2, 1, 1, 3]);
  const [D0, D1, D2, D3] = tables(inverse, [14, 9, 13, 11]);
  const unmix = (x) => D0[S[x >>> 24]] ^ D1[S[x >>> 16 & 255]] ^ D2[S[x >>> 8 & 255]] ^ D3[S[x & 255]];
  const word = (b, i) => b[i] << 24 | b[i + 1] << 16 | b[i + 2] << 8 | b[i + 3];

  const expand = (key) => {
    const n = key.length / 4, size = 4 * (n + 7), k = new Int32Array(size);
    const sub = (x) => S[x >>> 24] << 24 | S[x >>> 16 & 255] << 16 | S[x >>> 8 & 255] << 8 | S[x & 255];
    for (let i = 0; i < n; i++) k[i] = word(key, 4 * i);
    for (let i = n, round = 1; i < size; i++) {
      let t = k[i - 1];
      if (i % n === 0) { t = sub(t << 8 | t >>> 24) ^ round << 24; round = double(round); }
      else if (n === 8 && i % 8 === 4) t = sub(t);
      k[i] = k[i - n] ^ t;
    }
    return k;
  };
  // the keys for decrypting, in the order that it needs them
  const reverse = (k) => k.map((item, i) => {
    const row = k.length - 4 - (i & ~3), x = k[row + (i & 3)];
    return row === 0 || row === k.length - 4 ? x : unmix(x);
  });
  // One block. They differ in the tables, and in the direction in which the rows shift.
  const cipher = (T0, T1, T2, T3, box, shift) => (k, b, at, out, to) => {
    let x = [0, 1, 2, 3].map((i) => word(b, at + 4 * i) ^ k[i]);
    const column = (j, n) => x[j + n * shift & 3];
    let i = 4;
    for (; i < k.length - 4; i += 4) {
      const next = [0, 0, 0, 0];
      for (let j = 0; j < 4; j++) {
        next[j] = T0[x[j] >>> 24] ^ T1[column(j, 1) >>> 16 & 255] ^ T2[column(j, 2) >>> 8 & 255] ^ T3[column(j, 3) & 255] ^ k[i + j];
      }
      x = next;
    }
    for (let j = 0; j < 4; j++) {
      for (let n = 0; n < 4; n++) {
        out[to + 4 * j + n] = box[column(j, n) >>> 24 - 8 * n & 255] ^ k[i + j] >>> 24 - 8 * n;
      }
    }
  };
  const encryptBlock = cipher(E0, E1, E2, E3, S, 1);
  const decryptBlock = cipher(D0, D1, D2, D3, inverse, 3);

  // ECB and CBC add 1 to 16 bytes at the end, each with their number. What is left for later
  // is in block, with n bytes. When decrypting, that is also the last block.
  const blocks = (chain) => ({
    block: 16,
    update(c, out, to, bytes, start, end) {
      const first = to;
      while (start < end) {
        if (c.n === 16) { this.next(c, out, to); to += 16; }
        const count = Math.min(16 - c.n, end - start);
        c.block.set(bytes.subarray(start, start + count), c.n);
        c.n += count; start += count;
        if (c.n === 16 && c.encrypt) { this.next(c, out, to); to += 16; }
      }
      return to - first;
    },
    next(c, out, to) {
      const { block, iv, encrypt, keys } = c;
      if (encrypt) {
        if (chain) for (let i = 0; i < 16; i++) block[i] ^= iv[i];
        encryptBlock(keys, block, 0, iv, 0);
        out.set(iv, to);
      } else {
        const plain = new Uint8Array(16);
        decryptBlock(keys, block, 0, plain, 0);
        if (chain) { for (let i = 0; i < 16; i++) plain[i] ^= iv[i]; iv.set(block); }
        out.set(plain, to);
      }
      c.n = 0;
    },
    // => -1 for an error
    final(c, out, to) {
      if (c.encrypt) {
        c.block.fill(16 - c.n, c.n);
        this.next(c, out, to);
        return 16;
      }
      if (c.n !== 16) return -1;
      const plain = new Uint8Array(16);
      this.next(c, plain, 0);
      const count = plain[15];
      if (count < 1 || count > 16 || plain.subarray(16 - count).some((x) => x !== count)) return -1;
      out.set(plain.subarray(0, 16 - count), to);
      return 16 - count;
    },
  });
  // The others combine the bytes with a stream, made from a block at a time
  const stream = (refill, feedback) => ({
    block: 1,
    update(c, out, to, bytes, start, end) {
      for (let i = start; i < end; i++, to++) {
        if (c.n === 0) refill(c);
        const x = bytes[i], y = x ^ c.block[c.n];
        out[to] = y;
        if (feedback) c.iv[c.n] = c.encrypt ? y : x;
        c.n = c.n + 1 & 15;
      }
      return end - start;
    },
    final: () => 0,
  });
  const modes = {
    ecb: blocks(false),
    cbc: blocks(true),
    cfb: stream((c) => encryptBlock(c.keys, c.iv, 0, c.block, 0), true),
    ofb: stream((c) => { encryptBlock(c.keys, c.iv, 0, c.block, 0); c.iv.set(c.block); }, false),
    ctr: stream((c) => {
      encryptBlock(c.keys, c.iv, 0, c.block, 0);
      for (let i = 15; i >= 0 && (c.iv[i] = c.iv[i] + 1 & 255) === 0; i--);
    }, false),
  };

  const ciphers = {};
  for (const bits of [128, 192, 256]) {
    for (const [mode, { block }] of Object.entries(modes)) {
      ciphers[`aes_${bits}_${mode}`] =
        { name: `AES-${bits}-${mode.toUpperCase()}`, mode, block, key: bits / 8, iv: mode === 'ecb' ? 0 : 16 };
    }
  }
  return {
    ciphers,
    init(c, type, key, iv, encrypt) {
      const keys = expand(key), backwards = !encrypt && modes[type.mode].block === 16;
      const start = new Uint8Array(16);
      start.set(iv.subarray(0, type.iv));
      Object.assign(c, { type, encrypt, keys: backwards ? reverse(keys) : keys, iv: start, block: new Uint8Array(16), n: 0 });
    },
    update: (c, out, to, bytes, start, end) => modes[c.type.mode].update(c, out, to, bytes, start, end),
    final: (c, out, to) => modes[c.type.mode].final(c, out, to),
    copy: (to, from) => { Object.assign(to, from, { iv: from.iv?.slice(), block: from.block?.slice() }); },
  };
})()
