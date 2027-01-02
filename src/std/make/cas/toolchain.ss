;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Polyglot Native Toolchain Introspection:
;;;   - LLVM Clang (`.pch`), GCC 16+ (`.gch`), `c2mir`, `TPDE-LLVM`
;;;   - Multi-Track Flags (`preserve_none` 9-reg ABI vs Single-Pass C11)
;;;   - CAS-Managed Two-Stage Precompiled Headers (`'obj` & `'dyn`)
;;;   - Relocatable `-ffile-prefix-map` Cross-Worktree Compilation

(import :std/error
        :std/misc/ports
        :std/misc/process
        :std/string/misc
        :std/string/path
        :std/sync/atomic)
(export
  CasToolchain CasToolchain?
  CasToolchain-abi-key
  CasToolchain-gsc-path
  CasToolchain-gambuild-path
  CasToolchain-gambit-incdir
  CasToolchain-gambit-libdir
  CasToolchain-cc
  CasToolchain-cc-family
  CasToolchain-cc-major
  CasToolchain-cc-version
  CasToolchain-gambuild-cc-matches?
  CasToolchain-pure-shard-cc
  CasToolchain-pure-shard-cflags
  CasToolchain-flags-obj
  CasToolchain-flags-dyn
  CasToolchain-flags-exe
  CasToolchain-flags-opt
  CasToolchain-defs-obj
  CasToolchain-defs-dyn
  CasToolchain-defs-exe
  CasToolchain-libs
  CasToolchain-preserve-none?
  CasToolchain-two-stage-pch?
  CasToolchain-pch-mode
  CasToolchain-shard-ld-r
  CasToolchain-shard-localize
  CasToolchain-prefix-map-supported?
  CasToolchain-mir-loader-supported?
  CasToolchain-direct-mir-mode
  CasToolchain-libmir-path
  CasToolchain-libmir-digest
  cas-sha256-hex-bytes
  cas-sha256-hex-string
  cas-sha256-hex-file
  cas-getpid
  cas-with-file-lock
  cas-split-shell-words
  cas-c2m-compiler?
  cas-resolve-shard-ld-r
  cas-resolve-direct-mir-mode
  cas-resolve-libmir-path
  cas-toolchain-mir-env
  cas-toolchain-native-obj-enabled?
  cas-prebuilt-gambit-pch-valid?
  cas-toolchain-prebuilt-pch-valid?
  cas-detect-toolchain
  cas-current-toolchain
  cas-reset-toolchain-cache!
  cas-env-fingerprint
  cas-is-pch-override-flag?
  cas-resolve-pch-mode
  cas-toolchain-scope-dir
  cas-toolchain-epoch
  cas-thinlto-cache-dir
  cas-thinlto-cache-flags
  cas-ensure-two-stage-pch!
  cas-filter-compile-only-flags
  cas-track-opt-flags
  cas-relocation-cc-flags)

(defstruct CasToolchain
  ((abi-key               :- :string)
   (gsc-path              :- :string)
   (gambuild-path         :- :string)
   (gambit-incdir         :- :string)
   (gambit-libdir         :- :string)
   (cc                    :- :string)
   (cc-family             :- :symbol)   ; 'clang | 'gcc | 'c2mir | 'tpde | 'other
   (cc-major              :- :fixnum)
   (cc-version            :- :string)
   (gambuild-cc-matches?  :- :boolean)
   (pure-shard-cc         :? :string)   ; Track-2 pure-shard compiler (c2mir / tpde-llc)
   (pure-shard-cflags     :? :string)
   (flags-obj             :- List)
   (flags-dyn             :- List)
   (flags-exe             :- List)
   (flags-opt             :- List)
   (defs-obj              :- List)
   (defs-dyn              :- List)
   (defs-exe              :- List)
   (libs                  :- List)
   (preserve-none?        :- :boolean)
   (two-stage-pch?        :- :boolean)
   (pch-mode              :? :symbol)   ; 'include-pch | 'include-gch | #f
   (shard-ld-r            :? :string)
   (shard-localize        :? :string)
   (prefix-map-supported? :- :boolean)
   (mir-loader-supported? :- :boolean)
   (direct-mir-mode       :? :symbol)   ; 'all | 'dyn | #f
   (libmir-path           :? :string)
   (libmir-digest         :? :string))
  transparent: #t final: #t)

;;;----------------------------------------------------------------------------
;;; Zero-Dependency Native SHA-256 FFI (Zero OpenSSL / `:std/crypto/digest` Load Tax)

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<errno.h>"
              "<fcntl.h>"
              "<stdint.h>"
              "<string.h>"
              "<sys/stat.h>"
              "<unistd.h>")
   (C-declare #<<END-C
#if defined(__APPLE__) && !defined(CAS_FORCE_PORTABLE_SHA256)
#include <CommonCrypto/CommonDigest.h>
typedef CC_SHA256_CTX cas_sha256_ctx_t;
static inline void cas_sha256_init(cas_sha256_ctx_t *c) { CC_SHA256_Init(c); }
static inline void cas_sha256_update(cas_sha256_ctx_t *c, const void *data, size_t len) {
  const uint8_t *p = (const uint8_t *)data;
  while (len > 0) {
    CC_LONG chunk = (len > 0x40000000u) ? (CC_LONG)0x40000000u : (CC_LONG)len;
    CC_SHA256_Update(c, p, chunk);
    p += chunk;
    len -= (size_t)chunk;
  }
}
static inline void cas_sha256_final(cas_sha256_ctx_t *c, uint8_t out[32]) { CC_SHA256_Final(out, c); }
#else
/* Portable FIPS 180-4 / RFC 6234 C11 SHA-256 (zero external library dependency) */
typedef struct {
  uint32_t state[8];
  uint64_t total_len;
  uint8_t  buf[64];
  size_t   buf_len;
} cas_sha256_ctx_t;

static const uint32_t cas_sha256_k[64] = {
  0x428a2f98u, 0x71374491u, 0xb5c0fbcfu, 0xe9b5dba5u, 0x3956c25bu, 0x59f111f1u, 0x923f82a4u, 0xab1c5ed5u,
  0xd807aa98u, 0x12835b01u, 0x243185beu, 0x550c7dc3u, 0x72be5d74u, 0x80deb1feu, 0x9bdc06a7u, 0xc19bf174u,
  0xe49b69c1u, 0xefbe4786u, 0x0fc19dc6u, 0x240ca1ccu, 0x2de92c6fu, 0x4a7484aau, 0x5cb0a9dcu, 0x76f988dau,
  0x983e5152u, 0xa831c66du, 0xb00327c8u, 0xbf597fc7u, 0xc6e00bf3u, 0xd5a79147u, 0x06ca6351u, 0x14292967u,
  0x27b70a85u, 0x2e1b2138u, 0x4d2c6dfcu, 0x53380d13u, 0x650a7354u, 0x766a0abbu, 0x81c2c92eu, 0x92722c85u,
  0xa2bfe8a1u, 0xa81a664bu, 0xc24b8b70u, 0xc76c51a3u, 0xd192e819u, 0xd6990624u, 0xf40e3585u, 0x106aa070u,
  0x19a4c116u, 0x1e376c08u, 0x2748774cu, 0x34b0bcb5u, 0x391c0cb3u, 0x4ed8aa4au, 0x5b9cca4fu, 0x682e6ff3u,
  0x748f82eeu, 0x78a5636fu, 0x84c87814u, 0x8cc70208u, 0x90befffau, 0xa4506cebu, 0xbef9a3f7u, 0xc67178f2u
};

static inline uint32_t cas_rotr32(uint32_t x, unsigned int n) {
  return (x >> n) | (x << (32u - n));
}

static void cas_sha256_transform(uint32_t state[8], const uint8_t block[64]) {
  uint32_t w[64];
  for (int i = 0; i < 16; i++) {
    w[i] = ((uint32_t)block[i * 4] << 24) |
           ((uint32_t)block[i * 4 + 1] << 16) |
           ((uint32_t)block[i * 4 + 2] << 8) |
           ((uint32_t)block[i * 4 + 3]);
  }
  for (int i = 16; i < 64; i++) {
    uint32_t s0 = cas_rotr32(w[i - 15], 7) ^ cas_rotr32(w[i - 15], 18) ^ (w[i - 15] >> 3);
    uint32_t s1 = cas_rotr32(w[i - 2], 17) ^ cas_rotr32(w[i - 2], 19) ^ (w[i - 2] >> 10);
    w[i] = w[i - 16] + s0 + w[i - 7] + s1;
  }
  uint32_t a = state[0], b = state[1], c = state[2], d = state[3];
  uint32_t e = state[4], f = state[5], g = state[6], h = state[7];
  for (int i = 0; i < 64; i++) {
    uint32_t S1 = cas_rotr32(e, 6) ^ cas_rotr32(e, 11) ^ cas_rotr32(e, 25);
    uint32_t ch = (e & f) ^ ((~e) & g);
    uint32_t temp1 = h + S1 + ch + cas_sha256_k[i] + w[i];
    uint32_t S0 = cas_rotr32(a, 2) ^ cas_rotr32(a, 13) ^ cas_rotr32(a, 22);
    uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
    uint32_t temp2 = S0 + maj;
    h = g; g = f; f = e; e = d + temp1;
    d = c; c = b; b = a; a = temp1 + temp2;
  }
  state[0] += a; state[1] += b; state[2] += c; state[3] += d;
  state[4] += e; state[5] += f; state[6] += g; state[7] += h;
}

static void cas_sha256_init(cas_sha256_ctx_t *c) {
  c->state[0] = 0x6a09e667u; c->state[1] = 0xbb67ae85u;
  c->state[2] = 0x3c6ef372u; c->state[3] = 0xa54ff53au;
  c->state[4] = 0x510e527fu; c->state[5] = 0x9b05688cu;
  c->state[6] = 0x1f83d9abu; c->state[7] = 0x5be0cd19u;
  c->total_len = 0;
  c->buf_len = 0;
}

static void cas_sha256_update(cas_sha256_ctx_t *c, const void *data, size_t len) {
  const uint8_t *p = (const uint8_t *)data;
  c->total_len += (uint64_t)len;
  if (c->buf_len > 0) {
    size_t take = 64u - c->buf_len;
    if (take > len) take = len;
    memcpy(c->buf + c->buf_len, p, take);
    c->buf_len += take;
    p += take;
    len -= take;
    if (c->buf_len == 64u) {
      cas_sha256_transform(c->state, c->buf);
      c->buf_len = 0;
    }
  }
  while (len >= 64u) {
    cas_sha256_transform(c->state, p);
    p += 64u;
    len -= 64u;
  }
  if (len > 0) {
    memcpy(c->buf, p, len);
    c->buf_len = len;
  }
}

static void cas_sha256_final(cas_sha256_ctx_t *c, uint8_t out[32]) {
  uint64_t bit_len = c->total_len * 8u;
  c->buf[c->buf_len++] = 0x80u;
  if (c->buf_len > 56u) {
    memset(c->buf + c->buf_len, 0, 64u - c->buf_len);
    cas_sha256_transform(c->state, c->buf);
    c->buf_len = 0;
  }
  memset(c->buf + c->buf_len, 0, 56u - c->buf_len);
  for (int i = 0; i < 8; i++) {
    c->buf[56 + i] = (uint8_t)(bit_len >> (56 - i * 8));
  }
  cas_sha256_transform(c->state, c->buf);
  for (int i = 0; i < 8; i++) {
    out[i * 4]     = (uint8_t)(c->state[i] >> 24);
    out[i * 4 + 1] = (uint8_t)(c->state[i] >> 16);
    out[i * 4 + 2] = (uint8_t)(c->state[i] >> 8);
    out[i * 4 + 3] = (uint8_t)(c->state[i]);
  }
}
#endif

static void cas_sha256_to_hex(const uint8_t digest[32], uint8_t out_hex[64]) {
  static const char hex[] = "0123456789abcdef";
  for (int i = 0; i < 32; i++) {
    out_hex[i * 2]     = (uint8_t)hex[(digest[i] >> 4) & 0xf];
    out_hex[i * 2 + 1] = (uint8_t)hex[digest[i] & 0xf];
  }
}

static int ffi_cas_tc_sha256_bytes(___SCMOBJ in_u8, ___SCMOBJ out_hex) {
  if (U8_LEN(out_hex) < 64) return -EINVAL;
  cas_sha256_ctx_t ctx;
  uint8_t digest[32];
  cas_sha256_init(&ctx);
  size_t len = (size_t)U8_LEN(in_u8);
  if (len > 0) {
    cas_sha256_update(&ctx, U8_DATA(in_u8), len);
  }
  cas_sha256_final(&ctx, digest);
  cas_sha256_to_hex(digest, U8_DATA(out_hex));
  return 0;
}

static int ffi_cas_tc_sha256_file(const char *path, ___SCMOBJ out_hex) {
  if (U8_LEN(out_hex) < 64) return -EINVAL;
  int fd = open(path, O_RDONLY);
  if (fd < 0) return -errno;
  struct stat st;
  if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode)) {
    int err = (errno != 0) ? -errno : -EINVAL;
    close(fd);
    return err;
  }
  cas_sha256_ctx_t ctx;
  uint8_t buf[65536];
  uint8_t digest[32];
  cas_sha256_init(&ctx);
  for (;;) {
    ssize_t n = read(fd, buf, sizeof(buf));
    if (n > 0) {
      cas_sha256_update(&ctx, buf, (size_t)n);
    } else if (n == 0) {
      break;
    } else if (errno != EINTR) {
      int err = -errno;
      close(fd);
      return err;
    }
  }
  close(fd);
  cas_sha256_final(&ctx, digest);
  cas_sha256_to_hex(digest, U8_DATA(out_hex));
  return 0;
}

