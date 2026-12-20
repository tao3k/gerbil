;;; -*- Gerbil -*-
;;; © vyzo
;;; serialization scanner
(import :std/interface
        :std/error)
(export #t)

(definstance ObjectIds (Table :t :fixnum))

;; All three indexes use object identity. Cycles need anchors, as do
;; repeated objects when compression is enabled.
(defstruct ScanContext
  ((written       :- ObjectIds)
   (scanned       :- ObjectIds)
   (anchors       :- ObjectIds)
   (next          :- :fixnum)
   (allow-cycles? :- :boolean)
   (compress?     :- :boolean)
   (all-slots?    :- :boolean))
  constructor: :init!
  final: #t)

;; The scanner extends the ancestor path by construction. Checking its
;; entire spine on every recursive call would make a linear walk quadratic.
(interface ObjectScanner
  (scan! (ctx  :  ScanContext)
         (path :^ List))
  => :void)

(defmethod {:init! ScanContext}
  (lambda (self allow-cycles? compress? all-slots?)
    (set! self.written (:> ObjectIds (make-hash-table-eq)))
    (set! self.scanned (:> ObjectIds (make-hash-table-eq)))
    (set! self.anchors (:> ObjectIds (make-hash-table-eq)))
    (set! self.next 0)
    (set! self.allow-cycles? allow-cycles?)
    (set! self.compress? compress?)
    (set! self.all-slots? all-slots?)))

(def (reset-scan-ctx! (ctx : ScanContext))
  (ctx.written.clear!)
  (ctx.scanned.clear!)
  (ctx.anchors.clear!)
  (set! ctx.next 0))

(def (scan-object! obj
                   (ctx     :  ScanContext)
                   (path [] :^ List))
  => :fixnum
  (cond
   ((if ctx.compress?
      (immediate? obj)
      (acyclic-object? obj))
    -1)
   ((ctx.scanned.ref obj #f)
    => (lambda (id)
         (unless (ctx.anchors.ref obj #f)
           (let (cycle? (and (not (and ctx.compress? ctx.allow-cycles?))
                             (memq obj path)))
             (when (and cycle? (not ctx.allow-cycles?))
               (raise-contract-violation scan-object! "acyclic object" (class-of obj)))
             (when (or ctx.compress? cycle?)
               (ctx.anchors.set! obj id))))
         id))
   (else
    (let (id ctx.next)
      (set! ctx.next (fx1+ id))
      (ctx.scanned.set! obj id)
      (apply-object-scanner obj ctx (cons obj path))
      id))))

(def (apply-object-scanner obj
                           (ctx  :  ScanContext)
                           (path :^ List))
  => :void
  (__object-scan! obj ctx path))

(defcall-interface-method ObjectScanner scan!
  (__object-scan! obj ctx path))

(def (acyclic-object? obj)
  (or (immediate? obj)
      (let (klass (class-of obj))
        (class-type-acyclic? klass))))
