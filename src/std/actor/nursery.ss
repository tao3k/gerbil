;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Structured Actor Concurrency, SRFI-226 Actor Context Marks, and
;;; Direct Zero-Hop Local/Remote Actor RPC on Unified Native Gambit Threads.
;;;
;;; Converges :std/actor onto Gambit production's native N:M scheduler:
;;;   - Control plane: native SRFI-226 O(1) tail-preserving continuation marks
;;;     (`:std/control/marks`) for structured actor context propagation (`with-actor-context`,
;;;     `current-actor-context`, `actor-context-ref`), automatically inherited
;;;     across `nursery-spawn-actor` boundaries.
;;;   - Structured lifecycle: `with-actor-nursery` built on native Gambit
;;;     `actor-thread` + `thread-group` + SRFI-230 `:std/sync/atomic` +
;;;     kernel-native `:std/sync/mutex-guard` (zero orphaned actors, zero
;;;     leaked child thread-groups, deterministic first-error cancellation).
;;;   - Data plane: direct zero-hop `actor-call` / `actor-call-async` via
;;;     `DirectReplyPeer` + generation-guarded single-CAS ABA-free `Completion`
;;;     for `LocalActor` peers, with transparent `->>` fallback for remote
;;;     ensemble `Handle` / `ActorGroup` peers.

(import :std/error
        :std/control/marks
        :std/time/time
        :std/time/precise
        :std/sync/atomic
        :std/sync/completion
        :std/sync/mutex-guard
        :std/sync/threads
        :gerbil/runtime/thread
        ./message
        ./host
        ./state
        ./interaction)
(export
  ;; Structured Actor Nursery
  ActorNursery
  ActorNursery-tgroup
  actor-nursery?
  with-actor-nursery
  nursery-spawn-actor
  nursery-spawn-actor/name
  actor-nursery-cancel!
  actor-nursery-cancelled?

  ;; SRFI-226 Continuation-Mark Actor Context
  actor-context-key
  with-actor-context
  actor-context-ref
  current-actor-context

  ;; Direct Zero-Hop Local/Remote Actor RPC
  actor-call
  actor-call-async)

;;;============================================================================
;;; 1. SRFI-226 Actor Context Marks (Native O(1) Tail-Preserving Marks)

