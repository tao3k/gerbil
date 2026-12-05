;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Flat u32vector GC-friendly ordinal hash index and persistent Base+Patch overlay
;;; (Model 74: compact_scc_ordinal_merkle_graph.qnt)

(import (only-in :gerbil/runtime/table symbolic-hash)
        :std/error
        :std/struct/rbtree)

(export OrdinalIndex OrdinalIndex?
        make-ordinal-index
        ordinal-index-size
        ordinal-index-keys
        ordinal-index-ref
        ordinal-index-key-at
        ordinal-index-compact?
        PatchedIndex PatchedIndex?
        make-patched-index
        patched-index-base
        patched-index-fork
        patched-index-ref
        patched-index-set!
        patched-index-retire!
        patched-index-overridden?)

;; Compact flat u32vector index for distinct symbolic rosters:
;;   - `keys`:      immutable vector of distinct keys (`0..N-1`)
;;   - `offsets`:   u32vector of CSR bucket boundaries (length `width + 1`), or `#f` for open-addressing
;;   - `positions`: u32vector of ordinal positions (bucketed) or 1-based slots (open-addressing)
;;   - `mask`:      `width - 1` bitmask (`width` is a power of 2)
;;   - `fallback`:  optional hash table when collision bounds are exceeded or keys are non-symbolic
(defstruct OrdinalIndex (keys offsets positions mask fallback) final: #t)

(def +ordinal-probe-threshold+ 65536)
(def +ordinal-max-probe+ 256)
(def +ordinal-max-bucket+ 24)

(def (ordinal-slot key mask)
  (fxand (symbolic-hash key) mask))

(def (ordinal-probe-lookup keys slots mask key)
  (let scan ((slot (ordinal-slot key mask)) (left +ordinal-max-probe+))
    (and (fx> left 0)
         (let ((entry (u32vector-ref slots slot)))
           (cond
            ((fx= entry 0) #f)
            ((eq? key (vector-ref keys (fx- entry 1))) (fx- entry 1))
            (else (scan (fxand (fx+ slot 1) mask) (fx- left 1))))))))

(def (ordinal-probe-insert! keys slots mask key ord)
  (let scan ((slot (ordinal-slot key mask)) (left +ordinal-max-probe+))
    (and (fx> left 0)
         (let ((entry (u32vector-ref slots slot)))
           (cond
            ((fx= entry 0)
             (u32vector-set! slots slot (fx+ ord 1))
             #t)
            ((eq? key (vector-ref keys (fx- entry 1)))
             (raise-bad-argument make-ordinal-index "distinct keys" key))
            (else (scan (fxand (fx+ slot 1) mask) (fx- left 1))))))))

(def (build-probe-ordinal keys)
  (let* ((count (vector-length keys))
         (width (arithmetic-shift 1 (integer-length (fx+ count (fxquotient count 2)))))
         (mask (fx- width 1))
         (slots (make-u32vector width 0)))
    (let lp ((i 0))
      (if (fx= i count)
        (make-OrdinalIndex keys #f slots mask #f)
        (let ((k (vector-ref keys i)))
          (and (symbol? k)
               (ordinal-probe-insert! keys slots mask k i)
               (lp (fx1+ i))))))))

(def (build-bucket-ordinal keys)
  (let* ((count (vector-length keys))
         (width (max 1 (arithmetic-shift 1 (integer-length (max 1 (fxquotient count 4))))))
         (mask (fx- width 1))
         (offsets (make-u32vector (fx1+ width) 0)))
    (let scan ((i 0))
      (cond
       ((fx= i count)
        (let ((positions (make-u32vector count 0)))
          (let prefix ((b 0) (end 0))
            (if (fx= b width)
              (u32vector-set! offsets width end)
              (let ((next-end (fx+ end (u32vector-ref offsets b))))
                (u32vector-set! offsets b next-end)
                (prefix (fx1+ b) next-end))))
          (let scatter ((j (fx- count 1)))
            (unless (fx< j 0)
              (let* ((b (ordinal-slot (vector-ref keys j) mask))
                     (at (fx- (u32vector-ref offsets b) 1)))
                (u32vector-set! offsets b at)
                (u32vector-set! positions at j)
                (scatter (fx- j 1)))))
          (let ((idx (make-OrdinalIndex keys offsets positions mask #f)))
            ;; Verify every key maps back to its exact ordinal (catches duplicates!)
            (let verify ((j 0))
              (if (fx= j count)
                idx
                (let ((found (ordinal-index-ref idx (vector-ref keys j) #f)))
                  (unless (eqv? found j)
                    (raise-bad-argument make-ordinal-index "distinct keys" (vector-ref keys j)))
                  (verify (fx1+ j))))))))
       (else
        (let ((k (vector-ref keys i)))
          (and (symbol? k)
               (let* ((b (ordinal-slot k mask))
                      (sz (u32vector-ref offsets b)))
                 (and (fx< sz +ordinal-max-bucket+)
                      (begin
                        (u32vector-set! offsets b (fx1+ sz))
                        (scan (fx1+ i))))))))))))

(def (build-fallback-ordinal keys)
  (let* ((count (vector-length keys))
         (all-sym? (let lp ((i 0))
                     (or (fx= i count)
                         (and (symbol? (vector-ref keys i)) (lp (fx1+ i))))))
         (tbl (if all-sym?
                (make-hash-table-symbolic size: count)
                (make-hash-table size: count))))
    (let lp ((i 0))
      (if (fx= i count)
        (make-OrdinalIndex keys #f #f 0 tbl)
        (let ((k (vector-ref keys i)))
          (when (hash-key? tbl k)
            (raise-bad-argument make-ordinal-index "distinct keys" k))
          (hash-put! tbl k i)
          (lp (fx1+ i)))))))

(def (make-ordinal-index keys-in)
  (let* ((keys (cond
                ((vector? keys-in) (vector-copy keys-in))
                ((list? keys-in) (list->vector keys-in))
                (else (raise-bad-argument make-ordinal-index "vector or list of keys" keys-in))))
         (count (vector-length keys)))
    (cond
     ((fx= count 0)
      (make-OrdinalIndex keys (make-u32vector 2 0) (make-u32vector 0 0) 0 #f))
     ((fx>= count +ordinal-probe-threshold+)
      (or (build-probe-ordinal keys)
          (build-bucket-ordinal keys)
          (build-fallback-ordinal keys)))
     (else
      (or (build-bucket-ordinal keys)
          (build-fallback-ordinal keys))))))

(def (ordinal-index-size (idx :- OrdinalIndex))
  (vector-length (OrdinalIndex-keys idx)))

(def (ordinal-index-keys (idx :- OrdinalIndex))
  (OrdinalIndex-keys idx))

(def (ordinal-index-key-at (idx :- OrdinalIndex) (ord : :fixnum))
  (vector-ref (OrdinalIndex-keys idx) ord))

(def (ordinal-index-compact? (idx :- OrdinalIndex))
  (not (OrdinalIndex-fallback idx)))

(def (ordinal-index-ref (idx :- OrdinalIndex) key (default #f))
  (let ((fb (OrdinalIndex-fallback idx)))
    (if fb
      (hash-ref fb key default)
      (if (not (symbol? key))
        default
        (let ((offs (OrdinalIndex-offsets idx))
              (keys (OrdinalIndex-keys idx))
              (pos  (OrdinalIndex-positions idx))
              (mask (OrdinalIndex-mask idx)))
          (if offs
            (if (fx= (vector-length keys) 0)
              default
              (let* ((b (ordinal-slot key mask))
                     (end (u32vector-ref offs (fx1+ b))))
                (let scan ((at (u32vector-ref offs b)))
                  (if (fx< at end)
                    (let ((i (u32vector-ref pos at)))
                      (if (eq? (vector-ref keys i) key)
                        i
                        (scan (fx1+ at))))
                    default))))
            (or (ordinal-probe-lookup keys pos mask key) default)))))))

;;;----------------------------------------------------------------------------
;;; Persistent Base + Sparse Patch Overlay (`PatchedIndex`)

(def +patched-missing+ (gensym 'patched-missing))
(def +patched-retired+ (gensym 'patched-retired))

;; Immutable cold `base` (hash-table, OrdinalIndex, or procedure `(key default)`)
;; plus sparse private `changes` RBTree (`#f` until forked/mutated).
(defstruct PatchedIndex (base cmp changes) final: #t)

(def (default-key-compare a b)
  (cond
   ((eq? a b) 0)
   ((and (symbol? a) (symbol? b))
    (let ((sa (symbol->string a))
          (sb (symbol->string b)))
      (cond ((string<? sa sb) -1)
            ((string>? sa sb) 1)
            (else 0))))
   ((and (fixnum? a) (fixnum? b))
    (cond ((fx< a b) -1) ((fx> a b) 1) (else 0)))
   ((and (string? a) (string? b))
    (cond ((string<? a b) -1) ((string>? a b) 1) (else 0)))
   (else
    (let ((ha (equal?-hash a)) (hb (equal?-hash b)))
      (cond ((fx< ha hb) -1)
            ((fx> ha hb) 1)
            ((equal? a b) 0)
            (else -1))))))

(def (make-patched-index base (cmp default-key-compare))
  (make-PatchedIndex base cmp #f))

(def (patched-index-base (idx :- PatchedIndex))
  (PatchedIndex-base idx))

;; O(1) on unedited base; copies only the sparse delta RBTree on edited snapshots.
(def (patched-index-fork (idx :- PatchedIndex))
  (let ((ch (PatchedIndex-changes idx)))
    (make-PatchedIndex (PatchedIndex-base idx)
                       (PatchedIndex-cmp idx)
                       (if ch (rbtree-copy ch) (make-RBTree (PatchedIndex-cmp idx))))))

(def (patched-base-lookup base key default)
  (cond
   ((OrdinalIndex? base) (ordinal-index-ref base key default))
   ((procedure? base) (base key default))
   ((hash-table? base) (hash-ref base key default))
   (else default)))

(def (patched-index-ref (idx :- PatchedIndex) key (default #f))
  (let* ((ch (PatchedIndex-changes idx))
         (v (if ch (rbtree-ref ch key +patched-missing+) +patched-missing+)))
    (cond
     ((eq? v +patched-missing+) (patched-base-lookup (PatchedIndex-base idx) key default))
     ((eq? v +patched-retired+) default)
     (else v))))

(def (patched-index-set! (idx :- PatchedIndex) key val)
  (let ((ch (PatchedIndex-changes idx)))
    (unless ch
      (let ((fresh (make-RBTree (PatchedIndex-cmp idx))))
        (set! (PatchedIndex-changes idx) fresh)
        (set! ch fresh)))
    (rbtree-put! ch key val)))

(def (patched-index-retire! (idx :- PatchedIndex) key)
  (let ((ch (PatchedIndex-changes idx)))
    (unless ch
      (let ((fresh (make-RBTree (PatchedIndex-cmp idx))))
        (set! (PatchedIndex-changes idx) fresh)
        (set! ch fresh)))
    (let ((in-base? (not (eq? (patched-base-lookup (PatchedIndex-base idx) key +patched-missing+)
                              +patched-missing+))))
      (if in-base?
        (rbtree-put! ch key +patched-retired+)
        (rbtree-remove! ch key)))))

(def (patched-index-overridden? (idx :- PatchedIndex) key)
  (let ((ch (PatchedIndex-changes idx)))
    (and ch (not (eq? (rbtree-ref ch key +patched-missing+) +patched-missing+)))))
