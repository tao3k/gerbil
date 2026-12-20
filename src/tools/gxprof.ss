;;; -*- Gerbil -*-
;;; © vyzo
;;; Rudimentary gerbil profiler
;;; Invocation: gxprof exe-module-path arg ...
;;; Imports module exe-module and executes main with arguments arg ...
;;; Output: gxprof.out in current directory on main function return
;;;         contains  continuation backtraces from thread heartbeat interrupt
;;;         as a list [[procedure-name ....] ...]

(import :gerbil/expander
        :std/cli/getopt
        ./env)
(export main)

(def (main . args)
  (call-with-getopt gxprof-main args
    program: "gxprof"
    help: "The Gerbil profiler"
    global-env-flag
    (option 'output "-o" "--output"
      help: "gxprof output file"
      default: "gxprof.out")
    (option 'heartbeat "--heartbeat"
      help: "heartbeat interval for sampling, in seconds"
      value: string->number
      default: .001)
    (flag 'eager "--eager"
      help: "walk backtraces during interrupts instead of on exit; reduces retained continuation memory")
    (flag 'ignore-kernel-frames "-k" "--ignore-kernel-frames"
      help: "ignore kernel functions in the analysis")
    (optional-argument 'module
      help: "dynamic executable module to run; analyze an existing output file if omitted")
    (rest-arguments 'module-args
      help: "arguments to pass to the executable module's main")))

