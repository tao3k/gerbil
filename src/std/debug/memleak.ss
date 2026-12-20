;;; -*- Gerbil -*-
;;; © vyzo
;;; memory leak debugging utilities

(import :std/serde/interface
        :std/serde/deserialize
        :std/time/time
        ./heap)
(export (struct-out HeapSummary)
        heap-summary
        heap-summary-delta
        dump-heap-summary!
        watch-heap!)

(defstruct HeapSummary
  ((memory     : :list)
   (objects    : :fixnum)
   (still      : :fixnum)
   (refcounted : :fixnum)
   (heap       : HashTable)
   (frames     : HashTable))
  final: #t)

(defobject-untaint HeapSummary)

(def (heap-summary)
  => HeapSummary
  (##gc)
  (let* ((mem (memory-usage))
         ((values still refcounted)
          (count-still))
         (live (walk-heap!))
         (heap-stats (make-hash-table-eq))
         (frame-stats (make-hash-table-eq)))
    (hash-for-each
     (lambda (obj _)
       (let (t (class-type-id (class-of obj)))
         (hash-update! heap-stats t 1+ 0)
         (when (eq? t 'frame)
           (let (c (frame-creator-name obj))
             (hash-update! frame-stats c 1+ 0)))))
       live)
    (HeapSummary mem (hash-length live) still refcounted heap-stats frame-stats)))

(def (heap-summary-delta (old : HeapSummary)
                         (new : HeapSummary))
  => HeapSummary
  (HeapSummary
   (map (lambda (a b) (cons (car a) (- (cdr a) (cdr b)))) new.memory old.memory)
   (fx- new.objects old.objects)
   (fx- new.still old.still)
   (fx- new.refcounted old.refcounted)
   (hash-delta new.heap old.heap)
   (hash-delta new.frames old.frames)))

(def (hash-delta (new : HashTable)
                 (old : HashTable))
  => HashTable
  (def delta (make-hash-table-eq))
  (hash-for-each
   (lambda (key count)
     (cond
      ((hash-get old key)
       => (lambda (old-count)
            (hash-put! delta key (- count old-count))))
      (else
       (hash-put! delta key count))))
   new)
  (hash-for-each
   (lambda (key count)
     (unless (hash-get delta key)
       (hash-put! delta key (- count))))
   old)
  delta)

(def (dump-heap-summary! (summary : HeapSummary)
                         (port : :port := (current-error-port)))
  => :void
  (def (display-pair el)
    (with ([key . val] el)
      (unless (zero? val)
        (displayln key ": " val))))

  (def (cmp-count a b)
    (> (cdr a) (cdr b)))

  (def (display-list? lst)
    (find (lambda (el) (not (zero? (cdr el)))) lst))

  (parameterize ((current-output-port port))
    (displayln "==================================")
    (displayln "timestamp: " (current-time-seconds))
    (let (lst (filter (lambda (el) (not (eq? (car el) 'gc-alloc))) summary.memory))
      (when (display-list? lst)
        (displayln "=== memory usage ===")
        (for-each display-pair lst)))
    (let (lst [['objects . summary.objects]
               ['still . summary.still]
               ['refcounted . summary.refcounted]])
      (when (display-list? lst)
        (displayln "=== heap summary ===")
        (for-each display-pair lst)))
    (let (lst (list-sort cmp-count (hash->list summary.heap)))
      (when (display-list? lst)
        (displayln "=== heap type counts ===")
        (for-each display-pair lst)))
    (let (lst (list-sort cmp-count (hash->list summary.frames)))
      (when (display-list? lst)
        (displayln "=== frame counts ===")
        (for-each display-pair lst)))
    (displayln "==================================")))

;; stop? is checked between samples; wait can be a cancellable wait procedure.
(def (watch-heap! (port : :port := (current-error-port))
                  delay: (initial-delay : :real := 60)
                  period: (period : :real := (* 60 15))
                  dump: (dump! : :procedure := dump-heap-summary!)
                  stop?: (stop? : :procedure := (lambda () #f))
                  wait: (wait : :procedure := thread-sleep!))
  => :void
  (wait initial-delay)
  (unless (stop?)
    (let (summary (heap-summary))
      (dump! summary port)
      (force-output port)
      (let loop ((previous summary))
        (wait period)
        (unless (stop?)
          (let (summary (heap-summary))
            (dump! (heap-summary-delta previous summary) port)
            (force-output port)
            (loop summary)))))))

(def (frame-creator (frame : :t))
  => :t
  (##continuation-creator (##make-continuation frame #f)))

(def (frame-creator-name (frame : :t))
  => :t
  (let (creator (frame-creator frame))
    (and (procedure? creator) (##procedure-name creator))))
