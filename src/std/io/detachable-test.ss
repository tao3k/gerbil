;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Detachable wrappers preserve ownership of their underlying I/O
(import :std/test
        :std/error
        :std/interface
        :std/iter
        ./interface
        ./bio/api
        (only-in ./bio/buffer buffer-detach!)
        ./detachable)
(export detachable-test)

(def detachable-test
  (test-suite "detachable I/O"
    (test-case "closing or detaching a reader leaves its source open"
      (for (detach! [Reader-close buffer-detach!])
        (using ((source (open-buffered-reader #u8(1 2)) : BufferedReader)
                (reader (open-detachable-reader source) : Reader))
          (let (bytes (make-u8vector 1))
            (check (reader.read bytes 0 1 1) => 1)
            (check bytes => #u8(1))
            (detach! reader)
            (check-exception (reader.read bytes) Closed?)
            (reader.close)
            (buffer-detach! reader)
            (check (source.read-u8) => 2))
          (source.close))))
    (test-case "closing or detaching a writer leaves its sink open"
      (for (detach! [Writer-close buffer-detach!])
        (using ((sink (open-buffered-writer #f) : BufferedWriter)
                (writer (open-detachable-writer sink) : Writer))
          (check (writer.write #u8(1 2)) => 2)
          (detach! writer)
          (check-exception (writer.write #u8(3)) Closed?)
          (writer.close)
          (buffer-detach! writer)
          (check (sink.write-u8 3) => 1)
          (check (get-memory-output-u8vector sink) => #u8(1 2 3))
          (sink.close))))))