(def (gxprof-main opt)
  (setup-local-env! opt)
  (let ((module (hash-get opt 'module))
        (output (hash-ref opt 'output)))
    (if module
      (let* ((ctx (import-module (module-path module) #f #t))
             (main-id (find-runtime-symbol ctx 'main))
             (main-fn (eval main-id)))
        (profile main-fn (hash-ref opt 'module-args)
                 (hash-ref opt 'heartbeat) output (hash-get opt 'eager)))
      (analyze output (hash-get opt 'ignore-kernel-frames)))))

(def (module-path str)
  (if (and (> (string-length str) 0)
           (eq? (string-ref str 0) #\:))
    (string->symbol str)
    str))

(def (find-export-binding ctx id)
  (cond
   ((find (match <>
            ((module-export _ _ 0 (eq? id)) #t)
            (else #f))
          (module-context-export ctx))
    => core-resolve-module-export)
   (else #f)))

(def (find-runtime-symbol ctx id)
  (cond
   ((find-export-binding ctx id)
    => (lambda (bind)
         (unless (runtime-binding? bind)
           (error "export is not a runtime binding" id))
         (binding-id bind)))
   (else
    (error "module does not export symbol" (expander-context-id ctx) id))))

(def (profile fun args heartbeat output (eager? #f))
  (try
   (dynamic-wind
       (cut profile-start! heartbeat eager?)
       (cut apply fun args)
       profile-end!)
     (finally
      (let (collected samples)
        (set! samples [])
        (call-with-output-file output (cut write-samples collected <> eager?))))))

(def samples [])
(def collecting? #f)
(def sample-names #f)

(def (profile-start! heartbeat eager?)
  (set! collecting? #f)
  (set! sample-names (and eager? (make-table test: eq? weak-keys: #t)))
  (##set-heartbeat-interval! heartbeat)
  (##interrupt-vector-set! 2
    (if eager? profile-heartbeat-eager! profile-heartbeat!)))

(def (profile-end!)
  (##set-heartbeat-interval! (exact->inexact 1/100))
  (##interrupt-vector-set! 2 ##thread-heartbeat!)
  (set! sample-names #f))

(def (profile-heartbeat!)
  (##continuation-capture
   (lambda (cont)
     ;; Walk the captured continuations after the profiled procedure exits.
     (set! samples (cons cont samples))
     (##thread-heartbeat!))))

(def (profile-heartbeat-eager!)
  ;; Walking a stack can span another timer tick. Do not recursively sample
  ;; the collector or switch threads until this sample has been completed.
  (unless collecting?
    (set! collecting? #t)
    ;; Capture before installing the cleanup frame so it does not obscure the
    ;; interrupted procedure in top-frame statistics.
    (##continuation-capture
     (lambda (cont)
       (unwind-protect
         ;; Creator procedures can close over workload data; retain names only.
         (set! samples (cons (map sample-name (continuation->sample cont)) samples))
         (set! collecting? #f))
       (##thread-heartbeat!)))))

(def (sample-name trace)
  (let (cached (table-ref sample-names trace absent-value))
    (if (eq? cached absent-value)
      (let (name (##procedure-name trace))
        (table-set! sample-names trace name)
        name)
      cached)))

(def (continuation->sample cont)
  (let lp ((cont (##continuation-next-frame cont #t)) (bt []))
    (if cont
      (let (trace (##continuation-creator cont))
        (lp (##continuation-next-frame cont #t)
            (cons trace bt)))
      (reverse bt))))

(def (write-samples samples port eager?)
  (def traces (make-hash-table-eq))

  (def (trace->name trace)
    (cond
     ((hash-get traces trace))
     (else
      (let (name (##procedure-name trace))
        (hash-put! traces trace name)
        name))))

  (let (samples/names
        (if eager? samples
          (map (lambda (sample)
                 (map trace->name (continuation->sample sample)))
               samples)))
    (write samples/names port)))

(def (analyze file ignore-kernel-frames?)
  (displayln "... analyzing " file)
  (analyze-samples (call-with-input-file file read) ignore-kernel-frames?))

(def (analyze-samples samples ignore-kernel-frames?)
  (def sample-count
    (length samples))
  (def (pct cont-samples)
    (number->string
     (/ (inexact->exact (round (* 100000 (/ cont-samples sample-count))))
        1000.0)))
  (def (display-aggregate agg)
    (for-each
      (match <>
        ([cont . cont-samples]
         (displayln cont ": " cont-samples " [" (pct cont-samples) "%]")))
      agg))

  (let (top (count-top samples ignore-kernel-frames?))
    (displayln "Top Continuation Samples")
    (displayln "------------------------")
    (display-aggregate top))

  (let (callgraph (aggregate-callgraph samples ignore-kernel-frames?))
    (displayln)
    (displayln "Call Graph Samples")
    (displayln "------------------")
    (display-aggregate callgraph)))

(def (analyze-update-samples! ht cont ignore-kernel-frames?)
  (def (kernel-frame? cont)
    (memq cont
          '(##interp-procedure-wrapper
            ##dynamic-wind
            ##dynamic-env-bind
            ##kernel-handlers
            ##load-vm
            ##repl-debug
            ##repl-debug-main
            ##repl-within
            ##eval-within
            ##with-no-result-expected
            ##with-no-result-expected-toplevel
            ##check-heap
            ##nontail-call-for-leap
            ##nontail-call-for-step
            ##trace-generate
            ##thread-check-interrupts!
            ##thread-interrupt!
            ##thread-execute-and-end!
            ##thread-resume-execution!
            ##thread-sleep!
            ##thread-call)))
  (unless (and ignore-kernel-frames? (kernel-frame? cont))
    (hash-update! ht cont fx1+ 0)))

(def (analyze-sort-samples! lst)
  (list-sort! (lambda (a b) (> (cdr a) (cdr b))) lst))

(def (count-top samples ignore-kernel-frames?)
  (def ht (make-hash-table-eq))
  (let lp ((rest samples))
    (match rest
      ([[fun . _] . rest]
       (analyze-update-samples! ht fun ignore-kernel-frames?)
       (lp rest))
      (else
       (analyze-sort-samples! (hash->list ht))))))

(def (aggregate-callgraph samples ignore-kernel-frames?)
  (def ht (make-hash-table-eq))
  (let lp ((rest samples))
    (match rest
      ([hd . rest]
       (for-each (cut analyze-update-samples! ht <> ignore-kernel-frames?) hd)
       (lp rest))
      (else
       (analyze-sort-samples! (hash->list ht))))))
