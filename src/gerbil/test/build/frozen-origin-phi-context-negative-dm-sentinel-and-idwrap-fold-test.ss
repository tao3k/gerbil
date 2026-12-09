;;; -*- Gerbil -*-
;;; Domain verification tests for frozen-origin phi-context, negative dm sentinel,
;;; nested source submodule classification, and direct identifier-wrap mark folding:
;;;   - Frozen-origin `phi-context` (`mut-ver = -1`) from `prelude-context` and compiled `.ssi`
;;;   - SSI Pass 1/2 `'mutable` guard blocking both positive and negative cache entries
;;;   - Nested source submodule `core-source-path?` classification (zero global epoch bump)
;;;   - Non-evicting direct-mapped negative eligibility sentinel in `dm-vec`
;;;   - Direct `identifier-wrap` mark folding in `stx-apply-mark` and `stx-wrap-outer-list`
;;;   - Multi-threaded SMP coherence across frozen-origin, versioned, and negative-sentinel contexts

(import :std/test
        :gerbil/expander)

(export frozen-origin-phi-context-negative-dm-sentinel-and-idwrap-fold-test)

(def frozen-origin-phi-context-negative-dm-sentinel-and-idwrap-fold-test
  (test-suite "frozen-origin phi-context, negative dm sentinel, nested source submodules, and idwrap folding"

    ;; Case 1: Frozen-origin phi-context (`P.up` from empty prelude & `C.up` from `.ssi`)
    (test-case "frozen-origin phi-context mut-ver=-1, chain-frozen, and epoch-coherent mutation"
      (let* ((root (gx#make-root-context))
             (pre  (gx#make-prelude-context #f root))
             (pre-up (gx#core-context-shift pre 1))
             (pre-up2 (gx#core-context-shift pre 2))
             (ssi-mod (gx#make-module-context 'fop/ssi pre "fop/ssi" "/tmp/fop-ssi.ssi"))
             (ssi-up (gx#core-context-shift ssi-mod 1))
             (ssi-up2 (gx#core-context-shift ssi-mod 2))
             (b-pre (gx#make-runtime-binding 'pre-val 'pre-val 1))
             (b-ssi (gx#make-runtime-binding 'ssi-val 'ssi-val 1))
             (b-new (gx#make-runtime-binding 'new-val 'new-val 1))
             (c1 (gx#make-expander-lazy-cache))
             (c2 (gx#make-expander-lazy-cache)))
        ;; Frozen-origin shifts are stamped mut-ver = -1
        (check (gx#&phi-context-mut-ver pre-up) => -1)
        (check (gx#&phi-context-mut-ver pre-up2) => -1)
        (check (gx#&phi-context-mut-ver ssi-up) => -1)
        (check (gx#&phi-context-mut-ver ssi-up2) => -1)
        ;; Even with lazy = #f, frozen-origin phi-contexts are strictly chain-frozen!
        (check (gx#core-context-chain-frozen? pre-up) => #t)
        (check (gx#core-context-chain-frozen? pre-up2) => #t)
        (check (gx#core-context-chain-frozen? ssi-up) => #t)
        (check (gx#core-context-chain-frozen? ssi-up2) => #t)
        ;; Seed bindings via pre-publication init-put (zero epoch bumps)
        (let ((ep0 (gx#core-expander-invalidation-epoch)))
          (gx#core-context-init-put! pre-up 'sym-p b-pre)
          (gx#core-context-init-put! ssi-up 'sym-c b-ssi)
          (check (gx#core-expander-invalidation-epoch) => ep0))
        ;; Resolve on both caches: both pre-up and ssi-up promote into chain-cmap & dm-vec
        (parameterize ((gx#current-expander-lazy-cache c1))
          (check (gx#core-context-resolve-at ssi-up 0 'sym-p) => b-pre)
          (check (gx#core-context-resolve-at ssi-up 0 'sym-c) => b-ssi)
          (let ((e (gc-table-ref (##vector-ref c1 10) ssi-up #f)))
            (check (and e (##vector-ref e 1) (not (##vector-ref e 2))) => #t)))
        (parameterize ((gx#current-expander-lazy-cache c2))
          (check (gx#core-context-resolve-at ssi-up 0 'sym-p) => b-pre))
        ;; Mutating a frozen-origin phi-context via core-context-put! MUST bump global epoch
        (let ((ep1 (gx#core-expander-invalidation-epoch)))
          (gx#core-context-put! pre-up 'sym-p b-new)
          (check (> (gx#core-expander-invalidation-epoch) ep1) => #t))
        ;; Both thread caches observe the fresh binding coherently
        (parameterize ((gx#current-expander-lazy-cache c1))
          (check (gx#core-context-resolve-at ssi-up 0 'sym-p) => b-new))
        (parameterize ((gx#current-expander-lazy-cache c2))
          (check (gx#core-context-resolve-at ssi-up 0 'sym-p) => b-new))))

    ;; Case 2: SSI Pass 1/2 'mutable guard blocks BOTH positive and negative caching,
    ;;         then Pass 3 finalizes with ZERO epoch bump and promotes cleanly!
    (test-case "ssi mutable guard blocks positive and negative sentinel, pass3 promotes zero-bump"
      (let* ((root (gx#make-root-context))
             (pre  (gx#make-prelude-context #f root))
             (ssi  (gx#make-module-context 'fop/ssi-mut pre "fop/ssi-mut" "/tmp/fop-ssi-mut.ssi"))
             (ssi-up (gx#core-context-shift ssi 1))
             (b1 (gx#make-runtime-binding 'v1 'v1 1))
             (b2 (gx#make-runtime-binding 'v2 'v2 1))
             (cache (gx#make-expander-lazy-cache))
             (lkey (##vector-ref cache 16))
             (ep0 (gx#core-expander-invalidation-epoch)))
        ;; Simulate Pass 1/2: install temporary 'mutable sentinel via core-context-init-put!
        (gx#core-context-init-put! ssi-up lkey (vector 'mutable 1 '()))
        (gx#core-context-init-put! ssi-up 'k1 b1)
        (check (gx#core-context-chain-status ssi-up) => 'mutable)
        (check (gx#core-context-chain-frozen? ssi-up) => #f)
        (parameterize ((gx#current-expander-lazy-cache cache))
          (check (gx#core-context-resolve-at ssi-up 0 'k1) => b1)
          ;; Neither chain-cmap nor dm-vec may hold a positive OR negative entry for ssi-up!
          (check (gc-table-ref (##vector-ref cache 10) ssi-up #f) => #f)
          (let* ((dm-vec (##vector-ref cache 29))
                 (idx (fxand (##symbol-hash (gx#expander-context-id ssi-up)) 255))
                 (slot (##vector-ref dm-vec idx)))
            (check (and slot (eq? (##vector-ref slot 0) ssi-up)) => #f)))
        ;; Simulate Pass 3: add k2 and remove temporary 'mutable sentinel with ZERO epoch bump
        (gx#core-context-init-put! ssi-up 'k2 b2)
        (gx#core-context-init-remove! ssi-up lkey)
        (check (gx#core-expander-invalidation-epoch) => ep0)
        (check (gx#core-context-chain-status ssi-up) => 'frozen)
        ;; Now ssi-up promotes cleanly into chain-cmap & dm-vec without any epoch bump
        (parameterize ((gx#current-expander-lazy-cache cache))
          (check (gx#core-context-resolve-at ssi-up 0 'k2) => b2)
          (let ((e (gc-table-ref (##vector-ref cache 10) ssi-up #f)))
            (check (and e (##vector-ref e 1) (not (##vector-ref e 2))) => #t)))))

    ;; Case 3: Nested source submodule path classification + non-evicting negative sentinel
    (test-case "nested source submodule zero-bump and non-evicting negative dm sentinel"
      (let* ((root (gx#make-root-context))
             (pre  (gx#make-prelude-context #f root))
             (src  (gx#make-module-context 'fop/src pre "fop/src" "/tmp/fop-src.ss"))
             (sub  (gx#make-module-context 'fop/src~Sub src "fop/src~Sub" '(Sub "/tmp/fop-src.ss")))
             (sub2 (gx#make-module-context 'fop/src~Sub~Inner sub "fop/src~Sub~Inner" '(Inner Sub "/tmp/fop-src.ss")))
             (top-sub (gx#make-module-context 'TopSub (gx#make-top-context root) "TopSub" 'TopSub))
             (ssi-sub (gx#make-module-context 'fop/ssi~Sub pre "fop/ssi~Sub" '(Sub "/tmp/fop-ssi.ssi")))
             (sub-up (gx#core-context-shift sub 1))
             (top (gx#make-top-context root))
             (b-src (gx#make-runtime-binding 'bs 'bs 0))
             (b-sub (gx#make-runtime-binding 'bsub 'bsub 0))
             (b-top (gx#make-runtime-binding 'btop 'btop 0))
             (cache (gx#make-expander-lazy-cache)))
        ;; Verify core-source-path? classification
        (check (gx#core-source-module-context? src) => #t)
        (check (gx#core-source-module-context? sub) => #t)
        (check (gx#core-source-module-context? sub2) => #t)
        (check (gx#core-source-module-context? top-sub) => #t)
        (check (gx#core-source-module-context? ssi-sub) => #f)
        ;; Nested source submodule shift is NOT frozen-origin (`mut-ver = 0`)
        (check (gx#&phi-context-mut-ver sub-up) => 0)
        ;; core-context-put! on nested source submodule bumps ZERO global epoch!
        (let ((ep0 (gx#core-expander-invalidation-epoch)))
          (gx#core-context-put! src 'x b-src)
          (gx#core-context-put! sub 'y b-sub)
          (gx#core-context-put! sub2 'z b-sub)
          (gx#core-context-put! top-sub 'w b-sub)
          (check (gx#core-expander-invalidation-epoch) => ep0))
        ;; Negative sentinel installed in dm-vec for permanently non-eligible `sub` and `top`,
        ;; never enters chain-cmap, returns exact live oracle binding and 'fallback hook mode.
        (parameterize ((gx#current-expander-lazy-cache cache))
          (check (gx#core-context-resolve-at sub 0 'x) => b-src)
          (check (gx#core-context-resolve-at sub 0 'y) => b-sub)
          (check (gx#core-context-resolve-at top 0 't) => #f)
          (check (gc-table-ref (##vector-ref cache 10) sub #f) => #f)
          (check (gc-table-ref (##vector-ref cache 10) top #f) => #f)
          (let* ((dm-vec (##vector-ref cache 29))
                 (sub-idx (fxand (##symbol-hash (gx#expander-context-id sub)) 255))
                 (sub-slot (##vector-ref dm-vec sub-idx)))
            (when (and sub-slot (eq? (##vector-ref sub-slot 0) sub))
              (check (##vector-ref sub-slot 1) => #f)
              (check (##vector-ref sub-slot 2) => #f)
              (check (##vector-ref sub-slot 3) => 'custom)
              (check (##vector-ref sub-slot 4) => 'custom)
              (check (##vector-ref sub-slot 5) => 'custom)))
          ;; Live mutation on `top` and `sub` is immediately visible through negative sentinel
          (gx#core-context-put! top 't b-top)
          (check (gx#core-context-resolve-at top 0 't) => b-top)
          (gx#core-context-put! sub 'y b-top)
          (check (gx#core-context-resolve-at sub 0 'y) => b-top)
          ;; Direct hook mode returns 'fallback on negative-sentinel contexts
          (check (gx#core-resolve-direct-hook-mode/env 'ref 0 top '()) => 'fallback)
          (check (gx#core-resolve-direct-hook-mode/env 'app 0 sub '()) => 'fallback))))

    ;; Case 4: Direct identifier-wrap mark folding in stx-apply-mark & stx-wrap-outer-list
    (test-case "direct identifier-wrap mark folding matches oracle with zero nested syntax-wrap"
      (let* ((root (gx#make-root-context))
             (m1 (gx#make-expander-mark #f root 0 #f))
             (m2 (gx#make-expander-mark #f root 0 #f))
             (m3 (gx#make-expander-mark #f root 0 #f))
             (src '(test-file . 42))
             (iw-empty (gx#make-identifier-wrap 'foo src '()))
             (iw-m2    (gx#make-identifier-wrap 'foo src (list m2)))
             (iw-m2m1  (gx#make-identifier-wrap 'foo src (list m2 m1))))
        ;; Single mark on empty identifier-wrap -> identifier-wrap (m1), no syntax-wrap
        (let ((r1 (gx#stx-apply-mark iw-empty m1)))
          (check (gx#identifier-wrap? r1) => #t)
          (check (gx#syntax-wrap? r1) => #f)
          (check (gx#stx-e r1) => 'foo)
          (check (gx#stx-source r1) => src)
          (check (gx#stx-identifier-marks r1) => (list m1))
          (check (eq? (gx#stx-unwrap r1) r1) => #t))
        ;; Single mark cancellation -> identifier-wrap '()
        (let ((r2 (gx#stx-apply-mark iw-m2 m2)))
          (check (gx#identifier-wrap? r2) => #t)
          (check (gx#syntax-wrap? r2) => #f)
          (check (gx#stx-identifier-marks r2) => '())
          (check (eq? (gx#stx-unwrap r2) r2) => #t))
        ;; Multi-mark list on empty identifier-wrap -> exact outermost-first list (m1 m2)
        (let ((r3 (gx#stx-wrap-outer-list iw-empty (list m1 m2))))
          (check (gx#identifier-wrap? r3) => #t)
          (check (gx#syntax-wrap? r3) => #f)
          (check (gx#stx-identifier-marks r3) => (list m1 m2)))
        ;; Multi-mark partial cancellation: outer=(m1 m2) on inner=(m2) -> (m1)
        (let ((r4 (gx#stx-wrap-outer-list iw-m2 (list m1 m2))))
          (check (gx#identifier-wrap? r4) => #t)
          (check (gx#syntax-wrap? r4) => #f)
          (check (gx#stx-identifier-marks r4) => (list m1)))
        ;; Multi-mark full cancellation: outer=(m1 m2) on inner=(m2 m1) -> ()
        (let ((r5 (gx#stx-wrap-outer-list iw-m2m1 (list m1 m2))))
          (check (gx#identifier-wrap? r5) => #t)
          (check (gx#syntax-wrap? r5) => #f)
          (check (gx#stx-identifier-marks r5) => '()))
        ;; Multi-mark non-cancelling: outer=(m3 m1) on inner=(m2) -> (m3 m1 m2)
        (let ((r6 (gx#stx-wrap-outer-list iw-m2 (list m3 m1))))
          (check (gx#identifier-wrap? r6) => #t)
          (check (gx#syntax-wrap? r6) => #f)
          (check (gx#stx-identifier-marks r6) => (list m3 m1 m2)))))

    ;; Case 5: Concurrent SMP stress across frozen-origin phi, open source, and negative sentinel
    (test-case "concurrent SMP coherence across frozen-origin phi and negative-sentinel contexts"
      (let* ((root (gx#make-root-context))
             (pre  (gx#make-prelude-context #f root))
             (pre-up (gx#core-context-shift pre 1))
             (ssi (gx#make-module-context 'fop/smp-ssi pre "fop/smp-ssi" "/tmp/fop-smp.ssi"))
             (ssi-up (gx#core-context-shift ssi 1))
             (src (gx#make-module-context 'fop/smp-src pre "fop/smp-src" "/tmp/fop-smp.ss"))
             (sub (gx#make-module-context 'fop/smp-src~Sub src "fop/smp-src~Sub" '(Sub "/tmp/fop-smp.ss")))
             (b0 (gx#make-runtime-binding 'v0 'v0 0))
             (b1 (gx#make-runtime-binding 'v1 'v1 0))
             (errors (box '())))
        (gx#core-context-init-put! pre-up 'shared-p b0)
        (gx#core-context-put! src 'shared-s b0)
        (gx#core-context-put! sub 'shared-sub b0)
        (let ((threads
               (map
                (lambda (tid)
                  (spawn
                   (lambda ()
                     (let ((cache (gx#make-expander-lazy-cache)))
                       (parameterize ((gx#current-expander-lazy-cache cache))
                         (let lp ((i 0))
                           (when (fx< i 250)
                             (when (and (fxzero? tid) (fx= i 100))
                               (gx#core-context-put! pre-up 'shared-p b1)
                               (gx#core-context-put! src 'shared-s b1)
                               (gx#core-context-put! sub 'shared-sub b1))
                             (let ((rp (gx#core-context-resolve-at ssi-up 0 'shared-p))
                                   (rs (gx#core-context-resolve-at src 0 'shared-s))
                                   (rsub (gx#core-context-resolve-at sub 0 'shared-sub)))
                               (unless (and (or (eq? rp b0) (eq? rp b1))
                                            (or (eq? rs b0) (eq? rs b1))
                                            (or (eq? rsub b0) (eq? rsub b1)))
                                 (set-box! errors (cons (list tid i rp rs rsub) (unbox errors)))))
                             (lp (fx1+ i)))))))))
                '(0 1 2 3))))
          (for-each thread-join! threads)
          (check (unbox errors) => '())
          ;; After all threads join, fresh caches observe final b1 everywhere
          (let ((cfin (gx#make-expander-lazy-cache)))
            (parameterize ((gx#current-expander-lazy-cache cfin))
              (check (gx#core-context-resolve-at ssi-up 0 'shared-p) => b1)
              (check (gx#core-context-resolve-at src 0 'shared-s) => b1)
              (check (gx#core-context-resolve-at sub 0 'shared-sub) => b1))))))))
