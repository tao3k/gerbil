;;; -*- Gerbil -*-
;;; © vyzo
;;; predefined log levels
(import :gerbil/runtime/util
        :std/iter
        :std/list/walist
        :std/sync/mutex-guard)
(export CRITICAL
        ERROR
        WARN
        INFO
        DEBUG
        VERBOSE
        string->log-level
        log-level->string
        parse-log-level-string
        set-default-log-levels!
        default-log-level
        user-log-level)

;; predefined log levels
(def CRITICAL -1)
(def ERROR     0)
(def WARN      1)
(def INFO      2)
(def DEBUG     3)
(def VERBOSE   4)

(def __level-map
  (hash
   ("CRITICAL" CRITICAL)
   ("ERROR" ERROR)
   ("WARN" WARN)
   ("INFO" INFO)
   ("DEBUG" DEBUG)
   ("VERBOSE" VERBOSE)
   ("critical" CRITICAL)
   ("error" ERROR)
   ("warn" WARN)
   ("info" INFO)
   ("debug" DEBUG)
   ("verbose" VERBOSE)
   (CRITICAL CRITICAL)
   (ERROR ERROR)
   (WARN WARN)
   (INFO INFO)
   (DEBUG DEBUG)
   (VERBOSE VERBOSE)))

(def (string->log-level (str : :string)
                        (default VERBOSE : :fixnum))
  => :fixnum
  (:- (hash-ref __level-map str default) :fixnum))

(def __level-vector
  (vector
   "CRITICAL"
   "ERROR"
   "WARN"
   "INFO"
   "DEBUG"
   "VERBOSE"))

(def (log-level->string (level : :fixnum)) => :string
  (cond
   ((fx< level CRITICAL) "CRITICAL")
   ((fx> level VERBOSE)  "VERBOSE")
   (else
    (let ()
      (declare (not safe))
      (:- (vector-ref __level-vector (fx1+ level)) :string)))))

;; Immutable CoW snapshot published atomically via `__log-levels-cell`:
;;   - Writers serialize under owned `with-owned-mutex-wait` (`__log-levels-mx`),
;;     clone the pure read-only string hash table (`make-hash-table-string` /
;;     `hash-copy`), build a new `%LogLevels`, and release-publish it.
;;   - Readers (`default-log-level`, `user-log-level`, `parse-log-level-string`)
;;     perform a single wait-free acquire load with zero mutex contention.
(defstruct %LogLevels
  ((default    :- :fixnum)
   sources
   subsystems)
  final: #t)

(def __log-levels-mx   (make-mutex 'log-levels))
(def __log-levels-cell
  (vector (%LogLevels 0 (make-hash-table-string) (wanullq))))

(defrule (%log-levels-snapshot)
  (:- (__atomic-slot-load __log-levels-cell 0 (__memory-order-code acquire)) %LogLevels))

;; log level initialization string format
;; <level>*(,<system>:<level>)*
(def (parse-log-level-string (str : :string))
  => :values
  (let ((cur-default (&%LogLevels-default (%log-levels-snapshot))))
    (match (string-split str #\,)
      ([level . sources]
       (values
        (hash-ref __level-map level cur-default)
        (map (lambda (spec)
               (match (string-split spec #\:)
                 ([source level]
                  (cons source
                        (hash-ref __level-map level cur-default)))))
             sources))))))

(def (init-log-levels! (levels : :string))
  (let ((values default sources)
        (parse-log-level-string levels))
    (with-owned-mutex-wait __log-levels-mx
      (let* ((cur (%log-levels-snapshot))
             (new-default (: default :fixnum))
             (new-sources (hash-copy (&%LogLevels-sources cur)))
             (new-subsystems (&%LogLevels-subsystems cur)))
        (for ([src . level] sources)
          (if (string-suffix? "/*" src)
            (set! new-subsystems
              (wacons new-subsystems
                      (substring src 0 (fx1- (string-length src)))
                      level))
            (hash-put! new-sources src level)))
        (__atomic-slot-exchange! __log-levels-cell 0
                                 (%LogLevels new-default new-sources new-subsystems)
                                 (__memory-order-code release))
        (void)))))

(def __default-log-levels!
  (delay-atomic
   (let (levels (getenv "GERBIL_LOG_LEVEL" #f))
     (when levels
       (init-log-levels! levels)))))

;; set the application default log levels
;; should only be called at initialization
(def (set-default-log-levels! (levels : :string))
  => :void
  (force __default-log-levels!)
  (init-log-levels! levels)
  (void))

(def (default-log-level) => :fixnum
  (force __default-log-levels!)
  (:- (&%LogLevels-default (%log-levels-snapshot)) :fixnum))

(def (user-log-level (source : :string)) => :fixnum
  (force __default-log-levels!)
  (let ((snap (%log-levels-snapshot)))
    (:- (cond
         ((hash-get (&%LogLevels-sources snap) source))
         ((wagetf (&%LogLevels-subsystems snap) (cut string-prefix? <> source)))
         (else (&%LogLevels-default snap)))
        :fixnum)))
