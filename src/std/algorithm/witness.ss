;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Persistent binary Witness / Merkle Tree and O(V + E) SCC Merkle DAG digests
;;; (Model 74: compact_scc_ordinal_merkle_graph.qnt)

(import :std/error
        :std/algorithm/graph
        :std/algorithm/scc)

(export WitnessTree WitnessTree?
        make-witness-tree
        witness-tree-width
        witness-tree-size
        witness-tree-root-digest
        witness-tree-ref
        witness-tree-update
        witness-tree-diff
        scc-merkle-digests
        scc-node-merkle-digest)

;; Immutable binary Witness / Merkle tree node:
;;   - internal node: `#(digest left right)`
;;   - leaf node:     `#(digest #f #f)`
(defstruct WitnessNode (digest left right) final: #t)
(defstruct WitnessTree (width size root combine) final: #t)

(def (next-pow2 (n : :fixnum))
  (if (fx<= n 1)
    1
    (let lp ((p 1))
      (if (fx>= p n) p (lp (fxarithmetic-shift-left p 1))))))

;; Pure deterministic non-cryptographic default combiner (for zero-FFI in-memory trees);
;; CAS callers supply cryptographic SHA-256 combine functions.
(def (default-witness-combine left right)
  (let ((hl (equal?-hash left))
        (hr (equal?-hash right)))
    (fxxor (fxwrap* hl 16777619) (fxwrap+ hr (fxwraparithmetic-shift-left hl 6)))))

(def (build-witness-range leaves start span size combine)
  (if (fx= span 1)
    (make-WitnessNode (if (fx< start size) (vector-ref leaves start) #f) #f #f)
    (let* ((half (fxarithmetic-shift-right span 1))
           (l (build-witness-range leaves start half size combine))
           (r (build-witness-range leaves (fx+ start half) half size combine)))
      (make-WitnessNode (combine (WitnessNode-digest l) (WitnessNode-digest r)) l r))))

(def (make-witness-tree leaves-in combine: (combine default-witness-combine))
  (let* ((leaves (cond
                  ((vector? leaves-in) leaves-in)
                  ((list? leaves-in) (list->vector leaves-in))
                  (else (raise-bad-argument make-witness-tree "vector or list of leaf digests" leaves-in))))
         (size (vector-length leaves))
         (width (next-pow2 size))
         (root (if (fx= size 0)
                 (make-WitnessNode #f #f #f)
                 (build-witness-range leaves 0 width size combine))))
    (make-WitnessTree width size root combine)))

(def (witness-tree-width (t :- WitnessTree))
  (WitnessTree-width t))

(def (witness-tree-size (t :- WitnessTree))
  (WitnessTree-size t))

(def (witness-tree-root-digest (t :- WitnessTree))
  (WitnessNode-digest (WitnessTree-root t)))

(def (witness-tree-ref (t :- WitnessTree) (ord : :fixnum))
  (when (or (fx< ord 0) (fx>= ord (WitnessTree-size t)))
    (raise-bad-argument witness-tree-ref "ordinal in range" ord))
  (let lp ((node (WitnessTree-root t)) (lo 0) (span (WitnessTree-width t)))
    (if (fx= span 1)
      (WitnessNode-digest node)
      (let ((half (fxarithmetic-shift-right span 1)))
        (if (fx< ord (fx+ lo half))
          (lp (WitnessNode-left node) lo half)
          (lp (WitnessNode-right node) (fx+ lo half) half))))))

;; O(k log N) structural-sharing splice for a sorted list of `(ordinal . new-digest)` edits.
;; Untouched subtrees are shared by pointer identity without allocation or re-hashing.
(def (witness-tree-update (t :- WitnessTree) edits)
  (if (null? edits)
    t
    (let ((width (WitnessTree-width t))
          (size (WitnessTree-size t))
          (combine (WitnessTree-combine t)))
      ;; Sort edits by ascending ordinal (if >1 edit) and deduplicate keeping last edit
      (let* ((sorted
              (if (null? (cdr edits))
                edits
                (let ((vec (list->vector edits)))
                  ;; Insertion sort is O(k) for already-sorted edits, O(k^2) for tiny k
                  (let ((len (vector-length vec)))
                    (let lp ((i 1))
                      (when (fx< i len)
                        (let ((cur (vector-ref vec i)))
                          (let shift ((j (fx- i 1)))
                            (if (and (fx>= j 0) (fx> (car (vector-ref vec j)) (car cur)))
                              (begin
                                (vector-set! vec (fx1+ j) (vector-ref vec j))
                                (shift (fx- j 1)))
                              (vector-set! vec (fx1+ j) cur))))
                        (lp (fx1+ i)))))
                  (vector->list vec)))))
        (def (splice node lo span rest)
          (cond
           ((or (null? rest) (fx>= (caar rest) (fx+ lo span)))
            (values node rest))
           ((fx= span 1)
            ;; Consume any duplicate edits targeting `lo`, keeping the last one
            (let consume ((val (cdar rest)) (tail (cdr rest)))
              (if (and (pair? tail) (fx= (caar tail) lo))
                (consume (cdar tail) (cdr tail))
                (if (equal? val (WitnessNode-digest node))
                  (values node tail)
                  (values (make-WitnessNode val #f #f) tail)))))
           (else
            (let ((half (fxarithmetic-shift-right span 1)))
              (let-values (((nl r1) (splice (WitnessNode-left node) lo half rest)))
                (let-values (((nr r2) (splice (WitnessNode-right node) (fx+ lo half) half r1)))
                  (if (and (eq? nl (WitnessNode-left node))
                           (eq? nr (WitnessNode-right node)))
                    (values node r2)
                    (values (make-WitnessNode (combine (WitnessNode-digest nl)
                                                       (WitnessNode-digest nr))
                                              nl nr)
                            r2))))))))
        (let-values (((new-root _rem) (splice (WitnessTree-root t) 0 width sorted)))
          (if (eq? new-root (WitnessTree-root t))
            t
            (make-WitnessTree width size new-root combine)))))))

;; O(k log N) exact diff between two WitnessTrees of the same size/width.
;; Returns ascending list of leaf ordinals whose digests differ, pruning identical
;; subtrees in O(1) via digest equality.
(def (witness-tree-diff (a :- WitnessTree) (b :- WitnessTree))
  (unless (and (fx= (WitnessTree-width a) (WitnessTree-width b))
               (fx= (WitnessTree-size a) (WitnessTree-size b)))
    (raise-bad-argument witness-tree-diff "witness trees of matching size"
                        (list (WitnessTree-size a) (WitnessTree-size b))))
  (let ((size (WitnessTree-size a)))
    (def (walk na nb lo span acc)
      (cond
       ((fx>= lo size) acc)
       ((or (eq? na nb) (equal? (WitnessNode-digest na) (WitnessNode-digest nb))) acc)
       ((fx= span 1) (cons lo acc))
       (else
        (let* ((half (fxarithmetic-shift-right span 1))
               (acc1 (walk (WitnessNode-right na) (WitnessNode-right nb) (fx+ lo half) half acc)))
          (walk (WitnessNode-left na) (WitnessNode-left nb) lo half acc1)))))
    (walk (WitnessTree-root a) (WitnessTree-root b) 0 (WitnessTree-width a) '())))

;;;----------------------------------------------------------------------------
;;; O(V + E) Canonical SCC Merkle DAG Digests

;; Compute canonical transitive Merkle digests for every SCC in `p` in O(V + E):
;;   - `self-digests`: vector of length `N` giving self content digest per node ordinal.
;;   - `combine-scc`:  procedure `(member-pairs child-digests) -> digest` where:
;;       * `member-pairs`  is the canonical ascending-ordinal list of `(node-key . self-digest)`
;;       * `child-digests` is the canonical ascending-comp-id list of direct child SCC Merkle digests
;; Returns a vector of length `K` mapping each SCC ID `0..K-1` -> its transitive Merkle digest.
(def (scc-merkle-digests (p :- SccPartition) self-digests combine-scc)
  (let* ((g (scc-partition-graph p))
         (k (scc-partition-count p))
         (coffs (scc-partition-comp-offsets p))
         (cmems (scc-partition-comp-members p))
         (topo (scc-partition-topo-order p))
         (cg (scc-partition-condensation p))
         (c-offs (compact-graph-offsets cg))
         (c-tgts (compact-graph-targets cg))
         (merkle (make-vector k #f)))
    ;; Walk leaves-first topological order: every direct child SCC `d` is already hashed!
    (let lp ((ti 0))
      (when (fx< ti k)
        (let* ((c (u32vector-ref topo ti))
               (m-start (u32vector-ref coffs c))
               (members
                (let mlp ((mi (fx- (u32vector-ref coffs (fx1+ c)) 1)) (acc '()))
                  (if (fx< mi m-start)
                    acc
                    (let ((u (u32vector-ref cmems mi)))
                      (mlp (fx- mi 1)
                           (cons (cons (compact-graph-key g u) (vector-ref self-digests u))
                                 acc))))))
               (e-start (u32vector-ref c-offs c))
               (e-stop  (u32vector-ref c-offs (fx1+ c)))
               ;; Sort direct child SCC IDs ascending so child-digests order is canonical!
               (child-ids
                (let elp ((ei e-start) (acc '()))
                  (if (fx< ei e-stop)
                    (elp (fx1+ ei) (cons (u32vector-ref c-tgts ei) acc))
                    (let ((v (list->vector acc)))
                      (let ((len (vector-length v)))
                        (let slp ((i 1))
                          (when (fx< i len)
                            (let ((x (vector-ref v i)))
                              (let sh ((j (fx- i 1)))
                                (if (and (fx>= j 0) (fx> (vector-ref v j) x))
                                  (begin (vector-set! v (fx1+ j) (vector-ref v j)) (sh (fx- j 1)))
                                  (vector-set! v (fx1+ j) x))))
                            (slp (fx1+ i)))))
                      (vector->list v)))))
               (child-digests (map (lambda (d) (vector-ref merkle d)) child-ids)))
          (vector-set! merkle c (combine-scc members child-digests)))
        (lp (fx1+ ti))))
    merkle))

(def (scc-node-merkle-digest (p :- SccPartition) merkle-vec (ord : :fixnum))
  (vector-ref merkle-vec (scc-partition-node-component p ord)))
