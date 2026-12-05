;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Unit tests for `:std/algorithm/{graph,scc,witness}`
;;; (Model 74: compact_scc_ordinal_merkle_graph.qnt)

(import :std/test
        :std/hash/ordinal
        :std/algorithm/graph
        :std/algorithm/scc
        :std/algorithm/witness)

(export graph-scc-witness-test)

(def graph-scc-witness-test
  (test-suite "std/algorithm/{graph,scc,witness}: CSR graph, Tarjan SCC, LPT, Merkle & WitnessTree"

    (test-case "CompactGraph CSR direction fast-path, reverse transpose, and dirty-cone propagation"
      (let* ((adj (lambda (k)
                    (case k
                      ((a) '(b c))
                      ((b) '(d))
                      ((c) '(d))
                      ((d) '()))))
             (g (make-compact-graph '(a b c d) adj))
             (rg (compact-graph-reverse g)))
        (check (compact-graph-node-count g) => 4)
        (check (compact-graph-edge-count g) => 4)
        ;; Strictly forward edges (a=0 -> 1,2 -> 3) -> direction=2 (acyclic fast-path!)
        (check (compact-graph-direction g) => 2)
        (check (compact-graph-acyclic-fast? g) => #t)
        (check (compact-graph-direction rg) => 1)
        (check (compact-graph-dirty-cone g '(d) rg) => '(a b c d))
        (check (compact-graph-dirty-cone g '(b) rg) => '(a b))
        (check (compact-graph-dirty-cone g '(a) rg) => '(a))))

    (test-case "Iterative Tarjan SCC exact partition, cross-SCC edge, critical-path LPT, and cycle breaking"
      ;; Topology with cross-SCC edge (tests Tarjan on-stack check: d -> c where {b,c} is an SCC!)
      ;; a -> b, a -> d, b -> c, c -> b, d -> c
      (let* ((adj (lambda (k)
                    (case k
                      ((a) '(b d))
                      ((b) '(c))
                      ((c) '(b))
                      ((d) '(c)))))
             (g (make-compact-graph '(a b c d) adj))
             (scc (compact-graph-scc g))
             (cg (scc-partition-condensation scc)))
        (check (compact-graph-acyclic-fast? g) => #f)
        (check (scc-partition-acyclic? scc) => #f)
        (check (scc-partition-count scc) => 3)
        ;; Source-order deterministic groups: (a), (b c), (d)
        (check (scc-partition-groups scc) => '((a) (b c) (d)))
        ;; Condensation DAG must be acyclic (3 nodes: 0={a}, 1={b,c}, 2={d})
        (let ((cg-scc (compact-graph-scc cg)))
          (check (scc-partition-acyclic? cg-scc) => #t))
        ;; Critical-path weights: node weights a=10, b=3, c=4, d=5
        ;; Dependency graph: a depends on {b,c} and d; d depends on {b,c}.
        ;; So dependents: {b,c} -> {d, a}, d -> {a}.
        ;; cp({a}) = 10; cp({d}) = 5 + 10 = 15; cp({b,c}) = (3+4) + max(15, 10) = 22!
        (let ((cp (scc-critical-path-weights scc #(10 3 4 5))))
          (check (vector-ref cp 0) => 10)
          (check (vector-ref cp 1) => 22)
          (check (vector-ref cp 2) => 22)
          (check (vector-ref cp 3) => 15))
        ;; Cycle breaking preserves all cross-SCC edges and yields a strict DAG!
        (let* ((broken (scc-break-cycle-edges scc))
               (g-dag (make-compact-graph '(a b c d)
                                          (lambda (k) (vector-ref broken (compact-graph-ordinal g k)))))
               (dag-scc (compact-graph-scc g-dag)))
          (check (scc-partition-acyclic? dag-scc) => #t)
          ;; Cross-SCC edge d -> c must be preserved
          (check (member 'c (vector-ref broken (compact-graph-ordinal g 'd))) => '(c)))))

    (test-case "Iterative Tarjan SCC handles 10,000-node deep cycle chain without stack overflow"
      (let* ((n 10000)
             (keys (let ((v (make-vector n)))
                     (let lp ((i 0))
                       (when (fx< i n)
                         (vector-set! v i (string->symbol (string-append "n" (number->string i))))
                         (lp (fx1+ i))))
                     v))
             (idx (make-ordinal-index keys))
             (offs (make-u32vector (fx1+ n) 0))
             (tgts (make-u32vector n 0)))
        (let lp ((i 0))
          (when (fx< i n)
            (u32vector-set! offs i i)
            (u32vector-set! tgts i (if (fx= i (fx- n 1)) 0 (fx1+ i)))
            (lp (fx1+ i))))
        (u32vector-set! offs n n)
        (let* ((g (make-compact-graph/csr idx offs tgts))
               (scc (compact-graph-scc g)))
          (check (scc-partition-count scc) => 1)
          (check (scc-partition-acyclic? scc) => #f))))

    (test-case "WitnessTree O(k log N) update, structural sharing, exact diff, and O(V+E) SCC Merkle digests"
      (let* ((t0 (make-witness-tree #(10 20 30 40 50 60 70 80)))
             (t1 (witness-tree-update t0 '((2 . 300) (6 . 700))))
             (t2 (witness-tree-update t1 '((2 . 30) (6 . 70)))))
        (check (witness-tree-size t0) => 8)
        (check (witness-tree-ref t1 2) => 300)
        (check (witness-tree-ref t1 6) => 700)
        (check (witness-tree-ref t0 2) => 30)
        (check (not (equal? (witness-tree-root-digest t0) (witness-tree-root-digest t1))) => #t)
        (check (witness-tree-diff t0 t1) => '(2 6))
        ;; Reverting leaves restores exact original root digest and empty diff
        (check (witness-tree-root-digest t2) => (witness-tree-root-digest t0))
        (check (witness-tree-diff t0 t2) => '()))
      ;; O(V + E) SCC Merkle digests: editing a transitive leaf changes ancestors, leaves siblings untouched
      (let* ((adj (lambda (k)
                    (case k
                      ((app) '(mid1 mid2))
                      ((mid1) '(leaf1))
                      ((mid2) '(leaf2))
                      ((leaf1) '())
                      ((leaf2) '()))))
             (g (make-compact-graph '(app mid1 mid2 leaf1 leaf2) adj))
             (scc (compact-graph-scc g))
             (combine (lambda (members children) (list members children)))
             (m0 (scc-merkle-digests scc #("v1" "v1" "v1" "v1" "v1") combine))
             (m1 (scc-merkle-digests scc #("v1" "v1" "v1" "v2" "v1") combine)))
        ;; leaf1 changed -> leaf1, mid1, app Merkle digests change; leaf2 & mid2 stay identical!
        (check (not (equal? (scc-node-merkle-digest scc m0 0) (scc-node-merkle-digest scc m1 0))) => #t)
        (check (not (equal? (scc-node-merkle-digest scc m0 1) (scc-node-merkle-digest scc m1 1))) => #t)
        (check (equal? (scc-node-merkle-digest scc m0 2) (scc-node-merkle-digest scc m1 2)) => #t)
        (check (equal? (scc-node-merkle-digest scc m0 4) (scc-node-merkle-digest scc m1 4)) => #t)))))