#ifndef _WIN32
#include <sys/file.h>
#include <dlfcn.h>

static int ffi_cas_tc_getpid(void) {
  return (int)getpid();
}

static int ffi_cas_tc_flock_try_open(const char *path) {
  int fd;
  do {
    fd = open(path, O_WRONLY | O_CREAT, 0700);
  } while (fd < 0 && errno == EINTR);
  if (fd < 0) return -2 - errno;
  int rc;
  do {
    rc = flock(fd, LOCK_EX | LOCK_NB);
  } while (rc < 0 && errno == EINTR);
  if (rc == 0) return fd;
  int err = errno;
  close(fd);
  if (err == EWOULDBLOCK || err == EAGAIN) return -1;
  return -2 - err;
}

static int ffi_cas_tc_flock_close(int fd) {
  if (fd < 0) return 0;
  return close(fd) == 0 ? 0 : -errno;
}

static int ffi_cas_tc_find_libmir(const char *soname, ___SCMOBJ out_buf) {
  int cap = (int)U8_LEN(out_buf);
  if (cap <= 1) return 0;
#ifdef RTLD_LOCAL
  void *h = dlopen(soname, RTLD_LAZY | RTLD_LOCAL);
#else
  void *h = dlopen(soname, RTLD_LAZY);
#endif
  if (!h) return 0;
  void *sym = dlsym(h, "_MIR_init");
  if (!sym) sym = dlsym(h, "MIR_init");
  int res = 0;
#if defined(__APPLE__) || (defined(__linux__) && defined(_GNU_SOURCE)) || defined(__FreeBSD__)
  if (sym) {
    Dl_info dli;
    if (dladdr(sym, &dli) != 0 && dli.dli_fname && dli.dli_fname[0] != '\0') {
      size_t n = strlen(dli.dli_fname);
      if ((int)n < cap) {
        memcpy(U8_DATA(out_buf), dli.dli_fname, n);
        res = (int)n;
      }
    }
  }
#endif
  dlclose(h);
  return res;
}
#else
static int ffi_cas_tc_getpid(void) { return 0; }
static int ffi_cas_tc_flock_try_open(const char *path) { (void)path; return 0; }
static int ffi_cas_tc_flock_close(int fd) { (void)fd; return 0; }
static int ffi_cas_tc_find_libmir(const char *soname, ___SCMOBJ out_buf) {
  (void)soname; (void)out_buf; return 0;
}
#endif
END-C
   )
   (def-C-lambda (ffi-cas-sha256-bytes (in : scheme-object) (out-hex : scheme-object)) => int
     "ffi_cas_tc_sha256_bytes")
   (def-C-lambda (ffi-cas-sha256-file (path : UTF-8-string) (out-hex : scheme-object)) => int
     "ffi_cas_tc_sha256_file")
   (def-C-lambda (ffi-cas-getpid) => int
     "ffi_cas_tc_getpid")
   (def-C-lambda (ffi-cas-flock-try-open (path : UTF-8-string)) => int
     "ffi_cas_tc_flock_try_open")
   (def-C-lambda (ffi-cas-flock-close (fd : int)) => int
     "ffi_cas_tc_flock_close")
   (def-C-lambda (ffi-cas-find-libmir (soname : UTF-8-string) (out-buf : scheme-object)) => int
     "ffi_cas_tc_find_libmir")))

(def (cas-getpid)
  => :integer
  (ffi-cas-getpid))

