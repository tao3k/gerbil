;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 27.2 Promise Objects, async functions, timers, and the event loop
;;;
;;; There's one queue of jobs, and one list of timers. The loop runs at the end of each module
;;; in JavaScript, and in `await-now`, which is the `await` of code in Gerbil.
(import :std/error
        ./object
        ./operator
        ./runtime)
(export #t)

;;; the event loop

(def jobs [])          ; the next ones
(def more-jobs [])     ; the ones after these, last first

(def (enqueue-job! thunk)
  (set! more-jobs [thunk . more-jobs]))

(def (next-job!)
  (when (null? jobs)
    (set! jobs (reverse more-jobs))
    (set! more-jobs []))
  (match jobs
    ([job . rest] (set! jobs rest) job)
    (else #f)))

(defstruct Timer ((time : :flonum) id thunk interval)
  final: #t)

(def timers [])        ; in the order of their time
(def timer-count 0)

(def (now)
  (time->seconds (current-time)))

(def (insert-timer! (timer : Timer))
  (set! timers
    (let loop ((rest timers))
      (match rest
        ([(? (lambda (t) (fl<= (Timer-time t) timer.time)) t) . rest] (cons t (loop rest)))
        (else [timer . rest])))))

(def (add-timer! f delay args interval?)
  (let* ((ms (to-number delay))
         (ms (if (and (real? ms) (>= ms 1)) ms 0))
         (seconds (exact->inexact (/ ms 1000))))
    (set! timer-count (1+ timer-count))
    (insert-timer! (make-Timer (fl+ (now) seconds) timer-count
                               (lambda () (apply apply-value* f args))
                               (and interval? seconds)))
    timer-count))

(def (apply-value* f . args)
  (apply-value f args))

(def (clear-timer! id)
  (set! timers (filter (lambda (t) (not (eqv? (Timer-id t) id))) timers))
  (void))

;; runs jobs and timers until (finished?), or until there are none
(def (run-event-loop! (finished? (lambda () #f)))
  (let loop ()
    (unless (finished?)
      (let (job (next-job!))
        (cond
         (job (job) (loop))
         ((pair? timers)
          (check-rejections!)
          (using (timer (car timers) :- Timer)
            (let (wait (fl- timer.time (now)))
              (when (fl> wait 0.) (thread-sleep! wait)))
            (set! timers (cdr timers))
            (when timer.interval
              (insert-timer! (make-Timer (fl+ (now) timer.interval) timer.id timer.thunk timer.interval)))
            (timer.thunk))
          (loop))
         (else (check-rejections!)))))))

;;; promises

;; `state` is pending, fulfilled or rejected, and `reactions` are procedures without arguments
(defstruct (JSPromise JSObject) (state value (reactions : :list) handled?)
  final: #t)

(def Promise.prototype (new-object))

(def (new-promise (proto Promise.prototype))
  => JSPromise
  (make-JSPromise proto empty-shape #() #t 'pending (undefined) [] #f))

(def (settle! (p : JSPromise) state value)
  (when (eq? p.state 'pending)
    (let (reactions (reverse p.reactions))
      (set! p.state state)
      (set! p.value value)
      (set! p.reactions [])
      (when (and (eq? state 'rejected) (not p.handled?))
        (set! rejected [p . rejected]))
      (for-each enqueue-job! reactions))))

(def (reject! p reason) (settle! p 'rejected reason))

;; 27.2.1.3.2 Promise Resolve Functions
(def (resolve! p value)
  (cond
   ((eq? p value)
    (reject! p (new-error TypeError.prototype "a promise can't be resolved with itself")))
   ((and (JSPromise? value) (eq? (get-stored value 'then) (get-stored Promise.prototype 'then)))
    (enqueue-job! (lambda () (when-settled! value (cut settle! p <> <>)))))
   ((object-value? value)
    (try-settle p
      (lambda ()
        (let (then (if (or (JSObject? value) (procedure? value)) (get value 'then) (undefined)))
          (if (procedure? then)
            (enqueue-job!
             (lambda ()
               (let ((values resolve reject) (resolving-functions p))
                 (with-catch (lambda (e) (reject (caught e)))
                             (lambda () (call-with-this then value resolve reject))))))
            (settle! p 'fulfilled value))))))
   (else (settle! p 'fulfilled value))))

(def (try-settle p thunk)
  (with-catch (lambda (e) (reject! p (caught e))) thunk))

;; only the first call of one of them does something
(def (resolving-functions p)
  (let (called? #f)
    (def (once f)
      (lambda ((value (undefined)) . _)
        (unless called?
          (set! called? #t)
          (f p value))
        (undefined)))
    (values (once resolve!) (once reject!))))

;; calls (f state value) in a job
(def (when-settled! (p : JSPromise) f)
  (let (reaction (lambda () (f p.state p.value)))
    (set! p.handled? #t)
    (if (eq? p.state 'pending)
      (set! p.reactions [reaction . p.reactions])
      (enqueue-job! reaction))))

;; 27.2.5.4.1 PerformPromiseThen
(def (promise-then p on-fulfilled on-rejected)
  => JSPromise
  (let (result (new-promise))
    (when-settled! p
      (lambda (state value)
        (let (handler (if (eq? state 'fulfilled) on-fulfilled on-rejected))
          (if (procedure? handler)
            (try-settle result (lambda () (resolve! result (handler value))))
            (settle! result state value)))))
    result))

;; 27.2.4.7.1 PromiseResolve
(def (->promise value)
  (if (JSPromise? value)
    value
    (let (p (new-promise))
      (resolve! p value)
      p)))

;; A rejection that nothing handles is raised by the loop, when there are no more jobs
(def rejected [])
(def (check-rejections!)
  (let (unhandled (filter (lambda (p) (not (JSPromise-handled? p))) (reverse rejected)))
    (set! rejected [])
    (match unhandled
      ([p . _] (raise (JSPromise-value p)))
      (else (void)))))

;;; 27.7 async functions
;;;
;;; `await` suspends the coroutine of the function, with the promise to wait for.

(def (run-async body)
  (let ((result (new-promise)) (co (make-coroutine body)))
    (let step ((thunk void))
      (try-settle result
        (lambda ()
          (let (value (resume co thunk))
            (if (Coroutine-finished? co)
              (resolve! result value)
              (when-settled! (->promise value)
                (lambda (state value)
                  (step (if (eq? state 'fulfilled)
                          (lambda () value)
                          (lambda () (raise value)))))))))))
    result))

(def (await co value)
  (suspend co value))

;; waits in the event loop, where there is no async function
(def (await-now value)
  ;; it goes on in its turn, so what was there before runs first
  (let ((p (->promise value)) (state #f) (result #f))
    (when-settled! p (lambda (s value) (set! state s) (set! result value)))
    (run-event-loop! (lambda () state))
    (case state
      ((fulfilled) result)
      ((rejected) (raise result))
      (else (throw-type-error "nothing will settle this promise")))))

(def (import-failed specifier)
  (let (p (new-promise))
    (reject! p (new-error TypeError.prototype "import() needs the text of the specifier between quotes"))
    p))

;;; 27.6 AsyncGenerator Objects
;;;
;;; The coroutine is suspended by `yield`, with the value, and by `await`, with an Awaiting. The
;;; calls of next, return and throw wait in a queue, as (kind value promise).

(defstruct Awaiting (value)
  final: #t)
(defstruct (JSAsyncGenerator JSObject) (coroutine state (queue : :list))
  final: #t)

(def AsyncIterator.prototype  (new-object))
(def AsyncGenerator.prototype (new-object AsyncIterator.prototype))

(def (new-async-generator body)
  => JSAsyncGenerator
  (make-JSAsyncGenerator AsyncGenerator.prototype empty-shape #() #t (make-coroutine body) 'start []))

(def (async-generator-await co value)
  (suspend co (make-Awaiting value)))

;; 27.6.3.8 AsyncGeneratorYield
(def (async-yield co value)
  (let (value (async-generator-await co value))
    (with-catch
     (lambda (e)
       ;; “If resumptionValue is a return completion, [...] Await(resumptionValue.[[Value]])”
       (raise (if (Return? e) (make-Return (async-generator-await co (Return-value e))) e)))
     (lambda () (suspend co value)))))

(def (async-yield-all co x)
  (def (wait value) (async-generator-await co value))
  (let (iteration (async-iterate x))
    (delegate (AsyncIteration-iterator iteration) wait
              ;; the value was awaited by the iterator
              (cut suspend co <>)
              (AsyncIteration-next iteration))))

(def (async-generator-enqueue (g : JSAsyncGenerator) kind value)
  => JSPromise
  (let (p (new-promise))
    (set! g.queue (append g.queue [[kind value p]]))
    (unless (memq g.state '(running returning))
      (async-generator-drain! g))
    p))

(def (async-generator-settle! (g : JSAsyncGenerator) settle value)
  (let (p (caddr (car g.queue)))
    (set! g.queue (cdr g.queue))
    (settle p value)))

;; does what is first in the queue
(def (async-generator-drain! (g : JSAsyncGenerator))
  (match g.queue
    ([] (void))
    ([[kind value p] . _]
     (when (and (eq? g.state 'start) (not (eq? kind 'next)))
       (set! g.state 'finished))
     (if (eq? g.state 'finished)
       (case kind
         ((next)
          (async-generator-settle! g resolve! (iterator-result (undefined) #t))
          (async-generator-drain! g))
         ((throw)
          (async-generator-settle! g reject! value)
          (async-generator-drain! g))
         (else
          (set! g.state 'returning)
          (when-settled! (->promise value)
            (lambda (state value)
              (set! g.state 'finished)
              (if (eq? state 'fulfilled)
                (async-generator-settle! g resolve! (iterator-result value #t))
                (async-generator-settle! g reject! value))
              (async-generator-drain! g)))))
       (begin
         (set! g.state 'running)
         (async-generator-step! g
           (case kind
             ((next)  (lambda () value))
             ((throw) (lambda () (raise value)))
             (else    (lambda () (raise (make-Return value)))))))))))

(def (async-generator-step! (g : JSAsyncGenerator) thunk)
  (using (co g.coroutine :- Coroutine)
    (let ((values ok? value)
          (with-catch (lambda (e) (values #f (caught e)))
                      (lambda () (values #t (resume co thunk)))))
      (cond
       ((not ok?)
        (set! g.state 'finished)
        (async-generator-settle! g reject! value)
        (async-generator-drain! g))
       (co.finished?
        (set! g.state 'finished)
        (async-generator-settle! g resolve! (iterator-result value #t))
        (async-generator-drain! g))
       ((Awaiting? value)
        (when-settled! (->promise (Awaiting-value value))
          (lambda (state value)
            (async-generator-step! g (if (eq? state 'fulfilled) (lambda () value) (lambda () (raise value)))))))
       (else
        (set! g.state 'waiting)
        (async-generator-settle! g resolve! (iterator-result value #f))
        (async-generator-drain! g))))))

;;; for await

(defstruct AsyncIteration (iterator next finished?)
  final: #t)

;; 7.4.3 GetIterator with async. An iterator without Symbol.asyncIterator gives promises of its
;; values: 27.1.6 Async-from-Sync Iterator Objects.
(def (async-iterate x)
  => AsyncIteration
  (let (method (if (or (JSObject? x) (procedure? x)) (get-stored x Symbol.asyncIterator) (undefined)))
    (let (iterator (if (nullish? method)
                     (sync->async
                      (let (method (if (JSObject? x) (get-stored x Symbol.iterator) (undefined)))
                        (if (nullish? method) (iteration->iterator (iterate x)) (call-with-this method x))))
                     (call-with-this method x)))
      (unless (object-value? iterator) (throw-type-error "an iterator has to be an object"))
      (make-AsyncIteration iterator (get-stored iterator 'next) #f))))

(def (sync->async iterator)
  (def object (new-object AsyncIterator.prototype))
  (def next (get-stored iterator 'next))
  (def (close!)
    (let (method (get-stored iterator 'return))
      (unless (nullish? method) (call-with-this method iterator))))
  ;; 27.1.6.4 AsyncFromSyncIteratorContinuation
  (def (continue result answer close?)
    (unless (object-value? answer)
      (throw-type-error "the result of an iterator has to be an object"))
    (let* ((done? (truthy? (get answer 'done))) (value (get answer 'value))
           (p (with-catch (lambda (e) (when (and close? (not done?)) (close!)) (raise e))
                          (lambda () (->promise value)))))
      (when-settled! p
        (lambda (state value)
          (cond
           ((eq? state 'fulfilled) (resolve! result (iterator-result value done?)))
           (else
            (when (and close? (not done?)) (with-catch void close!))
            (reject! result value)))))))
  (defrule (async (result) body ...)
    (let (result (new-promise)) (try-settle result (lambda () body ...)) result))
  (def (method name absent)
    (lambda args
      (async (result)
        (let (method (get-stored iterator name))
          (if (nullish? method)
            (absent result (if (pair? args) (car args) (undefined)))
            (continue result (apply call-with-this method iterator args) (eq? name 'throw)))))))
  (define-own! object 'next
    (lambda args (async (result) (continue result (apply call-with-this next iterator args) #t))))
  (define-own! object 'return
    (method 'return (lambda (result value) (resolve! result (iterator-result value #t)))))
  (define-own! object 'throw
    (method 'throw (lambda (result value)
                     (close!)
                     (throw-type-error "this iterator has no method `throw`"))))
  object)

(def (async-next (it : AsyncIteration))
  (call-with-this it.next it.iterator))

(def (async-result (it : AsyncIteration) result)
  (unless (object-value? result)
    (throw-type-error "the result of an iterator has to be an object"))
  (if (truthy? (get result 'done))
    (begin (set! it.finished? #t) done)
    (get result 'value)))

;; what to await when the loop ends early
(def (async-stop! (it : AsyncIteration))
  (if it.finished?
    (undefined)
    (let (method (get-stored it.iterator 'return))
      (set! it.finished? #t)
      (if (nullish? method) (undefined) (call-with-this method it.iterator)))))
