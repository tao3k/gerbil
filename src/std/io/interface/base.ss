;;; -*- Gerbil -*-
;;; © vyzo
;;; base IO interfaces
(export #t)

;; Control-flow contract for all IO interfaces, including extensions:
;; Method implementations complete by returning normally or raising an exception.
;; They must not transfer control across the method boundary through continuation
;; escape or later continuation reentry. This applies transitively to delegated
;; methods and callbacks invoked by an implementation. Local escape continuations
;; contained within a method, ordinary exception propagation, blocking and scheduler
;; suspension are allowed; none relaxes the method-boundary contract.

;; closable io sources and sinks
(interface Closer
  (close) => :void)

;; Cursor-based IO
(interface Seeker
  ;; Seek to a particular position in the backing IO source.
  ;; - position denotes where, relative to `from` that the cursor should be moved to.
  ;;   When `START is supplied, `position` must be positive.
  ;;   When `END` or `CURRENT` is supplied, `position` may be positive or negative
  ;; - from is one of 3 possible origins to seek about. Defaults to `'start`.
  (seek (position : :integer)
        (whence   : :fixnum))
  => :integer)

;; generic binary IO
(interface (Reader Closer)
  ;; read into a buffer; it _must_ be a u8vector.
  ;; - start denotes the start of the read region; it must be a fixnum within the buffer range.
  ;; - end denotes the read region end
  ;; - need denotes the minimum required input; it must be a fixnum
  ;; Returns the number of bytes read; 0 denotes the end of input.
  ;; If less than the needed bytes are read, an io-error is raised.
  (read (u8v    : :u8vector)
        (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum := 0)
        (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (need   :~ (in-range-inclusive? 0 (fx- end start))           :- :fixnum := 0))
  => :fixnum)


(interface (Writer Closer)
  ;; write from a buffer; it _must_ be a u8vector
  ;; - start denotes the start of the write region; it must be a fixnum within the buffer range.
  ;; - end denotes the exclusive write region end; defaults to the buffer length.
  ;; Consumes the entire requested region and returns end - start, or raises.
  ;; Internal partial writes must not be returned as successful Writer operations.
  (write (u8v   :  :u8vector)
         (start :~ (in-range-inclusive? 0 (u8vector-length u8v))     :- :fixnum := 0)
         (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v)))
  => :fixnum)

;; Independent mixin for bounded input views. This is the unread byte budget,
;; not buffered availability or a promise that the underlying source has data.
(interface Delimited
  (remaining)
  => :integer)
