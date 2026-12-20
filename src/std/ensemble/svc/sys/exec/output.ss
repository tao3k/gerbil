;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; One bounded history per process output. Slow attachments detect overrun.
(import :std/interface
        :std/error
        :std/io/interface/base
        :std/sync/completion)
(export (struct-out replay)
        (struct-out replay-reader)
        open-replay-reader)

(defclass replay
  ((bytes   :  :u8vector)
   (end     :  :fixnum := 0)
   (closed  :  :boolean := #f)
   (mutex   :- :mutex := (make-mutex 'exec-output))
   (waiting :? Completion := #f))
  final: #t)

(defclass replay-reader
  ((output : replay)
   (offset : :fixnum)
   (closed : :boolean := #f))
  final: #t)

;; Called with the output lock. Allocate a completion only when a reader waits.
(def (wake-reader! (out : replay))
  (when out.waiting
    (completion-post! out.waiting (void))
    (set! out.waiting #f)))

(def (open-replay-reader (out : replay) (offset :? :fixnum))
  => replay-reader
  (do-with-lock out.mutex
    (let* ((first (fxmax 0 (fx- out.end (u8vector-length out.bytes))))
           (position (or offset first)))
      (unless (fx<= first position out.end)
        (raise-io-error open-replay-reader "output position outside retained history"
                        position first out.end))
      (replay-reader output: out offset: position))))

(implement Closer replay
  (close
   (lambda (self)
     (do-with-lock self.mutex
       (set! self.closed #t)
       (wake-reader! self)))))

(implement Writer replay
  (write
   (lambda (self input start end)
     (do-with-lock self.mutex
       (let* ((count (fx- end start))
              (size (u8vector-length self.bytes))
              (keep (fxmin count size))
              (next (fx+ self.end count))
              (index (fxmodulo (fx- next keep) size))
              (first (fxmin keep (fx- size index)))
              (from (fx- end keep)))
         (subu8vector-move! input from (fx+ from first) self.bytes index)
         (subu8vector-move! input (fx+ from first) end self.bytes 0)
         (set! self.end next)
         (wake-reader! self)))
     (fx- end start))))

(implement Closer replay-reader
  (close
   (lambda (self)
     (do-with-lock self.output.mutex
       (set! self.closed #t)
       (wake-reader! self.output)))))

(def (read-replay (self : replay-reader) (bytes : :u8vector)
                  (start : :fixnum) (end : :fixnum) (need : :fixnum))
  => :fixnum
  (using (out self.output : replay)
    (let loop ((pos start))
      (let (result
            (do-with-lock out.mutex
              (let* ((size (u8vector-length out.bytes))
                     (available (fx- out.end self.offset)))
                (cond
                 (self.closed (raise-io-closed read-replay "attachment closed"))
                 ((fx> available size)
                  (raise-io-error read-replay "attachment fell behind retained output" self.offset))
                 ((or (fxpositive? available) (fx= pos end))
                  (let* ((index (fxmodulo self.offset size))
                         (count (fxmin available (fx- end pos) (fx- size index))))
                    (subu8vector-move! out.bytes index (fx+ index count) bytes pos)
                    (set! self.offset (fx+ self.offset count))
                    count))
                 (out.closed 0)
                 (else
                  (unless out.waiting (set! out.waiting (make-completion 'exec-output)))
                  out.waiting)))))
        (cond
         ((Completion? result) (completion-wait! result) (loop pos))
         ((fx>= (fx- (fx+ pos result) start) need) (fx- (fx+ pos result) start))
         ((fxzero? result) (raise-premature-end-of-input read-replay need))
         (else (loop (fx+ pos result))))))))

(implement Reader replay-reader
  (read __read-replay))
