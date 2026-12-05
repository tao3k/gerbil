;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Compact u32vector CSR directed graph representation & iterative traversals
;;; (Model 74: compact_scc_ordinal_merkle_graph.qnt)

(import :std/error
        :std/hash/ordinal)

(export CompactGraph CompactGraph?
        make-compact-graph
        make-compact-graph/csr
        compact-graph-node-count
        compact-graph-edge-count
        compact-graph-index
        compact-graph-offsets
        compact-graph-targets
        compact-graph-direction
        compact-graph-acyclic-fast?
        compact-graph-ordinal
        compact-graph-key
        compact-graph-out-degree
        compact-graph-for-each-neighbor
        compact-graph-neighbors
        compact-graph-reverse
        compact-graph-reachable
        compact-graph-dirty-cone)

;; Contiguous CSR directed graph over an `OrdinalIndex`:
;;   - `index`:     `OrdinalIndex` mapping keys <-> `0..N-1`
;;   - `offsets`:   `u32vector` of length `N + 1`
;;   - `targets`:   `u32vector` of length `E`
;;   - `direction`: 2-bit structural proof:
;;                    bit 0 (1): every non-self edge has `target < src`
;;                    bit 1 (2): every non-self edge has `target > src`
;;                    direction != 0 proves strict acyclicity (zero cycles).
(defstruct CompactGraph (index offsets targets direction) final: #t)

(def (make-compact-graph/csr (index :- OrdinalIndex) offsets targets)
  (let* ((n (ordinal-index-size index))
         (e (u32vector-length targets)))
    (unless (and (u32vector? offsets)
                 (u32vector? targets)
                 (fx= (u32vector-length offsets) (fx1+ n))
                 (fx= (u32vector-ref offsets 0) 0)
                 (fx= (u32vector-ref offsets n) e))
      (raise-bad-argument make-compact-graph/csr "valid CSR u32vectors" (list n e)))
    (let ((dir 3))
      (let node-lp ((u 0))
        (when (fx< u n)
          (let ((start (u32vector-ref offsets u))
                (stop  (u32vector-ref offsets (fx1+ u))))
            (unless (and (fx<= start stop) (fx<= stop e))
              (raise-bad-argument make-compact-graph/csr "monotonic CSR offsets" u))
            (let edge-lp ((at start))
              (when (fx< at stop)
                (let ((v (u32vector-ref targets at)))
                  (unless (fx< v n)
                    (raise-bad-argument make-compact-graph/csr "target ordinal in range" v))
                  (cond
                   ((fx< v u) (set! dir (fxand dir 1)))
                   ((fx> v u) (set! dir (fxand dir 2))))
                  (edge-lp (fx1+ at)))))
            (node-lp (fx1+ u)))))
      (make-CompactGraph index offsets targets dir))))

;; Build a CompactGraph from `keys` (list or vector of distinct keys) and
;; `adj-fn` returning the list of neighbor keys for each key.
;; When `strict?` is `#t`, unknown target keys raise an error; otherwise ignored.
;; When `drop-self?` is `#t` (default), self-loops `u -> u` are omitted from CSR.
(def (make-compact-graph keys adj-fn strict?: (strict? #f) drop-self?: (drop-self? #t))
  (let* ((index (make-ordinal-index keys))
         (n (ordinal-index-size index))
         (offsets (make-u32vector (fx1+ n) 0))
         (rows (make-vector n '()))
         (total 0))
    ;; Pass 1: resolve neighbor ordinals and count edges
    (let lp ((u 0))
      (when (fx< u n)
        (let* ((k (ordinal-index-key-at index u))
               (raw (adj-fn k)))
          (let row-lp ((rest raw) (acc '()) (cnt 0))
            (if (null? rest)
              (begin
                (vector-set! rows u (reverse acc))
                (set! total (fx+ total cnt))
                (u32vector-set! offsets (fx1+ u) total)
                (lp (fx1+ u)))
              (let* ((dep (car rest))
                     (v (ordinal-index-ref index dep #f)))
                (cond
                 ((not v)
                  (when strict?
                    (raise-bad-argument make-compact-graph "known neighbor key" dep))
                  (row-lp (cdr rest) acc cnt))
                 ((and drop-self? (fx= v u))
                  (row-lp (cdr rest) acc cnt))
                 (else
                  (row-lp (cdr rest) (cons v acc) (fx1+ cnt))))))))))
    ;; Pass 2: pack contiguous u32vector targets and compute direction bitmask
    (let ((targets (make-u32vector total 0))
          (dir 3)
          (cursor 0))
      (let node-lp ((u 0))
        (when (fx< u n)
          (let edge-lp ((rest (vector-ref rows u)))
            (unless (null? rest)
              (let ((v (car rest)))
                (cond
                 ((fx< v u) (set! dir (fxand dir 1)))
                 ((fx> v u) (set! dir (fxand dir 2))))
                (u32vector-set! targets cursor v)
                (set! cursor (fx1+ cursor))
                (edge-lp (cdr rest)))))
          (node-lp (fx1+ u))))
      (make-CompactGraph index offsets targets dir))))

(def (compact-graph-node-count (g :- CompactGraph))
  (ordinal-index-size (CompactGraph-index g)))

(def (compact-graph-edge-count (g :- CompactGraph))
  (u32vector-length (CompactGraph-targets g)))

(def (compact-graph-index (g :- CompactGraph))
  (CompactGraph-index g))

(def (compact-graph-offsets (g :- CompactGraph))
  (CompactGraph-offsets g))

(def (compact-graph-targets (g :- CompactGraph))
  (CompactGraph-targets g))

(def (compact-graph-direction (g :- CompactGraph))
  (CompactGraph-direction g))

(def (compact-graph-acyclic-fast? (g :- CompactGraph))
  (not (fxzero? (CompactGraph-direction g))))

(def (compact-graph-ordinal (g :- CompactGraph) key (default #f))
  (ordinal-index-ref (CompactGraph-index g) key default))

(def (compact-graph-key (g :- CompactGraph) (ord : :fixnum))
  (ordinal-index-key-at (CompactGraph-index g) ord))

(def (compact-graph-out-degree (g :- CompactGraph) (ord : :fixnum))
  (let ((offs (CompactGraph-offsets g)))
    (fx- (u32vector-ref offs (fx1+ ord))
         (u32vector-ref offs ord))))

(def (compact-graph-for-each-neighbor (g :- CompactGraph) (ord : :fixnum) proc)
  (let* ((offs (CompactGraph-offsets g))
         (tgts (CompactGraph-targets g))
         (stop (u32vector-ref offs (fx1+ ord))))
    (let lp ((at (u32vector-ref offs ord)))
      (when (fx< at stop)
        (proc (u32vector-ref tgts at))
        (lp (fx1+ at))))))

(def (compact-graph-neighbors (g :- CompactGraph) (ord : :fixnum))
  (let* ((offs (CompactGraph-offsets g))
         (tgts (CompactGraph-targets g))
         (start (u32vector-ref offs ord)))
    (let lp ((at (fx- (u32vector-ref offs (fx1+ ord)) 1)) (acc '()))
      (if (fx< at start)
        acc
        (lp (fx- at 1) (cons (u32vector-ref tgts at) acc))))))

;; O(V + E) CSR transpose sharing the exact same `OrdinalIndex`.
(def (compact-graph-reverse (g :- CompactGraph))
  (let* ((idx (CompactGraph-index g))
         (n (ordinal-index-size idx))
         (offs (CompactGraph-offsets g))
         (tgts (CompactGraph-targets g))
         (e (u32vector-length tgts))
         (r-offs (make-u32vector (fx1+ n) 0))
         (r-tgts (make-u32vector e 0)))
    ;; Count in-degrees
    (let lp ((i 0))
      (when (fx< i e)
        (let ((v (u32vector-ref tgts i)))
          (u32vector-set! r-offs (fx1+ v) (fx1+ (u32vector-ref r-offs (fx1+ v))))
          (lp (fx1+ i)))))
    ;; Prefix sums
    (let lp ((u 0) (acc 0))
      (when (fx< u n)
        (let ((next (fx+ acc (u32vector-ref r-offs (fx1+ u)))))
          (u32vector-set! r-offs (fx1+ u) next)
          (lp (fx1+ u) next))))
    ;; Scatter preserving increasing source ordinal order
    (let ((write-pos (u32vector-copy r-offs)))
      (let node-lp ((u 0))
        (when (fx< u n)
          (let ((stop (u32vector-ref offs (fx1+ u))))
            (let edge-lp ((at (u32vector-ref offs u)))
              (when (fx< at stop)
                (let* ((v (u32vector-ref tgts at))
                       (p (u32vector-ref write-pos v)))
                  (u32vector-set! r-tgts p u)
                  (u32vector-set! write-pos v (fx1+ p))
                  (edge-lp (fx1+ at)))))
            (node-lp (fx1+ u))))))
    ;; Flip direction bits: 1 <-> 2, 0 -> 0, 3 -> 3
    (let* ((d (CompactGraph-direction g))
           (r-dir (cond ((fx= d 1) 2) ((fx= d 2) 1) (else d))))
      (make-CompactGraph idx r-offs r-tgts r-dir))))

;; Iterative O(V + E) reachability from a list of seed ordinals using flat u8vector marks.
;; Returns sorted list of reachable ordinals.
(def (compact-graph-reachable (g :- CompactGraph) seed-ordinals)
  (let* ((n (compact-graph-node-count g))
         (offs (CompactGraph-offsets g))
         (tgts (CompactGraph-targets g))
         (seen (make-u8vector n 0))
         (queue (make-u32vector n 0))
         (head 0)
         (tail 0))
    (for-each
      (lambda (u)
        (when (and (fixnum? u) (fx>= u 0) (fx< u n) (fx= (u8vector-ref seen u) 0))
          (u8vector-set! seen u 1)
          (u32vector-set! queue tail u)
          (set! tail (fx1+ tail))))
      seed-ordinals)
    (let bfs ()
      (when (fx< head tail)
        (let* ((u (u32vector-ref queue head))
               (stop (u32vector-ref offs (fx1+ u))))
          (set! head (fx1+ head))
          (let edge-lp ((at (u32vector-ref offs u)))
            (when (fx< at stop)
              (let ((v (u32vector-ref tgts at)))
                (when (fx= (u8vector-ref seen v) 0)
                  (u8vector-set! seen v 1)
                  (u32vector-set! queue tail v)
                  (set! tail (fx1+ tail))))
              (edge-lp (fx1+ at))))
          (bfs))))
    (let collect ((i (fx- n 1)) (acc '()))
      (if (fx< i 0)
        acc
        (collect (fx- i 1)
                 (if (fx= (u8vector-ref seen i) 1) (cons i acc) acc))))))

;; Given dependency graph `g` (`u -> dep`) and dirty seed keys, return the exact
;; list of affected keys (seeds + all transitive dependents via reverse graph).
(def (compact-graph-dirty-cone (g :- CompactGraph) dirty-keys (rev-graph #f))
  (let* ((rg (or rev-graph (compact-graph-reverse g)))
         (seeds (let lp ((ks dirty-keys) (acc '()))
                  (if (null? ks)
                    acc
                    (let ((ord (compact-graph-ordinal g (car ks) #f)))
                      (lp (cdr ks) (if ord (cons ord acc) acc)))))))
    (map (lambda (ord) (compact-graph-key g ord))
         (compact-graph-reachable rg seeds))))
