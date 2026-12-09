;;; -*- Gerbil -*-
;;; Semantic, hash-collision, inline-spill, late-outer-mutation, stale-grandchild,
;;; phi!=0 boundary-skip, cross-tree isolation, and SMP concurrency tests for the
;;; hierarchical local-context Bloom index and zero-allocation inline storage
;;; (`local_context_bloom_index_and_inline_storage.qnt`).

(import :std/test
        :std/sync/nursery
        :gerbil/expander)

(export local-context-bloom-and-inline-storage-test)

(def local-context-bloom-and-inline-storage-test
  (test-suite "hierarchical local-context Bloom index and zero-alloc inline storage"

    (test-case "zero-alloc 2-slot inline storage, in-place rebind, and bare symbol-hash-table spill"
      (let* ((root (make-root-context #f))
             (top  (make-top-context root))
             (mod  (make-module-context 'lcb/mod top "lcb/mod" #f))
             (loc  (make-local-context mod))
             (b1   (make-local-binding 'x1 'x 0))
             (b1r  (make-local-binding 'x1-rebind 'x 0))
             (b2   (make-local-binding 'y1 'y 0))
             (b2r  (make-local-binding 'y1-rebind 'y 0))
             (b3   (make-local-binding 'z1 'z 0))
             (b4   (make-local-binding 'w1 'w 0)))
        ;; Starts completely zero-alloc inline (table = #f) with direct boundary pointer
        (check (&expander-context-table loc) => #f)
        (check (&local-context-boundary loc) => mod)
        (check (&local-context-self-bloom loc) => 0)
        (check (&local-context-chain-bloom loc) => 0)

        ;; 1st and 2nd bindings stay inline; in-place rebind must NOT duplicate or spill
        (core-context-put! loc 'x b1)
        (check (&expander-context-table loc) => #f)
        (check (core-context-get loc 'x) => b1)
        (core-context-put! loc 'x b1r)
        (check (&expander-context-table loc) => #f)
        (check (core-context-get loc 'x) => b1r)

        (core-context-put! loc 'y b2)
        (check (&expander-context-table loc) => #f)
        (check (core-context-get loc 'x) => b1r)
        (check (core-context-get loc 'y) => b2)
        (core-context-put! loc 'y b2r)
        (check (&expander-context-table loc) => #f)
        (check (core-context-get loc 'y) => b2r)

        ;; 3rd distinct symbol key spills directly to a bare unwrapped symbol-hash-table::t
        (core-context-put! loc 'z b3)
        (let ((raw (&expander-context-table loc)))
          (check (and (##structure? raw)
                      (##eq? (##structure-type raw) symbol-hash-table::t))
                 => #t)
          ;; All previously inline bindings are preserved verbatim
          (check (core-context-get loc 'x) => b1r)
          (check (core-context-get loc 'y) => b2r)
          (check (core-context-get loc 'z) => b3)
          ;; 4th binding updates bare symbol-hash-table in place
          (core-context-put! loc 'w b4)
          (check (core-context-get loc 'w) => b4))))

    (test-case "deep 24-level lexical nesting, shadowing, boundary skip, and core-context-top/root"
      (let* ((root (make-root-context #f))
             (top  (make-top-context root))
             (mod  (make-module-context 'lcb/deep top "lcb/deep" #f))
             (bmod (make-top-binding 'lcb#global-fn 'global-fn 0))
             (bshd (make-top-binding 'lcb#shadowed 'shadowed 0))
             (bl3  (make-local-binding 'shadowed-l3 'shadowed 0))
             (bl17 (make-local-binding 'shadowed-l17 'shadowed 0))
             (bl0  (make-local-binding 'outer-var 'outer-var 0)))
        (core-context-put! mod 'global-fn bmod)
        (core-context-put! mod 'shadowed bshd)
        (let lp ((i 0) (cur mod))
          (if (fx< i 24)
            (let ((next (make-local-context cur)))
              (when (fx= i 0) (core-context-put! next 'outer-var bl0))
              (when (fx= i 3) (core-context-put! next 'shadowed bl3))
              (when (fx= i 17) (core-context-put! next 'shadowed bl17))
              (core-context-put! next (string->symbol (string-append "local-v-" (number->string i)))
                                 (make-local-binding (gensym 'v) 'v 0))
              (lp (fx1+ i) next))
            (begin
              (check (&local-context-boundary cur) => mod)
              (check (core-context-top cur) => mod)
              (check (core-context-root cur) => root)
              ;; Non-local identifier jumps directly over all 24 frames to boundary
              (check (core-context-resolve-at cur 0 'global-fn) => bmod)
              (check (core-context-resolve-at cur 0 'totally-absent) => #f)
              ;; Innermost shadowing wins over outer local and module bindings
              (check (core-context-resolve-at cur 0 'shadowed) => bl17)
              ;; Outer local variable at depth 0 resolves cleanly through 23 inner frames
              (check (core-context-resolve-at cur 0 'outer-var) => bl0))))))

    (test-case "late outer mutation invalidates child snap-ver and taints grandchildren"
      (let* ((root (make-root-context #f))
             (mod  (make-module-context 'lcb/late root "lcb/late" #f))
             (bmod (make-top-binding 'lcb#late-key 'late-key 0))
             (b1   (make-local-binding 'l1-late 'late-key 0))
             (b2   (make-local-binding 'l1-later 'later-key 0))
             (l1   (make-local-context mod))
             (l2   (make-local-context l1)))
        (core-context-put! mod 'late-key bmod)
        ;; Before late mutation: l2 resolves late-key from boundary mod
        (check (core-context-resolve-at l2 0 'late-key) => bmod)
        (check (&local-context-has-child? l1) => #t)
        (let ((ver-before (##vector-ref (&local-context-root-box l1) 0)))
          ;; Late outer mutation into l1 AFTER l2 was created!
          (core-context-put! l1 'late-key b1)
          (check (fx> (##vector-ref (&local-context-root-box l1) 0) ver-before) => #t)
          ;; l2 MUST observe l1's late binding (ZERO false negative!)
          (check (core-context-resolve-at l2 0 'late-key) => b1)
          ;; Grandchild l3 created under stale parent l2 MUST be tainted (snap-ver = -1)
          ;; and MUST ALSO observe l1's late binding!
          (let ((l3 (make-local-context l2)))
            (check (&local-context-snap-ver l3) => -1)
            (check (core-context-resolve-at l3 0 'late-key) => b1)
            ;; Even another late mutation into l1 is immediately visible to l3
            (core-context-put! l1 'later-key b2)
            (check (core-context-resolve-at l3 0 'later-key) => b2)))))

    (test-case "non-symbol key fallback bypasses Bloom and preserves existing inline bindings"
      (let* ((root (make-root-context #f))
             (mod  (make-module-context 'lcb/nonsym root "lcb/nonsym" #f))
             (l1   (make-local-context mod))
             (kpair (cons 'a 'b))
             (bsym (make-local-binding 's 's 0))
             (bns  (make-local-binding 'ns 'ns 0)))
        (core-context-put! l1 's bsym)
        (core-context-put! l1 kpair bns)
        ;; Spilled to HashTable::t because of non-symbol key; both keys resolve
        (check (HashTable? (&expander-context-table l1)) => #t)
        (let ((l2 (make-local-context l1)))
          (check (core-context-resolve-at l2 0 's) => bsym)
          (check (core-context-resolve-at l2 0 kpair) => bns)
          (check (core-context-resolve l2 kpair) => bns))))

    (test-case "phi != 0 wait-free boundary skip and local phi-shift flag ordering"
      (let* ((root (make-root-context #f))
             (mod  (make-module-context 'lcb/phi root "lcb/phi" #f))
             (mod+1 (core-context-shift mod 1))
             (bm1  (make-top-binding 'lcb#macro-sym 'macro-sym 1))
             (bl1  (make-local-binding 'loc#macro-sym 'macro-sym 1))
             (l1   (make-local-context mod))
             (l2   (make-local-context l1))
             (l3   (make-local-context l2)))
        (core-context-put! mod+1 'macro-sym bm1)
        ;; Initially no local in tree is phi-shifted -> O(1) jump to mod
        (check (##vector-ref (&local-context-root-box l3) 1) => #f)
        (check (core-context-resolve-at l3 1 'macro-sym) => bm1)
        ;; Now shift l1 to phi=+1 and bind macro-sym locally
        (let ((l1+1 (core-context-shift l1 1)))
          (check (##vector-ref (&local-context-root-box l3) 1) => #t)
          (core-context-put! l1+1 'macro-sym bl1)
          (check (core-context-resolve-at l3 1 'macro-sym) => bl1)
          ;; Independent Tree B over the SAME module stays unshifted & clean
          (let ((tb (make-local-context mod)))
            (check (##vector-ref (&local-context-root-box tb) 1) => #f)
            (check (core-context-resolve-at tb 1 'macro-sym) => bm1)))))

    (test-case "strict cross-tree isolation (zero module-wide Bloom or version pollution) and SMP reads"
      (let* ((root (make-root-context #f))
             (mod  (make-module-context 'lcb/iso root "lcb/iso" #f))
             (bm   (make-top-binding 'lcb#shared 'shared 0))
             (ta1  (make-local-context mod))
             (ta2  (make-local-context ta1))
             (tb1  (make-local-context mod)))
        (core-context-put! mod 'shared bm)
        ;; Mutate Tree A heavily (including late outer mutation and spill)
        (core-context-put! ta1 'x (make-local-binding 'x 'x 0))
        (core-context-put! ta1 'y (make-local-binding 'y 'y 0))
        (core-context-put! ta1 'z (make-local-binding 'z 'z 0))
        (core-context-put! ta2 'w (make-local-binding 'w 'w 0))
        ;; Independent Tree B has ZERO Bloom bits, ZERO version bumps, ZERO phi-shift pollution
        (check (&local-context-self-bloom tb1) => 0)
        (check (&local-context-chain-bloom tb1) => 0)
        (check (##vector-ref (&local-context-root-box tb1) 0) => 0)
        (check (##vector-ref (&local-context-root-box tb1) 1) => #f)
        (check (eq? (&local-context-root-box ta1) (&local-context-root-box tb1)) => #f)

        ;; Concurrent SMP readers over shared escaped local-context chains
        (with-nursery
         (lambda (n)
           (let lp ((tid 0))
             (when (fx< tid 8)
               (nursery-spawn n
                 (lambda ()
                   (let loop ((i 0))
                     (when (fx< i 500)
                       (unless (eq? (core-context-resolve-at ta2 0 'shared) bm)
                         (error "SMP mismatch on ta2 shared"))
                       (unless (eq? (core-context-resolve-at tb1 0 'shared) bm)
                         (error "SMP mismatch on tb1 shared"))
                       (unless (local-binding? (core-context-resolve-at ta2 0 'z))
                         (error "SMP mismatch on ta2 spilled z"))
                       (loop (fx1+ i))))))
               (lp (fx1+ tid))))))))))
