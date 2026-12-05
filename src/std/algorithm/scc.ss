;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Iterative Tarjan SCC condensation, topological order, critical-path LPT,
;;; and exact cycle-breaking over CompactGraph CSR u32vectors
;;; (Model 74: compact_scc_ordinal_merkle_graph.qnt)

(import :std/error
        :std/hash/ordinal
        :std/algorithm/graph)

(export SccPartition SccPartition?
        compact-graph-scc
        scc-partition-graph
        scc-partition-count
        scc-partition-comp-offsets
        scc-partition-comp-members
        scc-partition-node-component
        scc-partition-component-members
        scc-partition-groups
        scc-partition-acyclic?
        scc-partition-condensation
        scc-partition-topo-order
        scc-critical-path-weights
        scc-break-cycle-edges)

;; Strongly connected component condensation over a `CompactGraph`:
;;   - `graph`:        source `CompactGraph`
;;   - `count`:        number of SCCs `K` (`0 <= K <= N`)
;;   - `node->comp`:   `u32vector` of length `N` mapping node ordinal -> canonical comp ID `0..K-1`
;;   - `comp-offsets`: `u32vector` of length `K + 1` delimiting sorted member ordinals per comp
;;   - `comp-members`: `u32vector` of length `N` containing member ordinals sorted ascending per comp
;;   - `topo-order`:   `u32vector` of length `K` in leaves-first topological order
;;                     (for every cross-SCC edge `c -> d`, `d` appears BEFORE `c`)
;;   - `acyclic?`:     `#t` iff `K == N` (every SCC is a singleton)
;;   - `condensation`: lazily built `CompactGraph` over `0..K-1` (component IDs as fixnum keys)
(defstruct SccPartition
  (graph count node->comp comp-offsets comp-members topo-order acyclic? condensation)
  final: #t)

;; Iterative Tarjan SCC over flat CSR u32vectors (zero Scheme call-stack recursion,
;; zero hash-table lookups during DFS).
;; Fast-path: when `(compact-graph-acyclic-fast? g)` is `#t`, emits O(N) singleton SCCs
;; directly in topological order without running DFS.
(def (compact-graph-scc (g :- CompactGraph))
  (let* ((n (compact-graph-node-count g))
         (offs (compact-graph-offsets g))
         (tgts (compact-graph-targets g))
         (dir  (compact-graph-direction g)))
    (cond
     ((fx= n 0)
      (make-SccPartition g 0 (make-u32vector 0 0) (make-u32vector 1 0)
                         (make-u32vector 0 0) (make-u32vector 0 0) #t #f))
     ;; Provably acyclic structural fast-path (`direction != 0`):
     ;;   dir == 1: all edges go `target < src` -> leaves-first topo is `0, 1, ..., N-1`
     ;;   dir == 2 or 3: all edges go `target > src` (or empty) -> leaves-first is `N-1, ..., 0`
     ((not (fxzero? dir))
      (let ((n2c (make-u32vector n 0))
            (coffs (make-u32vector (fx1+ n) 0))
            (cmems (make-u32vector n 0))
            (topo (make-u32vector n 0)))
        (let lp ((i 0))
          (when (fx< i n)
            (u32vector-set! n2c i i)
            (u32vector-set! coffs i i)
            (u32vector-set! cmems i i)
            (u32vector-set! topo i (if (fx= dir 1) i (fx- (fx- n 1) i)))
            (lp (fx1+ i))))
        (u32vector-set! coffs n n)
        (make-SccPartition g n n2c coffs cmems topo #t #f)))
     ;; General iterative Tarjan SCC over CSR
     (else
      (let ((disc (make-s32vector n -1))
            (low  (make-s32vector n 0))
            (on-stack (make-u8vector n 0))
            (raw-comp (make-u32vector n 0))
            ;; Tarjan emit order is ALREADY reverse topological (leaves-first)!
            (tarjan-stack (make-u32vector n 0))
            (t-top 0)
            ;; Explicit iterative DFS frame stacks: (node, next-edge-idx)
            (dfs-node (make-u32vector n 0))
            (dfs-edge (make-u32vector n 0))
            (d-top 0)
            (next-disc 0)
            (raw-k 0))
        (let root-lp ((root 0))
          (when (fx< root n)
            (when (fx= (s32vector-ref disc root) -1)
              ;; Push root onto DFS stack and Tarjan stack
              (s32vector-set! disc root next-disc)
              (s32vector-set! low root next-disc)
              (set! next-disc (fx1+ next-disc))
              (u8vector-set! on-stack root 1)
              (u32vector-set! tarjan-stack t-top root)
              (set! t-top (fx1+ t-top))
              (u32vector-set! dfs-node 0 root)
              (u32vector-set! dfs-edge 0 (u32vector-ref offs root))
              (set! d-top 1)
              (let dfs-lp ()
                (when (fx> d-top 0)
                  (let* ((f (fx- d-top 1))
                         (u (u32vector-ref dfs-node f))
                         (at (u32vector-ref dfs-edge f))
                         (stop (u32vector-ref offs (fx1+ u))))
                    (if (fx< at stop)
                      (let ((v (u32vector-ref tgts at)))
                        (u32vector-set! dfs-edge f (fx1+ at))
                        (let ((dv (s32vector-ref disc v)))
                          (cond
                           ((fx= dv -1)
                            ;; Tree edge: discover v
                            (s32vector-set! disc v next-disc)
                            (s32vector-set! low v next-disc)
                            (set! next-disc (fx1+ next-disc))
                            (u8vector-set! on-stack v 1)
                            (u32vector-set! tarjan-stack t-top v)
                            (set! t-top (fx1+ t-top))
                            (u32vector-set! dfs-node d-top v)
                            (u32vector-set! dfs-edge d-top (u32vector-ref offs v))
                            (set! d-top (fx1+ d-top)))
                           ((fx= (u8vector-ref on-stack v) 1)
                            ;; Back/cross edge to active node on stack
                            (when (fx< dv (s32vector-ref low u))
                              (s32vector-set! low u dv)))))
                        (dfs-lp))
                      ;; Finished all outgoing edges of u
                      (begin
                        (set! d-top f)
                        (when (fx= (s32vector-ref low u) (s32vector-ref disc u))
                          ;; Root of an SCC: pop until u
                          (let pop-lp ()
                            (set! t-top (fx- t-top 1))
                            (let ((w (u32vector-ref tarjan-stack t-top)))
                              (u8vector-set! on-stack w 0)
                              (u32vector-set! raw-comp w raw-k)
                              (unless (fx= w u) (pop-lp))))
                          (set! raw-k (fx1+ raw-k)))
                        ;; Propagate lowlink to DFS parent
                        (when (fx> d-top 0)
                          (let* ((p (u32vector-ref dfs-node (fx- d-top 1)))
                                 (lu (s32vector-ref low u)))
                            (when (fx< lu (s32vector-ref low p))
                              (s32vector-set! low p lu))))
                        (dfs-lp)))))))
            (root-lp (fx1+ root))))
        ;; Canonicalize component IDs by ascending minimum member ordinal (source order!),
        ;; while preserving exact Tarjan leaves-first topological order in `topo`.
        (let ((raw->canon (make-s32vector raw-k -1))
              (canon-next 0)
              (n2c (make-u32vector n 0))
              (comp-sizes (make-u32vector raw-k 0)))
          (let lp ((u 0))
            (when (fx< u n)
              (let* ((rc (u32vector-ref raw-comp u))
                     (cc (s32vector-ref raw->canon rc)))
                (when (fx= cc -1)
                  (set! cc canon-next)
                  (s32vector-set! raw->canon rc cc)
                  (set! canon-next (fx1+ canon-next)))
                (u32vector-set! n2c u cc)
                (u32vector-set! comp-sizes cc (fx1+ (u32vector-ref comp-sizes cc)))
                (lp (fx1+ u)))))
          ;; Build CSR member lists (ascending ordinal order within each component!)
          (let ((coffs (make-u32vector (fx1+ raw-k) 0))
                (cmems (make-u32vector n 0)))
            (let prefix ((c 0) (acc 0))
              (when (fx< c raw-k)
                (let ((next (fx+ acc (u32vector-ref comp-sizes c))))
                  (u32vector-set! coffs (fx1+ c) next)
                  (prefix (fx1+ c) next))))
            (let ((wpos (u32vector-copy coffs)))
              (let scatter ((u 0))
                (when (fx< u n)
                  (let* ((c (u32vector-ref n2c u))
                         (p (u32vector-ref wpos c)))
                    (u32vector-set! cmems p u)
                    (u32vector-set! wpos c (fx1+ p))
                    (scatter (fx1+ u))))))
            ;; Tarjan raw component IDs `0, 1, ..., raw-k - 1` are leaves-first topological!
            (let ((topo (make-u32vector raw-k 0)))
              (let tlp ((rc 0))
                (when (fx< rc raw-k)
                  (u32vector-set! topo rc (s32vector-ref raw->canon rc))
                  (tlp (fx1+ rc))))
              (make-SccPartition g raw-k n2c coffs cmems topo (fx= raw-k n) #f)))))))))

(def (scc-partition-graph (p :- SccPartition))
  (SccPartition-graph p))

(def (scc-partition-count (p :- SccPartition))
  (SccPartition-count p))

(def (scc-partition-comp-offsets (p :- SccPartition))
  (SccPartition-comp-offsets p))

(def (scc-partition-comp-members (p :- SccPartition))
  (SccPartition-comp-members p))

(def (scc-partition-acyclic? (p :- SccPartition))
  (SccPartition-acyclic? p))

(def (scc-partition-topo-order (p :- SccPartition))
  (SccPartition-topo-order p))

(def (scc-partition-node-component (p :- SccPartition) (ord : :fixnum))
  (u32vector-ref (SccPartition-node->comp p) ord))

;; Returns ascending list of node ordinals belonging to component `comp-id`.
(def (scc-partition-component-members (p :- SccPartition) (comp-id : :fixnum))
  (let* ((coffs (SccPartition-comp-offsets p))
         (cmems (SccPartition-comp-members p))
         (start (u32vector-ref coffs comp-id)))
    (let lp ((at (fx- (u32vector-ref coffs (fx1+ comp-id)) 1)) (acc '()))
      (if (fx< at start)
        acc
        (lp (fx- at 1) (cons (u32vector-ref cmems at) acc))))))

;; Returns list of member key lists in deterministic source order.
(def (scc-partition-groups (p :- SccPartition))
  (let ((g (SccPartition-graph p))
        (k (SccPartition-count p)))
    (let lp ((c (fx- k 1)) (acc '()))
      (if (fx< c 0)
        acc
        (lp (fx- c 1)
            (cons (map (lambda (u) (compact-graph-key g u))
                       (scc-partition-component-members p c))
                  acc))))))

;; Lazily build and cache the deduplicated Condensation DAG (`CompactGraph` over `0..K-1`).
(def (scc-partition-condensation (p :- SccPartition))
  (or (SccPartition-condensation p)
      (let* ((g (SccPartition-graph p))
             (k (SccPartition-count p))
             (n2c (SccPartition-node->comp p))
             (coffs (SccPartition-comp-offsets p))
             (cmems (SccPartition-comp-members p))
             (goffs (compact-graph-offsets g))
             (gtgts (compact-graph-targets g))
             (seen (make-s32vector k -1))
             (c-edges (make-vector k '()))
             (total-e 0))
        (let clp ((c 0))
          (when (fx< c k)
            (let ((m-stop (u32vector-ref coffs (fx1+ c)))
                  (acc '()))
              (let mlp ((mi (u32vector-ref coffs c)))
                (when (fx< mi m-stop)
                  (let* ((u (u32vector-ref cmems mi))
                         (e-stop (u32vector-ref goffs (fx1+ u))))
                    (let elp ((ei (u32vector-ref goffs u)))
                      (when (fx< ei e-stop)
                        (let ((d (u32vector-ref n2c (u32vector-ref gtgts ei))))
                          (when (and (not (fx= d c)) (not (fx= (s32vector-ref seen d) c)))
                            (s32vector-set! seen d c)
                            (set! acc (cons d acc))
                            (set! total-e (fx1+ total-e))))
                        (elp (fx1+ ei)))))
                  (mlp (fx1+ mi))))
              (vector-set! c-edges c (reverse acc)))
            (clp (fx1+ c))))
        (let* ((keys (let ((v (make-vector k 0)))
                       (let lp ((i 0)) (when (fx< i k) (vector-set! v i i) (lp (fx1+ i))))
                       v))
               (idx (make-ordinal-index keys))
               (d-offs (make-u32vector (fx1+ k) 0))
               (d-tgts (make-u32vector total-e 0))
               (cur 0))
          (let clp ((c 0))
            (when (fx< c k)
              (u32vector-set! d-offs c cur)
              (for-each (lambda (d)
                          (u32vector-set! d-tgts cur d)
                          (set! cur (fx1+ cur)))
                        (vector-ref c-edges c))
              (clp (fx1+ c))))
          (u32vector-set! d-offs k cur)
          (let ((cg (make-compact-graph/csr idx d-offs d-tgts)))
            (set! (SccPartition-condensation p) cg)
            cg)))))

;; Compute exact critical-path LPT weights over the condensation DAG for dependency
;; graph `g` (`u -> dep`, meaning `u` depends on `dep`, so `dep` must run before `u`!).
;; `node-weights` is a vector of length `N` giving non-negative integer self-weight per node.
;; Returns a vector of length `N` mapping each node ordinal `u` to `cp[comp[u]]`, where:
;;   `cp[c] = sum_{u in c} w[u] + max_{p in dependents(c)} cp[p]`.
;; (Notice: `topo-order` is leaves-first for `u -> dep`, so walking `topo-order`
;; BACKWARDS visits roots/dependents BEFORE their dependencies!)
(def (scc-critical-path-weights (p :- SccPartition) node-weights)
  (let* ((g (SccPartition-graph p))
         (n (compact-graph-node-count g))
         (k (SccPartition-count p))
         (n2c (SccPartition-node->comp p))
         (coffs (SccPartition-comp-offsets p))
         (cmems (SccPartition-comp-members p))
         (topo (SccPartition-topo-order p))
         (cg (scc-partition-condensation p))
         (cg-rev (compact-graph-reverse cg)) ;; comp -> dependent comps
         (r-offs (compact-graph-offsets cg-rev))
         (r-tgts (compact-graph-targets cg-rev))
         (comp-cp (make-vector k 0)))
    ;; Walk reverse of leaves-first topo (i.e. roots -> leaves) so every dependent
    ;; component `p` is computed before its prerequisite `c`!
    (let lp ((ti (fx- k 1)))
      (when (fx>= ti 0)
        (let* ((c (u32vector-ref topo ti))
               (m-start (u32vector-ref coffs c))
               (m-stop  (u32vector-ref coffs (fx1+ c)))
               (self-w (let sum-lp ((mi m-start) (s 0))
                         (if (fx< mi m-stop)
                           (sum-lp (fx1+ mi) (+ s (vector-ref node-weights (u32vector-ref cmems mi))))
                           s)))
               (e-stop (u32vector-ref r-offs (fx1+ c)))
               (max-dep (let dep-lp ((ei (u32vector-ref r-offs c)) (mx 0))
                          (if (fx< ei e-stop)
                            (let ((v (vector-ref comp-cp (u32vector-ref r-tgts ei))))
                              (dep-lp (fx1+ ei) (if (> v mx) v mx)))
                            mx))))
          (vector-set! comp-cp c (+ self-w max-dep)))
        (lp (fx- ti 1))))
    (let ((out (make-vector n 0)))
      (let lp ((u 0))
        (when (fx< u n)
          (vector-set! out u (vector-ref comp-cp (u32vector-ref n2c u)))
          (lp (fx1+ u))))
      out)))

;; Break intra-SCC cycle edges while preserving 100% of cross-SCC edges.
;; Returns a vector of length `N` of filtered neighbor key lists:
;;   - Every cross-SCC edge `u -> v` (`comp[u] != comp[v]`) is preserved.
;;   - Inside a cyclic SCC (`comp[u] == comp[v]`), only strictly decreasing
;;     ordinal edges (`v < u`) are kept, guaranteeing a strict deadlock-free DAG!
(def (scc-break-cycle-edges (p :- SccPartition))
  (let* ((g (SccPartition-graph p))
         (n (compact-graph-node-count g))
         (n2c (SccPartition-node->comp p))
         (offs (compact-graph-offsets g))
         (tgts (compact-graph-targets g))
         (out (make-vector n '())))
    (let nlp ((u 0))
      (when (fx< u n)
        (let ((cu (u32vector-ref n2c u))
              (start (u32vector-ref offs u)))
          (let elp ((at (fx- (u32vector-ref offs (fx1+ u)) 1)) (acc '()))
            (if (fx< at start)
              (vector-set! out u acc)
              (let* ((v (u32vector-ref tgts at))
                     (cv (u32vector-ref n2c v)))
                (elp (fx- at 1)
                     (if (or (not (fx= cu cv)) (fx< v u))
                       (cons (compact-graph-key g v) acc)
                       acc))))))
        (nlp (fx1+ u))))
    out))
