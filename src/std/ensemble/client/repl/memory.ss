;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote heap snapshots and an independently stoppable client observer
(import :std/actor
        :std/error
        :std/sync/threads
        :std/debug/memleak
        :std/ensemble/svc/sys/repl/interface
        :std/ensemble/svc/sys/repl/code)
(export repl-memory-usage
        repl-heap-summary
        repl-watch-heap-thread)

(def (repl-memory-usage (session : ReplSession))
  => :list
  (using (result (session.eval '(std/debug/heap#memory-usage) mode: 'object debug: #f) : EvalResult)
    (when result.error (raise-io-error repl-memory-usage result.error))
    (car (repl-result-values result))))

;; The summary contains only counters; serde handles its struct and hash tables.
(def (repl-heap-summary (session : ReplSession))
  => HeapSummary
  (using (result
          (session.eval
           '(std/debug/memleak#heap-summary)
           mode: 'object debug: #f)
          : EvalResult)
    (when result.error (raise-io-error repl-heap-summary result.error))
    (: (car (repl-result-values result)) HeapSummary)))

(def proto:heap-observer "/ensemble/client/repl/heap")
(defstruct !HeapSample
  ((summary :? HeapSummary)
   (error   : :t)))

;; Sampling owns a separate session. The controller stays responsive to actor
;; control while a sample runs; shutdown joins this finite worker after replying.
(def (repl-heap-sample-thread (owner : Peer)
                             (repl : Repl)
                             (check-version? : :boolean))
  => :void
  (register-actor!)
  (let ((summary #f) (failure #f))
    (try
     (using (session (repl.open check-version: check-version?) : ReplSession)
       (unwind-protect!
         (set! summary (repl-heap-summary session))
         (session.close)))
     (catch (e) (set! failure e)))
    (-> owner (!HeapSample summary failure) proto:heap-observer)))

(def (repl-watch-heap-thread (repl : Repl)
                            (period : :real)
                            (output : :port)
                            (check-version? : :boolean))
  => :void
  (register-actor!)
  (let ((worker #f) (previous #f) (sample? #t))
    (try
     (let/cc done
       (while #t
         (when sample?
           (set! sample? #f)
           (set! worker (spawn/name 'repl-heap-sample repl-heap-sample-thread
                                   (actor-local-peer) repl check-version?)))
         (let (result
               (try
                (<- timeout: (and (not worker) period)
                    protocol: proto:heap-observer
                    ((!HeapSample) @message)
                    protocol: proto:/actor/control
                    ,(@ping)
                    ,(@shutdown (done (void)))
                    protocol: _
                    (_ (-->? (!Error "unexpected heap observer message"))))
                (catch (e) (if (Timeout? e) #f (raise e)))))
           (match result
             ((!HeapSample summary failure)
              (thread-join!/error worker)
              (set! worker #f)
              (when failure (raise failure))
              (dump-heap-summary! (if previous (heap-summary-delta previous summary) summary) output)
              (force-output output)
              (set! previous summary))
             (#f (set! sample? #t))
             (else (void))))))
     (catch (e)
       (display (string-append "heap observer failed: " (exception->string e) "\n") output)
       (force-output output))
     (finally
      (when worker (thread-join!/error worker))))))
