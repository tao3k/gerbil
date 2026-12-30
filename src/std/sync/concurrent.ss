;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Native SRFI-230 Lock-Free SMP Concurrent Data Structures
;;; Parameterized via Gerbil v0.19 `deftemplate` / `definstance` and built
;;; purely on :std/sync/atomic (Gambit kernel ##atomic-* with Generational Immix
;;; GC card-marking and Yuasa SATB write barriers; zero inline C hacks):
;;;   - LFStackOf / LFStack                 : Treiber lock-free stack (ABA-immune under GC)
;;;   - LFQueueOf / LFQueue                 : 128B-padded segmented lock-free MPMC FIFO queue
;;;   - WSDequeOf / WSDeque                 : 128B-padded Chase-Lev lock-free work-stealing deque
;;;   - ConcurrentTableOf / ConcurrentTable : Wait-free-read / lock-free-write sharded hash table
;;;                                           with per-processor 128B-padded striped counters

(import :std/error
        ./atomic)
(extern namespace: #f
  ##vector-ref-acquire)
(export
  LFStackOf
  LFStack
  LFStack?
  make-lf-stack
  lf-stack?
  lf-stack-push!
  lf-stack-try-pop!
  lf-stack-empty?

  LFQueueOf
  LFQueue
  LFQueue?
  make-lf-queue
  lf-queue?
  lf-queue-enqueue!
  lf-queue-try-dequeue!
  lf-queue-empty?

  WSDequeOf
  WSDeque
  WSDeque?
  make-ws-deque
  ws-deque?
  ws-deque-push!
  ws-deque-try-pop!
  ws-deque-try-steal!
  ws-deque-size

  ConcurrentTableOf
  ConcurrentTable
  ConcurrentTable?
  make-concurrent-table
  concurrent-table?
  concurrent-table-ref
  concurrent-table-set!
  concurrent-table-update!
  concurrent-table-delete!
  concurrent-table-size
  concurrent-table->list)

;;;============================================================================
;;; 1. LFStackOf / LFStack — Treiber Lock-Free Stack (ABA-immune under GC)

(deftemplate {T} LFStackOf
  (struct ()
    ((head :- AtomicBox))
    constructor: :init!
    final: #t))

(definstance LFStack (LFStackOf :t))

(defmethod {:init! LFStackOf::template}
  (lambda (self)
    (set! self.head (make-padded-atomic-box '()))))

(def (lf-stack? obj)
  => :boolean
  (LFStackOf::template? obj))

(def (make-lf-stack)
  => LFStack
  (LFStack))

;; Capped exponential pause backoff with VP-id jitter to break ARM64 CAS livelock.
(def (%lf-backoff! (delay :- :fixnum))
  => :fixnum
  (let ((n (cond-expand
             (gerbil-smp (fx+ delay (fxand (processor-id (current-processor)) 3)))
             (else delay))))
    (let lp ((k n))
      (when (fx> k 0)
        (atomic-pause!)
        (lp (fx- k 1)))))
  (if (fx< delay 32) (fxarithmetic-shift-left delay 1) 32))

(def {T} (lf-stack-push! (s : (LFStackOf T)) (val : T))
  => :void
  (let* ((head s.head)
         (cur0 (atomic-box-ref head 'relaxed))
         ;; Allocate the cons cell once before the retry loop and reuse it by
         ;; updating cdr on CAS failure: the node remains thread-private until
         ;; the release CAS succeeds, eliminating O(retries) allocation churn.
         (node (cons val cur0)))
    (let loop ((cur cur0) (delay 1))
      (let ((prev (atomic-box-compare-and-swap! head cur node 'release)))
        (unless (eq? prev cur)
          (set-cdr! node prev)
          (loop prev (%lf-backoff! delay)))))))

(def* {T D} lf-stack-try-pop!
  (((s : (LFStackOf T)))
   => (:- (U T :false))
   (lf-stack-try-pop! s #f))
  (((s : (LFStackOf T)) (default : D))
   => (:- (U T D))
   (let ((head s.head))
     (let loop ((cur (atomic-box-ref head 'acquire)) (delay 1))
       (if (null? cur)
         default
         (let ((prev (atomic-box-compare-and-swap! head cur (cdr cur) 'acquire)))
           (if (eq? prev cur)
             (car cur)
             (loop prev (%lf-backoff! delay)))))))))

(def {T} (lf-stack-empty? (s : (LFStackOf T)))
  => :boolean
  (null? (atomic-box-ref s.head 'acquire)))

;;;============================================================================
;;; 2. LFQueueOf / LFQueue — 128B-Padded Segmented Lock-Free MPMC FIFO Queue
;;;
;;; Each segment holds a flat vector of %LFQ-SEG-CAP one-shot slots initialized
;;; to an unforgeable sentinel `%LFQ-EMPTY` (eliminating per-slot AtomicBox
;;; indirection and allocation). Producers reserve a unique slot via wait-free
;;; `atomic-fxbox+/fetch!` on `seg.tail` and publish via inline `##vector-cas!`
;;; (release-ordered with Generational Immix card-marking and Yuasa SATB write
;;; barriers). Consumers observe non-sentinel slots via `##vector-ref-acquire`,
;;; claim with backed-off CAS on `seg.head`, and clear non-#f slots atomically
;;; via `##vector-cas!` to release GC references without TSan data races.

(def %LFQ-SEG-CAP 256)
(def %LFQ-EMPTY (vector 'lfq-empty))

(defstruct %LFQSeg
  ((slots :- :vector)
   (head  :- AtomicFxBox)
   (tail  :- AtomicFxBox)
   (next  :- AtomicBox))
  final: #t)

(def (%make-lfq-seg)
  => %LFQSeg
  (%LFQSeg (make-vector %LFQ-SEG-CAP %LFQ-EMPTY)
           (make-padded-atomic-fxbox 0)
           (make-padded-atomic-fxbox 0)
           (make-atomic-box #f)))

(deftemplate {T} LFQueueOf
  (struct ()
    ((head :- AtomicBox)
     (tail :- AtomicBox))
    constructor: :init!
    final: #t))

(definstance LFQueue (LFQueueOf :t))

(defmethod {:init! LFQueueOf::template}
  (lambda (self)
    (let ((seg (%make-lfq-seg)))
      (set! self.head (make-padded-atomic-box seg))
      (set! self.tail (make-padded-atomic-box seg)))))

(def (lf-queue? obj)
  => :boolean
  (LFQueueOf::template? obj))

(def (make-lf-queue)
  => LFQueue
  (LFQueue))

(def (%lfq-advance-tail! (q :- LFQueueOf::template) (seg :- %LFQSeg) (idx :- :fixnum))
  => %LFQSeg
  ;; The unique producer with `idx == %LFQ-SEG-CAP` allocates immediately; overflow
  ;; producers (`idx > %LFQ-SEG-CAP`) pause briefly for `seg.next` before falling
  ;; back to speculative allocation, eliminating N-way allocation storms under
  ;; MPMC contention while preserving strict lock-freedom.
  (let ((nxt (atomic-box-ref seg.next 'acquire)))
    (if nxt
      (begin
        (atomic-box-compare-and-swap! q.tail seg nxt 'release)
        (:- nxt %LFQSeg))
      (let ((nxt (if (fx> idx %LFQ-SEG-CAP)
                   (let wait ((k 0))
                     (let ((n (atomic-box-ref seg.next 'acquire)))
                       (cond
                        (n n)
                        ((fx< k 32)
                         (atomic-pause!)
                         (wait (fx+ k 1)))
                        (else #f))))
                   #f)))
        (if nxt
          (begin
            (atomic-box-compare-and-swap! q.tail seg nxt 'release)
            (:- nxt %LFQSeg))
          (let* ((cand (%make-lfq-seg))
                 (prev (atomic-box-compare-and-swap! seg.next #f cand 'acquire-release))
                 (winner (if prev prev cand)))
            (atomic-box-compare-and-swap! q.tail seg winner 'release)
            (:- winner %LFQSeg)))))))

(def {T} (lf-queue-enqueue! (q : (LFQueueOf T)) (val : T))
  => :void
  (let loop ()
    (let* ((seg (:- (atomic-box-ref q.tail 'acquire) %LFQSeg))
           (idx (atomic-fxbox+/fetch! seg.tail 1 'relaxed)))
      (if (fx< idx %LFQ-SEG-CAP)
        (begin
          ;; Unique slot ownership guarantees seg.slots[idx] is %LFQ-EMPTY.
          (##vector-cas! seg.slots idx val %LFQ-EMPTY)
          (void))
        (begin
          (%lfq-advance-tail! q seg idx)
          (loop))))))

(def (%lfq-try-dequeue! (q :- LFQueueOf::template) default)
  (let loop ((spins 0) (delay 1))
    (let* ((seg (:- (atomic-box-ref q.head 'acquire) %LFQSeg))
           (h (atomic-fxbox-ref seg.head 'relaxed)))
      (cond
       ((fx>= h %LFQ-SEG-CAP)
        (let ((nxt (atomic-box-ref seg.next 'acquire)))
          (if nxt
            (begin
              (atomic-box-compare-and-swap! q.head seg nxt 'release)
              (loop 0 1))
            default)))
       (else
        (let* ((slots seg.slots)
               (val (##vector-ref-acquire slots h)))
          (if (not (eq? val %LFQ-EMPTY))
            (let ((prev (atomic-fxbox-compare-and-swap! seg.head h (fx+ h 1) 'relaxed)))
              (if (fx= prev h)
                (begin
                  ;; Clear popped slot atomically (preserving SATB barrier & TSan safety).
                  (unless (eq? val #f)
                    (##vector-cas! slots h #f val))
                  val)
                (loop 0 (%lf-backoff! delay))))
            ;; Slot reserved by an in-flight producer or queue genuinely empty?
            (let ((t (atomic-fxbox-ref seg.tail 'acquire)))
              (if (fx>= h t)
                default
                (begin
                  (if (fx< spins 64)
                    (atomic-pause!)
                    (##thread-yield!))
                  (loop (fx+ spins 1) 1)))))))))))

(def* {T D} lf-queue-try-dequeue!
  (((q : (LFQueueOf T)))
   => (:- (U T :false))
   (%lfq-try-dequeue! q #f))
  (((q : (LFQueueOf T)) (default : D))
   => (:- (U T D))
   (%lfq-try-dequeue! q default)))

(def {T} (lf-queue-empty? (q : (LFQueueOf T)))
  => :boolean
  (let loop ()
    => :boolean
    (let* ((seg (:- (atomic-box-ref q.head 'acquire) %LFQSeg))
           (h (atomic-fxbox-ref seg.head 'acquire)))
      (cond
       ((fx>= h %LFQ-SEG-CAP)
        (let ((nxt (atomic-box-ref seg.next 'acquire)))
          (if nxt
            (begin
              (atomic-box-compare-and-swap! q.head seg nxt 'release)
              (loop))
            #t)))
       (else
        (let ((t (atomic-fxbox-ref seg.tail 'acquire)))
          (fx>= h t)))))))

;;;============================================================================
;;; 3. WSDequeOf / WSDeque — 128B-Padded Chase-Lev Lock-Free Work-Stealing Deque
;;;
;;; Single owner calls `ws-deque-push!` and `ws-deque-try-pop!` (LIFO).
;;; Multiple concurrent thieves call `ws-deque-try-steal!` (FIFO).
;;; Automatically grows its circular buffer when full without invalidating
;;; concurrent thieves holding a reference to the previous ring (GC-managed).

(defstruct %WSRing
  ((cap   :- :fixnum)
   (mask  :- :fixnum)
   (slots :- :vector))
  final: #t)

(def (%make-ws-ring (cap :- :fixnum))
  => %WSRing
  (let ((slots (make-vector cap #f)))
    (let lp ((i 0))
      (when (fx< i cap)
        (##vector-set! slots i (make-atomic-box #f))
        (lp (fx+ i 1))))
    (%WSRing cap (fx- cap 1) slots)))

(def (%next-pow2 (n :- :fixnum))
  => :fixnum
  (let lp ((p 16))
    => :fixnum
    (if (fx>= p n) (:- p :fixnum) (lp (fxarithmetic-shift-left p 1)))))

(deftemplate {T} WSDequeOf
  (struct ()
    ((top    :- AtomicFxBox)
     (bottom :- AtomicFxBox)
     (ring   :- AtomicBox))
    constructor: :init!
    final: #t))

(definstance WSDeque (WSDequeOf :t))

(defmethod {:init! WSDequeOf::template}
  (lambda (self (initial-capacity : :fixnum := 64))
    (unless (fx>= initial-capacity 1)
      (raise-bad-argument make-ws-deque "positive fixnum" initial-capacity))
    (let ((cap (%next-pow2 initial-capacity)))
      (set! self.top (make-padded-atomic-fxbox 0))
      (set! self.bottom (make-padded-atomic-fxbox 0))
      (set! self.ring (make-padded-atomic-box (%make-ws-ring cap))))))

(def (ws-deque? obj)
  => :boolean
  (WSDequeOf::template? obj))

(def (make-ws-deque (initial-capacity : :fixnum := 64))
  => WSDeque
  (WSDeque initial-capacity))

(def (%ws-ring-grow! (d :- WSDequeOf::template) (old :- %WSRing) (t :- :fixnum) (b :- :fixnum))
  => %WSRing
  (let* ((new-cap (fxarithmetic-shift-left old.cap 1))
         (new-ring (%make-ws-ring new-cap))
         (old-mask old.mask)
         (old-slots old.slots)
         (new-mask new-ring.mask)
         (new-slots new-ring.slots))
    (let lp ((i t))
      (when (fx< i b)
        (let ((v (atomic-box-ref (:- (##vector-ref old-slots (fxand i old-mask)) AtomicBox) 'relaxed)))
          (atomic-box-set! (:- (##vector-ref new-slots (fxand i new-mask)) AtomicBox) v 'relaxed))
        (lp (fx+ i 1))))
    (atomic-box-set! d.ring new-ring 'release)
    new-ring))

(def {T} (ws-deque-push! (d : (WSDequeOf T)) (val : T))
  => :void
  (let* ((b (atomic-fxbox-ref d.bottom 'relaxed))
         (t (atomic-fxbox-ref d.top 'acquire))
         (r (:- (atomic-box-ref d.ring 'relaxed) %WSRing))
         (r (if (fx>= (fx- b t) r.cap)
              (%ws-ring-grow! d r t b)
              r))
         (slot (:- (##vector-ref r.slots (fxand b r.mask)) AtomicBox)))
    (atomic-box-set! slot val 'relaxed)
    (atomic-fxbox-set! d.bottom (fx+ b 1) 'release)))

(def (%wsd-try-pop! (d :- WSDequeOf::template) default)
  (let* ((b (fx- (atomic-fxbox-ref d.bottom 'relaxed) 1))
         (r (:- (atomic-box-ref d.ring 'relaxed) %WSRing)))
    (atomic-fxbox-set! d.bottom b 'relaxed)
    (atomic-fence 'sequentially-consistent)
    (let ((t (atomic-fxbox-ref d.top 'relaxed)))
      (cond
       ((fx< t b)
        (let* ((slot (:- (##vector-ref r.slots (fxand b r.mask)) AtomicBox))
               (val (atomic-box-ref slot 'relaxed)))
          (atomic-box-set! slot #f 'relaxed)
          val))
       ((fx= t b)
        (let* ((slot (:- (##vector-ref r.slots (fxand b r.mask)) AtomicBox))
               (val (atomic-box-ref slot 'relaxed))
               (prev (atomic-fxbox-compare-and-swap! d.top t (fx+ t 1) 'sequentially-consistent)))
          (atomic-fxbox-set! d.bottom (fx+ b 1) 'relaxed)
          (if (fx= prev t)
            (begin
              (atomic-box-set! slot #f 'relaxed)
              val)
            default)))
       (else
        (atomic-fxbox-set! d.bottom (fx+ b 1) 'relaxed)
        default)))))

(def* {T D} ws-deque-try-pop!
  (((d : (WSDequeOf T)))
   => (:- (U T :false))
   (%wsd-try-pop! d #f))
  (((d : (WSDequeOf T)) (default : D))
   => (:- (U T D))
   (%wsd-try-pop! d default)))

(def (%wsd-try-steal! (d :- WSDequeOf::template) default)
  (let loop ()
    (let ((t (atomic-fxbox-ref d.top 'acquire)))
      (atomic-fence 'sequentially-consistent)
      (let ((b (atomic-fxbox-ref d.bottom 'acquire)))
        (if (fx< t b)
          (let* ((r (:- (atomic-box-ref d.ring 'acquire) %WSRing))
                 (slot (:- (##vector-ref r.slots (fxand t r.mask)) AtomicBox))
                 (val (atomic-box-ref slot 'relaxed))
                 (prev (atomic-fxbox-compare-and-swap! d.top t (fx+ t 1) 'sequentially-consistent)))
            (if (fx= prev t)
              val
              (begin
                (atomic-pause!)
                (loop))))
          default)))))

(def* {T D} ws-deque-try-steal!
  (((d : (WSDequeOf T)))
   => (:- (U T :false))
   (%wsd-try-steal! d #f))
  (((d : (WSDequeOf T)) (default : D))
   => (:- (U T D))
   (%wsd-try-steal! d default)))

(def {T} (ws-deque-size (d : (WSDequeOf T)))
  => :fixnum
  (let* ((t (atomic-fxbox-ref d.top 'acquire))
         (b (atomic-fxbox-ref d.bottom 'acquire))
         (diff (fx- b t)))
    (if (fx> diff 0) diff 0)))

;;;============================================================================
;;; 4. ConcurrentTableOf / ConcurrentTable — Wait-Free-Read / Lock-Free-Write
;;;    Sharded Hash Table with 128B-Padded Per-Processor Striped Counters

(deftemplate {K V} ConcurrentTableOf
  (struct ()
    ((buckets :- :vector)
     (mask    :- :fixnum)
     (test    :- :procedure)
     (hash-fn :- :procedure)
     (stripes :- :vector)
     (s-mask  :- :fixnum))
    constructor: :init!
    final: #t))

(definstance ConcurrentTable (ConcurrentTableOf :t :t))

(defmethod {:init! ConcurrentTableOf::template}
  (lambda (self (buckets : :fixnum := 64)
                test: (test : :procedure := equal?)
                hash: (hash-fn : :procedure := equal?-hash))
    (unless (fx>= buckets 1)
      (raise-bad-argument make-concurrent-table "positive fixnum" buckets))
    (let* ((nb (%next-pow2 buckets))
           (bvec (make-vector nb #f))
           (ns (cond-expand
                 (gerbil-smp (%next-pow2 (max 4 (##current-vm-processor-count))))
                 (else 1)))
           (svec (make-vector ns #f)))
      (let lp ((i 0))
        (when (fx< i nb)
          (##vector-set! bvec i (make-padded-atomic-box '()))
          (lp (fx+ i 1))))
      (let lp ((i 0))
        (when (fx< i ns)
          (##vector-set! svec i (make-padded-atomic-fxbox 0))
          (lp (fx+ i 1))))
      (set! self.buckets bvec)
      (set! self.mask (fx- nb 1))
      (set! self.test test)
      (set! self.hash-fn hash-fn)
      (set! self.stripes svec)
      (set! self.s-mask (fx- ns 1)))))

(def (concurrent-table? obj)
  => :boolean
  (ConcurrentTableOf::template? obj))

(def (make-concurrent-table (buckets : :fixnum := 64)
                            test: (test : :procedure := equal?)
                            hash: (hash-fn : :procedure := equal?-hash))
  => ConcurrentTable
  (ConcurrentTable buckets test: test hash: hash-fn))

(def (%ct-stripe-index (t :- ConcurrentTableOf::template))
  => :fixnum
  (cond-expand
    (gerbil-smp
     (fxand (processor-id (current-processor)) t.s-mask))
    (else 0)))

(def (%ct-add-size! (t :- ConcurrentTableOf::template) (delta :- :fixnum))
  => :void
  (let ((box (:- (##vector-ref t.stripes (%ct-stripe-index t)) AtomicFxBox)))
    (atomic-fxbox+/fetch! box delta 'relaxed)
    (void)))

(def (%ct-bucket (t :- ConcurrentTableOf::template) key)
  => AtomicBox
  (let ((h (t.hash-fn key)))
    (:- (##vector-ref t.buckets (fxand h t.mask)) AtomicBox)))

(def (%alist-find alist key (test :- :procedure))
  (let lp ((rest alist))
    (if (null? rest)
      #f
      (let ((entry (##car rest)))
        (if (test (##car entry) key)
          entry
          (lp (##cdr rest)))))))

;; Single-pass direct-rebuild bucket update:
;; - On miss: returns #f with 0 wasted prefix cons allocations.
;; - On eq? unchanged value: returns `alist` itself (0 allocations, caller skips CAS).
;; - On update at depth d: allocates d+2 pairs (half of two-pass reverse-append) and 0 values boxes.
(def (%alist-replace alist key val (test :- :procedure))
  (if (null? alist)
    #f
    (let ((entry (##car alist))
          (tail  (##cdr alist)))
      (if (test (##car entry) key)
        (if (eq? (##cdr entry) val)
          alist
          (##cons (##cons key val) tail))
        (let ((next (%alist-replace tail key val test)))
          (if next
            (if (eq? next tail) alist (##cons entry next))
            #f))))))

;; Single-pass direct-rebuild bucket delete:
;; - On miss: returns `alist` itself (0 allocations, caller skips CAS).
;; - On hit at depth d: allocates d pairs (half of two-pass reverse-append) and 0 values boxes.
(def (%alist-delete alist key (test :- :procedure))
  (if (null? alist)
    alist
    (let ((entry (##car alist))
          (tail  (##cdr alist)))
      (if (test (##car entry) key)
        tail
        (let ((next (%alist-delete tail key test)))
          (if (eq? next tail)
            alist
            (##cons entry next)))))))

(def* {K V D} concurrent-table-ref
  (((t : (ConcurrentTableOf K V)) (key : K))
   => (:- (U V :false))
   (concurrent-table-ref t key #f))
  (((t : (ConcurrentTableOf K V)) (key : K) (default : D))
   => (:- (U V D))
   (let* ((b (%ct-bucket t key))
          (alist (atomic-box-ref b 'acquire))
          (entry (%alist-find alist key t.test)))
     (if entry (cdr entry) default))))

(def {K V} (concurrent-table-set! (t : (ConcurrentTableOf K V)) (key : K) (val : V))
  => :void
  (let ((b (%ct-bucket t key))
        (test t.test))
    (let loop ((cur (atomic-box-ref b 'acquire)))
      (let* ((replaced (%alist-replace cur key val test))
             (added?   (not replaced))
             (next     (if added? (##cons (##cons key val) cur) replaced)))
        (unless (eq? next cur)
          (let ((prev (atomic-box-compare-and-swap! b cur next 'acquire-release)))
            (if (eq? prev cur)
              (when added?
                (%ct-add-size! t 1))
              (begin
                (atomic-pause!)
                (loop prev)))))))))

(def* {K V D} concurrent-table-update!
  (((t : (ConcurrentTableOf K V)) (key : K) (proc : (Fn ((U V :false)) V)))
   => (:- V)
   (concurrent-table-update! t key proc #f))
  (((t : (ConcurrentTableOf K V)) (key : K) (proc : (Fn ((U V D)) V)) (default : D))
   => (:- V)
   (let ((b (%ct-bucket t key))
         (test t.test))
     (let loop ((cur (atomic-box-ref b 'acquire)))
       (let* ((entry    (%alist-find cur key test))
              (old      (if entry (cdr entry) default))
              (new-val  (proc old))
              (replaced (%alist-replace cur key new-val test))
              (added?   (not replaced))
              (next     (if added? (##cons (##cons key new-val) cur) replaced)))
         (if (eq? next cur)
           new-val
           (let ((prev (atomic-box-compare-and-swap! b cur next 'acquire-release)))
             (if (eq? prev cur)
               (begin
                 (when added?
                   (%ct-add-size! t 1))
                 new-val)
               (begin
                 (atomic-pause!)
                 (loop prev))))))))))

(def {K V} (concurrent-table-delete! (t : (ConcurrentTableOf K V)) (key : K))
  => :boolean
  (let ((b (%ct-bucket t key))
        (test t.test))
    (let loop ((cur (atomic-box-ref b 'acquire)))
      => :boolean
      (let ((next (%alist-delete cur key test)))
        (if (eq? next cur)
          #f
          (let ((prev (atomic-box-compare-and-swap! b cur next 'acquire-release)))
            (if (eq? prev cur)
              (begin
                (%ct-add-size! t -1)
                #t)
              (begin
                (atomic-pause!)
                (loop prev)))))))))

(def {K V} (concurrent-table-size (t : (ConcurrentTableOf K V)))
  => :fixnum
  (let* ((stripes t.stripes)
         (n (vector-length stripes)))
    (let lp ((i 0) (sum 0))
      => :fixnum
      (if (fx< i n)
        (lp (fx+ i 1)
            (fx+ sum (atomic-fxbox-ref (:- (##vector-ref stripes i) AtomicFxBox) 'relaxed)))
        (if (fx> sum 0) (:- sum :fixnum) 0)))))

(def {K V} (concurrent-table->list (t : (ConcurrentTableOf K V)))
  => (:- (List (Pair K V)))
  (let* ((buckets t.buckets)
         (n (vector-length buckets)))
    (let lp ((i 0) (acc '()))
      (if (fx< i n)
        (let ((alist (atomic-box-ref (:- (##vector-ref buckets i) AtomicBox) 'acquire)))
          (lp (fx+ i 1) (foldl cons acc alist)))
        acc))))
