;;; -*- Gerbil -*-
;;; © vyzo
;;; stdio utilities
(import :std/error
        :std/interface
        :std/iter
        ./interface
        ./bio/api
        ./bio/buffer
        ./bio/cache
        ./bio/port)
(export io-copy!
        read-all-from-reader
        append-u8vectors
        call-with-buffered-reader
        with-buffered-reader
        call-with-buffered-writer
        with-buffered-writer)

(def (io-copy! reader writer (buffer-or-size default-buffer-size))
  => :integer
  (let ((reader (Reader reader))
        (writer (Writer writer)))
    (cond
     ((u8vector? buffer-or-size)
      (unless (fx> (u8vector-length buffer-or-size) 0)
        (raise-bad-argument io-copy! "non-empty u8vector" buffer-or-size))
      (do-copy reader writer buffer-or-size))
     ((and (fixnum? buffer-or-size) (fx> buffer-or-size 0))
      (let (buffer (buffer-cache.get buffer-or-size))
        (:- (unwind-protect
              (do-copy reader writer buffer)
              (buffer-cache.put! buffer))
            :integer)))
     (else
      (raise-bad-argument io-copy! "non-empty u8vector or positive fixnum" buffer-or-size)))))

(def (do-copy (reader : Reader) (writer : Writer) (buffer : :u8vector))
  => :integer
  (let loop ((copied 0))
    => :integer
    (let (r (reader.read buffer))
      (if (fx= r 0)
        (:- copied :integer)
        (let (w (writer.write buffer 0 r))
          (loop (+ copied w)))))))

(def (read-all-from-reader (reader : Reader)
                           (buffer-size small-buffer-size : :fixnum))
  => :u8vector
  (unless (fx> buffer-size 0)
    (raise-bad-argument read-all-from-reader "positive fixnum" buffer-size))
  (let ((current (buffer-cache.get buffer-size))
        (buffers []))
    (:- (unwind-protect
          (let loop ((start 0 :- :fixnum))
            (let ((cur (:- current :u8vector)))
              (if (fx< start (u8vector-length cur))
                (let (rd (reader.read cur start))
                  (if (fx= rd 0)
                    (begin
                      ;; Reassign buffers so unwind-protect returns ALL N cached buffers!
                      (set! buffers (reverse! buffers))
                      (let ((bufs buffers))
                        (if (fx> start 0)
                          (if (null? bufs)
                            (begin
                              ;; Single-chunk transfer: shrink transfers ownership out of buffer-cache.
                              (set! current #f)
                              (u8vector-shrink! cur start)
                              cur)
                            ;; Multi-chunk: copy [0..start) without shrinking cur so cur returns to cache.
                            (let* ((total
                                    (for/fold (r start) (u8v bufs)
                                      (fx+ r (u8vector-length u8v))))
                                   (result (make-u8vector total))
                                   (pos
                                    (for/fold (pos 0) (u8v bufs)
                                      (let ((n (u8vector-length u8v)))
                                        (subu8vector-move! u8v 0 n result pos)
                                        (fx+ pos n)))))
                              (subu8vector-move! cur 0 start result pos)
                              result))
                          (append-u8vectors bufs))))
                    (loop (fx+ start rd))))
                (begin
                  (set! buffers (cons cur buffers))
                  (set! current #f)
                  (set! current (buffer-cache.get buffer-size))
                  (loop 0)))))
          (begin
            (when current
              (let ((c current))
                (set! current #f)
                (buffer-cache.put! c)))
            (let ((bs buffers))
              (set! buffers [])
              (for-each buffer-cache.put! bs))))
        :u8vector)))

(def (append-u8vectors . lsts)
  (let* ((size
          (for/fold (r 0) (lst (in-list lsts))
            (for/fold (r r) (u8v lst)
              (fx+ r (u8vector-length u8v)))))
         (result (make-u8vector size)))
    (for/fold (start 0) (lst (in-list lsts))
      (for/fold (start start) (u8v lst)
        (subu8vector-move! u8v 0 (u8vector-length u8v)
                           result start)
        (fx+ start (u8vector-length u8v))))
    result))

(def (call-with-buffered-reader i f)
  (cond
   ((BufferedReader? i)
    (f i))
   ((is-BufferedReader? i)
    (f (BufferedReader i)))
   ((is-Reader? i)
    (let (reader (open-buffered-reader i))
      (unwind-protect (f reader) (BufferedReader-close reader))))
   ((input-port? i)
    ;; Both binary and textual ports are wrapped lazily.
    ;; Detach restores any unread buffered content to the port.
    (let (reader (open-input-port-buffered-reader i))
      (unwind-protect (f reader)
        (buffer-detach! reader))))
   ((string? i)
    (let (reader (open-buffered-reader i))
      (unwind-protect (f reader) (BufferedReader-close reader))))
   ((u8vector? i)
    (let (reader (open-buffered-reader i))
      (unwind-protect (f reader) (BufferedReader-close reader))))
   ((or (eq? i #t) (eq? i 'stdin))
    (call-with-buffered-reader (current-input-port) f))
   ((list? i)
    (call-with-input-file i (lambda (port) (call-with-buffered-reader port f))))
   (else
    (raise-bad-argument call-with-buffered-reader
                        "BufferedReader, Reader, input port, string, u8vector, 'stdin, #t, or file-open args" i))))

(defrules with-buffered-reader ()
  ((_ rd body ...) (identifier? #'rd) (with-buffered-reader (rd rd) body ...))
  ((_ (rd x) body ...) (call-with-buffered-reader x (lambda ((rd :- BufferedReader)) body ...))))

(def (call-with-buffered-writer o f)
  (cond
   ((BufferedWriter? o)
    (unwind-protect (f o) (BufferedWriter-flush o)))
   ((is-BufferedWriter? o)
    (let (writer (BufferedWriter o))
      (unwind-protect (f writer) (BufferedWriter-flush writer))))
   ((is-Writer? o)
    (let (writer (open-buffered-writer o))
      (unwind-protect (f writer) (buffer-detach! writer))))
   ((output-port? o)
    ;; Both binary and textual ports: wraps lazily, flushes complete content on exit.
    (let (writer (open-output-port-buffered-writer o))
      (unwind-protect (f writer) (buffer-detach! writer))))
   ((or (eq? o 'string) (not o))
    (let ((writer (open-buffered-writer #f)))
      (unwind-protect
        (begin
          (f writer)
          (get-memory-output-string-utf8 writer))
        (ignore-errors (BufferedWriter-close writer)))))
   ((eq? o 'u8vector)
    (let ((writer (open-buffered-writer #f)))
      (unwind-protect
        (begin
          (f writer)
          (get-memory-output-u8vector writer))
        (ignore-errors (BufferedWriter-close writer)))))
   ((or (eq? o 'stdout) (eq? o #t))
    (call-with-buffered-writer (current-output-port) f))
   ((or (string? o) (list? o))
    (call-with-output-file o
      (lambda (port) (call-with-buffered-writer port f))))
   (else
    (raise-bad-argument call-with-buffered-writer
                        "BufferedWriter, Writer, output port, 'string, 'u8vector, 'stdout, file path, #f, or #t" o))))

(defrules with-buffered-writer ()
  ((_ wr body ...) (identifier? #'wr) (with-buffered-writer (wr wr) body ...))
  ((_ (wr x) body ...) (call-with-buffered-writer x (lambda ((wr :- BufferedWriter)) body ...))))
