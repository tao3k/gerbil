;;; -*- Gerbil -*-
;;; © vyzo
;;; actor interaction primitives
(import :std/error
        :std/stxparam
        :std/sync/atomic
        :std/time/time
        :std/time/precise
        ./message
        ./host
        ./state)
(export #t)

;; default reply timeout in seconds
(def default-reply-timeout 5)

;; Notify target actor's 128B-padded atomic `inbox-seq` after queueing a
;; local mailbox message iff the target is actively spinning in
;; `%mailbox-spin-wait!` (`inbox-waiters > 0`). Under N:1 fan-in when the
;; server is busy (`inbox-waiters == 0`), senders perform a single MESI-Shared
;; acquire load with zero atomic RMW cache-line bouncing.
(def (%notify-local-inbox! (thread :- :thread))
  => :void
  (when (actor-thread? thread)
    (let ((st (actor-thread-state-acquire thread)))
      (when (ActorState? st)
        (using (st :- ActorState)
          (when (fx> (atomic-fxbox-ref st.inbox-waiters 'acquire) 0)
            (atomic-fxbox+/fetch! st.inbox-seq 1 'release))))))
  (void))

;; send a message envelope
(def (send-message! (e : Envelope))
  => :void
  (unless (envelope-expired? e)
    (cond
     ((DirectReplyPeer? e.dest)
      (using (dest e.dest : DirectReplyPeer)
        (dest.deliver dest.target e.message dest.gen)
        (void)))
     ((LocalActor? e.dest)
      (using (dest e.dest : LocalActor)
        (thread-send dest.thread e)
        (%notify-local-inbox! dest.thread)))
     ((or (Handle? e.dest) (ActorGroup? e.dest))
      (let (host (actor-local-host))
        (host.send! e)))
     (else
      (raise-bad-argument send-message! "invalid peer" e.dest)))))

;; send a reply to a message
(def (send-reply! (msg                :  :t)
                  (in-reply           :  Envelope)
                  continue: (continue :? Continue := #f))
  => :void
  (cond
   (in-reply.continue
    => (lambda ((reply :- Continue))
         (let (dest in-reply.source)
           (if (and (DirectReplyPeer? dest) (not continue))
             (unless (envelope-expired? in-reply)
               (using (dest :- DirectReplyPeer)
                 (dest.deliver dest.target msg dest.gen)
                 (void)))
             (send-message!
              (%make-envelope (actor-local-peer)
                              dest
                              msg
                              reply.protocol
                              continue
                              in-reply.expire
                              ;; This is a hint for the sending Host, not the request's
                              ;; opposite-direction proof, nonce or signature.
                              (and reply.auth (Auth auth: reply.auth))))))))
   (else
    (raise-bad-argument send-reply! "reply not expected" in-reply))))

;; sends a message wrapped in an envelope.
;; dest is a Peer; wrap a thread in LocalActor for direct delivery
;; msg is the message in the envelope
;; proto is the protocol for the interaction
(def (-> (dest     : Peer)
         (msg      : :t)
         (protocol : :string))
  => :void
  (send-message!
   (%make-envelope (actor-local-peer) dest msg protocol)))

;; sends a message with a reply continuation
;; and returns the message in the reply envelope
;; the timeout specifies how long to wait in seconds, superseded
;; by an expiry as an absolute time point in unix seconds
(def (->> (dest     : Peer)
          (msg      : :t)
          (protocol : :string)
          timeout: (timeo : :real := default-reply-timeout)
          expire:  (expire :? :integer := #f))
  => :t
  (Envelope-message
   (->>> dest msg protocol
         timeout: timeo
         expire: expire)))

;; sends a message with a reply continuation
;; and returns the envelope of the reply
;; this is the generalized form of ->> that can be used for
;; threaded interactions that consist of multiple messages
(def (->>> (dest           :  Peer)
           (msg            :  :t)
           (protocol       :  :string)
           timeout: (timeo :  :real := default-reply-timeout)
           expire: (expire :? :integer := #f))
  => Envelope
  (let* ((reply-protocol (actor-next-interaction-protocol!))
         (deadline (or expire (+ (##current-time-point) timeo)))
         (expire (exact (ceiling deadline))))
    (send-message!
     (%make-envelope (actor-local-peer)
                     dest
                     msg
                     protocol
                     (%make-continue reply-protocol)
                     expire))
    (<- protocol: reply-protocol
        timeout: (seconds->time deadline)
        (_ @envelope))))

;; sends a reply in a reaction context
(defrule (--> reply)
  (send-reply! reply @envelope))

;; sends a conditional reply in a reaction context, if the sender
;; expects one
(defrule (-->? reply)
  (when (Envelope-continue @envelope)
    (send-reply! reply @envelope)))

;; sends a reply with a continuation in a reaction context and reacts
;; to the continuation
(defrule (-->> reply continue ...)
  (let (reply-protocol (actor-next-interaction-protocol!))
    (send-reply! reply @envelope continue: (Continue protocol: reply-protocol))
    (let (expire (Envelope-expire @envelope))
      (<- protocol: reply-protocol
          continue ...
          timeout: (if expire (seconds->time expire) #f)))))

;; sends a message starting a reply continuation thread
(defrule (---> dest msg protocol continue ...)
  (let ($envelope (->>> dest msg protocol))
    (with ((Envelope source: $source message: $message protocol: $protocol continue: $continue) $envelope)
      (syntax-parameterize ((@@envelope (quote-syntax $envelope))
                            (@@source   (quote-syntax $source))
                            (@@message  (quote-syntax $message))
                            (@@protocol (quote-syntax $protocol))
                            (@@continue (quote-syntax $continue)))
        (match $message continue ...)))))

;; syntax parameters bound in envelope receive context
(defsyntax-parameter* @envelope @@envelope "Bad syntax; not in reaction context")
(defsyntax-parameter* @source @@source "Bad syntax; not in reaction context")
(defsyntax-parameter* @message @@message "Bad syntax; not in reaction context")
(defsyntax-parameter* @protocol @@protocol "Bad syntax; not in reaction context")
(defsyntax-parameter* @continue @@continue "Bad syntax; not in reaction context")

;; reaction macros
(def (reaction-timeout timeo)
  (cond
   ((time? timeo)
    timeo)
   ((real? timeo)
    (seconds->time (+ (##current-time-point) timeo)))
   ((not timeo)
    absent-obj)
   (else
    (raise-bad-argument reaction-timeout "bad timeout" timeo))))

(begin-syntax
  (def (generate-receive stx
                         generate-recv-e
                         raw?)
    (syntax-case stx ()
      ((_ body ...)
       (with-syntax* (((values clauses else-clause timeout bindings)
                       (parse-receive stx #'(body ...) raw?))
                      ((binding ...) bindings)
                      (loop (genident 'loop))
                      (recv-e (generate-recv-e stx clauses #'loop))
                      (receive-body
                       (cond
                        ((and (not else-clause) (not timeout))
                         #'(let loop ()
                             (let (next (%mailbox-next-blocking))
                               (recv-e next))))
                        (else-clause
                         (with-syntax (((else-body ...) else-clause))
                           #'(let loop ()
                               (let (next (mailbox-next))
                                 (if (eq? next mailbox-empty)
                                   ((lambda () (thread-mailbox-rewind) else-body ...))
                                   (recv-e next))))))
                        (else
                         (with-syntax ((timeo timeout))
                           #'(let (expiry (reaction-timeout timeo))
                               (let loop ()
                                 (let (next (%mailbox-next-timeout expiry))
                                   (if (eq? next mailbox-timeout)
                                     (begin
                                       (thread-mailbox-rewind)
                                       (raise-timeout receive "receive timeout" expiry))
                                     (recv-e next))))))))))
         ;; Evaluate protocol options once in the enclosing reaction, before
         ;; candidate envelopes install their own syntax-parameter bindings.
         #'(let* (binding ...) receive-body)))))

  (def (generate-receive-raw stx)
    (generate-receive stx generate-receive-raw-e #t))

  (def (generate-receive-envelope stx)
    (generate-receive stx generate-receive-envelope-e #f))

  (def (generate-receive-raw-e stx
                               clauses
                               loop)
    (with-syntax ((((pat body ...) ...) clauses)
                  (loop loop))
      #'(lambda (msg)
          (match msg
            (pat (thread-mailbox-extract-and-rewind) body ...) ...
            (else (loop))))))

  (def (generate-receive-envelope-e stx
                                    clauses
                                    loop)
    (with-syntax ((((proto-pattern pat body ...) ...) clauses)
                  (loop loop)
                  (receive (genident 'receive)))
      #'(lambda ($envelope)
          (let receive (($envelope $envelope))
            (if (and (Envelope? $envelope) (envelope-expired? $envelope))
              (let (next (mailbox-extract-and-next))
                (if (eq? next mailbox-empty)
                  (loop)
                  (receive next)))
              (match $envelope
                ((Envelope source: $source message: $message protocol: $protocol continue: $continue)
                 (let (envelope $envelope :- Envelope)
                   (syntax-parameterize ((@@envelope (quote-syntax envelope))
                                         (@@source   (quote-syntax $source))
                                         (@@message  (quote-syntax $message))
                                         (@@protocol (quote-syntax $protocol))
                                         (@@continue (quote-syntax $continue)))
                     (match* ($protocol $message)
                       ((proto-pattern pat)
                        (thread-mailbox-extract-and-rewind)
                        body ...) ...
                       (else (loop))))))
                (else (loop))))))))

  (def (parse-receive stx
                      body
                      raw?)
    (let lp ((rest body) (proto #f) (clauses []) (timeout #f) (bindings []))
      (syntax-case rest ()
        ((protocol: proto . rest)
         (cond
          (raw?
           (raise-syntax-error #f "protocol specification not applicable to raw reaction" stx))
          ((underscore? #'proto)
           (lp #'rest #'_ clauses timeout bindings))
          (else
           (with-syntax ((id (genident 'protocol)))
             (lp #'rest #'(equal? id) clauses timeout
                 (cons [#'id #'proto] bindings))))))
        ((timeout: timeo . rest)
         (cond
          (timeout
           (raise-syntax-error #f "Bad syntax; duplicate timeout" stx))
          (else
           (lp #'rest proto clauses #'timeo bindings))))
        (()
         (if (null? clauses)
           (raise-syntax-error #f "Bad syntax; no reaction clauses" stx)
           (values (reverse clauses) #f timeout (reverse bindings))))
        ((hd . rest)
         (syntax-case #'hd (else unquote unquote-splicing)
           ((else expr ...)
            (cond
             (timeout
              (raise-syntax-error #f "Bad syntax; cannot specify both timeout and else clause" stx))
             ((not (stx-null? #'rest))
              (raise-syntax-error #f "Bad syntax; else clause must be last" stx))
             (else
              (values (reverse clauses) #'(expr ...) #f (reverse bindings)))))
           ((unquote macro-expr)
            (syntax-case #'macro-expr ()
              ((macro . args)
               (let* ((expander (syntax-local-e #'macro))
                      (new-clause (core-apply-expander expander #'macro-expr))
                      (new-rest (cons new-clause #'rest)))
                 (lp new-rest proto clauses timeout bindings)))
              (_ (raise-syntax-error #f "Bad syntax; not a macro expression" stx #'macro-expr))))
           ((unquote-splicing macro-expr)
            (syntax-case #'macro-expr ()
              ((macro . args)
               (let* ((expander (syntax-local-e #'macro))
                      (new-clauses (core-apply-expander expander #'macro-expr))
                      (new-rest (stx-foldr cons #'rest new-clauses)))
                 (lp new-rest proto clauses timeout bindings)))
              (_ (raise-syntax-error #f "Bad syntax; not a macro expression" stx #'macro-expr))))
           ((pat body ...)
            (cond
             (proto
              (lp #'rest
                  proto
                  (cons (cons proto #'(pat body ...)) clauses)
                  timeout bindings))
             (raw?
              (lp #'rest
                  proto
                  (cons #'(pat body ...) clauses)
                  timeout bindings))
             (else
              (raise-syntax-error #f "no protocol specified for clause" stx #'hd))))))))))

;; searches and receives by matching a raw message in the current thread mailbox
(defsyntax (<< stx)
  (generate-receive-raw stx))

;; searches and receives by matching a message envelope in the current thread mailbox.
(defsyntax (<- stx)
  (generate-receive-envelope stx))

;; mailbox utilities
(def mailbox-timeout '#(timeout))
(def mailbox-empty '#(empty))
(def %mailbox-spin-iters 64)

;; On SMP (p > 1), return the current actor's ActorState (lazily initialized)
;; for lock-free adaptive inbox-seq spinning; on -:p1 or non-actor threads,
;; return #f so zero spin runs.
(def (%mailbox-self-actor-state)
  => (Maybe ActorState)
  (cond-expand
   (gerbil-smp
    (if (fx> (##current-vm-processor-count) 1)
      (let ((self (current-thread)))
        (if (actor-thread? self)
          (or (let ((st (actor-thread-state-acquire self)))
                (and (ActorState? st) (:- st ActorState)))
              (actor-local-state))
          #f))
      #f))
   (else #f)))

;; Bounded interruptible adaptive spin on per-actor atomic `inbox-seq`
;; strictly outside `mb.mutex` (STW-GC and async `##thread-intr!` safe).
;; Returns `#t` if `inbox-seq` advanced during the spin, `#f` on spin expiry.
(def (%mailbox-spin-wait! (st :- ActorState) (snap :- :fixnum))
  => :boolean
  (declare (interrupts-enabled))
  (let ((seq st.inbox-seq))
    (let lp ((i 0)) => :boolean
      (cond
       ((not (fx= (atomic-fxbox-ref seq 'acquire) snap))
        #t)
       ((fx< i %mailbox-spin-iters)
        (atomic-pause!)
        (lp (fx+ i 1)))
       (else
        #f)))))

;; Blocking mailbox next with bounded SMP adaptive spin on `inbox-seq` before
;; parking on Gambit's `thread-mailbox-next`. Plain `thread-send` always wakes
;; through the fallback `thread-mailbox-next` with zero lost wakeups.
(def (%mailbox-next-blocking)
  (let ((first (mailbox-next)))
    (if (not (eq? first mailbox-empty))
      first
      (let ((st (%mailbox-self-actor-state)))
        (if st
          (using (st :- ActorState)
            (let ((snap (atomic-fxbox-ref st.inbox-seq 'acquire)))
              (atomic-fxbox-set! st.inbox-waiters 1 'sequentially-consistent)
              ;; Re-check once after publishing `inbox-waiters=1` to close window.
              (let ((second (mailbox-next)))
                (if (not (eq? second mailbox-empty))
                  (begin
                    (atomic-fxbox-set! st.inbox-waiters 0 'relaxed)
                    second)
                  (let ((woke? (%mailbox-spin-wait! st snap)))
                    (atomic-fxbox-set! st.inbox-waiters 0 'relaxed)
                    (if woke?
                      (let ((third (mailbox-next)))
                        (if (not (eq? third mailbox-empty))
                          third
                          (thread-mailbox-next)))
                      (thread-mailbox-next)))))))
          (thread-mailbox-next))))))

;; Timed mailbox next with bounded SMP adaptive spin before parking on
;; Gambit's `thread-mailbox-next`. Skips spinning if `expiry` is already past.
(def (%mailbox-next-timeout expiry)
  (let ((first (mailbox-next)))
    (if (not (eq? first mailbox-empty))
      first
      (if (and (time? expiry)
               (##fl<= (time->seconds expiry) (##current-time-point)))
        (thread-mailbox-next expiry mailbox-timeout)
        (let ((st (%mailbox-self-actor-state)))
          (if st
            (using (st :- ActorState)
              (let ((snap (atomic-fxbox-ref st.inbox-seq 'acquire)))
                (atomic-fxbox-set! st.inbox-waiters 1 'sequentially-consistent)
                (let ((second (mailbox-next)))
                  (if (not (eq? second mailbox-empty))
                    (begin
                      (atomic-fxbox-set! st.inbox-waiters 0 'relaxed)
                      second)
                    (let ((woke? (%mailbox-spin-wait! st snap)))
                      (atomic-fxbox-set! st.inbox-waiters 0 'relaxed)
                      (if woke?
                        (let ((third (mailbox-next)))
                          (if (not (eq? third mailbox-empty))
                            third
                            (thread-mailbox-next expiry mailbox-timeout)))
                        (thread-mailbox-next expiry mailbox-timeout)))))))
            (thread-mailbox-next expiry mailbox-timeout)))))))

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mailbox-mutex)
  (def (mailbox-next)
    (declare (not interrupts-enabled))
    (let* ((mb
            (##thread-mailbox-get! (macro-current-thread)))
           (mutex
            (macro-mailbox-mutex mb)))
      (##mutex-lock! mutex)
      (let* ((cursor
              (macro-mailbox-cursor mb))
             (next
              (if cursor
                (macro-fifo-next cursor)
                (macro-mailbox-fifo mb)))
             (next2
              (macro-fifo-next next)))
        (if (##pair? next2)
          (let ((result (macro-fifo-elem next2)))
            (macro-mailbox-cursor-set! mb next)
            (##mutex-unlock! mutex)
            result)
          (begin
            (##mutex-unlock! mutex)
            mailbox-empty)))))
  ;; Removes the current message and returns the next without rewinding the cursor.
  (def (mailbox-extract-and-next)
    (declare (not interrupts-enabled))
    (let* ((mb
            (##thread-mailbox-get! (macro-current-thread)))
           (mutex
            (macro-mailbox-mutex mb)))
      (##mutex-lock! mutex)
      (let* ((cursor
              (macro-mailbox-cursor mb))
             (result
              (if cursor
                (let* ((current
                        (macro-fifo-next cursor))
                       (next
                        (macro-fifo-next current)))
                  (macro-fifo-next-set! cursor next)
                  (if (##pair? next)
                    (macro-fifo-elem next)
                    (begin
                      (macro-fifo-tail-set! (macro-mailbox-fifo mb) cursor)
                      ;; Keep traversal positioned at the new tail.
                      (macro-fifo-next-set! current cursor)
                      (macro-mailbox-cursor-set! mb current)
                      mailbox-empty)))
                mailbox-empty)))
        (##mutex-unlock! mutex)
        result))))
 (else
  (def (mailbox-next)
    (declare (not interrupts-enabled))
    (let* ((mb
            (##thread-mailbox-get! (macro-current-thread)))
           (cursor
            (macro-mailbox-cursor mb))
           (next
            (if cursor
              (macro-fifo-next cursor)
              (macro-mailbox-fifo mb)))
           (next2
            (macro-fifo-next next)))
        (if (##pair? next2)
          (let ((result (macro-fifo-elem next2)))
            (macro-mailbox-cursor-set! mb next)
            result)
          mailbox-empty)))
  ;; Removes the current message and returns the next without rewinding the cursor.
  (def (mailbox-extract-and-next)
    (declare (not interrupts-enabled))
    (let* ((mb
            (##thread-mailbox-get! (macro-current-thread)))
           (cursor
            (macro-mailbox-cursor mb)))
      (if cursor
        (let* ((current
                (macro-fifo-next cursor))
               (next
                (macro-fifo-next current)))
          (macro-fifo-next-set! cursor next)
          (if (##pair? next)
            (macro-fifo-elem next)
            (begin
              (macro-fifo-tail-set! (macro-mailbox-fifo mb) cursor)
              ;; Keep traversal positioned at the new tail.
              (macro-fifo-next-set! current cursor)
              (macro-mailbox-cursor-set! mb current)
              mailbox-empty)))
        mailbox-empty)))))

;; gambit# references
(extern namespace: #f
  macro-current-thread
  macro-check-initialized-thread
  macro-thread-end-condvar
  macro-mailbox-cursor
  macro-mailbox-cursor-set!
  macro-mailbox-fifo
  macro-fifo-elem
  macro-fifo-next
  macro-fifo-next-set!
  macro-fifo-tail-set!)
