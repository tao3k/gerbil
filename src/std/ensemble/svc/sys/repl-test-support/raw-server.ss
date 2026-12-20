;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Compile as an executable to verify the service needs no Gerbil interpreter
(import :std/actor
        :std/sync/completion
        :std/sync/threads
        :std/ensemble/svc/sys/repl/interface
        :std/ensemble/svc/sys/repl/proto
        :std/ensemble/svc/sys/repl/code
        :std/ensemble/svc/sys/repl/console
        :std/ensemble/svc/sys/repl/eval)
(export main)

(def (main)
  (when (__current-expander) (error "unexpected Gerbil interpreter"))
  (when (assoc "gerbil/expander" (list-modules)) (error "expander was linked into server"))
  (thread-join!/error
   (spawn/name 'raw-server-check
     (lambda ()
       (using ((io (new-console #t 1024) : console)
               (worker (evaluation) : evaluation))
         (unwind-protect
           (begin
             (completion-post! io.ready (void))
             (set! worker.thread
               (spawn/name 'raw-evaluation repl-eval-thread worker (actor-local-peer) io
                 (!Eval code: (encode-repl-code '(+ 20 22)) mode: 'object debug: #f arguments: [])))
             (<- protocol: proto:repl/local timeout: 10
                 ((!Evaluated result final reply)
                  (unless (and final (equal? (repl-result-values result) [42]))
                    (error "incorrect raw evaluation result" result)))))
           (console-close! io)
           (stop-evaluation! worker))))))
  (displayln "raw-server: OK"))
