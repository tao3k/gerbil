;;; -*- Gerbil -*-
;;; Domain tests for unified phi-context versioned whole-chain caching,
;;; 256-slot direct-mapped cache coherence, zero-epoch-bump pre-publication
;;; .ssi / prelude-context initialization, cached contract locat formatting,
;;; and write-subu8vector return-type signature parity.

(import :std/test
        :gerbil/expander
        :gerbil/compiler/driver)
(export phi-context-versioned-cache-zero-bump-ssi-and-cached-locat-test)

(def (make-tmp-dir prefix)
  (let ((d (path-expand (string-append prefix "-" (symbol->string (gensym 't))) "/tmp")))
    (create-directory* d)
    (path-normalize d)))

(def (make-test-locat path line col (end-line #f) (end-col #f))
  (let* ((cont (##path->container path))
         (spos (##make-filepos line col 0))
         (epos (and end-line end-col (##make-filepos end-line end-col 0))))
    (##make-locat cont spos epos)))

(def (display-locat-oracle locat)
  (call-with-output-string "" (cut ##display-locat locat #t <>)))

(def phi-context-versioned-cache-zero-bump-ssi-and-cached-locat-test
  (test-suite "phi-context versioned cache, zero-bump .ssi init, cached locat, and write-subu8vector ssxi"

    (test-case "open phi-context (M.up) versioned whole-chain cache: hits, shadow, unbind, cross-thread refresh, lazy-attach epoch bump, and non-frozen ancestor guard"
      (let* ((root (gx#make-root-context #f))
             (base-mod (gx#make-module-context 'test/phi-base root "test/phi-base" "/tmp/test-phi-base.ssi"))
             (pre (gx#make-prelude-context base-mod root))
             (pre-up (gx#core-context-shift pre 1))
             (src-mod (gx#make-module-context 'test/phi-src pre "test/phi-src" "/tmp/test-phi-src.ss"))
             (m-up (gx#core-context-shift src-mod 1))
             (sub-mod (gx#make-module-context 'test/phi-sub src-mod "test/phi-sub" "/tmp/test-phi-sub.ss"))
             (sub-up (gx#core-context-shift sub-mod 1))
             (p-bind (gx#make-runtime-binding 'p-sym 'p-sym 1))
             (m-bind1 (gx#make-runtime-binding 'm-sym1 'p-sym 1))
             (m-bind2 (gx#make-runtime-binding 'm-sym2 'p-sym 1))
             (cache1 (gx#make-expander-lazy-cache))
             (cache2 (gx#make-expander-lazy-cache)))
        ;; Ensure pre-up is chain-frozen with p-sym bound to p-bind
        (gx#core-context-init-put! pre-up 'p-sym p-bind)
        (gx#core-context-init-put! pre-up gx#+lazy-imports-key+
                                   (vector 'frozen 1 '()))
        (check (gx#core-context-chain-frozen? pre-up) => #t)
        ;; Open M.up must NOT be treated as chain-frozen (child Sub.up must not cache M.up)
        (check (gx#core-context-chain-frozen? m-up) => #f)
        (check (vector-length (##vector-ref cache1 29)) => 256)

        ;; Promote M.up into cache1 & cache2 and resolve inherited P.up binding
        (gx#current-expander-lazy-cache cache1)
        (let ((e0 (gx#core-expander-invalidation-epoch)))
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache1) => p-bind)
          (check (gx#core-context-resolve-at/cache m-up 0 'missing-sym cache1) => #f)
          ;; M.up MUST be in cache1 chain-cmap (slot 10) with version 0
          (let ((ent1 (gc-table-ref (##vector-ref cache1 10) m-up #f)))
            (check (and ent1 #t) => #t)
            (check (##vector-ref ent1 2) => 0))
          ;; Child Sub.up (super = open M.up) must NEVER enter chain-cmap!
          (check (gx#core-context-resolve-at/cache sub-up 0 'p-sym cache1) => p-bind)
          (check (gc-table-ref (##vector-ref cache1 10) sub-up #f) => #f)

          ;; Populate sibling cache2 as well
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache2) => p-bind)

          ;; Mutate M.up via core-context-put!: ZERO global epoch bump, coherent in-place update on cache1!
          (gx#core-context-put! m-up 'p-sym m-bind1)
          (check (gx#core-expander-invalidation-epoch) => e0)
          (check (gx#&phi-context-mut-ver m-up) => 1)
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache1) => m-bind1)
          ;; Sibling cache2 detects mut-ver mismatch (0 != 1) and refreshes cleanly!
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache2) => m-bind1)

          ;; Evict M.up from dm-vec (simulate 256-slot collision) and mutate again: cmap MUST stay coherent!
          (let ((dm-vec (##vector-ref cache1 29)))
            (let lp ((i 0))
              (when (fx< i 256)
                (##vector-set! dm-vec i #f)
                (lp (fx1+ i)))))
          (gx#core-context-put! m-up 'p-sym m-bind2)
          (check (gx#core-expander-invalidation-epoch) => e0)
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache1) => m-bind2)

          ;; Unbind p-sym on M.up (#f): must reveal underlying P.up binding (p-bind), NOT cache miss!
          (gx#core-context-put! m-up 'p-sym #f)
          (check (gx#core-expander-invalidation-epoch) => e0)
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache1) => p-bind)
          (check (gx#core-context-resolve-at/cache m-up 0 'p-sym cache2) => p-bind)

          ;; Attaching +lazy-imports-key+ to M.up MUST bump global invalidation epoch!
          (let ((e-before (gx#core-expander-invalidation-epoch))
                (lht (make-hash-table-symbolic))
                (exp-mod (gx#make-module-context 'test/phi-exp root "test/phi-exp" "/tmp/test-phi-exp.ssi")))
            (gx#core-context-init-put! exp-mod 'p-sym m-bind2)
            (hash-put! lht 'p-sym (gx#make-module-export exp-mod 'p-sym 0 'p-sym #f))
            (gx#core-context-put! m-up gx#+lazy-imports-key+
                                  (vector 'mutable 1 (list (vector 'top-lazy lht))))
            (check (> (gx#core-expander-invalidation-epoch) e-before) => #t)
            ;; Resolution via core-context-resolve-at prepares cache1, flushes on epoch bump,
            ;; and resolves the newly attached lazy import!
            (let ((got (gx#core-context-resolve-at m-up 0 'p-sym)))
              (check (gx#import-binding? got) => #t)
              (check (gx#import-binding-e got) => m-bind2))))
        (gx#current-expander-lazy-cache #f)))

    (test-case "pre-publication .ssi and prelude-context init: zero global epoch bumps and clean sentinel finalization"
      (let* ((tmp (make-tmp-dir "phi-ssi-zb"))
             (ssi-a (path-expand "a.ssi" tmp))
             (ssi-b (path-expand "b.ssi" tmp)))
        (unwind-protect
         (begin
           (call-with-output-file ssi-a
             (lambda (p)
               (display "prelude: :gerbil/core\npackage: phi-zb-test\nnamespace: phi-zb-test/a\n" p)
               (display "(%#begin (%#define-runtime val-a phi-zb-test/a#val-a) (%#export #t))\n" p)))
           (call-with-output-file ssi-b
             (lambda (p)
               (display "prelude: :gerbil/core\npackage: phi-zb-test\nnamespace: phi-zb-test/b\n" p)
               (display "(%#begin (%#define-runtime val-b phi-zb-test/b#val-b) (%#export #t))\n" p)))
           ;; Warm prelude (:gerbil/core) once before measuring epoch delta of cold .ssi loads
           (gx#import-module ':gerbil/core)
           (let* ((e0 (gx#core-expander-invalidation-epoch))
                  (ctx-a (gx#core-try-load-compiled-ssi ssi-a))
                  (ctx-b (gx#core-try-load-compiled-ssi ssi-b))
                  (pre-a (gx#make-prelude-context ctx-a))
                  (e1 (gx#core-expander-invalidation-epoch)))
             (check (gx#module-context? ctx-a) => #t)
             (check (gx#module-context? ctx-b) => #t)
             (check (gx#prelude-context? pre-a) => #t)
             ;; Zero global invalidation epoch bumps for unpublished .ssi & prelude-context init!
             (check (- e1 e0) => 0)
             ;; Temporary mutable sentinel MUST be cleaned on phases with no lazy imports!
             (check (hash-get (gx#expander-context-table ctx-a) gx#+lazy-imports-key+) => #f)
             (check (gx#core-context-chain-frozen? ctx-a) => #t)
             (check (gx#core-context-chain-frozen? pre-a) => #t)))
         (delete-file-or-directory tmp #t))))

    (test-case "cached contract locat formatter byte-for-byte parity across cwd, hooks, ranges, and non-string containers"
      (let* ((tmp (make-tmp-dir "phi-locat"))
             (f1 (path-expand "alpha.ss" tmp))
             (f2 (path-expand "beta.ss" tmp))
             (sub (path-expand "sub" tmp)))
        (create-directory* sub)
        (call-with-output-file f1 (lambda (p) (display ";; alpha\n" p)))
        (call-with-output-file f2 (lambda (p) (display ";; beta\n" p)))
        (unwind-protect
         (let ((orig-rpn ##repl-path-normalize-hook)
               (orig-pin ##pinpoint-locat-hook)
               (orig-rel ##repl-location-relative)
               (orig-org ##repl-location-origin)
               (fmt |gerbil/core/contract/types~TypeCast[1]#format-contract-locat|))
           (unwind-protect
            (let ((l1 (make-test-locat f1 10 4))
                  (l1b (make-test-locat f1 25 12 25 30))
                  (l2 (make-test-locat f2 3 0))
                  (l-nonpath (##make-locat 'synthetic-container (##make-filepos 2 5 0) #f)))
              ;; 1. Default hook (#f), repeated calls on same file (cache miss -> hit)
              (set! ##repl-path-normalize-hook #f)
              (set! ##pinpoint-locat-hook ##default-pinpoint-locat)
              (check (fmt l1) => (display-locat-oracle l1))
              (check (fmt l1b) => (display-locat-oracle l1b))
              (check (fmt l2) => (display-locat-oracle l2))
              (check (fmt l-nonpath) => (display-locat-oracle l-nonpath))

              ;; 2. Changing current-directory must immediately reflect in formatted relative path
              (parameterize ((current-directory sub))
                (check (fmt l1) => (display-locat-oracle l1))
                (check (fmt l1b) => (display-locat-oracle l1b)))

              ;; 3. identity hook (interactive gxi default)
              (set! ##repl-path-normalize-hook identity)
              (check (fmt l1) => (display-locat-oracle l1))
              (check (fmt l1b) => (display-locat-oracle l1b))

              ;; 4. Custom user normalize hook must NOT be bypassed
              (set! ##repl-path-normalize-hook (lambda (p) (string-append "CUSTOM:" p)))
              (check (fmt l1) => (display-locat-oracle l1))

              ;; 5. Custom pinpoint-locat hook must fall back cleanly
              (set! ##repl-path-normalize-hook #f)
              (set! ##pinpoint-locat-hook (lambda (_loc) #t))
              (check (fmt l1) => (display-locat-oracle l1))

              ;; 6. Verify zero ##os-path-normalize-directory syscalls on repeated cache hits!
              (set! ##pinpoint-locat-hook ##default-pinpoint-locat)
              (set! ##repl-path-normalize-hook #f)
              (fmt l1) ;; warm
              (let ((os-calls 0)
                    (orig-os ##os-path-normalize-directory))
                (unwind-protect
                 (begin
                   (set! ##os-path-normalize-directory
                     (lambda (p) (set! os-calls (fx1+ os-calls)) (orig-os p)))
                   (let lp ((i 0))
                     (when (fx< i 50)
                       (check (fmt l1b) => (fmt l1b))
                       (lp (fx1+ i))))
                   (check os-calls => 0))
                 (set! ##os-path-normalize-directory orig-os))))
            (begin
              (set! ##repl-path-normalize-hook orig-rpn)
              (set! ##pinpoint-locat-hook orig-pin)
              (set! ##repl-location-relative orig-rel)
              (set! ##repl-location-origin orig-org))))
         (delete-file-or-directory tmp #t))))

    (test-case "builtin.ssxi.ss write-subu8vector returns fixnum::t under gxc -O"
      (let* ((tmp (make-tmp-dir "phi-ssxi-u8"))
             (src (path-expand "u8w.ss" tmp))
             (out (path-expand "lib" tmp)))
        (create-directory* out)
        (unwind-protect
         (begin
           (call-with-output-file src
             (lambda (p)
               (display "(export write-ok?)\n" p)
               (display "(def (write-ok? buf)\n" p)
               (display "  (let ((port (open-output-u8vector)))\n" p)
               (display "    (= (write-subu8vector buf 0 (u8vector-length buf) port)\n" p)
               (display "       (u8vector-length buf))))\n" p)))
           ;; Must compile cleanly with full optimization (optimize: #t) without void::t type error!
           (compile-module src [output-dir: out optimize: #t invoke-gsc: #f])
           (check (file-exists? (path-expand "u8w.ssi" out)) => #t)
           ;; Verify runtime parity
           (check (write-subu8vector #u8(1 2 3 4) 0 4 (open-output-u8vector)) => 4)
           (check (write-substring "abcd" 0 4 (open-output-string)) => #!void))
         (delete-file-or-directory tmp #t))))))