(def (cas-with-file-lock (path        : :string)
                         (thunk       : :procedure)
                         (timeout-sec :? :real := #f))
  (let (deadline (and timeout-sec (+ (##current-time-point) timeout-sec)))
    (let loop ((delay 0.005))
      (let (fd (ffi-cas-flock-try-open path))
        (cond
         ((fx>= fd 0)
          (unwind-protect (thunk)
            (ffi-cas-flock-close fd)))
         ((fx= fd -1)
          (let (now (##current-time-point))
            (when (and deadline (>= now deadline))
              (error "timeout acquiring file lock" path timeout-sec))
            (let (wait (if deadline
                         (min delay (max 0.001 (- deadline now)))
                         delay))
              (thread-sleep! (+ wait (* 0.25 wait (random-real))))
              (loop (min 0.1 (* delay 1.5))))))
         (else
          (error "failed to acquire file lock" path (fx- -2 fd))))))))

(def (cas-sha256-hex-bytes (bv : :u8vector))
  => :string
  (let (hex-bv (make-u8vector 64 0))
    (ffi-cas-sha256-bytes bv hex-bv)
    (utf8->string hex-bv)))

(def (cas-sha256-hex-string (s : :string))
  => :string
  (cas-sha256-hex-bytes (string->utf8 s)))

(def (cas-sha256-hex-file (path : :string))
  => (Maybe :string)
  (let (hex-bv (make-u8vector 64 0))
    (and (= (ffi-cas-sha256-file path hex-bv) 0)
         (utf8->string hex-bv))))

;; Split shell-style whitespace-separated compiler flag strings, honoring
;; single- and double-quoted tokens.
(def (cas-split-shell-words (s : :string))
  => List
  (let (len (string-length s))
    (:- (let loop ((i 0 :- :fixnum)
                   (cur '() :- List)
                   (acc '() :- List)
                   (quote-ch #f))
          (if (fx>= i len)
            (let (final (if (null? cur) acc (cons (list->string (reverse cur)) acc)))
              (reverse final))
            (let (ch (string-ref s i))
              (cond
               (quote-ch
                (cond
                 ((char=? ch quote-ch)
                  (loop (fx1+ i) cur acc #f))
                 ((and (char=? ch #\\) (char=? quote-ch #\") (fx< (fx1+ i) len))
                  (loop (fx+ i 2) (cons (string-ref s (fx1+ i)) cur) acc quote-ch))
                 (else
                  (loop (fx1+ i) (cons ch cur) acc quote-ch))))
               ((or (char=? ch #\') (char=? ch #\"))
                (loop (fx1+ i) cur acc ch))
               ((and (char=? ch #\\) (fx< (fx1+ i) len))
                (loop (fx+ i 2) (cons (string-ref s (fx1+ i)) cur) acc #f))
               ((char-whitespace? ch)
                (if (null? cur)
                  (loop (fx1+ i) '() acc #f)
                  (loop (fx1+ i) '() (cons (list->string (reverse cur)) acc) #f)))
               (else
                (loop (fx1+ i) (cons ch cur) acc #f))))))
        List)))

(def (first-output-line (raw : :string))
  => (Maybe :string)
  (let* ((nl   (string-index raw #\newline))
         (line (if nl (substring raw 0 nl) raw))
         (len  (string-length line))
         (clean (if (and (fx> len 0) (char=? (string-ref line (fx1- len)) #\return))
                  (substring line 0 (fx1- len))
                  line)))
    (and (not (string-empty? clean)) clean)))

(def (run-first-line (cmd : List))
  => (Maybe :string)
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (let (out (run-process cmd
                                stdin-redirection: #f
                                stdout-redirection: #t
                                stderr-redirection: #t
                                coprocess: read-all-as-string))
           (and (string? out) (first-output-line out)))))
      (Maybe :string)))

;; Read only the top variable-assignment preamble of `gambuild-C` (before the
;; first function definition or `case` dispatcher) so we can evaluate all
;; configured toolchain variables in a single POSIX `sh` invocation instead of
;; spawning `gambuild-C` once per key.
(def (extract-gambuild-preamble (gambuild-path : :string))
  => (Maybe :string)
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (call-with-input-file gambuild-path
           (lambda (port)
             (call-with-output-string
              (lambda (out)
                (let lp ()
                  (let (line (read-line port))
                    (unless (eof-object? line)
                      (let (trimmed (string-trim line))
                        (unless (or (string-prefix? "case " trimmed)
                                    (string-suffix? "()" trimmed))
                          (display line out)
                          (newline out)
                          (lp))))))))))))
      (Maybe :string)))

(def (query-gambuild-batch (gambuild-path : :string)
                           (gambit-home   : :string)
                           (keys          : List)
                           cc-override: (cc-override :? :string := #f))
  => HashTable
  (let (tbl (make-hash-table))
    (when (and (file-exists? gambuild-path) (pair? keys))
      (with-catch void
        (lambda ()
          (let* ((sep      "__GB_KEY__=")
                 (preamble (extract-gambuild-preamble gambuild-path))
                 (cc-probe
                  (string-append
                   "eff_cc=\"$2\"; "
                   "if [ -z \"$eff_cc\" ] && [ -n \"${C_COMPILER-}\" ]; then "
                   "set -- $C_COMPILER; eff_cc=\"$1\"; fi; "
                   "if [ -n \"$eff_cc\" ]; then "
                   "cc_out=$(\"$eff_cc\" --version 2>&1) && { "
                   "cc_line=$(printf '%s\\n' \"$cc_out\" | head -n 1); "
                   "printf '%s__CC_VERSION__\\t%s\\n' '" sep "' \"$cc_line\"; }; fi"))
                 (script
                  (if (and preamble (not (string-empty? preamble)))
                    (string-append
                     preamble "\n"
                     "for k in " (string-join keys " ") "; do "
                     "eval \"v=\\${${k}-}\"; "
                     "printf '%s%s\\t%s\\n' '" sep "' \"$k\" \"$v\"; "
                     "done; "
                     cc-probe)
                    (string-append
                     "for k in " (string-join keys " ") "; do "
                     "v=$(\"$1\" \"$k\" | head -n 1); "
                     "if [ \"$k\" = C_COMPILER ]; then C_COMPILER=\"$v\"; fi; "
                     "printf '%s%s\\t%s\\n' '" sep "' \"$k\" \"$v\"; "
                     "done; "
                     cc-probe)))
                 (out (run-process
                       ["env"
                        (string-append "GAMBITDIR_INCLUDE=" (path-expand "include" gambit-home))
                        (string-append "GAMBITDIR_LIB=" (path-expand "lib" gambit-home))
                        "sh" "-c" script "sh" gambuild-path (or cc-override "")]
                       stdin-redirection: #f
                       stdout-redirection: #t
                       stderr-redirection: #f
                       coprocess: read-all-as-string)))
            (when (string? out)
              (for-each
                (lambda (line)
                  (when (string-prefix? sep line)
                    (let* ((rest (substring line (string-length sep) (string-length line)))
                           (tab  (string-index rest #\tab)))
                      (when tab
                        (hash-put! tbl
                                   (substring rest 0 tab)
                                   (string-trim-eol (substring rest (fx1+ tab) (string-length rest))))))))
                (string-split out #\newline)))))))
    tbl))

(def (query-gambuild (gambuild-path : :string)
                     (gambit-home   : :string)
                     (key           : :string))
  => :string
  (:- (or (hash-get (query-gambuild-batch gambuild-path gambit-home [key]) key) "")
      :string))

(def (scan-gambuild-var (gambuild-path : :string) (prefix : :string))
  => (Maybe :string)
  (:- (and (file-exists? gambuild-path)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (call-with-input-file gambuild-path
                (lambda (port)
                  (let lp ()
                    (let (line (read-line port))
                      (cond
                       ((eof-object? line) #f)
                       ((string-prefix? prefix line)
                        (let* ((raw (substring line (string-length prefix) (string-length line)))
                               (trimmed (string-trim raw)))
                          (if (and (fx>= (string-length trimmed) 2)
                                   (char=? (string-ref trimmed 0) #\")
                                   (char=? (string-ref trimmed (fx1- (string-length trimmed))) #\"))
                            (substring trimmed 1 (fx1- (string-length trimmed)))
                            trimmed)))
                       (else (lp))))))))))
      (Maybe :string)))

(def (parse-leading-fixnum (s : :string) (start : :fixnum))
  => :fixnum
  (let (len (string-length s))
    (:- (let skip ((i start :- :fixnum))
          (if (and (fx< i len) (char-whitespace? (string-ref s i)))
            (skip (fx1+ i))
            (let lp ((j i :- :fixnum) (acc 0 :- :fixnum))
              (if (fx< j len)
                (let (ch (string-ref s j))
                  (if (and (char>=? ch #\0) (char<=? ch #\9))
                    (lp (fx1+ j) (fx+ (fx* acc 10) (fx- (char->integer ch) (char->integer #\0))))
                    acc))
                acc))))
        :fixnum)))

(def (extract-any-major (s : :string))
  => :fixnum
  (let (len (string-length s))
    (:- (let lp ((i 0 :- :fixnum))
          (if (fx>= i len)
            0
            (let (ch (string-ref s i))
              (if (and (char>=? ch #\0) (char<=? ch #\9))
                (let (n (parse-leading-fixnum s i))
                  (let skip ((j i :- :fixnum))
                    (if (and (fx< j len) (char-numeric? (string-ref s j)))
                      (skip (fx1+ j))
                      (if (and (fx< j len) (char=? (string-ref s j) #\.))
                        n
                        (lp (fx1+ j))))))
                (lp (fx1+ i))))))
        :fixnum)))

(def (extract-first-version-major (s : :string) (marker : :string))
  => :fixnum
  (let (idx (string-contains (string-downcase s) marker))
    (if idx
      (parse-leading-fixnum s (fx+ idx (string-length marker)))
      (extract-any-major s))))

(def (cas-c2m-compiler? (cc : :string) (family : :symbol := 'other))
  => :boolean
  (:- (or (eq? family 'c2mir)
          (let (base (string-downcase (path-strip-directory cc)))
            (or (string=? base "c2m")
                (string=? base "c2mir"))))
      :boolean))

(def (classify-c-compiler (cc : :string) (ver-line : :string))
  (let ((base (string-downcase (path-strip-directory cc)))
        (low  (string-downcase (string-append (path-strip-directory cc) " " ver-line))))
    (cond
     ((or (string=? base "c2m")
          (string=? base "c2mir")
          (string-contains low "c2mir")
          (string-contains low "mir "))
      (values 'c2mir 1))
     ((string-contains low "tpde")
      (values 'tpde 1))
     ((string-contains low "clang")
      (values 'clang (extract-first-version-major ver-line "version ")))
     ((or (string-contains low "gcc") (string-contains low "gnu "))
      (values 'gcc (extract-any-major ver-line)))
     (else
      (values 'other 0)))))

;; Probe Gambit headers for built-in Direct-MIR dynamic `.o1` loader support
;; (`___HAS_MIR_DYN_LOADER 1` without `___GENERATIONAL_GC 1`, matching Gambit's
;; compile-time guard in `gsc/_host.scm` and `lib/_os_dyn/mir-api.inc`).
(def (detect-mir-dyn-loader-support? (incdir : :string))
  => :boolean
  (let ((gambit-h (path-expand "gambit.h" incdir))
        (exp-h    (path-expand "_gambit/runtime_mem_setup_exports.h" incdir)))
    (:- (with-catch
         (lambda (_) #f)
         (lambda ()
           (let ((has-loader?
                  (or (and (file-exists? exp-h)
                           (string-contains (read-file-string exp-h) "#define ___HAS_MIR_DYN_LOADER 1"))
                      (and (file-exists? gambit-h)
                           (string-contains (read-file-string gambit-h) "#define ___HAS_MIR_DYN_LOADER 1"))))
                 (gen-gc?
                  (and (file-exists? gambit-h)
                       (string-contains (read-file-string gambit-h) "#define ___GENERATIONAL_GC 1"))))
             (and has-loader? (not gen-gc?) #t))))
        :boolean)))

(def (env-truthy? (name : :string))
  => :boolean
  (let (v (getenv name #f))
    (:- (and v
             (not (string-empty? v))
             (not (member (string-downcase v) '("0" "false" "no" "off"))))
        :boolean)))

(def (cas-resolve-direct-mir-mode (cc              : :string)
                                  (family          : :symbol)
                                  (mir-supported?  : :boolean := #f)
                                  (libmir-present? : :boolean := #f))
  => (Maybe :symbol)
  (let* ((raw (getenv "GAMBIT_DIRECT_MIR" #f))
         (dm  (and raw (string-downcase raw))))
    (:- (cond
         ((and dm (member dm '("0" "false" "no" "off"))) #f)
         ((equal? dm "1") 'all)
         ((equal? dm "dyn") 'dyn)
         ((cas-c2m-compiler? cc family) 'all)
         ;; Zero-config Direct-MIR dynamic `.o1` (`#!GMIRB`) for dev/test builds when
         ;; BOTH Gambit runtime and `gsc` support `___HAS_MIR_DYN_LOADER` and `libmir`
         ;; is installed, unless `--release` or `--optimized` is requested.
         ((and mir-supported?
               libmir-present?
               (not (env-truthy? "GERBIL_BUILD_RELEASE"))
               (not (env-truthy? "GERBIL_BUILD_OPTIMIZED")))
          'dyn)
         (else #f))
        (Maybe :symbol))))

(def (cas-toolchain-mir-env (tc : CasToolchain))
  => List
  (let ((acc '()))
    (when tc.libmir-path
      (set! acc (cons (cons "GAMBIT_LIBMIR" tc.libmir-path) acc)))
    (when tc.direct-mir-mode
      (set! acc (cons (cons "GAMBIT_DIRECT_MIR"
                            (if (eq? tc.direct-mir-mode 'all) "1" "dyn"))
                      acc)))
    acc))

(def (cas-resolve-libmir-path (gambit-home : :string) (bin-dir : :string))
  => (Maybe :string)
  (def (existing-norm p)
    (and (string? p)
         (not (string-empty? p))
         (file-exists? p)
         (with-catch (lambda (_) p) (lambda () (path-normalize p)))))
  (:- (or (existing-norm (getenv "GAMBIT_LIBMIR" #f))
          (let* ((lib-names (cond-expand
                              (darwin '("libmir.dylib"))
                              (else   '("libmir.so" "libmir.so.0"))))
                 (env-dirs
                  (apply append
                         (map (lambda (var)
                                (let (raw (getenv var #f))
                                  (if (and raw (not (string-empty? raw)))
                                    (filter (lambda (s) (not (string-empty? s)))
                                            (string-split raw #\:))
                                    '())))
                              (cond-expand
                                (darwin '("DYLD_LIBRARY_PATH" "DYLD_FALLBACK_LIBRARY_PATH" "LIBRARY_PATH"))
                                (else   '("LD_LIBRARY_PATH" "LIBRARY_PATH"))))))
                 (search-dirs
                  (append (cond-expand
                            (darwin (list bin-dir (path-expand "lib" gambit-home)))
                            (else   (list (path-expand "lib" gambit-home))))
                          env-dirs)))
            (or (let lp ((ds search-dirs))
                  (if (null? ds)
                    #f
                    (let (d (: (car ds) :string))
                      (let nlp ((ns lib-names))
                        (if (null? ns)
                          (lp (cdr ds))
                          (let (cand (existing-norm (path-expand (: (car ns) :string) d)))
                            (if cand cand (nlp (cdr ns)))))))))
                ;; Ask the OS dynamic linker (`dlopen` + `dladdr`) without hardcoding system dirs.
                (let (buf (make-u8vector 4096 0))
                  (let lp ((ns lib-names))
                    (if (null? ns)
                      #f
                      (let (n (ffi-cas-find-libmir (: (car ns) :string) buf))
                        (if (fx> n 0)
                          (existing-norm (utf8->string (subu8vector buf 0 n)))
                          (lp (cdr ns))))))))))
      (Maybe :string)))

(def (cas-resolve-shard-ld-r (cfg-ld-r :? :string)
                             (cc       :  :string)
                             (family   :  :symbol))
  => (Maybe :string)
  (:- (cond
       ((and cfg-ld-r (not (string-empty? cfg-ld-r)))
        (cond
         ((string-prefix? "${C_COMPILER}" cfg-ld-r)
          (string-append cc (substring cfg-ld-r 13 (string-length cfg-ld-r))))
         ((string-prefix? "$C_COMPILER" cfg-ld-r)
          (string-append cc (substring cfg-ld-r 11 (string-length cfg-ld-r))))
         (else cfg-ld-r)))
       ;; Explicit GAMBIT_SHARD_LD_R="" in gambuild-C means Gambit's configure
       ;; determined this toolchain cannot safely localize sharded objects.
       ((string? cfg-ld-r) #f)
       ((memq family '(clang gcc)) (string-append cc " -r -nostdlib"))
       (else #f))
      (Maybe :string)))

(def (generated-pch-wrapper-header? (name : :string))
  => :boolean
  (:- (string-suffix? "-pch.h" name) :boolean))

(def (digest-header-tree (incdir : :string))
  => :string
  (if (not (file-exists? incdir))
    "no-incdir"
    (let ((entries '())
          (visited (make-hash-table)))
      (def (collect-dir! (rel-prefix : :string) (dir : :string))
        => :void
        (let (norm-dir (with-catch (lambda (_) dir) (lambda () (path-normalize dir))))
          (when (and (not (hash-key? visited norm-dir))
                     (file-exists? dir)
                     (with-catch (lambda (_) #f)
                       (lambda () (eq? (file-info-type (file-info dir #t)) 'directory))))
            (hash-put! visited norm-dir #t)
            (for-each
              (lambda (name)
                (let ((full (path-expand name dir))
                      (rel (if (string-empty? rel-prefix) name (string-append rel-prefix "/" name))))
                  (when (file-exists? full)
                    (let (fi (with-catch (lambda (_) #f) (lambda () (file-info full #t))))
                      (when fi
                        (let (t (file-info-type fi))
                          (cond
                           ((eq? t 'directory)
                            (collect-dir! rel full))
                           ((and (eq? t 'regular)
                                 (string-suffix? ".h" name)
                                 (not (generated-pch-wrapper-header? name)))
                            (let (d (cas-sha256-hex-file full))
                              (when d
                                (set! entries (cons (cons rel d) entries))))))))))))
              (list-sort string<? (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot])))))
        (void))
      (collect-dir! "" incdir)
      (cas-sha256-hex-string
       (call-with-output-string
        (lambda (p) (write (list-sort (lambda (a b) (string<? (car a) (car b))) entries) p)))))))

(def (detect-two-stage-pch-header? (incdir : :string))
  => :boolean
  (let ((gambit-h (path-expand "gambit.h" incdir))
        (rebind-h (path-expand "_gambit/pch_module_rebind.h" incdir)))
    (:- (or (and (file-exists? rebind-h) #t)
            (and (file-exists? gambit-h)
                 (with-catch
                  (lambda (_) #f)
                  (lambda ()
                    (and (string-contains (read-file-string gambit-h) "___GAMBIT_PCH_BUILD")
                         #t)))))
        :boolean)))

(def (executable-regular-file? (path : :string))
  => :boolean
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (and (file-exists? path)
              (let (fi (file-info path #t))
                (and (eq? (file-info-type fi) 'regular)
                     (not (fxzero? (fxand (file-info-mode fi) #o111))))))))
      :boolean))

(def (find-executable-in-path (prog : :string))
  => (Maybe :string)
  (let* ((path-env (getenv "PATH" #f))
         (sep      (cond-expand (windows #\;) (else #\:))))
    (:- (and (string? path-env)
             (not (string-empty? path-env))
             (let lp ((dirs (string-split path-env sep) :- List))
               (if (null? dirs)
                 #f
                 (let* ((d    (: (car dirs) :string))
                        (cand (if (string-empty? d)
                                (path-expand prog)
                                (path-expand prog d))))
                   (if (executable-regular-file? cand)
                     cand
                     (lp (cdr dirs)))))))
        (Maybe :string))))

(def (resolve-executable-in-path (prog : :string))
  => :string
  (if (string-index prog #\/)
    (path-expand prog)
    (or (find-executable-in-path prog)
        prog)))

(def (same-executable-path? (a : :string) (b : :string))
  => :boolean
  (let ((ra (resolve-executable-in-path a))
        (rb (resolve-executable-in-path b)))
    (:- (or (string=? ra rb)
            (and (file-exists? ra)
                 (file-exists? rb)
                 (with-catch
                  (lambda (_) #f)
                  (lambda ()
                    (string=? (path-normalize ra) (path-normalize rb))))))
        :boolean)))

(def (cas-toolchain-native-obj-enabled? (tc : CasToolchain))
  => :boolean
  (using (tc :- CasToolchain)
    (:- (and (equal? (getenv "GAMBIT_NATIVE_OBJ" #f) "1")
             tc.gambuild-cc-matches?
             (not (cas-c2m-compiler? tc.cc tc.cc-family))
             (not tc.direct-mir-mode)
             (not (getenv "CORCXXFLAGS_GAMBUILD" #f))
             #t)
        :boolean)))

(def +toolchain-env-keys+
  '("GERBIL_BUILD_RELEASE" "GERBIL_BUILD_OPTIMIZED" "GERBIL_BUILD_DEBUG"
    "GERBIL_BUILD_NO_FAST_CALL" "GERBIL_LOADPATH"
    "GAMBIT_DIRECT_MIR" "GAMBIT_LIBMIR" "GAMBIT_MIR_OPT" "GAMBIT_NATIVE_OBJ" "GAMBIT_PCH_MODE"
    "CORCXXFLAGS_GAMBUILD" "LDFLAGS_GAMBUILD"
    "CFLAGS" "CPPFLAGS" "LDFLAGS" "CPATH" "C_INCLUDE_PATH" "CPLUS_INCLUDE_PATH"
    "LIBRARY_PATH" "LD_LIBRARY_PATH" "DYLD_LIBRARY_PATH" "DYLD_FALLBACK_LIBRARY_PATH"
    "SDKROOT" "MACOSX_DEPLOYMENT_TARGET"
    "PKG_CONFIG_PATH" "PKG_CONFIG_LIBDIR"
    "GAMBUILD_PURE_SHARD_CC" "GAMBUILD_PURE_SHARD_CFLAGS"))

(def (split-env-key-list (raw :? :string))
  => List
  (if (or (not raw) (string-empty? raw))
    '()
    (let* ((parts (apply append (map (cut string-split <> #\,) (string-split raw #\:))))
           (clean (filter (lambda (s) (not (string-empty? s)))
                          (map string-trim parts))))
      (list-sort string<?
                 (let lp ((xs clean :- List) (acc '() :- List))
                   (if (null? xs)
                     acc
                     (if (member (car xs) acc)
                       (lp (cdr xs) acc)
                       (lp (cdr xs) (cons (car xs) acc)))))))))

(def (cas-env-fingerprint (extra-keys : List := '()))
  => List
  (let* ((declared (split-env-key-list (getenv "GERBIL_CAS_ENV_KEYS" #f)))
         (all-keys (list-sort string<?
                              (let lp ((xs (append +toolchain-env-keys+ declared extra-keys) :- List)
                                       (acc '() :- List))
                                (if (null? xs)
                                  acc
                                  (let (k (: (car xs) :string))
                                    (if (member k acc)
                                      (lp (cdr xs) acc)
                                      (lp (cdr xs) (cons k acc)))))))))
    (map (lambda (k) (cons k (getenv k #f))) all-keys)))

(def (cas-detect-toolchain (gsc-override :? :string := #f)
                           (cc-override  :? :string := #f))
  => CasToolchain
  (let* ((home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
         (default-gsc (let ((cand (path-expand "bin/gsc" home)))
                        (if (file-exists? cand)
                          cand
                          (path-expand "gsc" (path-expand "bin" (path-expand "~~"))))))
         (raw-gsc (or gsc-override (getenv "GERBIL_GSC" #f) default-gsc))
         (gsc-path (resolve-executable-in-path raw-gsc))
         (bin-dir (path-directory gsc-path))
         (gambit-home (let (p (path-expand ".." bin-dir))
                        (if (file-exists? p) (path-normalize p) p)))
         (gambuild-path (path-expand "gambuild-C" bin-dir))
         (gambit-incdir (let ((inc1 (path-expand "include" gambit-home))
                              (inc2 (path-expand "include" home)))
                          (if (file-exists? (path-expand "gambit.h" inc1)) inc1 inc2)))
         (gambit-libdir (let ((lib1 (path-expand "lib" home))
                              (lib2 (path-expand "lib" gambit-home)))
                          (if (file-exists? (path-expand "gerbil/core.ssi" lib1)) lib1 lib2)))
         (raw-cc-override (or cc-override (getenv "GERBIL_GCC" #f) (getenv "CC" #f)))
         (override-cc-words (and raw-cc-override (cas-split-shell-words raw-cc-override)))
         (override-cc-bin (and (pair? override-cc-words) (: (car override-cc-words) :string)))
         (gb-vals (query-gambuild-batch gambuild-path gambit-home
                    '("C_COMPILER" "FLAGS_OBJ" "FLAGS_DYN" "FLAGS_EXE" "FLAGS_OPT"
                      "DEFS_OBJ" "DEFS_DYN" "DEFS_EXE" "LIBS"
                      "CONF_PRESERVE_NONE" "GAMBIT_PCH_MODE"
                      "GAMBIT_SHARD_LD_R" "GAMBIT_SHARD_LOCALIZE")
                    cc-override: override-cc-bin))
         (gb-ref  (lambda (k) (: (or (hash-get gb-vals k) "") :string)))
         (gb-opt  (lambda (k)
                    (let (v (hash-get gb-vals k))
                      (if (string? v) v (scan-gambuild-var gambuild-path (string-append k "="))))))
         (cfg-cc-words (let (ws (cas-split-shell-words (gb-ref "C_COMPILER")))
                         (if (pair? ws) ws '("cc"))))
         (cfg-cc (: (car cfg-cc-words) :string))
         (cfg-cc-flags (cdr cfg-cc-words))
         (eff-cc-words (if (pair? override-cc-words) override-cc-words cfg-cc-words))
         (cc (: (car eff-cc-words) :string))
         (gambuild-cc-matches?
          (if (pair? override-cc-words)
            (and (same-executable-path? cc cfg-cc)
                 (or (null? (cdr override-cc-words))
                     (equal? (cdr override-cc-words) cfg-cc-flags)))
            #t))
         (cc-init-flags
          (let (ovr (cdr eff-cc-words))
            (if (pair? ovr)
              ovr
              (if (string=? (path-strip-directory cc) (path-strip-directory cfg-cc))
                cfg-cc-flags
                '()))))
         (cc-ver (let (batched (hash-get gb-vals "__CC_VERSION__"))
                   (if (and (string? batched) (not (string-empty? batched)))
                     batched
                     (or (run-first-line [cc "--version"]) "unknown-cc-version"))))
         (pure-cc (let (p (getenv "GAMBUILD_PURE_SHARD_CC" #f))
                    (and p (not (string-empty? p)) p)))
         (pure-cflags (let (f (getenv "GAMBUILD_PURE_SHARD_CFLAGS" #f))
                        (and f (not (string-empty? f)) f)))
         (pure-ver (and pure-cc (or (run-first-line [pure-cc "--version"]) pure-cc))))
    (let-values (((family major) (classify-c-compiler cc cc-ver)))
      (let* ((flags-obj (append cc-init-flags (cas-split-shell-words (gb-ref "FLAGS_OBJ"))))
             (flags-dyn (append cc-init-flags (cas-split-shell-words (gb-ref "FLAGS_DYN"))))
             (flags-exe (append cc-init-flags (cas-split-shell-words (gb-ref "FLAGS_EXE"))))
             (flags-opt (cas-split-shell-words (gb-ref "FLAGS_OPT")))
             (defs-obj  (cas-split-shell-words (gb-ref "DEFS_OBJ")))
             (defs-dyn  (cas-split-shell-words (gb-ref "DEFS_DYN")))
             (defs-exe  (cas-split-shell-words (gb-ref "DEFS_EXE")))
             (libs      (cas-split-shell-words (gb-ref "LIBS")))
             (preserve-none?
              (or (equal? (gb-opt "CONF_PRESERVE_NONE") "1")
                  (and (member "-D___PASS_HOT_PS_IN_HOST_PROC_PARAMS" flags-obj) #t)))
             (two-stage-pch? (detect-two-stage-pch-header? gambit-incdir))
             (cfg-pch-mode (gb-opt "GAMBIT_PCH_MODE"))
             (pch-mode (cas-resolve-pch-mode cfg-pch-mode two-stage-pch? family major))
             (cfg-ld-r (gb-opt "GAMBIT_SHARD_LD_R"))
             (cfg-loc  (gb-opt "GAMBIT_SHARD_LOCALIZE"))
             (shard-ld-r (cas-resolve-shard-ld-r cfg-ld-r cc family))
             (shard-localize
              (cond
               ((and cfg-loc (not (string-empty? cfg-loc))) cfg-loc)
               (else
                (cond-expand
                  (darwin #f)
                  (else
                   (or (and (find-executable-in-path "llvm-objcopy") "llvm-objcopy --localize-hidden")
                       (and (find-executable-in-path "objcopy") "objcopy --localize-hidden")
                       #f))))))
             (prefix-map-supported? (and (memq family '(clang gcc)) #t))
             (host-incdir (path-expand "include" home))
             (tc-mir-supported? (detect-mir-dyn-loader-support? gambit-incdir))
             (host-mir-supported? (if (string=? gambit-incdir host-incdir)
                                    tc-mir-supported?
                                    (detect-mir-dyn-loader-support? host-incdir)))
             (mir-loader-supported? (and tc-mir-supported? host-mir-supported?))
             (raw-dm (getenv "GAMBIT_DIRECT_MIR" #f))
             (want-libmir? (or mir-loader-supported?
                               (cas-c2m-compiler? cc family)
                               (and raw-dm (member (string-downcase raw-dm) '("1" "dyn" "auto")))))
             (libmir-path (and want-libmir?
                               (or (cas-resolve-libmir-path gambit-home bin-dir)
                                   (cas-resolve-libmir-path home (path-expand "bin" home)))))
             (direct-mir-mode (cas-resolve-direct-mir-mode cc family
                                                           mir-loader-supported?
                                                           (and libmir-path #t)))
             (libmir-dig (and libmir-path (cas-sha256-hex-file libmir-path)))
             (gsc-dig (or (cas-sha256-hex-file gsc-path) "no-gsc"))
             (gambuild-dig (or (cas-sha256-hex-file gambuild-path) "no-gambuild"))
             (hdr-dig (digest-header-tree gambit-incdir))
             (core-ssi-dig (or (cas-sha256-hex-file (path-expand "gerbil/core.ssi" gambit-libdir)) "no-core-ssi"))
             (builtin-ssxi-dig (or (cas-sha256-hex-file (path-expand "gerbil/builtin.ssxi" gambit-libdir)) "no-builtin-ssxi"))
             (env-pairs (cas-env-fingerprint))
             (abi-key
              (cas-sha256-hex-string
               (call-with-output-string
                (lambda (p)
                  (write (list 'gerbil-cas-toolchain
                               (gerbil-version-string)
                               (system-type-string)
                               (gerbil-runtime-smp?)
                               gsc-dig gambuild-dig hdr-dig core-ssi-dig builtin-ssxi-dig
                               family major cc-ver
                               pure-ver pure-cflags
                               flags-obj flags-dyn flags-exe flags-opt
                               defs-obj defs-dyn defs-exe libs
                               preserve-none? pch-mode shard-ld-r
                               direct-mir-mode libmir-dig
                               env-pairs)
                         p))))))
        (CasToolchain
         abi-key gsc-path gambuild-path gambit-incdir gambit-libdir
         cc (: family :symbol) (: major :fixnum) cc-ver gambuild-cc-matches?
         (and (not preserve-none?) pure-cc) pure-cflags
         flags-obj flags-dyn flags-exe flags-opt
         defs-obj defs-dyn defs-exe libs
         preserve-none? two-stage-pch? pch-mode
         shard-ld-r shard-localize prefix-map-supported?
         mir-loader-supported? direct-mir-mode libmir-path libmir-dig)))))

(def +cached-toolchain-mx+ (make-mutex 'cas-toolchain))
(def +pch-build-mx+        (make-mutex 'cas-pch-build))
(def +pch-valid-mx+        (make-mutex 'cas-pch-valid))
(def +pch-valid-cache+     (make-hash-table))
(def +cached-toolchain-sig+ #f)
(def +cached-toolchain-stamps+ #f)
(def +cached-toolchain+ #f)

(def (cas-reset-toolchain-cache!)
  => :void
  (with-lock +cached-toolchain-mx+
    (lambda ()
      (set! +cached-toolchain-sig+ #f)
      (set! +cached-toolchain-stamps+ #f)
      (set! +cached-toolchain+ #f)))
  (with-lock +pch-valid-mx+
    (lambda ()
      (hash-clear! +pch-valid-cache+)))
  (void))

(def (toolchain-cache-dir)
  => (Maybe :string)
  (let* ((env-dir (let (e (getenv "GERBIL_CAS_DIR" #f))
                    (and e (not (string-empty? e)) (path-expand e))))
         (base    (or env-dir
                      (let (xdg (getenv "XDG_CACHE_HOME" #f))
                        (and xdg (not (string-empty? xdg))
                             (path-expand "gerbil/cas" xdg)))
                      (path-expand "~/.gerbil/cas"))))
    (and (string? base) (path-expand "toolchains/cache" base))))

(def (file-stamp (path : :string))
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (and (file-exists? path)
          (let (fi (file-info path #t))
            (list (file-info-size fi)
                  (time->seconds (file-info-last-modification-time fi))))))))

(def (header-tree-stamps (incdir : :string))
  => List
  (if (not (file-exists? incdir))
    '()
    (let ((entries '())
          (visited (make-hash-table)))
      (def (collect-dir! (rel-prefix : :string) (dir : :string))
        => :void
        (let (norm-dir (with-catch (lambda (_) dir) (lambda () (path-normalize dir))))
          (when (and (not (hash-key? visited norm-dir))
                     (file-exists? dir)
                     (with-catch (lambda (_) #f)
                       (lambda () (eq? (file-info-type (file-info dir #t)) 'directory))))
            (hash-put! visited norm-dir #t)
            (for-each
              (lambda (name)
                (let ((full (path-expand name dir))
                      (rel  (if (string-empty? rel-prefix) name (string-append rel-prefix "/" name))))
                  (when (file-exists? full)
                    (let (fi (with-catch (lambda (_) #f) (lambda () (file-info full #t))))
                      (when fi
                        (let (t (file-info-type fi))
                          (cond
                           ((eq? t 'directory)
                            (collect-dir! rel full))
                           ((and (eq? t 'regular)
                                 (string-suffix? ".h" name)
                                 (not (generated-pch-wrapper-header? name)))
                            (set! entries
                              (cons (list rel
                                          (file-info-size fi)
                                          (time->seconds (file-info-last-modification-time fi)))
                                    entries))))))))))
              (list-sort string<? (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot])))))
        (void))
      (collect-dir! "" incdir)
      (list-sort (lambda (a b) (string<? (: (car a) :string) (: (car b) :string))) entries))))

(def (header-tree-max-mtime (incdir : :string))
  => :flonum
  (let lp ((xs (header-tree-stamps incdir) :- List) (acc 0.0 :- :flonum))
    (if (null? xs)
      acc
      (let (mt (caddr (car xs)))
        (lp (cdr xs)
            (if (number? mt)
              (let (f (: (exact->inexact mt) :flonum))
                (if (fl> f acc) f acc))
              acc))))))

(def (toolchain-live-stamps (tc : CasToolchain))
  (list (file-stamp tc.gsc-path)
        (file-stamp tc.gambuild-path)
        (file-stamp (resolve-executable-in-path tc.cc))
        (and tc.pure-shard-cc (file-stamp (resolve-executable-in-path tc.pure-shard-cc)))
        (header-tree-stamps tc.gambit-incdir)
        (file-stamp (path-expand "gerbil/core.ssi" tc.gambit-libdir))
        (file-stamp (path-expand "gerbil/builtin.ssxi" tc.gambit-libdir))
        (and tc.libmir-path (file-stamp tc.libmir-path))))

(def (toolchain->datum (tc : CasToolchain))
  (list 'gerbil-cas-toolchain-record
        (toolchain-live-stamps tc)
        tc.abi-key tc.gsc-path tc.gambuild-path tc.gambit-incdir tc.gambit-libdir
        tc.cc tc.cc-family tc.cc-major tc.cc-version tc.gambuild-cc-matches?
        tc.pure-shard-cc tc.pure-shard-cflags
        tc.flags-obj tc.flags-dyn tc.flags-exe tc.flags-opt
        tc.defs-obj tc.defs-dyn tc.defs-exe tc.libs
        tc.preserve-none? tc.two-stage-pch? tc.pch-mode
        tc.shard-ld-r tc.shard-localize tc.prefix-map-supported?
        tc.mir-loader-supported? tc.direct-mir-mode tc.libmir-path tc.libmir-digest))

(def (datum->toolchain d)
  => (Maybe CasToolchain)
  (match d
    (['gerbil-cas-toolchain-record stamps
      abi gsc gb inc lib cc fam maj ver gb-cc-match pcc pcf
      fo fd fe fopt dobj ddyn dexe libs pnone tspch pmode ldr loc pmap
      mir-sup dmir lmir lmir-dig]
     (let (tc (CasToolchain
               (: abi :string) (: gsc :string) (: gb :string)
               (: inc :string) (: lib :string) (: cc :string)
               (: fam :symbol) (: maj :fixnum) (: ver :string)
               (: gb-cc-match :boolean)
               pcc pcf (: fo List) (: fd List) (: fe List) (: fopt List)
               (: dobj List) (: ddyn List) (: dexe List) (: libs List)
               (: pnone :boolean) (: tspch :boolean) pmode
               ldr loc (: pmap :boolean)
               (: mir-sup :boolean) dmir lmir lmir-dig))
       (and (equal? stamps (toolchain-live-stamps tc)) tc)))
    (else #f)))

(def (load-cached-toolchain (env-sig : List))
  => (Maybe CasToolchain)
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (let (cdir (toolchain-cache-dir))
           (and cdir
                (let* ((key (cas-sha256-hex-string
                             (call-with-output-string (cut write env-sig <>))))
                       (fp  (path-expand (string-append key ".sexp") cdir)))
                  (and (file-exists? fp)
                       (datum->toolchain (call-with-input-file fp read))))))))
      (Maybe CasToolchain)))

(def +tc-tmp-seq+ (make-padded-atomic-fxbox 0))

(def (save-cached-toolchain! (env-sig : List) (tc : CasToolchain))
  => :void
  (with-catch void
    (lambda ()
      (let (cdir (toolchain-cache-dir))
        (when cdir
          (create-directory* cdir)
          (let* ((key   (cas-sha256-hex-string
                         (call-with-output-string (cut write env-sig <>))))
                 (fp    (path-expand (string-append key ".sexp") cdir))
                 (seq   (atomic-fxbox-fetch-add! +tc-tmp-seq+ 1 'relaxed))
                 (tmp   (string-append fp "." (number->string (cas-getpid)) "."
                                       (number->string seq) ".tmp"))
                 (done? #f))
            (unwind-protect
              (begin
                (call-with-output-file tmp
                  (lambda (port)
                    (write (toolchain->datum tc) port)
                    (newline port)))
                (rename-file tmp fp #t)
                (set! done? #t))
              (unless done?
                (when (file-exists? tmp)
                  (with-catch void (lambda () (delete-file tmp)))))))))))
  (void))

(def (cas-current-toolchain)
  => CasToolchain
  (let (env-sig (list (gerbil-version-string)
                      (system-type-string)
                      (gerbil-runtime-smp?)
                      (gerbil-home)
                      (getenv "PATH" #f)
                      (getenv "GERBIL_BUILD_PREFIX" #f)
                      (getenv "GERBIL_GSC" #f)
                      (getenv "GERBIL_GCC" #f)
                      (getenv "CC" #f)
                      (getenv "GERBIL_CAS_ENV_KEYS" #f)
                      (cas-env-fingerprint)))
    (:- (with-lock +cached-toolchain-mx+
          (lambda ()
            (if (and +cached-toolchain+
                     (equal? env-sig +cached-toolchain-sig+)
                     (equal? +cached-toolchain-stamps+
                             (toolchain-live-stamps (: +cached-toolchain+ CasToolchain))))
              +cached-toolchain+
              (let* ((tc     (or (load-cached-toolchain env-sig)
                                 (let (fresh (cas-detect-toolchain))
                                   (save-cached-toolchain! env-sig fresh)
                                   fresh)))
                     (stamps (toolchain-live-stamps tc)))
                (when (and +cached-toolchain+
                           (not (equal? +cached-toolchain-stamps+ stamps)))
                  (with-lock +pch-valid-mx+
                    (lambda () (hash-clear! +pch-valid-cache+))))
                (set! +cached-toolchain-sig+ env-sig)
                (set! +cached-toolchain-stamps+ stamps)
                (set! +cached-toolchain+ tc)
                tc))))
        CasToolchain)))

(def (cas-resolve-pch-mode (cfg-pch-mode   :? :string)
                           (two-stage-pch? :  :boolean)
                           (family         :  :symbol)
                           (major          :  :fixnum))
  => (Maybe :symbol)
  (cond
   ((equal? cfg-pch-mode "include-pch") 'include-pch)
   ((equal? cfg-pch-mode "include-gch") 'include-gch)
   ;; Explicit GAMBIT_PCH_MODE="" in gambuild-C means Gambit's configure
   ;; intentionally disabled PCH for this toolchain; never override it.
   ((string? cfg-pch-mode) #f)
   ((not two-stage-pch?) #f)
   ((eq? family 'clang) 'include-pch)
   ((and (eq? family 'gcc) (fx>= major 16)) 'include-gch)
   (else #f)))

;; Structural PCH-compatibility classifier: a `-*` compiler flag is compatible
;; with a prebuilt Gambit PCH only if it belongs to a PCH-orthogonal option class
;; (debug `-g`, warnings excluding `-Wp,`/`-Wa,`, include/framework search paths,
;; linker-only flags, path prefix-maps/depfiles, or user `-D`/`-U` macros outside
;; the C11 §7.1.3 `_`-prefixed system/Gambit reserved namespace). All other flags
;; (optimization, target/arch, language standard, ABI/codegen `-f*`/`-m*`,
;; `-pthread`, `-undef`, `-include`/`-imacros`, `-isysroot`, etc.) fail closed.
(def (cas-is-pch-override-flag? (flag : :string))
  => :boolean
  (:- (and (string-prefix? "-" flag)
           (not
            (or (member flag '("-g" "-w" "-pipe"
                               "-I" "-isystem" "-iquote" "-idirafter" "-F" "-iframework"
                               "-L" "-l" "-Xlinker" "-bundle" "-shared" "-dynamiclib"
                               "-framework" "-weak_framework" "-rpath"
                               "-MD" "-MMD" "-MF" "-MT" "-MQ"))
                (and (string-prefix? "-W" flag)
                     (not (string-prefix? "-Wp," flag))
                     (not (string-prefix? "-Wa," flag)))
                (string-prefix? "-I" flag)
                (string-prefix? "-F" flag)
                (string-prefix? "-L" flag)
                (string-prefix? "-l" flag)
                (string-prefix? "-ffile-prefix-map=" flag)
                (string-prefix? "-fdebug-prefix-map=" flag)
                (string-prefix? "-fmacro-prefix-map=" flag)
                (and (or (string-prefix? "-D" flag)
                         (string-prefix? "-U" flag))
                     (fx> (string-length flag) 2)
                     (not (char=? (string-ref flag 2) #\_))))))
      :boolean))

;; Select optimization flags for Track-1 ('prod) vs Track-2 ('fast).
;; Preserves GCC 16.2's `preserve_none` + `musttail` invariant (never -O0 under preserve_none on GCC).
(def (cas-track-opt-flags (tc : CasToolchain) (track : :symbol := 'prod))
  => List
  (if (eq? track 'fast)
    (if (and (eq? tc.cc-family 'gcc) tc.preserve-none?)
      ["-O1"]
      ["-O0"])
    tc.flags-opt))

(def (cas-relocation-cc-flags (tc : CasToolchain)
                              srcdir: (srcdir :? :string := #f)
                              libdir: (libdir :? :string := #f))
  => List
  (if (not tc.prefix-map-supported?)
    []
    (let* ((acc '())
           (acc (if (and srcdir (not (string-empty? srcdir)))
                  (cons (string-append "-ffile-prefix-map=" (path-normalize srcdir) "=/gx-src") acc)
                  acc))
           (acc (if (and libdir (not (string-empty? libdir)))
                  (cons (string-append "-ffile-prefix-map=" (path-normalize libdir) "=/gx-lib") acc)
                  acc)))
      acc)))

(def (cas-toolchain-scope-dir (cas-root : :string) (abi-key : :string))
  => :string
  (path-expand (string-append "toolchains/" abi-key) cas-root))

(def (cas-toolchain-epoch (cas-root : :string) (abi-key : :string))
  => :fixnum
  (let (ep-file (path-expand "epoch" (cas-toolchain-scope-dir cas-root abi-key)))
    (:- (if (not (file-exists? ep-file))
          1
          (with-catch
           (lambda (_) 1)
           (lambda ()
             (let (n (call-with-input-file ep-file read))
               (if (and (fixnum? n) (fx>= n 1)) n 1)))))
        :fixnum)))

(def (cas-thinlto-cache-dir (cas-root : :string) (abi-key : :string))
  => :string
  (let (ep (cas-toolchain-epoch cas-root abi-key))
    (path-expand (string-append "thinlto/e" (number->string ep))
                 (cas-toolchain-scope-dir cas-root abi-key))))

(def (thinlto-active-in-flags? (flags : List))
  => :boolean
  (:- (and (ormap (lambda (f)
                    (and (string? f)
                         (or (string=? f "-flto")
                             (string-prefix? "-flto=thin" f))))
                  flags)
           #t)
      :boolean))

(def (thinlto-cache-already-set? (flags : List))
  => :boolean
  (:- (and (ormap (lambda (f)
                    (and (string? f)
                         (or (string-contains f "cache_path_lto")
                             (string-contains f "thinlto-cache-dir"))))
                  flags)
           #t)
      :boolean))

;; Route LLVM ThinLTO incremental linker caching into the toolchain's CAS scope
;; (`$CAS_ROOT/toolchains/<abi-key>/thinlto`) so concurrent builds share native
;; LTO optimization products and L2 toolchain quarantine isolates them atomically.
(def (cas-thinlto-cache-flags (tc         : CasToolchain)
                              (cas-root   : :string)
                              (extra-args : List := '()))
  => List
  (if (or (equal? (getenv "GERBIL_CAS_THINLTO_CACHE" #f) "0")
          (not (eq? tc.cc-family 'clang)))
    []
    (let (all-flags (append tc.flags-opt tc.flags-dyn tc.flags-exe extra-args))
      (if (or (not (thinlto-active-in-flags? all-flags))
              (thinlto-cache-already-set? all-flags))
        []
        (let (cdir (cas-thinlto-cache-dir cas-root tc.abi-key))
          (cond-expand
            (darwin
             (create-directory* cdir)
             [(string-append "-Wl,-cache_path_lto," cdir)])
            (else
             (if (ormap (lambda (f) (and (string? f) (string-contains f "-fuse-ld=lld"))) all-flags)
               (begin
                 (create-directory* cdir)
                 [(string-append "-Wl,--thinlto-cache-dir=" cdir)])
               []))))))))

;; Strip linker-only options from Gambit's `FLAGS_DYN` / `FLAGS_OBJ` before
;; compile-only (`-c` / `-x c-header`) invocations so custom LDFLAGS such as
;; `-L...` or `-Wl,-rpath,...` never emit unused-argument compiler warnings.
(def (cas-filter-compile-only-flags (flags : :list))
  => :list
  (let lp ((rest flags) (acc '()))
    (match rest
      ([flag . tail]
       (cond
        ((not (string? flag))
         (lp tail acc))
        ((member flag '("-L" "-l" "-Xlinker" "-framework" "-weak_framework" "-rpath"))
         (lp (if (pair? tail) (cdr tail) '()) acc))
        ((or (member flag '("-bundle" "-shared" "-dynamiclib"))
             (string-prefix? "-Wl," flag)
             (string-prefix? "-L" flag)
             (string-prefix? "-l" flag))
         (lp tail acc))
        (else
         (lp tail (cons flag acc)))))
      (else
       (reverse acc)))))

(def (cas-prebuilt-gambit-pch-valid? (incdir : :string)
                                     (target : :string)
                                     (stamp  : :string)
                                     hdr: (hdr :? :string := #f))
  => :boolean
  (:- (and (file-exists? target)
           (or (not hdr) (file-exists? hdr))
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (let* ((t-mt       (time->seconds (file-info-last-modification-time (file-info target #t))))
                     (h-mt       (header-tree-max-mtime incdir))
                     (norm-inc   (path-strip-trailing-directory-separator
                                  (with-catch (lambda (_) incdir) (lambda () (path-normalize incdir)))))
                     (stamp-ok   (if (file-exists? stamp)
                                   (let (line (call-with-input-file stamp read-line))
                                     (and (string? line)
                                          (let* ((raw (string-trim line))
                                                 (norm-st (path-strip-trailing-directory-separator
                                                           (with-catch (lambda (_) raw) (lambda () (path-normalize raw))))))
                                            (or (string=? raw incdir)
                                                (string=? norm-st norm-inc)))))
                                   #t)))
                (and stamp-ok (>= t-mt h-mt))))))
      :boolean))

;; Session-memoized prebuilt Gambit PCH check for a resolved `CasToolchain`.
;; Avoids re-walking `tc.gambit-incdir` on every `.o1` compilation while still
;; re-validating if the target `.pch`/`.gch` file stamp changes or
;; `cas-reset-toolchain-cache!` is called.
(def (cas-toolchain-prebuilt-pch-valid? (tc : CasToolchain) (suffix : :string))
  => :boolean
  (let* ((incdir tc.gambit-incdir)
         (mode   tc.pch-mode)
         (stamp  (path-expand (string-append "gambit" suffix ".pch.dir") incdir))
         (hdr    (path-expand (string-append "gambit" suffix "-pch.h") incdir))
         (target (cond
                  ((eq? mode 'include-pch)
                   (path-expand (string-append "gambit" suffix ".h.pch") incdir))
                  ((eq? mode 'include-gch)
                   (path-expand (string-append "gambit" suffix "-pch.h.gch") incdir))
                  (else #f))))
    (if (not target)
      #f
      (let* ((key       (list tc.abi-key mode suffix))
             (cur-stamp (list (file-stamp target)
                              (and (eq? mode 'include-gch) (file-stamp hdr))
                              (file-stamp stamp)
                              (header-tree-stamps incdir)))
             (cached    (with-lock +pch-valid-mx+
                          (lambda () (hash-get +pch-valid-cache+ key)))))
        (if (and (pair? cached) (equal? (cdr cached) cur-stamp))
          (: (car cached) :boolean)
          (let (valid? (cas-prebuilt-gambit-pch-valid?
                        incdir target stamp
                        hdr: (if (eq? mode 'include-gch) hdr #f)))
            (with-lock +pch-valid-mx+
              (lambda () (hash-put! +pch-valid-cache+ key (cons valid? cur-stamp))))
            valid?))))))

(def (run-pch-compiler (cmd : List))
  => :symbol
  (:- (with-catch
       (lambda (_) 'transient)
       (lambda ()
         (let (proc (open-process [path: (: (car cmd) :string)
                                   arguments: (cdr cmd)
                                   stdin-redirection: #f
                                   stdout-redirection: #t
                                   stderr-redirection: #t]))
           (unwind-protect
             (begin
               (with-catch void (lambda () (read-all-as-string proc)))
               (let (status (process-status proc))
                 (cond
                  ((fxzero? status) 'ok)
                  ;; POSIX wait status: low 7 bits = terminating signal (0 => normal exit),
                  ;; bits 8..15 = exit code. Only mark PCH unsupported on deterministic
                  ;; compiler rejection (normal exit 1..125); signals or exec errors (126+)
                  ;; remain transient so peer agents are never permanently locked out.
                  ((and (fxzero? (fxand status #x7f))
                        (let (ec (fxarithmetic-shift-right status 8))
                          (and (fx> ec 0) (fx< ec 126))))
                   'unsupported)
                  (else 'transient))))
             (with-catch void (lambda () (close-port proc)))))))
      :symbol))

;; Build and cache a CAS-managed Two-Stage PCH (`include-pch` for LLVM Clang,
;; `include-gch` for GCC 16+) for either `'obj` (`DEFS_OBJ`) or `'dyn` (`DEFS_DYN`),
;; reusing Gambit's own installed precompiled headers whenever valid.
(def (cas-ensure-two-stage-pch! (tc        : CasToolchain)
                                (cas-root  : :string)
                                (mode      : :symbol := 'obj)
                                track: (track : :symbol := 'prod)
                                extra-cc-opts: (extra-cc-opts : List := '()))
  => List
  (if (or (not tc.two-stage-pch?)
          (not tc.pch-mode)
          (getenv "CORCXXFLAGS_GAMBUILD" #f)
          (ormap cas-is-pch-override-flag? extra-cc-opts))
    []
    (let* ((dbg-g?    (and (member "-g" extra-cc-opts) #t))
           (suffix    (cond
                       ((and (eq? mode 'dyn) dbg-g?) "-dyn-g")
                       ((eq? mode 'dyn)              "-dyn")
                       (dbg-g?                       "-g")
                       (else                         "")))
           (prebuilt-args
            (and (eq? track 'prod)
                 (not (getenv "CC" #f))
                 (not (getenv "GERBIL_GCC" #f))
                 (cas-toolchain-prebuilt-pch-valid? tc suffix)
                 (cond
                  ((eq? tc.pch-mode 'include-pch)
                   ["-include-pch" (path-expand (string-append "gambit" suffix ".h.pch") tc.gambit-incdir)])
                  ((eq? tc.pch-mode 'include-gch)
                   ["-include" (path-expand (string-append "gambit" suffix "-pch.h") tc.gambit-incdir)])
                  (else #f)))))
      (if prebuilt-args
        prebuilt-args
        (let (src-pch-hdr
              (or (let (p (path-expand (string-append "gambit" suffix "-pch.h") tc.gambit-incdir))
                    (and (file-exists? p) p))
                  (let (p (path-expand "gambit-pch.h" tc.gambit-incdir))
                    (and (file-exists? p) p))))
          (if (not src-pch-hdr)
            []
            (let* ((ep      (cas-toolchain-epoch cas-root tc.abi-key))
                   (inc-tag (substring (cas-sha256-hex-string tc.gambit-incdir) 0 12))
                   (pch-dir (path-expand (string-append "pch/e" (number->string ep) "/"
                                                        (symbol->string mode) "-"
                                                        (symbol->string track)
                                                        (if dbg-g? "-g" "") "-" inc-tag)
                                         (cas-toolchain-scope-dir cas-root tc.abi-key)))
                   (gch?    (eq? tc.pch-mode 'include-gch))
                   (hdr-path (if gch? (path-expand "gambit-cas-pch.h" pch-dir) src-pch-hdr))
                   (target-path (if gch?
                                  (path-expand "gambit-cas-pch.h.gch" pch-dir)
                                  (path-expand "gambit-cas.h.pch" pch-dir)))
                   (failed-path (path-expand "pch.unsupported" pch-dir))
                   (ready? (lambda ()
                             (and (file-exists? target-path)
                                  (or (not gch?) (file-exists? hdr-path)))))
                   (pch-args (lambda ()
                               (if gch?
                                 ["-Winvalid-pch" "-include" hdr-path]
                                 ["-include-pch" target-path]))))
              (cond
               ((ready?)
                (pch-args))
               ((file-exists? failed-path)
                [])
               (else
                (create-directory* pch-dir)
                (:- (with-lock +pch-build-mx+
                      (lambda ()
                        (cas-with-file-lock (path-expand "pch.lock" pch-dir)
                          (lambda ()
                            (cond
                             ((ready?)
                              (pch-args))
                             ((file-exists? failed-path)
                              [])
                             (else
                              (let* ((seq     (atomic-fxbox-fetch-add! +tc-tmp-seq+ 1 'relaxed))
                                     (tag     (string-append "." (number->string (cas-getpid)) "." (number->string seq) ".tmp"))
                                     (tmp-hdr (string-append hdr-path tag))
                                     (tmp-out (string-append target-path tag))
                                     (tmp-fail (string-append failed-path tag))
                                     (opt-flags (cas-track-opt-flags tc track))
                                     (dbg-flags (if dbg-g? ["-g"] []))
                                     (mode-flags (if (eq? mode 'dyn) tc.flags-dyn tc.flags-obj))
                                     (clean-mode-flags (cas-filter-compile-only-flags mode-flags))
                                     (defs (if (eq? mode 'dyn) tc.defs-dyn tc.defs-obj))
                                     (hdr-done? (not gch?))
                                     (out-done? #f)
                                     (fail-done? #f))
                                (unwind-protect
                                  (begin
                                    (when gch?
                                      (copy-file src-pch-hdr tmp-hdr)
                                      (rename-file tmp-hdr hdr-path #t)
                                      (set! hdr-done? #t))
                                    (case (run-pch-compiler
                                           [tc.cc
                                            opt-flags ...
                                            dbg-flags ...
                                            clean-mode-flags ...
                                            defs ...
                                            (string-append "-I" tc.gambit-incdir)
                                            "-x" "c-header"
                                            hdr-path
                                            "-o" tmp-out])
                                      ((ok)
                                       (rename-file tmp-out target-path #t)
                                       (set! out-done? #t)
                                       (pch-args))
                                      ((unsupported)
                                       (write-file-string tmp-fail "unsupported\n")
                                       (rename-file tmp-fail failed-path #t)
                                       (set! fail-done? #t)
                                       [])
                                      (else
                                       [])))
                                  (begin
                                    (unless hdr-done?
                                      (when (file-exists? tmp-hdr)
                                        (with-catch void (lambda () (delete-file tmp-hdr)))))
                                    (unless out-done?
                                      (when (file-exists? tmp-out)
                                        (with-catch void (lambda () (delete-file tmp-out)))))
                                    (unless fail-done?
                                      (when (file-exists? tmp-fail)
                                        (with-catch void (lambda () (delete-file tmp-fail))))))))))))))
                    List))))))))))
