;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 21.4 Date Objects
;;;
;;; A time value is a fixnum with the milliseconds since 1970, or +nan.0. The arithmetic is with
;;; exact integers. The time zone is the one of the system, from the files of the tz database.
(import :std/error
        ../object ../operator ../runtime ../pattern ./define ./object)
(export Date Date.prototype JSDate? JSDate-time new-date iso-string invalid)

(defstruct (JSDate JSObject) (time)
  final: #t)

(def Date.prototype (new-object))
(add-class-name! JSDate? "Date")

(def (check-date x)
  (unless (JSDate? x) (throw-type-error "this is not a Date"))
  x)
(def (date-time x) (JSDate-time (check-date x)))

(def (current-time-value)
  (let (seconds (time->seconds (current-time)))
    (inexact->exact (floor (* 1000 seconds)))))

;;; 21.4.1 Overview of Date Objects and Definitions of Abstract Operations

(def DAY 86400000)

;; 21.4.1.3 and the next ones: the number of the day, where 0 is 1970-01-01. A year starts in March
;; here, so that the leap day is last. The month is from 0, and can be any integer.
(def (make-day year month date)
  (let* ((year (+ year (quotient-floor month 12))) (month (modulo month 12))
         (y (if (< month 2) (1- year) year))
         (era (quotient-floor y 400)) (yoe (- y (* era 400)))
         (doy (quotient (+ (* 153 (modulo (+ month 10) 12)) 2) 5))
         (doe (+ (* yoe 365) (quotient yoe 4) (- (quotient yoe 100)) doy)))
    (+ (* era 146097) doe -719468 (1- date))))

(def (quotient-floor a b) (quotient (- a (modulo a b)) b))

;; the year, the month from 0, and the day of the month
(def (day->date day)
  (let* ((z (+ day 719468)) (era (quotient-floor z 146097)) (doe (- z (* era 146097)))
         (yoe (quotient (- doe (quotient doe 1460) (- (quotient doe 36524)) (quotient doe 146096)) 365))
         (doy (- doe (- (+ (* 365 yoe) (quotient yoe 4)) (quotient yoe 100))))
         (mp (quotient (+ (* 5 doy) 2) 153))
         (month (modulo (+ mp 2) 12)))
    (values (+ yoe (* era 400) (if (< month 2) 1 0))
            month
            (1+ (- doy (quotient (+ (* 153 mp) 2) 5))))))

(def (week-day day) (modulo (+ 4 day) 7))

;; a time as #(year month date hours minutes seconds milliseconds)
(def (time->fields t)
  (let* ((ms (modulo t DAY)) (day (quotient (- t ms) DAY)))
    (let ((values year month date) (day->date day))
      (vector year month date (quotient ms 3600000) (modulo (quotient ms 60000) 60)
              (modulo (quotient ms 1000) 60) (modulo ms 1000)))))
(def (fields->time f)
  (def (at i) (vector-ref f i))
  (+ (* DAY (make-day (at 0) (at 1) (at 2))) (* 3600000 (at 3)) (* 60000 (at 4)) (* 1000 (at 5)) (at 6)))

;; 21.4.1.31 TimeClip
(def (time-clip t)
  (if (and t (<= -8640000000000000 t 8640000000000000)) t +nan.0))

;; “ToIntegerOrInfinity”, where what isn't finite is #f
(def (finite-integer x)
  (let (n (to-number x))
    (cond
     ((fixnum? n) n)
     ((flfinite? n) (inexact->exact (fltruncate n)))
     (else #f))))

;; the time for the arguments: a year, and what comes after it; #f without a valid one
(def (arguments->time args)
  (let* ((numbers (map finite-integer args)) (fields (vector 1970 0 1 0 0 0 0)))
    (and (andmap identity numbers)
         (let (year (car numbers))
           (let loop ((rest numbers) (i 0))
             (when (and (pair? rest) (< i 7))
               (vector-set! fields i (car rest))
               (loop (cdr rest) (1+ i))))
           ;; 21.4.1.30 MakeFullYear
           (when (<= 0 year 99) (vector-set! fields 0 (+ 1900 year)))
           (fields->time fields)))))

;;; 21.4.1.19 Time Zone Identifiers and the like
;;;
;;; A zone has the times when the offset changes, the (offset . name) from each of them, the first
;;; one, and a procedure for the time after the last, or #f. All of these are in seconds.

(defstruct Zone ((times : :vector) (kinds : :vector) first rule)
  final: #t)

(def utc-kind '(0 . "UTC"))
(def utc-zone (make-Zone #() #() utc-kind #f))

(def local-zone
  (let (zone #f)
    (lambda ()
      (unless zone
        (set! zone (with-catch (lambda (e) #f) load-zone))
        (unless zone (set! zone utc-zone)))
      zone)))

(def (load-zone)
  (let* ((name (getenv "TZ" #f))
         (name (and name (if (string-prefix? ":" name) (substring name 1 (string-length name)) name))))
    (cond
     ((not name) (read-zone "/etc/localtime"))
     ((string-empty? name) utc-zone)
     ((string-prefix? "/" name) (read-zone name))
     ((and (not (string-contains name "..")) (file-exists? (string-append "/usr/share/zoneinfo/" name)))
      (read-zone (string-append "/usr/share/zoneinfo/" name)))
     ((parse-rule name) => (lambda (rule) (make-Zone #() #() (rule 0) rule)))
     (else utc-zone))))

;; the format of RFC 9636: a part with times of 32 bits, the same with 64 bits, and a rule
(def (read-zone path)
  (let (bytes (call-with-input-file path
                (lambda (port)
                  (let* ((buffer (make-u8vector 200000)) (n (read-subu8vector buffer 0 200000 port)))
                    (subu8vector buffer 0 n)))))
    (def (integer at size)
      (let loop ((i 0) (n 0))
        (if (< i size)
          (loop (1+ i) (+ (* n 256) (u8vector-ref bytes (+ at i))))
          (if (>= n (expt 2 (1- (* 8 size)))) (- n (expt 2 (* 8 size))) n))))
    ;; what the header at `at` counts
    (def (counts at) (map (lambda (i) (integer (+ at 20 (* 4 i)) 4)) (iota 6)))
    (def (data-size counts size)
      (with ([utc standard leap times types chars] counts)
        (+ (* times size) times (* types 6) chars (* leap (+ size 4)) standard utc)))
    (def (zone at size rule)
      (with ([_ __ ___ times types chars] (counts at))
        (let* ((start (+ at 44)) (indexes (+ start (* times size)))
               (kinds (+ indexes times)) (names (+ kinds (* 6 types))))
          (def (name i)
            (let loop ((i (+ names i)) (cs []))
              (let (c (u8vector-ref bytes i))
                (if (zero? c) (list->string (reverse cs)) (loop (1+ i) (cons (integer->char c) cs))))))
          (def (kind i)
            (let (at (+ kinds (* 6 i))) (cons (integer at 4) (name (u8vector-ref bytes (+ at 5))))))
          (let (all (list->vector (map kind (iota types))))
            (make-Zone (list->vector (map (lambda (i) (integer (+ start (* i size)) size)) (iota times)))
                       (list->vector (map (lambda (i) (vector-ref all (u8vector-ref bytes (+ indexes i)))) (iota times)))
                       (vector-ref all 0) rule)))))
    (if (< (u8vector-ref bytes 4) 50)  ; version 1 has no more than the first part
      (zone 0 4 #f)
      (let* ((second (+ 44 (data-size (counts 0) 4)))
             (footer (+ second 44 (data-size (counts second) 8) 1))
             (rule (bytes->string (subu8vector bytes footer (1- (u8vector-length bytes))))))
        (zone second 8 (parse-rule rule))))))

;;; the rule in the variable TZ of POSIX, such as PST8PDT,M3.2.0,M11.1.0

(def (pattern-groups pattern text (start 0) (sticky? #f))
  (let (found (match-pattern pattern text start sticky?))
    (and found
         (map (lambda (i)
                (let ((from (vector-ref found (* 2 i))) (to (vector-ref found (1+ (* 2 i)))))
                  (and from to (substring text from to))))
              (iota (quotient (vector-length found) 2))))))
(def (pattern text (flags "")) (compile-pattern text flags error))

(def rule-pattern
  (let ((name "(<[^>]+>|[A-Za-z]+)") (time "([+-]?[\\d:]+)"))
    (pattern (string-append "^" name time "(?:" name time "?(?:,([^,/]+)(?:/" time ")?,([^,/]+)(?:/" time ")?)?)?$"))))
(def day-pattern (pattern "^(?:M(\\d+)\\.(\\d+)\\.(\\d+)|(J?)(\\d+))$"))

;; a procedure from a time to the (offset . name), or #f
(def (parse-rule text)
  (match (pattern-groups rule-pattern text)
    ([_ name offset summer-name summer-offset from from-time to to-time]
     (let* ((standard (cons (- (parse-seconds offset)) (rule-name name)))
            (summer (and summer-name
                         (cons (if summer-offset (- (parse-seconds summer-offset)) (+ 3600 (car standard)))
                               (rule-name summer-name)))))
       (if summer
         (let ((start (rule-time (or from "M3.2.0") from-time (car standard)))
               (end (rule-time (or to "M11.1.0") to-time (car summer))))
           (lambda (t)
             (let* ((year (vector-ref (time->fields (* 1000 (+ t (car standard)))) 0))
                    (start (start year)) (end (end year)))
               (if (if (< start end) (and (<= start t) (< t end)) (or (<= start t) (< t end)))
                 summer
                 standard))))
         (lambda (t) standard))))
    (else #f)))

(def (rule-name name)
  (if (string-prefix? "<" name) (substring name 1 (1- (string-length name))) name))

(def (parse-seconds text)
  (let* ((negative? (string-prefix? "-" text))
         (text (if (or negative? (string-prefix? "+" text)) (substring text 1 (string-length text)) text))
         (seconds (let loop ((parts (map string->number (string-split text #\:))) (unit 3600))
                    (if (null? parts) 0 (+ (* unit (car parts)) (loop (cdr parts) (quotient unit 60)))))))
    (if negative? (- seconds) seconds)))

;; a procedure from a year to the time in seconds
(def (rule-time day time offset)
  (let (seconds (- (if time (parse-seconds time) 7200) offset))
    (def day-of
      (match (pattern-groups day-pattern day)
        ([_ month week week-day* julian n]
         (if month
           (let ((month (1- (string->number month))) (week (string->number week)) (wanted (string->number week-day*)))
             (lambda (year)
               (let* ((first (make-day year month 1))
                      (day (+ first (modulo (- wanted (week-day first)) 7) (* 7 (1- week)))))
                 ;; week 5 is the last one
                 (if (>= day (make-day year (1+ month) 1)) (- day 7) day))))
           (let (n (string->number n))
             (lambda (year)
               (if (string-empty? julian)
                 (+ (make-day year 0 1) n)
                 ;; J60 is always March 1
                 (let (march (make-day year 2 1))
                   (if (>= n 60) (+ march (- n 60)) (+ (make-day year 0 1) (1- n)))))))))
        (else (error "invalid time zone rule" day))))
    (lambda (year) (+ (* 86400 (day-of year)) seconds))))

;; the (offset . name) at a time in UTC
(def (zone-kind (zone : Zone) t)
  (let* ((seconds (quotient-floor t 1000)) (times zone.times) (n (vector-length times)))
    (cond
     ((and zone.rule (or (= n 0) (>= seconds (vector-ref times (1- n))))) (zone.rule seconds))
     ((or (= n 0) (< seconds (vector-ref times 0))) zone.first)
     (else
      ;; the last one that isn't after it
      (let loop ((low 0) (high n))
        (if (= (1+ low) high)
          (vector-ref zone.kinds low)
          (let (middle (quotient (+ low high) 2))
            (if (<= (vector-ref times middle) seconds) (loop middle high) (loop low middle)))))))))

(def (offset-at t) (* 1000 (car (zone-kind (local-zone) t))))

;; 21.4.1.25 LocalTime
(def (local-time t) (+ t (offset-at t)))

;; 21.4.1.26 UTC: when a local time is there twice, it's the first one, and when it isn't there,
;; “t_local is interpreted using the time zone offset before the transition”
(def (utc-time t)
  (let* ((before (offset-at (- t DAY))) (after (offset-at (+ t DAY))) (first (- t before)))
    (cond
     ((= (offset-at first) before) first)
     ((= (offset-at (- t after)) after) (- t after))
     (else first))))

;;; 21.4.1.32 Date Time String Format

(def iso-pattern
  (pattern (string-append "^([+-]\\d{6}|\\d{4})(?:-(\\d\\d)(?:-(\\d\\d))?)?"
                          "(?:T(\\d\\d):(\\d\\d)(?::(\\d\\d)(?:[.,](\\d+))?)?(?:(Z)|([+-])(\\d\\d):(\\d\\d))?)?$")))

;; 21.4.3.2 Date.parse: a time value
(def (parse-date text)
  (let (text (trim text))
    (match (pattern-groups iso-pattern text)
      ([_ year month date hour minute second fraction z sign zone-hour zone-minute]
       (def (number x default) (if x (string->number x) default))
       (let ((month (number month 1)) (date (number date 1)) (hour* (number hour 0)) (minute (number minute 0))
             (second (number second 0)) (ms (parse-fraction fraction)))
         (if (or (equal? year "-000000") (not (<= 1 month 12)) (not (<= 1 date 31)) (> hour* 24) (> minute 59) (> second 59)
                 (and (= hour* 24) (> (+ minute second ms) 0)))
           +nan.0
           (let (t (fields->time (vector (string->number year) (1- month) date hour* minute second ms)))
             (time-clip
              (cond
               (sign (- t (zone-offset sign zone-hour zone-minute)))
               ;; “When the UTC offset representation is absent, date-only forms are interpreted as a
               ;; UTC time and date-time forms are interpreted as a local time.”
               ((or z (not hour)) t)
               (else (utc-time t))))))))
      (else (time-clip (parse-other-date text))))))

(def (parse-fraction text)
  (if text (string->number (substring (string-append text "00") 0 3)) 0))
(def (zone-offset sign hour minute)
  (* (if (equal? sign "-") -60000 60000) (+ (* 60 (string->number hour)) (if minute (string->number minute) 0))))

;;; “If the String does not conform to that format the function may fall back to any
;;; implementation-specific heuristics”: what toString and toUTCString give, and dates as they're
;;; written in America.

(def month-names '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec"))
(def day-names '("Sun" "Mon" "Tue" "Wed" "Thu" "Fri" "Sat"))
(def zone-names '(("GMT" . 0) ("UTC" . 0) ("UT" . 0) ("Z" . 0) ("EST" . -5) ("EDT" . -4) ("CST" . -6) ("CDT" . -5)
                  ("MST" . -7) ("MDT" . -6) ("PST" . -8) ("PDT" . -7)))

(def part-pattern
  (pattern (string-append "(?:[\\s,]|\\([^)]*\\))*(?:"
                          "(\\d+):(\\d+)(?::(\\d+)(?:\\.(\\d+))?)?"  ; a time
                          "|(\\d+)/(\\d+)(?:/(\\d+))?"               ; month/day/year
                          "|(\\d+)-(\\d+)-(\\d+)"                    ; year-month-day
                          "|([+-])(\\d\\d):?(\\d\\d)?"               ; an offset
                          "|-?(\\d+)(?:st|nd|rd|th)?"
                          "|-?([A-Za-z]+)\\.?"
                          "|$)")))

(def (parse-other-date text)
  (def size (string-length text))
  (let loop ((at 0) (numbers []) (month #f) (time #f) (half #f) (zone #f))
    (def found (match-pattern part-pattern text at #t))
    (def (again numbers month time half zone)
      (loop (vector-ref found 1) numbers month time half zone))
    (match (and found (pattern-groups part-pattern text at #t))
      ([_ hour minute second fraction m d y year month* date sign zone-hour zone-minute number word]
       (def n string->number)
       (cond
        (hour
         (and (not time)
              (again numbers month [(n hour) (n minute) (if second (n second) 0) (parse-fraction fraction)] half zone)))
        (m (and (null? numbers) (again [(if y (full-year y) 2001) (n d)] (1- (n m)) time half zone)))
        (year (and (null? numbers) (again [(full-year year) (n date)] (1- (n month*)) time half zone)))
        (sign
         (and time (again numbers month time half (zone-offset sign zone-hour zone-minute))))
        (number
         (again [(if (and (pair? numbers) (null? (cdr numbers))) (full-year number) (n number)) . numbers]
                month time half zone))
        (word
         (let* ((up (string-upcase word)) (start (substring word 0 (min 3 (string-length word))))
                (index (lambda (names) (name-index start names))))
           (cond
            ((member up '("AM" "PM")) (and time (again numbers month time up zone)))
            ((assoc up zone-names) => (lambda (p) (again numbers month time half (* 3600000 (cdr p)))))
            ((equal? up "T") (again numbers month time half zone))
            ((index month-names) => (lambda (i) (again numbers i time half zone)))
            ((index day-names) (again numbers month time half zone))
            (else #f))))
        ((< (vector-ref found 1) size) #f)
        (else
         (match numbers
           ([year date]
            ;; 2020 Jan 5
            (let* ((swap? (and (> date 31) (<= year 31)))
                   (year* (if swap? date year)) (date (if swap? year date)))
              (with ([hour minute second ms] (or time [0 0 0 0]))
                (let (hour (cond
                            ((not half) hour)
                            ((not (<= 1 hour 12)) 99)
                            (else (+ (modulo hour 12) (if (equal? half "PM") 12 0)))))
                  (and month (<= 0 month 11) (<= 1 date 31) (<= hour 24) (<= minute 59) (<= second 59)
                       (let (t (fields->time (vector year* month date hour minute second ms)))
                         (if zone (- t zone) (utc-time t))))))))
           (else #f)))))
      (else #f))))

(def (name-index name names)
  (let loop ((names names) (i 0))
    (cond ((null? names) #f) ((string-ci=? (car names) name) i) (else (loop (cdr names) (1+ i))))))

(def (full-year text)
  (let (n (string->number text))
    (if (> (string-length text) 2) n (+ n (if (< n 50) 2000 1900)))))

;;; 21.4.4.41 ToDateString

(def (pad n size)
  (let (text (number->string (abs n)))
    (string-append (if (< n 0) "-" "") (make-string (max 0 (- size (string-length text))) #\0) text)))

(def (field-week-day f) (week-day (make-day (vector-ref f 0) (vector-ref f 1) (vector-ref f 2))))

(def (time-text f)
  (string-append (pad (vector-ref f 3) 2) ":" (pad (vector-ref f 4) 2) ":" (pad (vector-ref f 5) 2)))
(def (day-text f)
  (string-append (list-ref day-names (field-week-day f)) " " (list-ref month-names (vector-ref f 1)) " "
                 (pad (vector-ref f 2) 2) " " (pad (vector-ref f 0) 4)))
(def (zone-text t)
  (let* ((kind (zone-kind (local-zone) t)) (minutes (quotient (abs (car kind)) 60)))
    (string-append " GMT" (if (< (car kind) 0) "-" "+") (pad (quotient minutes 60) 2) (pad (modulo minutes 60) 2)
                   " (" (cdr kind) ")")))

(def invalid "Invalid Date")
(defrule (with-valid (t time) body ...)
  (let (t time) (if (flonum? t) invalid (let () body ...))))

(def (date->string t)
  (with-valid (t t)
    (let (f (time->fields (local-time t)))
      (string-append (day-text f) " " (time-text f) (zone-text t)))))

;; 21.4.4.36 toISOString
(def (iso-string t)
  (let* ((f (time->fields t)) (year (vector-ref f 0)))
    (string-append
     (if (<= 0 year 9999) (pad year 4) (string-append (if (< year 0) "-" "+") (pad (abs year) 6)))
     "-" (pad (1+ (vector-ref f 1)) 2) "-" (pad (vector-ref f 2) 2)
     "T" (time-text f) "." (pad (vector-ref f 6) 3) "Z")))

;; without ECMA-402 these are always as in en-US
(def (locale-day f)
  (string-append (number->string (1+ (vector-ref f 1))) "/" (number->string (vector-ref f 2)) "/"
                 (number->string (vector-ref f 0))))
(def (locale-time f)
  (let (hour (vector-ref f 3))
    (string-append (number->string (1+ (modulo (1- hour) 12))) ":" (pad (vector-ref f 4) 2) ":" (pad (vector-ref f 5) 2)
                   (if (< hour 12) " AM" " PM"))))

;;; 21.4.2 The Date Constructor

(def (new-date t (proto Date.prototype))
  => JSDate
  (make-JSDate proto empty-shape #() #t t))

(def Date
  (make-constructor 'Date Date.prototype
                    (lambda _ (date->string (current-time-value)))
                    (lambda (new-target . args)
                      (new-date
                       (match args
                         ([] (current-time-value))
                         ([x]
                          (if (JSDate? x)
                            (JSDate-time x)
                            (let (x (to-primitive x))
                              (if (string? x) (parse-date x) (time-clip (finite-integer x))))))
                         (else
                          (let (t (arguments->time args)) (time-clip (and t (utc-time t))))))
                       (prototype-for new-target Date.prototype)))))

(def-functions Date
  ((now) (current-time-value))
  ((parse text) (parse-date (to-string text)))
  ((UTC . args) (time-clip (arguments->time (if (null? args) [(undefined)] args)))))

;;; 21.4.4 Properties of the Date Prototype Object

(def (def-date-method! name f (length 0))
  (define-own! Date.prototype name (method->property f (make-info name length)) HIDDEN))

;; (get-field name i local?) for each field, and (set-fields name i last local?): the arguments are
;; for the fields from i to the last
(def (def-getter! name get local?)
  (def-date-method! name
    (lambda (this . _)
      (let (t (date-time this))
        (if (flonum? t) t (get (time->fields (if local? (local-time t) t))))))))

(def (def-setter! name i last local?)
  (def-date-method! name
    (lambda (this . args)
      (let* ((t (date-time this)) (numbers (map finite-integer (if (null? args) [(undefined)] args)))
             ;; only setFullYear makes an invalid date valid
             (t (cond ((not (flonum? t)) (if local? (local-time t) t)) ((= i 0) 0) (else #f)))
             (new (and t (andmap identity numbers)
                       (let (fields (time->fields t))
                         (let loop ((rest numbers) (i i))
                           (when (and (pair? rest) (<= i last))
                             (vector-set! fields i (car rest))
                             (loop (cdr rest) (1+ i))))
                         (fields->time fields))))
             (new (time-clip (if (and new local?) (utc-time new) new))))
        (set! (JSDate-time this) new)
        new))
    (1+ (- last i))))

(for-each
 (lambda (field)
   (with ([name i last] field)
     (for-each
      (lambda (prefix local?)
        (def (full verb) (string->symbol (string-append verb prefix name)))
        (def-getter! (full "get") (lambda (f) (vector-ref f i)) local?)
        (def-setter! (full "set") i last local?))
      '("" "UTC") '(#t #f))))
 '(("FullYear" 0 2) ("Month" 1 2) ("Date" 2 2) ("Hours" 3 6) ("Minutes" 4 6) ("Seconds" 5 6) ("Milliseconds" 6 6)))
(def-getter! 'getDay field-week-day #t)
(def-getter! 'getUTCDay field-week-day #f)
;; B.2.3.1
(def-getter! 'getYear (lambda (f) (- (vector-ref f 0) 1900)) #t)

(def (minutes ms)
  (let (n (/ ms 60000)) (if (fixnum? n) n (exact->inexact n))))

(def-methods Date.prototype
  ((getTime this) (date-time this))
  ((valueOf this) (date-time this))
  ((setTime this t)
   (check-date this)
   (let (t (time-clip (finite-integer t)))
     (set! (JSDate-time this) t)
     t))
  ((getTimezoneOffset this)
   (let (t (date-time this)) (if (flonum? t) t (minutes (- t (local-time t))))))
  ((toString this) (date->string (date-time this)))
  ((toDateString this) (with-valid (t (date-time this)) (day-text (time->fields (local-time t)))))
  ((toTimeString this)
   (with-valid (t (date-time this)) (string-append (time-text (time->fields (local-time t))) (zone-text t))))
  ((toISOString this)
   (let (t (date-time this))
     (if (flonum? t) (throw-range-error "Invalid time value") (iso-string t))))
  ((toUTCString this)
   (with-valid (t (date-time this))
     (let (f (time->fields t))
       (string-append (list-ref day-names (field-week-day f)) ", " (pad (vector-ref f 2) 2) " "
                      (list-ref month-names (vector-ref f 1)) " " (pad (vector-ref f 0) 4) " " (time-text f) " GMT"))))
  ((toJSON this)
   (let (t (to-primitive this 'number))
     (if (and (flonum? t) (not (flfinite? t))) [] (property-value (apply-property this 'toISOString [])))))
  ((toLocaleDateString this) (with-valid (t (date-time this)) (locale-day (time->fields (local-time t)))))
  ((toLocaleTimeString this) (with-valid (t (date-time this)) (locale-time (time->fields (local-time t)))))
  ((toLocaleString this)
   (with-valid (t (date-time this))
     (let (f (time->fields (local-time t))) (string-append (locale-day f) ", " (locale-time f))))))
(define-own! Date.prototype 'toGMTString (get-stored Date.prototype 'toUTCString) HIDDEN)

;; 21.4.4.45 Date.prototype [ %Symbol.toPrimitive% ]
(define-own! Date.prototype Symbol.toPrimitive
  (method->property
   (lambda (this (hint (undefined)) . _)
     (unless (object-value? this) (throw-type-error "this is not an object"))
     (unless (member hint '("default" "string" "number")) (throw-type-error "invalid hint"))
     (let loop ((names (if (equal? hint "number") '(valueOf toString) '(toString valueOf))))
       (if (null? names)
         (throw-type-error "can't convert an object to a primitive value")
         (let* ((f (get this (car names))) (value (if (procedure? f) (call-with-this f this) this)))
           (if (object-value? value) (loop (cdr names)) value)))))
   (make-info "[Symbol.toPrimitive]" 1))
  CONFIGURABLE)
