;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Direct-Style Generators (Zero-Closure Reuse via One-Shot Continuation Rewind)

(import :std/error
        :std/sync/atomic
        ./effect)
(export make-generator
        yield)

(def %eff-yield (make-effect 'generator-yield))

(def %GEN-INIT      0)
(def %GEN-SUSPENDED 1)
(def %GEN-RUNNING   2)
(def %GEN-DONE      3)

(def (yield val)
  (perform %eff-yield val))

(def (make-generator (thunk : :procedure))
  (let ((state-box (make-atomic-fxbox %GEN-INIT))
        (saved-k #f)
        (active-owner #f))
    (def (release-to-suspended! k)
      (declare (not interrupts-enabled))
      (let ((ob active-owner))
        (when ob (##vector-set! ob 0 #f))
        (set! active-owner #f)
        (set! saved-k k)
        (atomic-fxbox-set! state-box %GEN-SUSPENDED (memory-order release))))
    (def (release-to-done!)
      (declare (not interrupts-enabled))
      (let ((ob active-owner))
        (when ob (##vector-set! ob 0 #f))
        (set! active-owner #f)
        (set! saved-k #f)
        (atomic-fxbox-set! state-box %GEN-DONE (memory-order release))))
    (def (claim-into! my-owned)
      (declare (not interrupts-enabled))
      (let loop ()
        (let ((st (atomic-fxbox-ref state-box (memory-order acquire))))
          (cond
           ((##fx= st %GEN-DONE) %GEN-DONE)
           ((or (##fx= st %GEN-INIT) (##fx= st %GEN-SUSPENDED))
            (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                        st
                                                        %GEN-RUNNING
                                                        (memory-order acquire-release))))
              (cond
               ((##fx= prev st)
                (##vector-set! my-owned 0 #t)
                (set! active-owner my-owned)
                st)
               ((##fx= prev %GEN-DONE) %GEN-DONE)
               ((or (##fx= prev %GEN-INIT) (##fx= prev %GEN-SUSPENDED))
                (loop))
               (else %GEN-RUNNING))))
           (else %GEN-RUNNING)))))
    (def (abort-if-owned! my-owned)
      (declare (not interrupts-enabled))
      (when (##vector-ref my-owned 0)
        (##vector-set! my-owned 0 #f)
        (set! active-owner #f)
        (set! saved-k #f)
        (atomic-fxbox-set! state-box %GEN-DONE (memory-order release))))
    (lambda ((send-val (void)))
      (let ((my-owned (##vector #f)))
        ;; Per-invocation ownership flag + dynamic-wind guard prevents post-yield
        ;; async interrupts from wiping another thread's live resume and ensures
        ;; delimited aborts never leave state-box stuck in %GEN-RUNNING (Model 55).
        (dynamic-wind
          void
          (lambda ()
            (let ((st (claim-into! my-owned)))
              (cond
               ((fx= st %GEN-DONE)
                #!eof)
               ((fx= st %GEN-INIT)
                (with-handler
                  (((%eff-yield k val)
                    (release-to-suspended! k)
                    val)
                   (return: (_)
                    (release-to-done!)
                    #!eof))
                  (thunk)))
               ((fx= st %GEN-SUSPENDED)
                (let ((k saved-k))
                  (set! saved-k #f)
                  (resume k send-val)))
               (else
                (raise-context-error make-generator "cannot reenter running generator")))))
          (lambda ()
            (abort-if-owned! my-owned)))))))
