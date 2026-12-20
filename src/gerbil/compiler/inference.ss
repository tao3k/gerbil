;;; Positive, range-restricted Horn clauses over ground facts.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-ref hash-update!)
        (only-in "../runtime/table" symbolic-hash)
        (only-in "base" current-compile-budgets &compile-budgets-inference warn-budget-exhausted))

(export make-inference-rules inference-add-rule! inference-query inference-obligations inference-consequences
        inference-integer-result
        (struct-out inference-proof) (struct-out inference-answer))

(deftype @inference-proof inference-proof)

;; A proof records a ground conclusion and its justification. The compiler can
;; reuse the conclusion and still explain how it was obtained.
(defstruct inference-proof
  ((goal     :- List)
   source
   (premises :- (List @inference-proof)))
  final: #t)

;; Absence of a proof is inconclusive. Only an explicit proof of the contrary
;; permits a diagnostic based on refutation.
(defstruct inference-answer
  ((status : :symbol)
   (proof  :? inference-proof))
  final: #t)

;; Guards test ground premises without binding variables. Each declaration
;; gives the arity checked at rule installation and the test for its operands.
(defstruct inference-guard
  ((arity : :fixnum)
   (test  : (Fn (List) :t)))
  final: #t)

(def (integer-comparison compare)
  (make-inference-guard 2
    (lambda (operands)
      (let ((a (car operands)) (b (cadr operands)))
        (and (exact-integer? a) (exact-integer? b) (compare a b))))))

;; Evaluate exact literal prefixes using Scheme arithmetic, including bignums.
;; Only an integral, defined result is evidence for a fixnum operation.
(def integer-operations
  (hash-eq (+ +) (- -) (* *) (/ (lambda (x y) (and (not (zero? y)) (/ x y))))))

(def (inference-integer-result op x y)
  (and (exact-integer? x) (exact-integer? y)
       (alet* ((proc (hash-get integer-operations op)) (n (proc x y)))
         (and (exact-integer? n) n))))

(def inference-guards
  (hash-eq (integer<  (integer-comparison <))
           (integer<= (integer-comparison <=))
           ;; Use the target's largest fixnum. Counts strictly inside its
           ;; signed word width work for both the checked and raw shift.
           (shift-count-range
            (make-inference-guard 3
              (lambda (args)
                (with ([lower upper greatest] args)
                  (and (andmap exact-integer? args)
                       (let (digits (integer-length greatest))
                         (<= (- digits) lower upper digits)))))))
           ;; integer-length counts significant bits excluding the sign.
           ;; This also tests negative operands without constructing a bignum
           ;; proportional to an untrusted shift count.
           (left-shift-fits
            (make-inference-guard 3
              (lambda (args)
                (with ([value count greatest] args)
                  (and (andmap exact-integer? args) (>= count 0)
                       (or (zero? value)
                           (<= (+ (integer-length value) count)
                               (integer-length greatest))))))))
           (integer-result-in-range
            (make-inference-guard 5
              (lambda (args)
                (with ([op lo a b hi] args)
                  (and (exact-integer? lo) (exact-integer? hi)
                       (alet (n (inference-integer-result op a b)) (<= lo n hi)))))))))

(def (make-inference-rules)
  ;; The builtin SSXI writer enumerates these relation buckets.
  (make-hash-table test: eq? hash: symbolic-hash seed: 0))

;; A leading question mark distinguishes rule variables from literal symbols in
;; the serialized rules.
(def (inference-variable? x)
  (and (symbol? x)
       (let (s (symbol->string x))
         (and (positive? (string-length s)) (char=? (string-ref s 0) #\?)))))

;; Terms are flat. Only variables bound by a premise can occur in the head,
;; so saturation cannot manufacture new terms. A rule is ordinary SSXI data.
(def (inference-add-rule! (rules : HashTable) name head premises)
  (def (atom? x)
    (and (list? x) (pair? x) (symbol? (car x))
         (not (inference-variable? (car x)))
         (andmap (lambda (term) (not (pair? term))) (cdr x))))
  (def (grounded? terms bound)
    (andmap (lambda (v) (or (not (inference-variable? v)) (memq v bound)))
      terms))
  (def (bindings-valid? rest bound)
    (match rest
      ([] (grounded? (cdr head) bound))
      ([premise . tail]
       (let ((guard (hash-get inference-guards (car premise)))
             (args (cdr premise)))
         (if guard
           (and (= (length args) (inference-guard-arity guard))
                (grounded? args bound)
                (bindings-valid? tail bound))
           (bindings-valid? tail (append args bound)))))))
  (unless (and (symbol? name) (atom? head) (not (hash-get inference-guards (car head)))
               (list? premises) (andmap atom? premises) (bindings-valid? premises []))
    (error "Malformed inference rule" name head premises))
  (hash-update! rules (car head) (cut cons [name head premises] <>) []))

;; Match one flat atom against a ground fact. Return the extended environment on
;; success. An empty environment is a successful match too.
(def (inference-match pattern actual env)
  (cond
   ((null? pattern) (and (null? actual) env))
   ((null? actual) #f)
   (else
    (let ((p (car pattern)) (v (car actual)))
      (cond
       ((not (inference-variable? p))
        (and (equal? p v) (inference-match (cdr pattern) (cdr actual) env)))
       ;; A bound #f still has to match subsequent occurrences.
       ((assq p env)
        => (lambda (binding)
             (and (equal? (cdr binding) v) (inference-match (cdr pattern) (cdr actual) env))))
       (else (inference-match (cdr pattern) (cdr actual) (cons (cons p v) env))))))))

;; Instantiate bound variables while preserving literal operands in the atom.
(def (inference-substitute atom env)
  (map (lambda (x) (agetq x env x))
    atom))

;; For a call schema the goal fixes every variable. Return the instantiated
;; premises, an empty list for an unconditional rule, or #f for no match.
(def (inference-obligations (rules : HashTable) goal)
  (ormap
   (lambda (rule)
     (alet (env (inference-match (cadr rule) goal []))
       (map (cut inference-substitute <> env) (caddr rule))))
   (hash-ref rules (car goal) [])))

;; Collect all proven tuples of a relation in one search. A budget cutoff
;; simply leaves the remaining obligations for the runtime.
(def (inference-consequences rules facts relation (limit (&compile-budgets-inference (current-compile-budgets))))
  (inference-search rules facts relation #f limit))

(def (inference-query rules facts goal (limit (&compile-budgets-inference (current-compile-budgets))))
  (inference-search rules facts (car goal) goal limit))

;; Select the relations needed for the goal and its explicit refutation.
;; Saturate them from the observed facts, recording each conclusion once. After
;; the first round, only rules with a newly populated premise need to run again.
;;
;; A proof in either direction settles the query. If the work budget runs out or
;; no further facts follow, return unknown so the caller retains the runtime
;; check.
(def (inference-search (rules : HashTable) facts relation goal budget)
  (def limit budget)
  (def exhausted? #f)
  (def known (make-hash-table))
  (def by-relation (make-hash-table-eq))
  ;; A literal predicate or a symbol bound by an earlier premise can
  ;; select the first-operand index. Unbound variables and non-symbols
  ;; still need the relation index.
  (def by-operand (make-hash-table-eq))
  (def (matching-facts pattern env)
    (let* ((first (and (pair? (cdr pattern)) (cadr pattern)))
           (key (if (inference-variable? first) (agetq first env) first)))
      (if (symbol? key)
        (hash-get by-operand key)
        (hash-get by-relation (car pattern)))))
  (def selected [])
  (def seen [])
  (def changed [])
  (def contrary (and goal (cons 'refutes goal)))
  (def (select! relation)
    (unless (or (memq relation seen) (hash-get inference-guards relation))
      (set! seen (cons relation seen))
      (for-each
       (lambda (rule)
         (set! selected (cons rule selected))
         (for-each (lambda (atom) (select! (car atom))) (caddr rule)))
       (hash-ref rules relation []))))
  (def (record! proof)
    (let (atom (inference-proof-goal proof))
      (unless (hash-get known atom)
        (hash-put! known atom proof)
        (hash-update! by-relation (car atom) (cut cons proof <>) [])
        (when (and (pair? (cdr atom)) (symbol? (cadr atom)))
          (hash-update! by-operand (cadr atom) (cut cons proof <>) []))
        (unless (memq (car atom) changed)
          (set! changed (cons (car atom) changed))))))

  (def (apply-rule! rule)
    (match rule
      ([name head premises]
       (let join ((rest premises) (env []) (proofs []))
         (cond
          (exhausted? (void))
          ((null? rest)
           (let (goal (inference-substitute head env))
             (unless (hash-get known goal)
               (record! (make-inference-proof goal name (reverse proofs))))))
          ((hash-get inference-guards (caar rest))
           => (lambda (guard)
                (let (premise (inference-substitute (car rest) env))
                  (when ((inference-guard-test guard) (cdr premise))
                    (join (cdr rest) env
                          (cons (make-inference-proof premise (car premise) []) proofs))))))
          (else
           (let (pattern (car rest))
             (let scan ((candidates (matching-facts pattern env)))
               ;; The last permitted comparison can complete a proof.
               ;; Only an additional candidate constitutes a cutoff.
               (cond
                ((not (pair? candidates)) (void))
                ((zero? limit) (set! exhausted? #t))
                (else
                 (set! limit (fx1- limit))
                 (let (proof (car candidates))
                   (alet (extended (inference-match pattern (inference-proof-goal proof) env))
                     (join (cdr rest) extended (cons proof proofs))))
                 (scan (cdr candidates))))))))))))
  (select! relation)
  (when goal (select! 'refutes))
  (for-each record! facts)
  ;; Run every rule once, including facts with no premises. A later round
  ;; can only add proofs through a relation that gained a fact.
  (let saturate ((dirty #f))
    (cond
     ((and goal (hash-get known goal)) => (cut make-inference-answer 'proven <>))
     ((and contrary (hash-get known contrary)) => (cut make-inference-answer 'refuted <>))
     ((or (null? dirty) exhausted?)
      (when exhausted?
        (warn-budget-exhausted 'inference budget #f
          (if goal "could not settle query for" "partial results for") relation))
      (if goal (make-inference-answer 'unknown #f) (hash-ref by-relation relation [])))
     (else
      (set! changed [])
      (for-each
       (lambda (rule)
         (when (or (not dirty) (ormap (lambda (atom) (memq (car atom) dirty)) (caddr rule)))
           (apply-rule! rule)))
       selected)
      (saturate changed)))))
