;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Tests for :std/actor/nursery (SRFI-226 Actor Context Marks, Structured
;;; ActorNursery, Direct Zero-Hop Local/Remote RPC, and SMP Adaptive Mailbox).

(import :std/test
        :std/error
        :std/control
        :std/interface
        :std/iter
        :std/sync/atomic
        :std/sync/completion
        :std/sync/threads
        ./api)
(export nursery-test)

(def proto:/echo "/test/nursery/echo/v0")
(def proto:/rpc  "/test/nursery/rpc/v0")
(def proto:/raw  "/test/nursery/raw/v0")

(defstruct LoopbackActorHost
  ((target : LocalActor))
  final: #t)

(implement ActorHost LoopbackActorHost
  (name (lambda (self) "loopback"))
  (register! (lambda (self . names) (Handle "loopback" (actor-local-name))))
  (lookup (lambda (self name) self.target))
  (actors (lambda (self) [self.target]))
  (send! (lambda (self (e : Envelope))
           ;; Forward Handle destination to the local target actor, preserving source/continue.
           (send-message!
            (Envelope source: e.source
                      dest: self.target
                      message: e.message
                      protocol: e.protocol
                      continue: e.continue
                      expire: e.expire
                      auth: e.auth)))))

(def nursery-test
  (test-suite "test :std/actor/nursery"

    (test-case "SRFI-226 actor-context nesting, shadowing, and O(1) tail recursion"
      (check (current-actor-context) => #f)
      (check (actor-context-ref 'trace-id 'missing) => 'missing)
      (with-actor-context '((trace-id . "t-1") (tenant . "alpha"))
        (lambda ()
          (check (actor-context-ref 'trace-id) => "t-1")
          (check (actor-context-ref 'tenant) => "alpha")
          (with-actor-context '((trace-id . "t-2") (span . 42))
            (lambda ()
              (check (actor-context-ref 'trace-id) => "t-2")
              (check (actor-context-ref 'tenant) => "alpha")
              (check (actor-context-ref 'span) => 42)))
          (check (actor-context-ref 'trace-id) => "t-1")
          (check (actor-context-ref 'span 'none) => 'none)))
      (check (current-actor-context) => #f)
      ;; Verify O(1) tail-frame mark replacement over 20,000 tail recursions.
      (let tail-loop ((n 20000))
        (if (fx= n 0)
          (let ((marks (continuation-mark-set->list (current-continuation-marks) actor-context-key)))
            (check (length marks) => 1)
            (check (actor-context-ref 'step) => 1))
          (call-with-continuation-mark actor-context-key (list (cons 'step n))
            (lambda () (tail-loop (fx- n 1)))))))

    (test-case "SRFI-226 actor-context propagates into nursery children with sibling isolation"
      (let ((observed-a (make-completion 'obs-a))
            (observed-b (make-completion 'obs-b)))
        (with-actor-context '((trace-id . "root-trace") (role . "parent"))
          (lambda ()
            (with-actor-nursery
             (lambda (an)
               (nursery-spawn-actor/name an 'child-a
                 (lambda ()
                   (with-actor-context '((role . "child-a"))
                     (lambda ()
                       (completion-post! observed-a
                                         (list (actor-context-ref 'trace-id)
                                               (actor-context-ref 'role)))))))
               (nursery-spawn-actor/name an 'child-b
                 (lambda ()
                   (completion-post! observed-b
                                     (list (actor-context-ref 'trace-id)
                                           (actor-context-ref 'role)))))))))
        (check (completion-wait! observed-a) => '("root-trace" "child-a"))
        (check (completion-wait! observed-b) => '("root-trace" "parent"))))

    (test-case "with-actor-nursery waits for all actors, propagates return value, and rejects post-close spawns"
      (let ((counter (make-atomic-fxbox 0))
            (escaped-nursery #f))
        (let ((res
               (with-actor-nursery
                (lambda (an)
                  (set! escaped-nursery an)
                  (check (actor-nursery? an) => #t)
                  (for (_ (in-range 16))
                    (nursery-spawn-actor an
                      (lambda ()
                        (atomic-fxbox+/fetch! counter 1 'relaxed))))
                  'nursery-ok))))
          (check res => 'nursery-ok)
          (check (atomic-fxbox-ref counter 'acquire) => 16)
          (check-exception
           (nursery-spawn-actor escaped-nursery (lambda () 'late))
           ContextError?))))

    (test-case "with-actor-nursery cancels sibling actors deterministically on first error and explicit cancel"
      (let* ((parent-tg (current-thread-group))
             (before-tgs (length (thread-group->thread-group-list parent-tg)))
             (sleeper-ref #f))
        (check-exception
         (with-actor-nursery
          (lambda (an)
            (set! sleeper-ref
              (nursery-spawn-actor/name an 'long-sleeper
                (lambda () (thread-sleep! 30))))
            (nursery-spawn-actor/name an 'faulter
              (lambda () (error "actor-boom")))))
         Error?)
        (check (thread-dead? (LocalActor-thread sleeper-ref)) => #t)
        (check (length (thread-group->thread-group-list parent-tg)) => before-tgs))
      ;; Explicit cancellation reaps siblings without raising.
      (let ((sleeper-ref #f))
        (let ((res
               (with-actor-nursery
                (lambda (an)
                  (set! sleeper-ref
                    (nursery-spawn-actor/name an 'cancel-target
                      (lambda () (thread-sleep! 30))))
                  (actor-nursery-cancel! an)
                  (check (actor-nursery-cancelled? an) => #t)
                  'cancelled-cleanly))))
          (check res => 'cancelled-cleanly)
          (check (thread-dead? (LocalActor-thread sleeper-ref)) => #t))))

    (test-case "direct zero-hop actor-call, nested actor-call, and actor-call-async fan-out"
      (with-actor-nursery
       (lambda (an)
         (def leaf
           (nursery-spawn-actor/name an 'leaf-srv
             (lambda ()
               (let serve ()
                 (<- protocol: proto:/echo
                     ('stop (void))
                     (val (--> (fx* val 2)) (serve)))))))
         (def proxy
           (nursery-spawn-actor/name an 'proxy-srv
             (lambda ()
               (let serve ()
                 (<- protocol: proto:/rpc
                     ('stop (void))
                     (val
                      ;; Nested actor-call inside an actor verifies direct-compl borrow safety.
                      (let ((doubled (actor-call leaf val proto:/echo timeout: 5)))
                        (--> (fx+ doubled 1))
                        (serve))))))))
         ;; Sequential direct calls reuse ActorState.direct-compl across generations.
         (for (i (in-range 100))
           (check (actor-call proxy i proto:/rpc timeout: 5) => (fx+ (fx* i 2) 1)))
         ;; Async fan-out of 64 concurrent calls.
         (let ((compls
                (for/collect (i (in-range 64))
                  (actor-call-async leaf i proto:/echo timeout: 5))))
           (for (i (in-range 64))
             (check (completion-wait-timeout! (list-ref compls i) 5 'timeout)
                    => (fx* i 2))))
         (-> proxy 'stop proto:/rpc)
         (-> leaf 'stop proto:/echo))))

    (test-case "actor-call timeout and duplicate DirectReplyPeer reply are ABA-free"
      (with-actor-nursery
       (lambda (an)
         (def saved-env #f)
         (def srv
           (nursery-spawn-actor/name an 'aba-srv
             (lambda ()
               (let serve ()
                 (<- protocol: proto:/rpc
                     ('slow
                      (thread-sleep! 0.15)
                      (--> 'late-reply)
                      (serve))
                     ('first
                      (set! saved-env @envelope)
                      (--> 'reply-1)
                      (serve))
                     ('second
                      ;; Re-send stale reply to first RPC's DirectReplyPeer before replying to second.
                      (send-reply! 'stale-dup-1 saved-env)
                      (--> 'reply-2)
                      (serve))
                     ('stop (void)))))))
         ;; 1. Timeout abandons completion so late reply drops harmlessly.
         (check-exception
          (actor-call srv 'slow proto:/rpc timeout: 0.02)
          Timeout?)
         (thread-sleep! 0.2)
         ;; 2. Duplicate reply on reused completion cannot hijack the next generation.
         (check (actor-call srv 'first proto:/rpc timeout: 5) => 'reply-1)
         (check (actor-call srv 'second proto:/rpc timeout: 5) => 'reply-2)
         ;; 3. Already-expired calls fail immediately without hanging.
         (check-exception
          (actor-call srv 'first proto:/rpc timeout: 0)
          Timeout?)
         (let ((expired-c (actor-call-async srv 'first proto:/rpc timeout: 0)))
           (check-exception (completion-wait! expired-c) Timeout?))
         (-> srv 'stop proto:/rpc))))

    (test-case "actor-call and actor-call-async fall back cleanly for remote Handle peers"
      (with-actor-nursery
       (lambda (an)
         (def srv
           (nursery-spawn-actor/name an 'remote-echo
             (lambda ()
               (let serve ()
                 (<- protocol: proto:/echo
                     ('stop (void))
                     (msg (--> (cons 'remote msg)) (serve)))))))
         (def host (LoopbackActorHost srv))
         (def handle (Handle "loopback" "remote-echo"))
         (parameterize ((current-actor-host host))
           (with-actor-context '((trace-id . "remote-ctx"))
             (lambda ()
               (check (actor-call handle 'hello proto:/echo timeout: 5)
                      => '(remote . hello))
               (let ((c (actor-call-async handle 'world proto:/echo timeout: 5)))
                 (check (completion-wait-timeout! c 5 'timeout)
                        => '(remote . world))))))
         (-> srv 'stop proto:/echo))))

    (test-case "SMP adaptive inbox-seq spin coexists cleanly with raw thread-send and multi-producer fan-in"
      (with-actor-nursery
       (lambda (an)
         (def nproducers 8)
         (def msgs-per-producer 100)
         (def total (fx* nproducers msgs-per-producer))
         (def done (make-completion 'fanin-done))
         (def sink
           (nursery-spawn-actor/name an 'fanin-sink
             (lambda ()
               (let lp ((remaining total) (sum 0))
                 (if (fx= remaining 0)
                   (let ((raw-msg (<< timeout: 5 (m m))))
                     (completion-post! done (cons sum raw-msg)))
                   (<- protocol: proto:/echo
                       (v (lp (fx- remaining 1) (fx+ sum v)))))))))
         (for (p (in-range nproducers))
           (nursery-spawn-actor an
             (lambda ()
               (for (i (in-range msgs-per-producer))
                 (-> sink 1 proto:/echo)))))
         ;; Wait slightly then deliver a raw Gambit thread-send (bypassing send-message!/inbox-seq).
         (thread-sleep! 0.01)
         (thread-send (LocalActor-thread sink) 'raw-wakeup-ok)
         (check (completion-wait-timeout! done 10 'timeout)
                => (cons total 'raw-wakeup-ok)))))

    (test-case "concurrent ActorNursery chaos and async thread-intr teardown leave zero leaked thread-groups"
      (let* ((parent-tg (make-thread-group 'actor-nursery-chaos))
             (nworkers 12)
             (nvictims 4)
             (done (make-atomic-fxbox 0)))
        (let ((workers
               (for/collect (wid (in-range nworkers))
                 (let ((id wid))
                   (thread-start!
                    (make-thread
                     (lambda ()
                       (for (r (in-range 6))
                         (let ((mode (fxmodulo (fx+ id r) 3)))
                           (cond
                            ((fx= mode 0)
                             (let ((acc (make-atomic-fxbox 0)))
                               (with-actor-nursery
                                (lambda (an)
                                  (for (_ (in-range 4))
                                    (nursery-spawn-actor an
                                      (lambda () (atomic-fxbox+/fetch! acc 1 'relaxed))))))
                               (check (atomic-fxbox-ref acc 'acquire) => 4)))
                            ((fx= mode 1)
                             (check-exception
                              (with-actor-nursery
                               (lambda (an)
                                 (nursery-spawn-actor an (lambda () (thread-sleep! 1.0)))
                                 (nursery-spawn-actor an (lambda () (error "chaos-boom")))))
                              Error?))
                            (else
                             (with-actor-nursery
                              (lambda (an)
                                (nursery-spawn-actor an (lambda () (thread-sleep! 1.0)))
                                (actor-nursery-cancel! an)))))))
                       (atomic-fxbox+/fetch! done 1 'release))
                     'an-chaos
                     parent-tg)))))
              (victims
               (for/collect (_ (in-range nvictims))
                 (let ((started (make-completion 'an-v-start)))
                   (cons (thread-start!
                          (make-thread
                           (lambda ()
                             (with-catch void
                               (lambda ()
                                 (with-actor-nursery
                                  (lambda (an)
                                    (nursery-spawn-actor an
                                      (lambda ()
                                        (completion-try-post! started #t)
                                        (thread-sleep! 30)))
                                    (nursery-spawn-actor an
                                      (lambda () (thread-sleep! 30))))))))
                           'an-victim
                           parent-tg))
                         started)))))
          (for-each
            (lambda (vs)
              (completion-wait-timeout! (cdr vs) 5.0 #f)
              (with-catch void (lambda () (##thread-intr! (car vs) #t (lambda () (raise 'aborted)))))
              (with-catch void (lambda () (thread-join! (car vs) 5.0))))
            victims)
          (for-each (lambda (t) (thread-join! t 30.0)) workers)
          (check (atomic-fxbox-ref done 'acquire) => nworkers)
          (check (thread-group->thread-group-list parent-tg) => '())
          (check (filter (lambda (t) (not (thread-dead? t)))
                         (thread-group->thread-list* parent-tg))
                 => '())
          (check (thread-group? (make-thread-group 'post-chaos-probe parent-tg)) => #t))))))
