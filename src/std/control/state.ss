;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SRFI-226 Prompt Tags, Metacontinuation Frames & Per-Thread Control State

(import :std/error
        :gerbil/runtime/gambit)
(export #t)

;;;----------------------------------------------------------------------------
;;; Constants & Atomic One-Shot Continuation States

(def %CONT-ONE-SHOT-LIVE     0)
(def %CONT-ONE-SHOT-CONSUMED 1)
(def %CONT-MULTISHOT-COW     2)
(def %ABSENT (list 'srfi-226-absent))

;;;----------------------------------------------------------------------------
;;; Prompt Tags, Mark Keys & Consumed Continuation Errors

(defstruct ContinuationPromptTag (name) final: #t equal: #f)

(def (make-continuation-prompt-tag (name : :t := 'prompt))
  => ContinuationPromptTag
  (ContinuationPromptTag name))

(defalias continuation-prompt-tag? ContinuationPromptTag?)

(def %default-prompt-tag (ContinuationPromptTag 'default))

(def (default-continuation-prompt-tag)
  => ContinuationPromptTag
  %default-prompt-tag)

(defstruct ContinuationMarkKey (name) final: #t equal: #f)

(def (make-continuation-mark-key (name : :t := 'mark-key))
  => ContinuationMarkKey
  (ContinuationMarkKey name))

(defalias continuation-mark-key? ContinuationMarkKey?)

(deferror-class (ConsumedContinuationError ContextError) () consumed-continuation-error?)

(def (make-consumed-continuation-error (message : :string) (cont : :t := #f))
  (ConsumedContinuationError message
                             where: 'consumed-continuation
                             irritants: (if cont (list cont) '())))

(def (consumed-continuation-error-message (e : ConsumedContinuationError))
  (Error-message e))

(def (consumed-continuation-error-continuation (e : ConsumedContinuationError))
  (let ((irr (Error-irritants e)))
    (and (pair? irr) (##car irr))))

(defrule (%raise-consumed-continuation! where msg cont)
  (abort!
   (raise (ConsumedContinuationError msg
                                     where: where
                                     irritants: (if cont (list cont) '())))))

;;;----------------------------------------------------------------------------
;;; Metacontinuation Frames & Native Per-Thread Control State
;;;
;;; IMPORTANT: TCState field slot 5 MUST remain `rewind-escape` to match
;;; Gambit modern-c's C primitive `##continuation-try-rewind-oneshot!`
;;; which reads `___FIELD(STRUCTURE, tc, 5)`.

(defstruct %MCFrame
  (kind      ; 'prompt or 'underflow
   tag       ; ContinuationPromptTag or #f
   handler   ; abort handler proc or #f
   escape-k  ; native Gambit continuation
   marks     ; saved mark stack outside this frame
   barriers  ; saved barrier stack outside this frame
   handlers) ; saved effect handler stack outside this frame
  final: #t)

(defstruct %TCState
  (mc            ; slot 1: list of %MCFrame
   marks         ; slot 2: list of alists (innermost first)
   barriers      ; slot 3: list of barrier tokens
   handlers      ; slot 4: list of %HandlerFrame
   rewind-escape ; slot 5: escape-k for ##continuation-try-rewind-oneshot!
   rewind-frame  ; slot 6: %HandlerFrame for non-tail fallback
   cap-frame     ; slot 7: transient scratch for zero-closure ##continuation-capture
   cap-proc      ; slot 8: transient scratch handler proc
   cap-a1        ; slot 9: transient scratch arg 1
   cap-a2        ; slot 10: transient scratch arg 2
   pctx-eh       ; slot 11: scope-matched exception handler for parallel ctx
   pctx-dw)      ; slot 12: scope-matched dynwind for parallel ctx
  final: #t)

(def (%tc-current)
  (let ((st (##thread-control-state)))
    (if (%TCState? st)
      st
      (let ((fresh (%TCState '() '() '() '() #f #f #f #f #f #f #f #f)))
        (##thread-control-state-set! fresh)
        fresh))))

;; Discover the current thread's `denv` field slot once at load time so
;; `%current-dynwind` stays O(1) without hardcoding Gambit struct layouts.
(def %thread-denv-slot
  (##continuation-capture
   (lambda (k)
     (let* ((d (##continuation-denv k))
            (t (##current-thread))
            (n (##structure-length t)))
       (let loop ((i 1))
         (cond
          ((fx>= i n) #f)
          ((eq? (##unchecked-structure-ref t i #f #f) d) i)
          (else (loop (fx+ i 1)))))))))

(def (%current-dynwind)
  (and %thread-denv-slot
       (##vector-ref
        (##unchecked-structure-ref (##current-thread) %thread-denv-slot #f #f)
        1)))

(def (%dw-level d) (##vector-ref d 0))
(def (%dw-after d) (##vector-ref d 2))
(def (%dw-cont d)  (##vector-ref d 3))

(def (%mc-dw-lca d1 d2)
  (let loop ((a d1) (b d2))
    (cond
     ((eq? a b) a)
     ((fx> (%dw-level a) (%dw-level b))
      (loop (##vector-ref (##continuation-denv (%dw-cont a)) 1) b))
     ((fx> (%dw-level b) (%dw-level a))
      (loop a (##vector-ref (##continuation-denv (%dw-cont b)) 1)))
     (else
      (loop (##vector-ref (##continuation-denv (%dw-cont a)) 1)
            (##vector-ref (##continuation-denv (%dw-cont b)) 1))))))

(def (%mc-unwind-dw-to! cur-dw target-dw continue-thunk)
  (let ((lca (%mc-dw-lca cur-dw target-dw)))
    (let loop ((c cur-dw))
      (if (or (eq? c lca) (fx= (%dw-level c) 0))
        (continue-thunk)
        (let ((c-cont (%dw-cont c))
              (c-after (%dw-after c)))
          (##continuation-graft-no-winding
           c-cont
           (lambda ()
             (c-after)
             (loop (##vector-ref (##continuation-denv c-cont) 1)))))))))

(def %gambit-catcher-eh-code
  (with-exception-catcher
   (lambda (e) e)
   (lambda ()
     (let ((eh (##current-exception-handler)))
       (and (##closure? eh) (##closure-code eh))))))

(def %gerbil-catch-eh-code
  (with-catch
   (lambda (e) e)
   (lambda ()
     (let ((eh (##current-exception-handler)))
       (and (##closure? eh) (##closure-code eh))))))

;; Non-inlinable constructor ensures every escaping cleanup EH closure shares
;; the exact same `##closure-code` pointer (`%mc-escaping-cleanup-eh-code`)
;; even under `gxc -O` intra-module inlining.
(def %make-escaping-cleanup-eh-ctor #f)
(set! %make-escaping-cleanup-eh-ctor
  (lambda (cur-eh entry-dw cleanup! restore!)
    (lambda (exc)
      (let ((cur-dw (%current-dynwind)))
        (if (and cur-dw entry-dw
                 (not (eq? cur-dw entry-dw))
                 (fx> (%dw-level cur-dw) (%dw-level entry-dw)))
          (%mc-unwind-dw-to!
           cur-dw
           entry-dw
           (lambda ()
             (let ((saved (cleanup!)))
               (let ((r (##with-exception-handler cur-eh (lambda () (cur-eh exc)))))
                 (restore! saved)
                 r))))
          (let ((saved (cleanup!)))
            (let ((r (##with-exception-handler cur-eh (lambda () (cur-eh exc)))))
              (restore! saved)
              r)))))))

(def %mc-escaping-cleanup-eh-code
  (let ((eh (%make-escaping-cleanup-eh-ctor #f #f #f #f)))
    (and (##closure? eh) (##closure-code eh))))

(def (%mc-prompt-guard-dispatch tag outer-eh entry-dw exc)
  ;; Dynamically resolve the active outer prompt or composable underflow
  ;; frame on the CURRENT thread so exceptions raised inside replayed
  ;; composable continuations or generators always deliver to the live
  ;; invoker's exception handler instead of a dead capture-site handler.
  (let* ((cst0 (%tc-current))
         (mc0 (&%TCState-mc cst0)))
    (let-values (((_ pf0 _rest0) (%mc-split-at-tag mc0 tag)))
      (let-values (((target-f0)
                    (if pf0
                      pf0
                      (let-values (((_ uf0 _urest0) (%mc-split-at-underflow mc0)))
                        uf0))))
        (let* ((ek0 (and target-f0 (&%MCFrame-escape-k target-f0)))
               (ek-denv (and ek0 (##continuation? ek0) (##continuation-denv ek0)))
               (live-eh (if ek-denv (##cdr (##vector-ref ek-denv 4)) outer-eh))
               (target-dw (if ek-denv (##vector-ref ek-denv 1) entry-dw))
               (pop-and-forward!
                (lambda ()
                  (let* ((cst (%tc-current))
                         (prev-mc (&%TCState-mc cst))
                         (prev-marks (&%TCState-marks cst))
                         (prev-barriers (&%TCState-barriers cst))
                         (prev-handlers (&%TCState-handlers cst)))
                    (let-values (((_ pf rest) (%mc-split-at-tag prev-mc tag)))
                      (let-values (((tf trest)
                                    (if pf
                                      (values pf rest)
                                      (let-values (((_ uf urest) (%mc-split-at-underflow prev-mc)))
                                        (values uf urest)))))
                        (let ((saved
                               (if tf
                                 (begin
                                   (set! (&%TCState-mc cst) trest)
                                   (set! (&%TCState-marks cst) (&%MCFrame-marks tf))
                                   (set! (&%TCState-barriers cst) (&%MCFrame-barriers tf))
                                   (set! (&%TCState-handlers cst) (&%MCFrame-handlers tf))
                                   (##vector prev-mc prev-marks prev-barriers prev-handlers))
                                 #f)))
                          (let ((r (##with-exception-handler live-eh (lambda () (live-eh exc)))))
                            (when saved
                              (let ((rst (%tc-current)))
                                (set! (&%TCState-mc rst) (##vector-ref saved 0))
                                (set! (&%TCState-marks rst) (##vector-ref saved 1))
                                (set! (&%TCState-barriers rst) (##vector-ref saved 2))
                                (set! (&%TCState-handlers rst) (##vector-ref saved 3))))
                            r))))))))
          (if (%mc-escaping-eh? live-eh)
            (let ((cur-dw (%current-dynwind)))
              (if (and cur-dw target-dw
                       (not (eq? cur-dw target-dw))
                       (fx> (%dw-level cur-dw) (%dw-level target-dw)))
                (%mc-unwind-dw-to! cur-dw target-dw pop-and-forward!)
                (pop-and-forward!)))
            (pop-and-forward!)))))))

(def %make-escaping-prompt-guard-eh-ctor #f)
(set! %make-escaping-prompt-guard-eh-ctor
  (lambda (tag outer-eh entry-dw)
    (lambda (exc)
      (%mc-prompt-guard-dispatch tag outer-eh entry-dw exc))))

(def %mc-escaping-prompt-guard-eh-code
  (let ((eh (%make-escaping-prompt-guard-eh-ctor #f #f #f)))
    (and (##closure? eh) (##closure-code eh))))

(def (%mc-escaping-eh? eh)
  (and (##closure? eh)
       (let ((c (##closure-code eh)))
         (or (eq? c %gambit-catcher-eh-code)
             (eq? c %gerbil-catch-eh-code)
             (eq? c %mc-escaping-cleanup-eh-code)
             (eq? c %mc-escaping-prompt-guard-eh-code)))))

(def (%mc-make-cleanup-eh cur-eh entry-dw cleanup! restore!)
  (if (%mc-escaping-eh? cur-eh)
    (%make-escaping-cleanup-eh-ctor cur-eh entry-dw cleanup! restore!)
    (lambda (exc)
      (let ((saved (cleanup!)))
        (let ((r (##with-exception-handler cur-eh (lambda () (cur-eh exc)))))
          (restore! saved)
          r)))))

;;;----------------------------------------------------------------------------
;;; Continuation Mark Sets

(defstruct ContinuationMarkSet (frames prompts) final: #t)
(defalias continuation-mark-set? ContinuationMarkSet?)

(def (%make-mark-set frames (prompts '()))
  (ContinuationMarkSet frames prompts))

(def (%list-distance-until xs target)
  (let loop ((cur xs) (n 0))
    (if (or (eq? cur target) (null? cur))
      n
      (loop (##cdr cur) (fx+ n 1)))))

(def (%take-n xs n)
  (if (or (fx<= n 0) (null? xs))
    '()
    (let loop ((cur xs) (k n) (acc '()))
      (if (or (fx<= k 0) (null? cur))
        (reverse acc)
        (loop (##cdr cur) (fx- k 1) (cons (##car cur) acc))))))

;; Record intermediate prompt boundaries `(tag . frame-count)` within `mc-prefix`
;; relative to the live mark stack top `top-marks`, so `continuation-mark-set->list*`
;; / `first` / `iterator` can truncate a copied mark list accurately without
;; retaining live mark-stack tails for GC.
(def (%mc-extract-prompt-stops mc-prefix top-marks)
  (let loop ((fs mc-prefix) (acc '()))
    (if (null? fs)
      (reverse acc)
      (let ((f (##car fs)))
        (if (eq? (&%MCFrame-kind f) 'prompt)
          (let ((pm (&%MCFrame-marks f)))
            (loop (##cdr fs)
                  (cons (cons (&%MCFrame-tag f)
                              (%list-distance-until top-marks pm))
                        acc)))
          (loop (##cdr fs) acc))))))

;; Compute the relative prefix of `frames` up to the earliest prompt boundary
;; matching `tag` in `prompts` (an alist of `(prompt-tag . frame-count)`).
(def (%mark-set-slice-frames mark-set tag)
  (let ((frames (&ContinuationMarkSet-frames mark-set))
        (prompts (&ContinuationMarkSet-prompts mark-set)))
    (if (null? prompts)
      frames
      (let loop ((ps prompts))
        (cond
         ((null? ps) frames)
         ((eq? (##caar ps) tag)
          (%take-n frames (##cdar ps)))
         (else (loop (##cdr ps))))))))

;;;----------------------------------------------------------------------------
;;; Delimited Dynamic Environment Relativization & Rebasing

(def (%mc-denv-relativize cap-denv prompt-denv)
  (if (or (not cap-denv) (not prompt-denv) (eq? cap-denv prompt-denv))
    #f
    (let* ((cap-local (##vector-ref cap-denv 0))
           (prompt-local (##vector-ref prompt-denv 0))
           (cap-eh (##vector-ref cap-denv 4))
           (prompt-eh (##vector-ref prompt-denv 4))
           (cap-in (##vector-ref cap-denv 5))
           (prompt-in (##vector-ref prompt-denv 5))
           (cap-out (##vector-ref cap-denv 6))
           (prompt-out (##vector-ref prompt-denv 6)))
      (if (and (eq? cap-local prompt-local)
               (eq? cap-eh prompt-eh)
               (eq? cap-in prompt-in)
               (eq? cap-out prompt-out))
        #f
        (let ((local-delta
               (if (eq? cap-local prompt-local)
                 '()
                 (let loop ((xs (##env-flatten cap-local '())) (acc '()))
                   (if (null? xs)
                     acc
                     (let* ((pv (##car xs))
                            (p-entry (##env-lookup prompt-local (##car pv))))
                       (loop (##cdr xs)
                             (if (eq? pv p-entry) acc (cons pv acc))))))))
              (in-delta (if (eq? cap-in prompt-in) %ABSENT cap-in))
              (out-delta (if (eq? cap-out prompt-out) %ABSENT cap-out))
              (eh-delta (if (eq? cap-eh prompt-eh) %ABSENT cap-eh)))
          (if (and (null? local-delta)
                   (eq? in-delta %ABSENT)
                   (eq? out-delta %ABSENT)
                   (eq? eh-delta %ABSENT))
            #f
            (##vector local-delta in-delta out-delta #f eh-delta)))))))

(def (%mc-relativize-prefix-denv prefix prompt-denv)
  (if (or (null? prefix) (not prompt-denv))
    #f
    (let loop ((fs prefix) (acc '()) (any? #f))
      (if (null? fs)
        (if any? (reverse acc) #f)
        (let* ((f (##car fs))
               (ek (&%MCFrame-escape-k f))
               (d (if (and ek (##continuation? ek))
                    (%mc-denv-relativize (##continuation-denv ek) prompt-denv)
                    #f)))
          (loop (##cdr fs) (cons d acc) (or any? (if d #t #f))))))))

(def (%mc-pack-denv-delta sub-delta prefix-deltas)
  (cond
   ((not prefix-deltas) sub-delta)
   (sub-delta
    (##vector (##vector-ref sub-delta 0)
              (##vector-ref sub-delta 1)
              (##vector-ref sub-delta 2)
              prefix-deltas
              (##vector-ref sub-delta 4)))
   (else
    (##vector '() %ABSENT %ABSENT prefix-deltas %ABSENT))))

(def (%mc-rebase-cont-denv sub-k denv-delta base-denv)
  (if (or (not base-denv) (not (##continuation? sub-k)))
    sub-k
    (let* ((sub-denv (##continuation-denv sub-k))
           (base-local (##vector-ref base-denv 0))
           (base-eh (##vector-ref base-denv 4))
           (base-in (##vector-ref base-denv 5))
           (base-out (##vector-ref base-denv 6))
           (local-delta (if denv-delta (##vector-ref denv-delta 0) '()))
           (in-delta (if denv-delta (##vector-ref denv-delta 1) %ABSENT))
           (out-delta (if denv-delta (##vector-ref denv-delta 2) %ABSENT))
           (eh-delta (if denv-delta (##vector-ref denv-delta 4) %ABSENT)))
      (if (and (null? local-delta)
               (eq? in-delta %ABSENT)
               (eq? out-delta %ABSENT)
               (eq? eh-delta %ABSENT)
               (eq? (##vector-ref sub-denv 0) base-local)
               (eq? (##vector-ref sub-denv 4) base-eh)
               (eq? (##vector-ref sub-denv 5) base-in)
               (eq? (##vector-ref sub-denv 6) base-out))
        sub-k
        (let* ((new-local
                (let loop ((ds local-delta) (env base-local))
                  (if (null? ds)
                    env
                    (loop (##cdr ds) (##env-insert env (##car ds))))))
               (new-eh (if (eq? eh-delta %ABSENT) base-eh eh-delta))
               (new-in (if (eq? in-delta %ABSENT) base-in in-delta))
               (new-out (if (eq? out-delta %ABSENT) base-out out-delta))
               (new-denv
                (##vector new-local
                          (##vector-ref sub-denv 1)
                          (##vector-ref base-denv 2)
                          (##vector-ref base-denv 3)
                          new-eh
                          new-in
                          new-out
                          (##vector-ref base-denv 7))))
          (##make-continuation (##continuation-frame sub-k) new-denv))))))

(def (%mc-prefix-depths prefix top-marks top-barriers top-handlers)
  (if (null? prefix)
    '()
    (map (lambda (f)
           (##vector (length (%list-prefix-until top-marks (&%MCFrame-marks f)))
                     (length (%list-prefix-until top-barriers (&%MCFrame-barriers f)))
                     (length (%list-prefix-until top-handlers (&%MCFrame-handlers f)))))
         prefix)))

(def (%safe-list-tail lst n)
  (let lp ((cur lst) (k n))
    (if (or (##fx<= k 0) (null? cur))
      cur
      (lp (##cdr cur) (##fx- k 1)))))

(def (%mc-clone-and-rebase-prefix prefix denv-delta base-denv
                                  (prefix-depths #f)
                                  (new-marks #f)
                                  (new-barriers #f)
                                  (new-handlers #f))
  (if (null? prefix)
    prefix
    (let ((pdeltas (and base-denv denv-delta (##vector-ref denv-delta 3)))
          (rebase-stacks? (pair? prefix-depths)))
      (let loop ((fs prefix) (ds pdeltas) (pds prefix-depths) (acc '()) (changed? #f))
        (if (null? fs)
          (if changed? (reverse acc) prefix)
          (let* ((f (##car fs))
                 (d (if (pair? ds) (##car ds) #f))
                 (pd (if (pair? pds) (##car pds) #f))
                 (ek (&%MCFrame-escape-k f))
                 (rek (if (and base-denv ek (##continuation? ek))
                        (%mc-rebase-cont-denv ek d base-denv)
                        ek))
                 (rm (if (and rebase-stacks? pd)
                       (%safe-list-tail new-marks (##vector-ref pd 0))
                       (&%MCFrame-marks f)))
                 (rb (if (and rebase-stacks? pd)
                       (%safe-list-tail new-barriers (##vector-ref pd 1))
                       (&%MCFrame-barriers f)))
                 (rh (if (and rebase-stacks? pd)
                       (%safe-list-tail new-handlers (##vector-ref pd 2))
                       (&%MCFrame-handlers f))))
            (if (and (eq? rek ek)
                     (eq? rm (&%MCFrame-marks f))
                     (eq? rb (&%MCFrame-barriers f))
                     (eq? rh (&%MCFrame-handlers f)))
              (loop (##cdr fs)
                    (if (pair? ds) (##cdr ds) #f)
                    (if (pair? pds) (##cdr pds) #f)
                    (cons f acc)
                    changed?)
              (loop (##cdr fs)
                    (if (pair? ds) (##cdr ds) #f)
                    (if (pair? pds) (##cdr pds) #f)
                    (cons (%MCFrame (&%MCFrame-kind f)
                                    (&%MCFrame-tag f)
                                    (&%MCFrame-handler f)
                                    rek
                                    rm
                                    rb
                                    rh)
                          acc)
                    #t))))))))

(def (%mc-rebase-cont-denv-from-pframe sub-k pframe base-denv)
  (if (or (not pframe) (not base-denv) (not (##continuation? sub-k)))
    sub-k
    (let* ((pek (&%MCFrame-escape-k pframe))
           (pdenv (and pek (##continuation? pek) (##continuation-denv pek))))
      (if (not pdenv)
        sub-k
        (let ((delta (%mc-denv-relativize (##continuation-denv sub-k) pdenv)))
          (%mc-rebase-cont-denv sub-k delta base-denv))))))

(def (%mc-clone-and-rebase-prefix-from-pframe prefix pframe base-denv)
  (if (or (null? prefix) (not pframe) (not base-denv))
    prefix
    (let* ((pek (&%MCFrame-escape-k pframe))
           (pdenv (and pek (##continuation? pek) (##continuation-denv pek))))
      (if (not pdenv)
        prefix
        (let ((pdeltas (%mc-relativize-prefix-denv prefix pdenv)))
          (%mc-clone-and-rebase-prefix prefix
                                       (%mc-pack-denv-delta #f pdeltas)
                                       base-denv))))))

;;;----------------------------------------------------------------------------
;;; Internal Metacontinuation & Exception-Guard Helpers

(def (%mc-return1 val)
  (let* ((st (%tc-current))
         (mc (&%TCState-mc st)))
    (if (null? mc)
      val
      (let ((top (##car mc))
            (rest (##cdr mc)))
        (set! (&%TCState-mc st) rest)
        (set! (&%TCState-marks st) (&%MCFrame-marks top))
        (set! (&%TCState-barriers st) (&%MCFrame-barriers top))
        (set! (&%TCState-handlers st) (&%MCFrame-handlers top))
        (##continuation-return (&%MCFrame-escape-k top) val)))))

(def (%mc-return-vals (v1 %ABSENT) (v2 %ABSENT) (v3 %ABSENT) . more)
  (let* ((st (%tc-current))
         (mc (&%TCState-mc st)))
    (if (null? mc)
      (cond
       ((eq? v1 %ABSENT) (values))
       ((eq? v2 %ABSENT) v1)
       ((eq? v3 %ABSENT) (values v1 v2))
       ((null? more) (values v1 v2 v3))
       (else (apply values v1 v2 v3 more)))
      (let ((top (##car mc))
            (rest (##cdr mc)))
        (set! (&%TCState-mc st) rest)
        (set! (&%TCState-marks st) (&%MCFrame-marks top))
        (set! (&%TCState-barriers st) (&%MCFrame-barriers top))
        (set! (&%TCState-handlers st) (&%MCFrame-handlers top))
        (let ((k (&%MCFrame-escape-k top)))
          (cond
           ((eq? v1 %ABSENT) (##continuation-return k))
           ((eq? v2 %ABSENT) (##continuation-return k v1))
           ((eq? v3 %ABSENT) (##continuation-return k v1 v2))
           ((null? more) (##continuation-return k v1 v2 v3))
           (else (##apply ##continuation-return k v1 v2 v3 more))))))))

(def (%mc-split-at-tag mc tag)
  (if (and (pair? mc)
           (eq? (&%MCFrame-kind (##car mc)) 'prompt)
           (eq? (&%MCFrame-tag (##car mc)) tag))
    (values '() (##car mc) (##cdr mc))
    (let loop ((cur mc) (rev-prefix '()))
      (cond
       ((null? cur)
        (values #f #f #f))
       ((and (eq? (&%MCFrame-kind (##car cur)) 'prompt)
             (eq? (&%MCFrame-tag (##car cur)) tag))
        (values (reverse rev-prefix) (##car cur) (##cdr cur)))
       (else
        (loop (##cdr cur) (cons (##car cur) rev-prefix)))))))

(def (%list-prefix-until xs stop-tail)
  (if (eq? xs stop-tail)
    '()
    (let loop ((cur xs) (acc '()))
      (if (or (eq? cur stop-tail) (null? cur))
        (reverse acc)
        (loop (##cdr cur) (cons (##car cur) acc))))))

(def (%entering-barrier? captured-barriers current-barriers)
  (let loop ((bs captured-barriers))
    (cond
     ((null? bs) #f)
     ((memq (##car bs) current-barriers) (loop (##cdr bs)))
     (else #t))))

(def (%barrier-between? current-barriers pframe-barriers)
  (not (eq? current-barriers pframe-barriers)))

(def (%mc-split-at-underflow mc)
  (let loop ((cur mc) (rev-prefix '()))
    (cond
     ((null? cur)
      (values #f #f #f))
     ((eq? (&%MCFrame-kind (##car cur)) 'underflow)
      (values (reverse rev-prefix) (##car cur) (##cdr cur)))
     (else
      (loop (##cdr cur) (cons (##car cur) rev-prefix))))))

(def (%call-with-prompt-exception-guard tag thunk)
  (let* ((outer-eh (##current-exception-handler))
         (entry-dw (%current-dynwind))
         (guard-eh
          (if (%mc-escaping-eh? outer-eh)
            (%make-escaping-prompt-guard-eh-ctor tag outer-eh entry-dw)
            (lambda (exc)
              (%mc-prompt-guard-dispatch tag outer-eh entry-dw exc)))))
    (##with-exception-handler guard-eh thunk)))

(def (capture-parallel-control-context)
  (let ((st (##thread-control-state)))
    (if (not (%TCState? st))
      #f
      (let ((ms (&%TCState-marks st))
            (hs (&%TCState-handlers st)))
        (if (and (null? ms) (null? hs))
          #f
          (cons ms hs))))))

(def (call-with-parallel-control-context pctx (thunk : :procedure))
  (if (not pctx)
    (thunk)
    (let* ((st (%tc-current))
           (prev-ms (&%TCState-marks st))
           (prev-hs (&%TCState-handlers st))
           (new-ms (##car pctx))
           (new-hs (##cdr pctx)))
      (if (and (eq? prev-ms new-ms) (eq? prev-hs new-hs))
        (thunk)
        (let* ((prev-pctx-eh (&%TCState-pctx-eh st))
               (prev-pctx-dw (&%TCState-pctx-dw st))
               (eh (##current-exception-handler))
               (entry-dw (%current-dynwind))
               (wrapper-eh
                (%mc-make-cleanup-eh
                 eh
                 entry-dw
                 (lambda ()
                   (let* ((cst (%tc-current))
                          (saved (##vector (&%TCState-marks cst)
                                           (&%TCState-handlers cst)
                                           (&%TCState-pctx-eh cst)
                                           (&%TCState-pctx-dw cst))))
                     (set! (&%TCState-marks cst) prev-ms)
                     (set! (&%TCState-handlers cst) prev-hs)
                     (set! (&%TCState-pctx-eh cst) prev-pctx-eh)
                     (set! (&%TCState-pctx-dw cst) prev-pctx-dw)
                     saved))
                 (lambda (saved)
                   (let ((rst (%tc-current)))
                     (set! (&%TCState-marks rst) (##vector-ref saved 0))
                     (set! (&%TCState-handlers rst) (##vector-ref saved 1))
                     (set! (&%TCState-pctx-eh rst) (##vector-ref saved 2))
                     (set! (&%TCState-pctx-dw rst) (##vector-ref saved 3)))))))
          (set! (&%TCState-marks st) new-ms)
          (set! (&%TCState-handlers st) new-hs)
          (set! (&%TCState-pctx-eh st) wrapper-eh)
          (set! (&%TCState-pctx-dw st) entry-dw)
          (let ((res (##with-exception-handler wrapper-eh thunk)))
            (let ((cst (%tc-current)))
              (set! (&%TCState-marks cst) prev-ms)
              (set! (&%TCState-handlers cst) prev-hs)
              (set! (&%TCState-pctx-eh cst) prev-pctx-eh)
              (set! (&%TCState-pctx-dw cst) prev-pctx-dw))
            res))))))

(def (spawn/control (proc : :procedure) . args)
  (let ((pctx (capture-parallel-control-context)))
    (if (not pctx)
      (if (null? args)
        (spawn proc)
        (apply spawn proc args))
      (spawn
       (lambda ()
         (call-with-parallel-control-context
          pctx
          (lambda ()
            (if (null? args) (proc) (apply proc args)))))))))