(def actor-context-key (make-continuation-mark-key 'gerbil-actor-context))

(def (current-actor-context)
  ;; Pass `#f` mark-set to hit Gambit SRFI-226's zero-freeze, zero-alloc L1 `mark-slots` scan.
  (continuation-mark-set-first #f actor-context-key #f))

(def (actor-context-ref (key : :t) (default : :t := #f))
  (let ((ctx (current-actor-context)))
    (if (and ctx (pair? ctx))
      (let ((entry (assq key ctx)))
        (if entry (cdr entry) default))
      default)))

(def {R} (with-actor-context (bindings : List) (thunk : (Fn () R)))
  => (:- R)
  (let* ((parent (current-actor-context))
         (merged (if (pair? parent)
                   (append bindings parent)
                   bindings)))
    (call-with-continuation-mark actor-context-key merged thunk)))

;;;============================================================================
;;; 2. Structured Actor Nursery (Zero Orphaned Actors + Deterministic Teardown)

(def %ACTOR-NURSERY-CLOSED-BIT #x1000000)
(def %ACTOR-NURSERY-SPAWN-MASK #xffffff)
(def %ACTOR-NURSERY-NO-ERROR   '#(actor-nursery-no-error))

(defstruct ActorNursery
  ((tgroup    :- :thread-group)
   (active    :- AtomicFxBox)
   (cancelled :- AtomicFxBox)
   (sync      :- AtomicBox)
   (waiters   :- AtomicFxBox)
   (first-err :- AtomicBox)
   (spawning  :- AtomicFxBox))
  final: #t)

(defalias actor-nursery? ActorNursery?)

(def (%make-actor-nursery (tgroup :- :thread-group))
  => ActorNursery
  (ActorNursery tgroup
                (make-padded-atomic-fxbox 1)
                (make-padded-atomic-fxbox 0)
                (make-atomic-box #f)
                (make-padded-atomic-fxbox 0)
                (make-atomic-box %ACTOR-NURSERY-NO-ERROR)
                (make-padded-atomic-fxbox 0)))

(def (%actor-nursery-ensure-sync! (n :- ActorNursery))
  (let ((s (atomic-box-ref n.sync 'acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'actor-nursery)
                         (make-condition-variable 'actor-nursery)))
             (prev (atomic-box-compare-and-swap! n.sync #f cand 'acquire-release)))
        (if prev prev cand)))))

(def (%actor-nursery-wake! (n :- ActorNursery))
  => :void
  (when (fx> (atomic-fxbox-ref n.waiters 'sequentially-consistent) 0)
    (let ((s (atomic-box-ref n.sync 'acquire)))
      (when s
        (let ((mx (car s))
              (cv (cdr s)))
          (with-deferred-mutex mx
            (%cv-broadcast! cv))))))
  (void))

;; Single-CAS first-error publication: eliminates any intermediate claiming
;; state so async `thread-group-kill!` can never freeze an error publisher.
(def (%actor-nursery-has-error? (n :- ActorNursery))
  => :boolean
  (not (eq? (atomic-box-ref n.first-err 'acquire) %ACTOR-NURSERY-NO-ERROR)))

(def (%actor-nursery-record-error! (n :- ActorNursery) exc)
  => :void
  (atomic-box-compare-and-swap! n.first-err %ACTOR-NURSERY-NO-ERROR exc 'acquire-release)
  (actor-nursery-cancel! n)
  (void))

(def (actor-nursery-cancelled? (n : ActorNursery))
  => :boolean
  (not (fx= (atomic-fxbox-ref n.cancelled 'acquire) 0)))

(def (actor-nursery-cancel! (n : ActorNursery))
  => :void
  (let ((prev (atomic-fxbox-swap! n.cancelled 1 'sequentially-consistent)))
    (when (fx= prev 0)
      (%actor-nursery-wake! n)))
  (void))

(def (%actor-nursery-child-done! (n :- ActorNursery))
  => :void
  (let ((prev (atomic-fxbox-/fetch! n.active 1 'sequentially-consistent)))
    (when (fx<= prev 1)
      (%actor-nursery-wake! n)))
  (void))

;; Atomic exactly-once completion token:
;;   done-box transitions 1 (not counted) -> 0 (active incremented) -> 2 (decremented once),
;;   preventing both spawn-failure active leaks and double-decrement on async interrupts.
(def (%actor-nursery-child-done-once! (n :- ActorNursery) (done-box :- AtomicFxBox))
  => :void
  (when (fx= (atomic-fxbox-compare-and-swap! done-box 0 2 'acquire-release) 0)
    (%actor-nursery-child-done! n))
  (void))

;; Uninterruptible spawn-slot reservation paired with `entered-box[0] = #t`
;; so an async `##thread-intr!` can never leak an unmatched `spawning` count.
(def (%actor-nursery-spawn-enter! (n :- ActorNursery) (entered-box :- :vector))
  => :boolean
  (declare (not interrupts-enabled))
  (let ((spawning n.spawning))
    (let loop ((cur (atomic-fxbox-ref spawning 'acquire))) => :boolean
      (if (not (fx= (fxand cur %ACTOR-NURSERY-CLOSED-BIT) 0))
        #f
        (let ((prev (atomic-fxbox-compare-and-swap!
                     spawning cur (fx+ cur 1) 'acquire-release)))
          (if (fx= prev cur)
            (begin
              (##vector-set! entered-box 0 #t)
              #t)
            (begin
              (atomic-pause!)
              (loop prev))))))))

(def (%actor-nursery-spawn-leave! (n :- ActorNursery) (entered-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (when (##vector-ref entered-box 0)
    (##vector-set! entered-box 0 #f)
    (atomic-fxbox-/fetch! n.spawning 1 'sequentially-consistent))
  (void))

;; Uninterruptible active-count increment paired with `done-box = 0` so an
;; async `##thread-intr!` can never leak an unmatched `active` count.
(def (%actor-nursery-active-inc! (n :- ActorNursery) (done-box :- AtomicFxBox))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! n.active 1 'acquire-release)
  (atomic-fxbox-set! done-box 0 'release)
  (void))

(def (%actor-nursery-close-and-drain-spawns! (n :- ActorNursery))
  => :void
  (atomic-fxbox-ior/fetch! n.spawning %ACTOR-NURSERY-CLOSED-BIT 'sequentially-consistent)
  (let drain ((k 0))
    (unless (fx= (fxand (atomic-fxbox-ref n.spawning 'acquire) %ACTOR-NURSERY-SPAWN-MASK) 0)
      (if (fx< k 64)
        (atomic-pause!)
        (thread-yield!))
      (drain (fx+ k 1))))
  (void))

(def (%nursery-spawn-actor-impl (n : ActorNursery) name (f : :procedure) args)
  => (:- LocalActor)
  (let ((inherited-ctx (current-actor-context))
        (done-box (make-atomic-fxbox 1))
        (entered-box (##vector #f))
        (started? #f))
    ;; Parent-side spawn executes no user callbacks, so exception-only cleanup
    ;; (`with-unwind-protect!`) avoids `call-with-continuation-barrier` + `dynamic-wind`.
    (with-unwind-protect!
      (lambda ()
        (unless (%actor-nursery-spawn-enter! n entered-box)
          (raise-context-error nursery-spawn-actor/name "ActorNursery is closed" n))
        (when (actor-nursery-cancelled? n)
          (raise-context-error nursery-spawn-actor/name "ActorNursery is cancelled" n))
        (%actor-nursery-active-inc! n done-box)
        (let ((thr
               (spawn-actor
                (lambda ()
                  (with-unwind-protect
                    (lambda ()
                      (with-catch
                        (lambda (e) (%actor-nursery-record-error! n e))
                        (lambda ()
                          (cond
                           (inherited-ctx
                            (call-with-continuation-mark
                             actor-context-key inherited-ctx
                             (if (null? args) f (lambda () (apply f args)))))
                           ((null? args) (f))
                           (else (apply f args))))))
                    (lambda ()
                      (%actor-nursery-child-done-once! n done-box))))
                '()
                name
                n.tgroup)))
          (set! started? #t)
          (LocalActor thr)))
      (lambda ()
        (unless started?
          (%actor-nursery-child-done-once! n done-box))
        (%actor-nursery-spawn-leave! n entered-box)))))

(def (nursery-spawn-actor/name (n : ActorNursery) name (f : :procedure) . args)
  => LocalActor
  (%nursery-spawn-actor-impl n name f args))

(def (nursery-spawn-actor (n : ActorNursery) (f : :procedure) . args)
  => LocalActor
  (%nursery-spawn-actor-impl n 'nursery-actor f args))

(def (%actor-nursery-spin-iters)
  => :fixnum
  (cond-expand
    (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 32 0))
    (else 0)))

(def {R} (with-actor-nursery (proc : (Fn (ActorNursery) R))
                             name: (name : :t := 'actor-nursery))
  => (:- R)
  (let* ((parent-tg (current-thread-group))
         (tg (make-thread-group name parent-tg))
         (body-ok? #f)
         (body-val (void))
         (body-err #f)
         (has-body-err? #f))
    (using (n (%make-actor-nursery tg) :- ActorNursery)
      ;; Single-site unwind-protect guarantees close-and-drain, thread-group-kill!,
      ;; and parent tgroup detachment each run cleanly on every exit path.
      (unwind-protect
        (begin
          (with-catch
            (lambda (e)
              (set! has-body-err? #t)
              (set! body-err e)
              (actor-nursery-cancel! n))
            (lambda ()
              (set! body-val (proc n))
              (set! body-ok? #t)))
          ;; Close further spawns and release parent scope token.
          (%actor-nursery-close-and-drain-spawns! n)
          (let ((prev (atomic-fxbox-/fetch! n.active 1 'sequentially-consistent)))
            (when (and (fx> prev 1)
                       (not (actor-nursery-cancelled? n))
                       (not (%actor-nursery-has-error? n)))
              (let spin ((k (%actor-nursery-spin-iters)))
                (cond
                 ((or (actor-nursery-cancelled? n)
                      (%actor-nursery-has-error? n)
                      (fx<= (atomic-fxbox-ref n.active 'acquire) 0))
                  (void))
                 ((fx> k 0)
                  (atomic-pause!)
                  (spin (fx- k 1)))
                 (else
                  (let* ((s (%actor-nursery-ensure-sync! n))
                         (mx (car s))
                         (cv (cdr s)))
                    (atomic-fxbox+/fetch! n.waiters 1 'sequentially-consistent)
                    (unwind-protect
                      (with-owned-mutex-wait mx
                        (let loop ()
                          (unless (or (actor-nursery-cancelled? n)
                                      (%actor-nursery-has-error? n)
                                      (fx<= (atomic-fxbox-ref n.active 'acquire) 0))
                            (%cv-wait-relock! mx cv)
                            (loop))))
                      (atomic-fxbox-/fetch! n.waiters 1 'relaxed)))))))))
        (unwind-protect
          (begin
            (%actor-nursery-close-and-drain-spawns! n)
            (when (or (not body-ok?)
                      (actor-nursery-cancelled? n)
                      (fx> (atomic-fxbox-ref n.active 'acquire) 0))
              (actor-nursery-cancel! n)
              (thread-group-kill! tg)))
          (%tgroup-detach-from-parent! tg parent-tg)))
      (let ((first-err (atomic-box-ref n.first-err 'acquire)))
        (cond
         (has-body-err? (raise body-err))
         ((not (eq? first-err %ACTOR-NURSERY-NO-ERROR))
          (raise first-err))
         (else body-val))))))

;;;============================================================================
;;; 3. Direct Zero-Hop Local/Remote Actor RPC

(def %actor-call-timeout '#(actor-call-timeout))

;; Static zero-allocation delivery trampoline for DirectReplyPeer.
(def (%direct-deliver! (target : :t) (msg : :t) (gen : :fixnum))
  => :boolean
  (completion-try-post-gen! (:- target Completion) msg gen))

(def (%fl->fixnum-ceiling (fl :- :flonum))
  (if (and (##fl> fl -1e15) (##fl< fl 1e15))
    (##flonum->fixnum (##flceiling fl))
    (exact (ceiling fl))))

(def (%compute-deadline-and-expire (now :- :flonum) (timeo : :real) (expire :? :integer))
  (let* ((deadline
          (:- (cond
               (expire (exact->inexact expire))
               ((##flonum? timeo) (##fl+ now timeo))
               ((##fixnum? timeo) (##fl+ now (##fixnum->flonum timeo)))
               (else (let ((d (+ now timeo)))
                       (if (##flonum? d) d (exact->inexact d)))))
              :flonum))
         (exp
          (or expire (%fl->fixnum-ceiling deadline))))
    (values deadline exp)))

(def (actor-call (dest : Peer)
                 msg
                 (protocol : :string)
                 timeout: (timeo : :real := default-reply-timeout)
                 expire: (expire :? :integer := #f))
  (if (LocalActor? dest)
    (let ((now (##current-time-point)))
      (let-values (((deadline exp) (%compute-deadline-and-expire now timeo expire)))
        (when (or (##fl<= deadline now)
                  (if (##fixnum? exp)
                    (##fl<= (##fixnum->flonum exp) now)
                    (<= exp now)))
          (raise-timeout actor-call "actor call already expired" dest protocol deadline))
        (using (st (actor-local-state) :- ActorState)
          (let* ((cached st.direct-compl)
                 (compl (if cached
                          (begin
                            ;; Borrow out of ActorState so nested calls & timeouts never alias.
                            (set! st.direct-compl #f)
                            (:- cached Completion))
                          (:- (make-completion 'actor-call) Completion)))
                 (gen (completion-generation compl))
                 ;; Reuse immutable `Continue` (auth=#f) when protocol matches last call.
                 (cont (if (and st.last-continue (eq? st.last-proto protocol))
                         (:- st.last-continue Continue)
                         (let ((c (%make-continue protocol)))
                           (set! st.last-proto protocol)
                           (set! st.last-continue c)
                           c)))
                 (reply-peer (DirectReplyPeer %direct-deliver! compl protocol gen))
                 (env (%make-envelope reply-peer dest msg protocol cont exp #f))
                 (completed? #f)
                 (E (current-exception-handler)))
            ;; `actor-call` runs no user callbacks and already detached `st.direct-compl`;
            ;; lightweight exception handler abandons `compl` on interrupt/error without
            ;; `call-with-continuation-barrier` or `dynamic-wind` continuation capture.
            (##with-exception-handler
             (lambda (e)
               (##with-exception-handler E
                 (lambda ()
                   (unless completed?
                     (set! completed? #t)
                     (completion-try-abandon! compl gen))
                   (E e))))
             (lambda ()
               (let ((thr (LocalActor-thread (:- dest LocalActor))))
                 (thread-send thr env)
                 (%notify-local-inbox! thr))
               (let ((res (completion-wait-deadline! compl deadline %actor-call-timeout)))
                 (if (eq? res %actor-call-timeout)
                   (begin
                     ;; Mark ABANDONED and leave detached so late replies drop safely.
                     (set! completed? #t)
                     (completion-try-abandon! compl gen)
                     (raise-timeout actor-call "actor call timeout" dest protocol deadline))
                   (begin
                     ;; Advance generation atomically before returning to cache (ABA-free).
                     (completion-fast-reset! compl)
                     (set! st.direct-compl compl)
                     (set! completed? #t)
                     res)))))))))
    ;; Remote ensemble Handle / ActorGroup: delegate transparently to standard ->>.
    (->> dest msg protocol timeout: timeo expire: expire)))

(def (actor-call-async (dest : Peer)
                       msg
                       (protocol : :string)
                       timeout: (timeo : :real := default-reply-timeout)
                       expire: (expire :? :integer := #f))
  => Completion
  (let ((now (##current-time-point)))
    (let-values (((deadline exp) (%compute-deadline-and-expire now timeo expire)))
      (let ((compl (:- (make-completion 'actor-call-async) Completion)))
        (cond
         ((or (##fl<= deadline now)
              (if (##fixnum? exp)
                (##fl<= (##fixnum->flonum exp) now)
                (<= exp now)))
          (completion-try-error!
           compl
           (Timeout "actor call already expired"
                    where: 'actor-call-async
                    irritants: [dest protocol deadline]))
          compl)
         ((LocalActor? dest)
          (let* ((gen (completion-generation compl))
                 (reply-peer (DirectReplyPeer %direct-deliver! compl protocol gen))
                 (env (%make-envelope reply-peer dest msg protocol (%make-continue protocol) exp #f))
                 (thr (LocalActor-thread (:- dest LocalActor))))
            (thread-send thr env)
            (%notify-local-inbox! thr)
            compl))
         (else
          ;; Remote ensemble Handle / ActorGroup: async actor thread preserving
          ;; current-actor-host and SRFI-226 actor-context continuation marks.
          (let ((host (current-actor-host))
                (ctx (current-actor-context)))
            (spawn/name 'actor-call-async
              (lambda ()
                (parameterize ((current-actor-host host))
                  (let ((run (lambda ()
                               (with-catch
                                 (lambda (e) (completion-try-error! compl e))
                                 (lambda ()
                                   (let ((res (->> dest msg protocol timeout: timeo expire: expire)))
                                     (completion-try-post! compl res)))))))
                    (if ctx
                      (call-with-continuation-mark actor-context-key ctx run)
                      (run))))))
            compl)))))))
