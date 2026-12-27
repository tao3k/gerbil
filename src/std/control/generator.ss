;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Direct-Style Generators backed by :std/control/effect (Gambit native SRFI-226
;;; one-shot composable continuations) and :std/sync/atomic state transitions.

(import :std/error
        :std/sync/atomic
        ./effect)
(export make-generator
        yield)

(define-effect %eff-yield)

(def %GEN-INIT      0)
(def %GEN-SUSPENDED 1)
(def %GEN-RUNNING   2)
(def %GEN-DONE      3)

(def (yield val)
  (perform %eff-yield val))

(def (make-generator (thunk : :procedure))
  (let ((state-box (make-atomic-fxbox %GEN-INIT))
        (saved-k #f))
    (def (claim!)
      (let loop ()
        (let ((st (atomic-fxbox-ref state-box (memory-order acquire))))
          (cond
           ((fx= st %GEN-DONE) %GEN-DONE)
           ((or (fx= st %GEN-INIT) (fx= st %GEN-SUSPENDED))
            (let ((prev (atomic-fxbox-compare-and-swap!
                         state-box st %GEN-RUNNING (memory-order acquire-release))))
              (cond
               ((fx= prev st) st)
               ((fx= prev %GEN-DONE) %GEN-DONE)
               ((or (fx= prev %GEN-INIT) (fx= prev %GEN-SUSPENDED)) (loop))
               (else %GEN-RUNNING))))
           (else %GEN-RUNNING)))))
    (def (finish-done!)
      (set! saved-k #f)
      (atomic-fxbox-set! state-box %GEN-DONE (memory-order release)))
    (def (finish-suspended! k)
      (set! saved-k k)
      (atomic-fxbox-set! state-box %GEN-SUSPENDED (memory-order release)))
    (lambda ((send-val (void)))
      (let ((prev (claim!)))
        (cond
         ((fx= prev %GEN-DONE) #!eof)
         ((fx= prev %GEN-RUNNING)
          (raise-context-error make-generator "cannot reenter running generator"))
         ((fx= prev %GEN-INIT)
          (let ((step
                 (with-catch
                  (lambda (e)
                    (finish-done!)
                    (raise e))
                  (lambda ()
                    (with-handler
                      ((suspend: (%eff-yield v k)
                         (cons 'yield (cons v k)))
                       (return: (_)
                         '(done)))
                      (thunk))))))
            (if (eq? (car step) 'yield)
              (let ((v (cadr step))
                    (k (cddr step)))
                (finish-suspended! k)
                v)
              (begin
                (finish-done!)
                #!eof))))
         (else ; %GEN-SUSPENDED
          (let ((k saved-k))
            (set! saved-k #f)
            (let ((step
                   (with-catch
                    (lambda (e)
                      (finish-done!)
                      (raise e))
                    (lambda ()
                      (resume k send-val)))))
              (if (eq? (car step) 'yield)
                (let ((v (cadr step))
                      (nk (cddr step)))
                  (finish-suspended! nk)
                  v)
                (begin
                  (finish-done!)
                  #!eof))))))))))
