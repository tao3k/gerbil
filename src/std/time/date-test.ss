;;; -*- Gerbil -*-
;;; © vyzo
;;; tests for std/time/date
(import :std/test
        :std/error
        ./date)
(export date-test)

(def date-test
  (test-suite "test :std/time/date"

    (test-case "test current-date roundtrip"
      (let (d1 (current-date))
        (def str (date->string d1))
        (def d2 (string->date str))
        (check (Date-sec d1) => (Date-sec d2))
        (check (Date-min d1) => (Date-min d2))
        (check (Date-hour d1) => (Date-hour d2))
        (check (Date-mday d1) => (Date-mday d2))
        (check (Date-mon d1) => (Date-mon d2))
        (check (Date-year d1) => (Date-year d2))))

    (test-case "test seconds->date roundtrip"
      (def timestamp 1700000000) ;; Tue, 14 Nov 2023 22:13:20 UTC
      (def d (seconds->date timestamp))
      (def str (date->string d))
      (check str => "2023-11-14 22:13:20")
      (check (date->seconds d) => timestamp))

    (test-case "test date->string with known timestamp and formats"
      (def timestamp 1680000000) ;; Tue, 28 Mar 2023 10:40:00 UTC
      (def d (seconds->date timestamp))
      (check (date->string d "%Y-%m-%d") => "2023-03-28")
      (check (date->string d "%H:%M:%S") => "10:40:00")
      (check (date->string d "%Y-%m-%d %H:%M:%S") => "2023-03-28 10:40:00")
      (check (date->string d "%A, %B %d") => "Tuesday, March 28"))

    (test-case "test string->date parse failures"
      (check-exception (string->date "not a date") ContractViolation?)
      (check-exception
       (string->date "2023-11-14 trailing" "%Y-%m-%d")
       ContractViolation?))

    (test-case "test date->string long format buffer growth and empty format"
      (def d (seconds->date 1680000000))
      (check (date->string d "") => "")
      (let* ((pad (make-string 320 #\x))
             (fmt (string-append pad "%Y-%m-%d"))
             (out (date->string d fmt)))
        (check (string-length out) => 330)
        (check out => (string-append pad "2023-03-28"))))

    (test-case "test string->date NUL-terminated boundary safety"
      (let loop ((i 0))
        (when (fx< i 64)
          (let ((d (string->date "2026-12-02" "%Y-%m-%d")))
            (check (Date-year d) => 126)
            (check (Date-mon d) => 11)
            (check (Date-mday d) => 2))
          (loop (fx+ i 1)))))))
