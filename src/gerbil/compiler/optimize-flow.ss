;;; -*- Gerbil -*-
;;; Structured control-flow IR and analysis; syntax rewriting remains opt-in.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-length hash-put!)
        "../core/expander" "../expander" "base" "method")
(export #t)

;; A block evaluates one opaque core expression, or branches on an opaque test.
;; Return transfers its expression's entire value bundle, without a single-value
;; temporary. Jumps discard that bundle, just like a nonfinal expression in begin.
;; Binding forms, calls, annotations and procedure values keep their original
;; syntax: there are no invented lexical bindings, closures, or SSA claims yet.
(defstruct flow-graph ((entry : :fixnum) (blocks : List)) final: #t)
(defstruct flow-block ((id : :fixnum) expression exit source) final: #t)
(defstruct flow-return () final: #t)
(defstruct flow-next ((target : :fixnum)) final: #t)
(defstruct flow-branch
  (test (consequent : :fixnum) (alternate : :fixnum) (join :? :fixnum))
  final: #t)
;; resume is a *syntactic* continuation, not a normal CFG edge. Keep unreachable
;; syntax for diagnostics and faithful reification; this pass does not delete it.
(defstruct flow-abort ((resume :? :fixnum)) final: #t)

(def (lower-flow-graph stx) => flow-graph
  (def blocks [])
  (def serial 0)
  (def (block expression exit source)
    (let (id serial)
      (set! serial (+ serial 1))
      (set! blocks (cons (make-flow-block id expression exit source) blocks))
      id))
  (def (lower expr (next :? :fixnum))
    (ast-case expr (%#begin %#if %#begin-annotation @abort)
      ((%#begin first rest ...)
       (let loop ((rest (reverse #'(first rest ...))) (next next))
         (if (null? rest)
           next
           (loop (cdr rest) (lower (car rest) next)))))
      ((%#if test K E)
       (let* ((K (lower #'K next))
              (E (lower #'E next)))
         (block #f (make-flow-branch #'test K E next) expr)))
      ((%#begin-annotation (@abort) body)
       (block expr (make-flow-abort next) expr))
      (_ (block expr (if next (make-flow-next next) (make-flow-return)) expr))))
  (let (entry (lower stx #f))
    (make-flow-graph entry (reverse! blocks))))

(def (flow-block-normal-successors (block : flow-block)) => List
  (let (exit block.exit)
    (cond
     ((flow-next? exit)
      (using (exit : flow-next) (list exit.target)))
     ((flow-branch? exit)
      (using (exit : flow-branch) (list exit.consequent exit.alternate)))
     ((or (flow-return? exit) (flow-abort? exit)) [])
     (else (BUG flow-block-normal-successors "invalid flow exit" exit)))))

;; Reification doubles as structural verification. Each block must belong to one
;; structured region; only a branch's explicit join may be shared by its arms.
;; Cycles, cross-region edges, missing targets and orphan blocks are rejected.
;; This control graph does not split individual values. The opt-in bundle view
;; below adds result routes; component/arity obligations stay with opaque forms.
;; Build a fast lookup index for flow blocks. Lowered graphs assign contiguous
;; ids 0..N-1 so vector indexing avoids hash-table allocations; non-contiguous
;; graphs fall back to an eq hash table while applying identical validation.
;; Returns (values vec ht n) where exactly one of vec or ht is non-#f.
(def (flow-block-index (graph : flow-graph) (who : :symbol))
  (let* ((bs graph.blocks)
         (n (length bs))
         (vec (make-vector n #f)))
    (let loop ((rest bs) (contiguous? #t))
      (cond
       ((null? rest)
        (if contiguous?
          (values vec #f n)
          (let (ht (make-hash-table-eq))
            (for-each
              (lambda ((block : flow-block))
                (let (id block.id)
                  (when (< id 0) (BUG who "invalid flow block id" id))
                  (when (hash-get ht id) (BUG who "duplicate flow block" id))
                  (hash-put! ht id block)))
              bs)
            (values #f ht n))))
       (else
        (let ((block (: (car rest) flow-block)))
          (let (id block.id)
            (when (< id 0) (BUG who "invalid flow block id" id))
            (if (and contiguous? (< id n))
              (begin
                (when (vector-ref vec id) (BUG who "duplicate flow block" id))
                (vector-set! vec id block)
                (loop (cdr rest) #t))
              (loop (cdr rest) #f)))))))))

(def (flow-block-ref vec ht (id : :fixnum) (who : :symbol)) => flow-block
  (let (blk (if vec
              (and (>= id 0) (< id (vector-length vec)) (vector-ref vec id))
              (hash-get ht id)))
    (: (or blk (BUG who "missing flow block" id)) flow-block)))

(def (flow-graph->syntax (graph : flow-graph))
  (let-values (((vec ht n) (flow-block-index graph 'flow-graph->syntax)))
    (let ((seen-vec (and vec (make-vector n #f)))
          (seen-ht (and (not vec) (make-hash-table-eq)))
          (seen-count 0))
      (def (lookup (id : :fixnum)) => flow-block
        (flow-block-ref vec ht id 'lookup))
      (def (mark-seen! (id : :fixnum))
        (if seen-vec
          (begin
            (when (vector-ref seen-vec id)
              (BUG region "cyclic or shared flow region" id))
            (vector-set! seen-vec id #t))
          (begin
            (when (hash-get seen-ht id)
              (BUG region "cyclic or shared flow region" id))
            (hash-put! seen-ht id #t)))
        (set! seen-count (fx1+ seen-count)))
      (def (wrap form source) (xform-wrap-source form source))
      (def (sequence expression (next :? :fixnum) (stop :? :fixnum) source)
        (if (eqv? next stop)
          expression
          (wrap ['%#begin expression (region next stop)] source)))
      (def (region (id : :fixnum) (stop :? :fixnum))
        (when (eqv? id stop)
          (BUG region "empty flow region" id))
        (using (block (lookup id) : flow-block)
          (let ((expression block.expression) (exit block.exit) (source block.source))
            (mark-seen! id)
            (cond
             ((flow-branch? exit)
              (when expression (BUG region "branch block has an expression" id))
              (using (exit : flow-branch)
                (let* ((join exit.join)
                       (K (region exit.consequent join))
                       (E (region exit.alternate join))
                       (branch (wrap ['%#if exit.test K E] source)))
                  (sequence branch join stop source))))
             (else
              (unless expression (BUG region "flow block has no expression" id))
              (cond
               ((flow-return? exit)
                (when stop (BUG region "return before flow join" id stop))
                expression)
               ((flow-next? exit)
                (using (exit : flow-next)
                  (sequence expression exit.target stop source)))
               ((flow-abort? exit)
                (unless (ast-case expression (%#begin-annotation @abort)
                          ((%#begin-annotation (@abort) _) #t)
                          (_ #f))
                  (BUG region "flow abort lacks nonreturn evidence" id))
                (using (exit : flow-abort)
                  (sequence expression exit.resume stop source)))
               (else (BUG region "invalid flow exit" exit))))))))
      (let (result (region graph.entry #f))
        (unless (fx= seen-count n)
          (BUG flow-graph->syntax "orphan flow blocks" graph))
        result))))

;; Validate structural flow-graph invariants without rebuilding syntax wrappers.
(def (verify-flow-graph (graph : flow-graph)) => :boolean
  (let-values (((vec ht n) (flow-block-index graph 'flow-graph->syntax)))
    (let ((seen-vec (and vec (make-vector n #f)))
          (seen-ht (and (not vec) (make-hash-table-eq)))
          (seen-count 0))
      (def (lookup (id : :fixnum)) => flow-block
        (flow-block-ref vec ht id 'lookup))
      (def (mark-seen! (id : :fixnum))
        (if seen-vec
          (begin
            (when (vector-ref seen-vec id)
              (BUG region "cyclic or shared flow region" id))
            (vector-set! seen-vec id #t))
          (begin
            (when (hash-get seen-ht id)
              (BUG region "cyclic or shared flow region" id))
            (hash-put! seen-ht id #t)))
        (set! seen-count (fx1+ seen-count)))
      (def (step (next :? :fixnum) (stop :? :fixnum))
        (unless (eqv? next stop)
          (region next stop)))
      (def (region (id : :fixnum) (stop :? :fixnum))
        (when (eqv? id stop)
          (BUG region "empty flow region" id))
        (using (block (lookup id) : flow-block)
          (let ((expression block.expression) (exit block.exit))
            (mark-seen! id)
            (cond
             ((flow-branch? exit)
              (when expression (BUG region "branch block has an expression" id))
              (using (exit : flow-branch)
                (let (join exit.join)
                  (region exit.consequent join)
                  (region exit.alternate join)
                  (step join stop))))
             (else
              (unless expression (BUG region "flow block has no expression" id))
              (cond
               ((flow-return? exit)
                (when stop (BUG region "return before flow join" id stop)))
               ((flow-next? exit)
                (using (exit : flow-next)
                  (step exit.target stop)))
               ((flow-abort? exit)
                (unless (ast-case expression (%#begin-annotation @abort)
                          ((%#begin-annotation (@abort) _) #t)
                          (_ #f))
                  (BUG region "flow abort lacks nonreturn evidence" id))
                (using (exit : flow-abort)
                  (step exit.resume stop)))
               (else (BUG region "invalid flow exit" exit))))))))
      (region graph.entry #f)
      (unless (fx= seen-count n)
        (BUG flow-graph->syntax "orphan flow blocks" graph))
      #t)))

;; Experimental result routing. A value id names a WHOLE bundle, including zero
;; or multiple values, never an implicit single-value temporary. Joins select an
;; input by its branch arm; their inputs are not eagerly evaluated operands.
;; Tests, calls, bindings and annotations remain opaque. These are structural
;; potential routes, not evidence that an opaque expression actually returns.
(defstruct flow-value ((id : :fixnum)))
(defstruct (flow-bundle flow-value) ((block : :fixnum)) final: #t)
(defstruct (flow-value-join flow-value)
  ((branch : :fixnum) (inputs : List)) final: #t)
(defstruct flow-value-input ((arm : :fixnum) (value : :fixnum)) final: #t)
(defstruct flow-discard ((value : :fixnum) (target : :fixnum)) final: #t)
(defstruct flow-values
  ((graph : flow-graph) (definitions : List) (discards : List) (result :? :fixnum))
  final: #t)

;; Walk structured normal regions, not the abort resume syntax. An arm's final
;; bundle feeds its logical join before any discard at a shared continuation.
;; Storage/visitor order is not program evaluation order. No source is rewritten.
(def (fold-flow-values (graph : flow-graph) (produce : :procedure)
                       (merge : :procedure) (discard : :procedure)) => (Maybe :fixnum)
  (verify-flow-graph graph)
  (let (blocks (make-hash-table-eq))
    (def (lookup (id : :fixnum)) => flow-block
      (: (or (hash-get blocks id) (BUG lookup "missing value-flow block" id)) flow-block))
    (def (finish (value :? :fixnum) (next :? :fixnum) (stop :? :fixnum))
      (cond
       ((not value) #f)
       ((eqv? next stop) value)
       (else
        (let (next (: (or next (BUG finish "missing value continuation" value stop)) :fixnum))
          (discard value next)
          (walk next stop)))))
    (def (walk (id : :fixnum) (stop :? :fixnum))
      (using (block (lookup id) : flow-block)
        (let (exit block.exit)
          (cond
           ((flow-abort? exit) #f)
           ((flow-branch? exit)
            (using (exit : flow-branch)
              (let* ((K (walk exit.consequent exit.join))
                     (E (walk exit.alternate exit.join))
                     (value (and (or K E)
                                 (: (merge block.id exit.consequent K exit.alternate E) :fixnum))))
                (finish value exit.join stop))))
           ((flow-return? exit) (: (produce block.id) :fixnum))
           ((flow-next? exit)
            (using (exit : flow-next)
              (finish (: (produce block.id) :fixnum) exit.target stop)))
           (else (BUG walk "invalid value-flow exit" exit))))))
    (for-each
      (lambda ((block : flow-block)) (hash-put! blocks block.id block))
      graph.blocks)
    (:? (walk graph.entry #f) :fixnum)))

(def (flow-value-inputs (K-arm : :fixnum) (K :? :fixnum)
                       (E-arm : :fixnum) (E :? :fixnum)) => List
  (append (if K (list (make-flow-value-input K-arm K)) [])
          (if E (list (make-flow-value-input E-arm E)) [])))

(def (flow-value-input-pairs (inputs : List)) => List
  (map (lambda ((input : flow-value-input)) (cons input.arm input.value)) inputs))

(def (flow-graph-values (graph : flow-graph)) => flow-values
  (def serial 0)
  (def definitions [])
  (def discards [])
  (def (fresh)
    (let (id serial) (set! serial (+ serial 1)) id))
  (def (produce (block : :fixnum))
    (let (id (fresh))
      (set! definitions (cons (make-flow-bundle id block) definitions))
      id))
  (def (merge (branch : :fixnum) (K-arm : :fixnum) (K :? :fixnum)
              (E-arm : :fixnum) (E :? :fixnum))
    (let (id (fresh))
      (set! definitions
        (cons (make-flow-value-join id branch (flow-value-inputs K-arm K E-arm E))
              definitions))
      id))
  (def (discard (value : :fixnum) (target : :fixnum))
    (set! discards (cons (make-flow-discard value target) discards)))
  (let (result (fold-flow-values graph produce merge discard))
    (make-flow-values graph (reverse! definitions) (reverse! discards) result)))

(def (lower-flow-values stx) => flow-values
  (flow-graph-values (lower-flow-graph stx)))

;; Validate definitions by origin and uses by structured region. Value ids need
;; not equal block ids or appear in definition order. Every producer/join must
;; serve its own region; no dangling, substituted, duplicate or orphan routes.
;; This checks whole-bundle routing, not SSA or individual-value dominance/types.
(def (verify-flow-values (view : flow-values)) => :boolean
  (let ((definitions (make-hash-table-eq))
        (producers (make-hash-table-eq))
        (joins (make-hash-table-eq))
        (discards (make-hash-table-eq))
        (seen (make-hash-table-eq))
        (seen-discards (make-hash-table-eq)))
    (def (register! (table : HashTable) key value)
      (when (hash-get table key) (BUG register! "duplicate value-flow definition" key))
      (hash-put! table key value))
    (def (use (value : flow-value)) => :fixnum
      (when (hash-get seen value.id) (BUG use "shared value-flow definition" value.id))
      (hash-put! seen value.id #t)
      value.id)
    (def (produce (block : :fixnum)) => :fixnum
      (use (: (or (hash-get producers block)
                  (BUG produce "missing bundle producer" block)) flow-bundle)))
    (def (merge (branch : :fixnum) (K-arm : :fixnum) (K :? :fixnum)
                (E-arm : :fixnum) (E :? :fixnum)) => :fixnum
      (using (node (or (hash-get joins branch)
                      (BUG merge "missing bundle join" branch)) : flow-value-join)
        (let (expected (flow-value-input-pairs (flow-value-inputs K-arm K E-arm E)))
          (unless (equal? (flow-value-input-pairs node.inputs) expected)
            (BUG merge "invalid bundle join inputs" node expected)))
        (use node)))
    (def (discard (value : :fixnum) (target : :fixnum))
      (using (node (or (hash-get discards value)
                      (BUG discard "missing bundle discard" value target)) : flow-discard)
        (unless (eqv? node.target target)
          (BUG discard "invalid bundle discard target" node target))
        (register! seen-discards value #t)))
    (for-each
      (lambda ((node : flow-value))
        (when (< node.id 0) (BUG verify-flow-values "negative value id" node.id))
        (register! definitions node.id node)
        (cond
         ((flow-bundle? node)
          (using (node : flow-bundle) (register! producers node.block node)))
         ((flow-value-join? node)
          (using (node : flow-value-join) (register! joins node.branch node)))
         (else (BUG verify-flow-values "invalid bundle definition" node))))
      view.definitions)
    (for-each
      (lambda ((node : flow-discard))
        (unless (hash-get definitions node.value)
          (BUG verify-flow-values "undefined discarded bundle" node.value))
        (register! discards node.value node))
      view.discards)
    (let (result (fold-flow-values view.graph produce merge discard))
      (unless (eqv? result view.result)
        (BUG verify-flow-values "invalid returned bundle" view.result result)))
    (unless (= (hash-length definitions) (hash-length seen))
      (BUG verify-flow-values "orphan bundle definitions" view))
    (unless (= (hash-length discards) (hash-length seen-discards))
      (BUG verify-flow-values "orphan bundle discards" view))
    #t))

(def (flow-values->syntax (view : flow-values))
  (verify-flow-values view)
  (flow-graph->syntax view.graph))

;; Stable-binding path facts, not heap-content or SSA facts. An absent entry is
;; unreachable; an empty list is reachable with no refinements. For a branch,
;; exits records completion of its test, before the edge-specific refinements.
(defstruct flow-analysis
  ((entries : HashTable)
   (exits : HashTable)
   (normal :? List))
  final: #t)

;; Analyze verified structured regions once, joining their normally returning
;; arms before visiting the shared continuation. In particular, never traverse
;; flow-abort.resume: it exists only for syntax preservation, not execution.
;; transfer/split/join supply the domain semantics without a dependency on the
;; optimizer's type-inference module. Opaque tests may recursively analyze a
;; nested graph; closures and binding forms keep the caller's conservative rules.
(def (analyze-flow-graph (graph : flow-graph) (incoming :? List)
                         (transfer : :procedure) (split : :procedure)
                         (join : :procedure) (visit #f)) => flow-analysis
  (verify-flow-graph graph)
  (let-values (((vec ht _) (flow-block-index graph 'analyze-flow-graph)))
    (let ((entries (make-hash-table-eq))
          (exits (make-hash-table-eq)))
      (def (lookup (id : :fixnum)) => flow-block
        (flow-block-ref vec ht id 'lookup))
      (def (walk (id :? :fixnum) (stop :? :fixnum) (path :? List))
        (cond
         ((not path) #f)
         ((eqv? id stop) path)
         (else
          (using (block (lookup id) : flow-block)
            (hash-put! entries id path)
            (let* ((exit block.exit)
                   (test (and (flow-branch? exit) (flow-branch-test exit))))
              ;; Transfer effects from the surviving expression, and split on the source predicate.
              (when visit (visit block path))
              (cond
               ((flow-abort? exit)
                (hash-put! exits id #f)
                #f)
               ((flow-branch? exit)
                (using (exit : flow-branch)
                  (let (out (:? (transfer exit.test path) List))
                    (hash-put! exits id out)
                    (and out
                         (let-values (((K E) (split test out)))
                           (let* ((K-out (walk exit.consequent exit.join K))
                                  (E-out (walk exit.alternate exit.join E)))
                             (walk exit.join stop (join K-out E-out))))))))
               (else
                (let (out (:? (transfer block.expression path) List))
                  (hash-put! exits id out)
                  (cond
                   ((flow-return? exit) out)
                   ((flow-next? exit)
                    (using (exit : flow-next) (walk exit.target stop out)))
                   (else (BUG walk "invalid flow exit" exit)))))))))))
      (make-flow-analysis entries exits (walk graph.entry #f incoming)))))

;; Fast path for freshly lowered graphs where callers only need the normal-exit
;; path and/or per-block visitor side effects, without allocating entries/exits
;; hash tables or running an extra pre-verification pass.
(def (analyze-flow-graph/normal (graph : flow-graph) (incoming :? List)
                                (transfer : :procedure) (split : :procedure)
                                (join : :procedure) (visit #f)) => (Maybe List)
  (let (blocks (list->vector graph.blocks))
    (def (walk (id :? :fixnum) (stop :? :fixnum) (path :? List))
      (cond
       ((not path) #f)
       ((eqv? id stop) path)
       (else
        (using (block (: (vector-ref blocks id) flow-block) : flow-block)
          (let* ((exit block.exit)
                 (test (and (flow-branch? exit) (flow-branch-test exit))))
            (when visit (visit block path))
            (cond
             ((flow-abort? exit) #f)
             ((flow-branch? exit)
              (using (exit : flow-branch)
                (let (out (:? (transfer exit.test path) List))
                  (and out
                       (let-values (((K E) (split test out)))
                         (let* ((K-out (walk exit.consequent exit.join K))
                                (E-out (walk exit.alternate exit.join E)))
                           (walk exit.join stop (join K-out E-out))))))))
             (else
              (let (out (:? (transfer block.expression path) List))
                (cond
                 ((flow-return? exit) out)
                 ((flow-next? exit)
                  (using (exit : flow-next) (walk exit.target stop out)))
                 (else (BUG walk "invalid flow exit" exit)))))))))))
    (walk graph.entry #f incoming)))

;; Explicit test/experimentation entry point; optimize-source does not call it.
;; The ordinary structural visitor keeps lexical/annotation/phase boundaries and
;; visits their bodies, then round-trips sequences and conditionals independently.
(defcompile-method (apply-flow-roundtrip) (::flow-roundtrip ::basic-xform) ()
  final:
  (%#begin flow-roundtrip%)
  (%#if flow-roundtrip%))

;; Rewrite nested regions first, then reconstruct this region from its blocks.
;; This makes changes in sequencing or branch structure visible in tests.
(def (flow-roundtrip% self stx)
  (flow-graph->syntax (lower-flow-graph (xform-operands self stx))))

;; Exercise the same round trip through the representation that records value
;; flow. Keep the two entry points independent for comparison.
(defcompile-method (apply-flow-values-roundtrip) (::flow-values-roundtrip ::basic-xform) ()
  final:
  (%#begin flow-values-roundtrip%)
  (%#if flow-values-roundtrip%))

;; Round-trip the enclosing region after recursively processing its children,
;; preserving the value bundle at each return.
(def (flow-values-roundtrip% self stx)
  (flow-values->syntax (lower-flow-values (xform-operands self stx))))
