;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Service utility failure boundaries and owned worker cleanup
(import :std/test
        :std/error
        :std/actor
        :std/sync/completion
        :std/sync/threads
        ./util)
(export util-test)

(def (request (source : Peer)
              (reply? : :boolean := #t))
  => Envelope
  (Envelope source: source dest: (LocalActor (current-thread))
            message: 'request protocol: "/test/service"
            continue: (and reply? (Continue protocol: "/test/reply"))))

(def util-test
  (test-suite "Service utilities"
    (test-case "join logs original failures and evaluates the worker once"
      (def errors [])
      (def count 0)
      (defrule (record-error message fields ...)
        (set! errors (cons [message fields ...] errors)))
      (check (join-worker! (spawn-thread (lambda () 42)) record-error "success") => (void))
      (check errors => [])
      (join-worker!
       (begin
         (set! count (fx1+ count))
         (spawn-thread (lambda () (raise 'worker-failure))))
       record-error "failed" worker: 'test)
      (check count => 1)
      (check errors => [["failed" worker: 'test exception: (exception->string 'worker-failure)]]))

    (test-case "pruning retains live workers and draining joins them"
      (def errors [])
      (defrule (record-error message fields ...)
        (set! errors (cons [message fields ...] errors)))
      (def entered (make-completion))
      (def release (make-completion))
      (def dead (spawn-thread (lambda () (raise 'worker-failure))))
      (def live (spawn-thread
                 (lambda ()
                   (completion-post! entered (void))
                   (completion-wait! release))))
      (unwind-protect
        (begin
          (check-exception (thread-join!/error dead) (lambda (e) (eq? e 'worker-failure)))
          (completion-wait! entered)
          (let (workers [dead live])
            (prune-workers! workers record-error "pruned")
            (check workers => [live])
            (check (length errors) => 1)
            (completion-post! release (void))
            (join-workers! workers record-error "drained")
            (check (thread-dead? live) => #t)
            (prune-workers! workers record-error "pruned")
            (check workers => [])
            (check (length errors) => 1)))
        (unless (completion-ready? release)
          (completion-post! release (void)))
        (thread-join!/error live)))

    (test-case "operation results and errors each produce one actor reply"
      (def peer (LocalActor (current-thread)))
      (def count 0)
      (def caught #f)
      (thread-join!/error
       (spawn/name 'service-reply-test
         (lambda ()
           (with-service-reply (request peer)
             (e (set! caught e))
             (set! count (fx1+ count))
             'result))))
      (using (reply (thread-receive 2 #f) : Envelope)
        (check reply.message => (!OK 'result)))
      (check count => 1)
      (check caught => #f)
      (thread-join!/error
       (spawn/name 'service-error-test
         (lambda ()
           (with-service-reply (request peer)
             (e (set! caught e))
             (raise 'operation-failure)))))
      (using (reply (thread-receive 2 #f) : Envelope)
        (check reply.message => (!Error (exception->string 'operation-failure))))
      (check caught => 'operation-failure)
      (check (thread-mailbox-next 0 'empty) => 'empty))

    (test-case "reply failure escapes without running the operation error handler"
      (def count 0)
      (def errors 0)
      (check-exception
       (with-service-reply (request (LocalActor (current-thread)) #f)
         (e (set! errors (fx1+ errors)))
         (set! count (fx1+ count))
         'result)
       ContractViolation?)
      (check count => 1)
      (check errors => 0))

    (test-case "startup errors post readiness once and preserve cleanup and failure"
      (def ready (make-completion))
      (def errors [])
      (def cleaned? #f)
      (defrule (record-error message fields ...)
        (set! errors (cons [message fields ...] errors)))
      (check-exception
       (with-service-error ready record-error "startup"
         (unwind-protect! (raise 'startup-failure) (set! cleaned? #t)))
       (lambda (e) (eq? e 'startup-failure)))
      (check cleaned? => #t)
      (check (completion-ready? ready) => #t)
      (when (completion-ready? ready)
        (check-exception (completion-wait! ready) (lambda (e) (eq? e 'startup-failure))))
      (let (running (make-completion))
        (completion-post! running 'ready)
        (check-exception
         (with-service-error running record-error "running" (raise 'runtime-failure))
         (lambda (e) (eq? e 'runtime-failure)))
        (check (completion-wait! running) => 'ready))
      (check errors => [["running" exception: (exception->string 'runtime-failure)]
                       ["startup" exception: (exception->string 'startup-failure)]]))

    (test-case "request source host preserves remote identity and resolves local peers"
      (check (request-source-host (request (Handle "remote" "actor")) "local") => "remote")
      (check (request-source-host (request (Handle "" "actor")) "local") => "local")
      (check (request-source-host (request (LocalActor (current-thread))) "local") => "local"))))
