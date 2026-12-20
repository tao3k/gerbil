;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Message-oriented output
(import :std/error
        :std/interface
        :std/vector/u8vector
        ../interface
        ../bio/cache
        ./util)
(export new-message-writer)

(defstruct message-writer-controller
  ((sink     :- Writer)
   (storage  :- :u8vector)
   (limit    :- :fixnum)
   (view     :- BufferedWriter)
   (closed?  :- :boolean)
   (failed?  :- :boolean))
  final: #t)

;; Do not inherit basic-output-buffer: extensions must use the guarded methods.
(defstruct message-writer-view
  ((buf   :- :u8vector)
   (whi   :- :fixnum)
   (owner :- message-writer-controller))
  final: #t)

(defrule (check-message-writer-open! where controller)
  (using (owner controller :- message-writer-controller)
    (when (or owner.closed? owner.failed?)
      (raise-io-closed where "message writer is closed"))))

(def (message-writer-write (view  : message-writer-view)
                          (input : :u8vector)
                          (start :~ (in-range-inclusive? 0 (u8vector-length input))
                                 :- :fixnum)
                          (end   :~ (in-range-inclusive? start (u8vector-length input))
                                 :- :fixnum))
  => :fixnum
  (check-message-writer-open! message-writer-write view.owner)
  (using (owner view.owner :- message-writer-controller)
    (let ((count (fx- end start))
          (size (fx- view.whi 4)))
      ;; Reject before adding an external vector's length to the frame cursor.
      (when (fx> count (fx- owner.limit size))
        (raise-message-size-error message-writer-write (+ size count) owner.limit))
      (subu8vector-move! input start end view.buf view.whi)
      (set! view.whi (fx+ view.whi count))
      count)))

(def (message-writer-write-u8 (view : message-writer-view)
                             (u8   :~ byte? :- :fixnum))
  => :fixnum
  (check-message-writer-open! message-writer-write-u8 view.owner)
  (using (owner view.owner :- message-writer-controller)
    (let (size (fx- view.whi 3))
      (when (fx> size owner.limit)
        (raise-message-size-error message-writer-write-u8 size owner.limit))
      (u8vector-set! view.buf view.whi u8)
      (set! view.whi (fx+ view.whi 1))
      1)))

(def (message-writer-view-flush (view : message-writer-view))
  => :void
  (check-message-writer-open! message-writer-view-flush view.owner)
  (void))

(def (message-writer-controller-writer (owner : message-writer-controller))
  => BufferedWriter
  (check-message-writer-open! message-writer-controller-writer owner)
  owner.view)

;; Borrowed payload access permits in-place finalization before publication.
;; The prefix and unused capacity remain controller-owned, not caller workspace.
(def (message-writer-controller-payload-buffer (owner : message-writer-controller))
  => :u8vector
  (check-message-writer-open! message-writer-controller-payload-buffer owner)
  owner.storage)

(def (message-writer-controller-payload-length (owner : message-writer-controller))
  => :fixnum
  (check-message-writer-open! message-writer-controller-payload-length owner)
  (using (view (&interface-instance-object owner.view) :- message-writer-view)
    (fx- view.whi 4)))

(def (message-writer-controller-discard (owner : message-writer-controller))
  => :void
  (check-message-writer-open! message-writer-controller-discard owner)
  (using (view (&interface-instance-object owner.view) :- message-writer-view)
    (set! view.whi 4)))

(def (message-writer-controller-flush (owner : message-writer-controller))
  => :void
  (check-message-writer-open! message-writer-controller-flush owner)
  (using (view (&interface-instance-object owner.view) :- message-writer-view)
    (let (size (fx- view.whi 4))
      (u8vector-u32-set! owner.storage 0 size big)
      ;; Mark failed before publishing: a partial downstream write is not replayable.
      (set! owner.failed? #t)
      (owner.sink.write owner.storage 0 view.whi)
      (set! view.whi 4)
      (set! owner.failed? #f))))

(def (message-writer-controller-close (owner : message-writer-controller))
  => :void
  (unless owner.closed?
    (set! owner.closed? #t)
    (using (view (&interface-instance-object owner.view) :- message-writer-view)
      (set! view.whi 4)
      (set! view.buf #f))
    (buffer-cache.put! owner.storage)
    (set! owner.storage #f)
    (let (sink owner.sink)
      (set! owner.sink #f)
      (using (sink :- Writer)
        (sink.close)))))

;; Borrowed close leaves unpublished payload and ownership untouched.
(def (message-writer-view-close (view : message-writer-view))
  => :void
  (void))

(implement Closer
  (message-writer-controller
   (close __message-writer-controller-close))
  (message-writer-view
   (close __message-writer-view-close)))

(implement MessageWriter message-writer-controller
  (writer         __message-writer-controller-writer)
  (payload-buffer __message-writer-controller-payload-buffer)
  (payload-length __message-writer-controller-payload-length)
  (flush          __message-writer-controller-flush)
  (discard        __message-writer-controller-discard))

(implement Writer message-writer-view
  (write __message-writer-write))

(implement BufferedWriter message-writer-view
  (write-u8 __message-writer-write-u8)
  (flush    __message-writer-view-flush))

(def (new-message-writer (sink  : Writer)
                        (limit : :fixnum))
  => MessageWriter
  (let* ((storage-size (:- (message-buffer-capacity (fx+ limit 4)) :fixnum))
         (storage (buffer-cache.get storage-size)))
    (with-catch
     (lambda (exn)
       (buffer-cache.put! storage)
       (raise exn))
     (lambda ()
       (let* ((owner (make-message-writer-controller sink storage limit #f #f #f))
              (view (make-message-writer-view storage 4 owner)))
         (using (owner :- message-writer-controller)
           (set! owner.view (BufferedWriter view))
           (MessageWriter owner)))))))
