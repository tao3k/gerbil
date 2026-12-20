;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; logging macro regressions
(import :std/error
        :std/list/walist
        :std/log
        :std/test)
(export macros-test)

;; Observe formatting without changing exception->string or starting a logger.
(defstruct formatting-probe
  ((calls : :fixnum)
   (fail? : :boolean))
  final: #t)

(defmethod {display-exception formatting-probe}
  (lambda (self port)
    (set! (formatting-probe-calls self)
      (fx1+ (formatting-probe-calls self)))
    (when (formatting-probe-fail? self)
      (raise 'formatting-failed))
    (display "formatted exception" port)))

(def macros-test
  (test-suite "logging macros"
    (test-case "success preserves results without evaluating the logger"
      (def calls 0)
      (def result (list 'result))
      (check-eq?
       (log-errors (raise 'unexpected-logger)
         (set! calls (fx1+ calls))
         result)
       result)
      (check calls => 1)
      (check (log-errors (raise 'unexpected-logger) #f) => #f)
      (check (log-errors (raise 'unexpected-logger) (void)) => (void)))

    (test-case "success forwards zero and multiple values"
      (check
       (call-with-values
        (lambda () (log-errors void (values)))
        list)
       => [])
      (check
       (call-with-values
        (lambda () (log-errors void (values 1 #f 'three)))
        list)
       => [1 #f 'three]))

    (test-case "procedure logger catches arbitrary raised values including false"
      (for-each
       (lambda (e)
         (def calls 0)
         (def logger-evaluations 0)
         (def captured #f)
         (def (capture message exception: detail)
           (set! calls (fx1+ calls))
           (set! captured [message detail])
           (values 'ignored 'results))
         (check
          (log-errors (begin
                        (set! logger-evaluations (fx1+ logger-evaluations))
                        capture)
            (raise e))
          => (void))
         (check calls => 1)
         (check logger-evaluations => 1)
         (check captured => ["unhandled exception" (exception->string e)]))
       (list (Error "body failed") 'raised-symbol "raised string" #f)))

    (test-case "macro logger and body run once and formatting runs once"
      (def body-calls 0)
      (def log-calls 0)
      (def captured #f)
      (def e (formatting-probe 0 #f))
      (defrule (capture message exception: detail)
        (begin
          (set! log-calls (fx1+ log-calls))
          (set! captured [message detail])
          'ignored))
      (check
       (log-errors capture
         (set! body-calls (fx1+ body-calls))
         (raise e)
         (set! body-calls 100))
       => (void))
      (check body-calls => 1)
      (check log-calls => 1)
      (check (formatting-probe-calls e) => 1)
      (check captured => ["unhandled exception" "formatted exception"]))

    (test-case "logger failures propagate without retry including raised false"
      (for-each
       (lambda (failure)
         (def calls 0)
         (def (fail message exception: detail)
           (set! calls (fx1+ calls))
           (raise failure))
         (check
          (with-catch
           list
           (lambda ()
             (log-errors fail (raise 'body-failed))
             'not-raised))
          => [failure])
         (check calls => 1))
       ['logger-failed #f]))

    (test-case "deflogr skips disabled formatting and propagates enabled failures"
      (def level CRITICAL)
      (def records [])
      (def e (formatting-probe 0 #t))
      (def (get-level) level)
      (def (capture-record record)
        (set! records (cons record records)))
      (deflogr capture ERROR "macros-test" get-level capture-record)
      (check (log-errors capture (raise e)) => (void))
      (check (formatting-probe-calls e) => 0)
      (check records => [])
      (set! level ERROR)
      (check
       (with-catch
        list
        (lambda ()
          (log-errors capture (raise e))
          'not-raised))
       => ['formatting-failed])
      (check (formatting-probe-calls e) => 1)
      (check records => [])
      (set! (formatting-probe-fail? e) #f)
      (check (log-errors capture (raise e)) => (void))
      (check (formatting-probe-calls e) => 2)
      (check (length records) => 1)
      (let (record (car records))
        (check (Record-level record) => ERROR)
        (check (Record-source record) => "macros-test")
        (check (Record-msg record) => "unhandled exception")
        (check (walist->list (Record-data record))
               => (list (cons exception: "formatted exception")))))

    (test-case "caller can suppress logger failures for critical cleanup"
      (def calls 0)
      (def (fail message exception: detail)
        (set! calls (fx1+ calls))
        (raise 'logger-failed))
      (check (ignore-errors (log-errors fail (raise 'cleanup-failed)))
             => (void))
      (check calls => 1))))
