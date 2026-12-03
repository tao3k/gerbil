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
        (saved-k #f))
    (lambda ((send-val (void)))
      (let ((st (atomic-fxbox-ref state-box (memory-order acquire))))
        (cond
         ((fx= st %GEN-DONE)
          #!eof)
         ((fx= st %GEN-INIT)
          (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                      %GEN-INIT
                                                      %GEN-RUNNING
                                                      (memory-order acquire-release))))
            (cond
             ((fx= prev %GEN-INIT)
              (with-catch
               (lambda (e)
                 (set! saved-k #f)
                 (atomic-fxbox-set! state-box %GEN-DONE (memory-order release))
                 (raise e))
               (lambda ()
                 (with-handler
                   (((%eff-yield k val)
                     (set! saved-k k)
                     (atomic-fxbox-set! state-box %GEN-SUSPENDED (memory-order release))
                     val)
                    (return: (_)
                     (set! saved-k #f)
                     (atomic-fxbox-set! state-box %GEN-DONE (memory-order release))
                     #!eof))
                   (thunk)))))
             ((fx= prev %GEN-DONE)
              #!eof)
             (else
              (raise-context-error make-generator "cannot reenter running generator")))))
         ((fx= st %GEN-SUSPENDED)
          (let ((prev (atomic-fxbox-compare-and-swap! state-box
                                                      %GEN-SUSPENDED
                                                      %GEN-RUNNING
                                                      (memory-order acquire-release))))
            (cond
             ((fx= prev %GEN-SUSPENDED)
              (let ((k saved-k))
                (set! saved-k #f)
                (with-catch
                 (lambda (e)
                   (set! saved-k #f)
                   (atomic-fxbox-set! state-box %GEN-DONE (memory-order release))
                   (raise e))
                 (lambda ()
                   (resume k send-val)))))
             ((fx= prev %GEN-DONE)
              #!eof)
             (else
              (raise-context-error make-generator "cannot reenter running generator")))))
         (else
          (raise-context-error make-generator "cannot reenter running generator")))))))
