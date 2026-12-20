;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/misc/completion test

(import :std/test
        :std/sync/threads
        ./completion)
(export completion-test)

(def completion-test
  (test-suite "test :std/misc/completion"
    (test-case "test completion wait"
      (def c (make-completion))
      (def thr (spawn completion-post! c 'done))
      (check (completion-wait! c) => 'done))
    (test-case "test completion error"
      (def c (make-completion 'error-test))
      (def thr (spawn completion-error! c 'fail))
      (check-exception (completion-wait! c) (cut eq? <> 'fail)))
    (test-case "competing success and failure complete exactly once"
      (let* ((c (make-completion))
             (workers (map (lambda (i)
                             (spawn-thread
                              (lambda ()
                                (if (even? i)
                                  (completion-try-post! c 'value)
                                  (completion-try-error! c 'failure)))))
                           (iota 32)))
             (results (map thread-join!/error workers)))
        (check (length (filter identity results)) => 1)
        (check (try (completion-wait! c) (catch (e) e))
               ? (lambda (result) (and (memq result '(value failure)) #t)))
        (check (completion-try-post! c 'later) => #f)
        (check (completion-try-error! c 'later) => #f)))))
