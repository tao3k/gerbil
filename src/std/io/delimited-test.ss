;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Delimited mixin across plain, buffered, and message readers
(import :std/error
        :std/test
        :std/interface
        :std/io)
(export delimited-test)

(def delimited-test
  (test-suite "Delimited input"
    (test-case "plain readers expose their remaining budget through the mixin and fast call"
      (using ((source (Reader (open-buffered-reader #u8(1 2 3 4))) : Reader)
              (input (delimit-reader source 3) : Reader)
              (bound (Delimited input) : Delimited))
        (unwind-protect!
          (let (bytes (make-u8vector 2))
            (check (bound.remaining) => 3)
            (check (delimited-remaining (interface-instance-object input)) => 3)
            (check (input.read bytes) => 2)
            (check (delimited-remaining input) => 1)
            (check (input.read bytes) => 1)
            (check (bound.remaining) => 0)
            (check (input.read bytes) => 0))
          (input.close))))

    (test-case "premature underlying EOF preserves an unconsumed arbitrary-precision budget"
      (using ((source (Reader (open-buffered-reader #u8(1 2))) : Reader)
              (input (delimit-reader source (expt 2 70)) : Reader))
        (unwind-protect!
          (begin
            (check (io-copy! input dummy-writer) => 2)
            (check (delimited-remaining input) => (- (expt 2 70) 2)))
          (input.close))))

    (test-case "buffered constructors track reads, skips, peeks, putback and nested limits"
      (for-each
       (lambda (make-input)
         (using ((source (open-buffered-reader #u8(1 2 3 4)) : BufferedReader)
                 (input (make-input source) : BufferedReader)
                 (bound (Delimited input) : Delimited))
           (unwind-protect!
             (begin
               (check (input.peek-u8) => 1)
               (check (bound.remaining) => 3)
               (check (input.read-u8) => 1)
               (check (delimited-remaining input) => 2)
               (input.put-back 1)
               (check (bound.remaining) => 3)
               (using (nested (input.delimit 2) : BufferedReader)
                 (nested.skip 2)
                 (check (delimited-remaining nested) => 0)
                 (check (delimited-remaining input) => 1))
               (check (input.read-u8) => 3)
               (check (bound.remaining) => 0)
               (check (input.peek-u8) ? eof-object?))
             (input.close))))
       [(lambda ((source : BufferedReader)) (source.delimit 3))
        (lambda (source) (delimit-buffered-reader source 3))]))

    (test-case "closing a nested delimited reader closes every enclosing buffer"
      (using ((source (open-buffered-reader #u8(1 2 3)) : BufferedReader)
              (outer (source.delimit 3) : BufferedReader)
              (inner (outer.delimit 2) : BufferedReader))
        (inner.close)
        (check-exception (outer.read-u8) Closed?)
        (check-exception (source.read-u8) Closed?)
        (outer.close)
        (source.close)))

    (test-case "message delimiters and nested views implement Delimited independently"
      (using (messages (open-message-reader (open-buffered-reader #u8(0 0 0 4 1 2 3 4)) 8)
                        : MessageReader)
        (unwind-protect!
          (begin
            (messages.next-message)
            (using ((source (messages.reader) : BufferedReader)
                    (input (source.delimit 3) : BufferedReader)
                    (bound (Delimited input) : Delimited)
                    (nested (input.delimit 2) : BufferedReader))
              (check (bound.remaining) => 3)
              (check (nested.read-u8) => 1)
              (check (delimited-remaining nested) => 1)
              (check (bound.remaining) => 2)
              (nested.put-back 1)
              (check (delimited-remaining nested) => 2)
              (check (bound.remaining) => 3)
              (nested.skip 2)
              (check (delimited-remaining nested) => 0)
              (check (bound.remaining) => 1)
              (check (input.read-u8) => 3)
              (check (bound.remaining) => 0)
              (check (source.read-u8) => 4)))
          (messages.close))))))
