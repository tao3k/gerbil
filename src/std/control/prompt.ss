;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Native-first SRFI-226 Prompts, Barriers, Composable/Non-Composable and
;;; Lock-Free Atomic One-Shot Continuations delegated directly to Gambit
;;; production's official `srfi/226` runtime module.

(import ./runtime)
(export
  ;; SRFI-226 Prompt Tags & Delimited Prompts
  make-continuation-prompt-tag
  continuation-prompt-tag?
  default-continuation-prompt-tag
  call-with-continuation-prompt
  continuation-prompt-available?
  abort-current-continuation
  make-continuation-violation
  continuation-violation?
  continuation-violation-prompt-tag

  ;; SRFI-226 Continuation Barriers
  call-with-continuation-barrier

  ;; SRFI-226 Composable, Non-Composable & Lock-Free One-Shot Continuations
  continuation?
  non-composable-continuation?
  call-with-composable-continuation
  call-with-non-composable-continuation
  call/1cc
  call-with-one-shot-composable-continuation
  call-with-one-shot-non-composable-continuation
  call-in-continuation
  call-in
  return-to
  call-in-one-shot-continuation
  call-in-one-shot
  return-to-one-shot
  one-shot-continuation?
  one-shot-composable-continuation?
  one-shot-non-composable-continuation?
  one-shot-continuation-state
  one-shot-continuation-consumed?
  one-shot-continuation-promoted?
  promote-one-shot-continuation!
  one-shot-continuation-marks
  one-shot-continuation-prompt-available?
  make-consumed-continuation-error
  consumed-continuation-error?
  consumed-continuation-error-message
  consumed-continuation-error-continuation

  ;; Delimited Control Sugar
  unwind-protect
  reset
  shift
  reset-at
  shift-at)

(extern namespace: #f
  srfi/226#make-continuation-prompt-tag
  srfi/226#continuation-prompt-tag?
  srfi/226#default-continuation-prompt-tag
  srfi/226#call-with-continuation-prompt
  srfi/226#continuation-prompt-available?
  srfi/226#abort-current-continuation
  srfi/226#make-continuation-violation
  srfi/226#continuation-violation?
  srfi/226#continuation-violation-prompt-tag
  srfi/226#call-with-continuation-barrier
  srfi/226#continuation?
  srfi/226#non-composable-continuation?
  srfi/226#call-with-composable-continuation
  srfi/226#call-with-non-composable-continuation
  srfi/226#call/1cc
  srfi/226#call-with-one-shot-composable-continuation
  srfi/226#call-with-one-shot-non-composable-continuation
  srfi/226#call-in-continuation
  srfi/226#call-in
  srfi/226#return-to
  srfi/226#call-in-one-shot-continuation
  srfi/226#call-in-one-shot
  srfi/226#return-to-one-shot
  srfi/226#one-shot-continuation?
  srfi/226#one-shot-composable-continuation?
  srfi/226#one-shot-non-composable-continuation?
  srfi/226#one-shot-continuation-state
  srfi/226#one-shot-continuation-consumed?
  srfi/226#one-shot-continuation-promoted?
  srfi/226#promote-one-shot-continuation!
  srfi/226#one-shot-continuation-marks
  srfi/226#one-shot-continuation-prompt-available?
  srfi/226#make-consumed-continuation-error
  srfi/226#consumed-continuation-error?
  srfi/226#consumed-continuation-error-message
  srfi/226#consumed-continuation-error-continuation)

(def make-continuation-prompt-tag srfi/226#make-continuation-prompt-tag)
(def continuation-prompt-tag? srfi/226#continuation-prompt-tag?)
(def default-continuation-prompt-tag srfi/226#default-continuation-prompt-tag)
(def call-with-continuation-prompt srfi/226#call-with-continuation-prompt)
(def continuation-prompt-available? srfi/226#continuation-prompt-available?)
(def abort-current-continuation srfi/226#abort-current-continuation)
(def make-continuation-violation srfi/226#make-continuation-violation)
(def continuation-violation? srfi/226#continuation-violation?)
(def continuation-violation-prompt-tag srfi/226#continuation-violation-prompt-tag)

(def call-with-continuation-barrier srfi/226#call-with-continuation-barrier)

(def continuation? srfi/226#continuation?)
(def non-composable-continuation? srfi/226#non-composable-continuation?)
(def call-with-composable-continuation srfi/226#call-with-composable-continuation)
(def call-with-non-composable-continuation srfi/226#call-with-non-composable-continuation)
(def call/1cc srfi/226#call/1cc)
(def call-with-one-shot-composable-continuation
  srfi/226#call-with-one-shot-composable-continuation)
(def call-with-one-shot-non-composable-continuation
  srfi/226#call-with-one-shot-non-composable-continuation)
(def call-in-continuation srfi/226#call-in-continuation)
(def call-in srfi/226#call-in)
(def return-to srfi/226#return-to)
(def call-in-one-shot-continuation srfi/226#call-in-one-shot-continuation)
(def call-in-one-shot srfi/226#call-in-one-shot)
(def return-to-one-shot srfi/226#return-to-one-shot)
(def one-shot-continuation? srfi/226#one-shot-continuation?)
(def one-shot-composable-continuation? srfi/226#one-shot-composable-continuation?)
(def one-shot-non-composable-continuation? srfi/226#one-shot-non-composable-continuation?)
(def one-shot-continuation-state srfi/226#one-shot-continuation-state)
(def one-shot-continuation-consumed? srfi/226#one-shot-continuation-consumed?)
(def one-shot-continuation-promoted? srfi/226#one-shot-continuation-promoted?)
(def promote-one-shot-continuation! srfi/226#promote-one-shot-continuation!)
(def one-shot-continuation-marks srfi/226#one-shot-continuation-marks)
(def one-shot-continuation-prompt-available? srfi/226#one-shot-continuation-prompt-available?)
(def make-consumed-continuation-error srfi/226#make-consumed-continuation-error)
(def consumed-continuation-error? srfi/226#consumed-continuation-error?)
(def consumed-continuation-error-message srfi/226#consumed-continuation-error-message)
(def consumed-continuation-error-continuation srfi/226#consumed-continuation-error-continuation)

;;; Delimited Control Sugar (SRFI-226)

(defrules unwind-protect ()
  ((_ body cleanup ...)
   (call-with-continuation-barrier
    (lambda ()
      (dynamic-wind
        void
        (lambda () body)
        (lambda () cleanup ...))))))

(defrules reset-at ()
  ((_ tag body ...)
   (call-with-continuation-prompt
    (lambda () body ...)
    tag)))

(defrules shift-at ()
  ((_ tag k body ...)
   (let ((__tag tag))
     (call-with-composable-continuation
      (lambda (__k)
        (let ((k (lambda __args
                   (call-with-continuation-prompt
                    (lambda () (apply __k __args))
                    __tag))))
          (abort-current-continuation __tag (lambda () body ...))))
      __tag))))

(defrules reset ()
  ((_ body ...)
   (reset-at (default-continuation-prompt-tag) body ...)))

(defrules shift ()
  ((_ k body ...)
   (shift-at (default-continuation-prompt-tag) k body ...)))
