;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/test
        ./duration)
(export duration-test)

(def duration-test
  (test-suite "Durations and expiry times"
    (test-case "whole seconds and unit suffixes"
      (for-each
       (lambda (input seconds)
         (check (string->duration input) => seconds)
         (check (string->expiry input 1000) => (+ 1000 seconds)))
       '("30s" " 5m " "3h" "1d" "0s")
       '(30 300 10800 86400 0))
      (check (string->expiry "300" 1000) => 300)
      (check (string->expiry "0" 1000) => 0)
      (check-exception (string->duration "300") ContractViolation?))
    (test-case "fractional seconds survive conversion to absolute time"
      (for-each
       (lambda (input seconds)
         (check (string->duration input) => seconds)
         (check (string->expiry input 1700000000.0) => (+ 1700000000 seconds)))
       '(".5s" "1.5m" "250ms" "10us" "1ns")
       '(1/2 90 1/4 1/100000 1/1000000000))
      (check (string->expiry "1700000000.001") => 1700000000001/1000))
    (test-case "UTC dates and leap days"
      (check (string->expiry "1970-01-01") => 0)
      (check (string->expiry "2024-02-29") => 1709164800)
      (for-each
       (lambda (input) (check (string->expiry input) => 1700000000))
       '("2023-11-14 22:13:20" "2023-11-14T22:13:20" "2023-11-14T22:13:20Z")))
    (test-case "reject invalid dates, units and trailing input"
      (for-each
       (lambda (input) (check-exception (string->expiry input) ContractViolation?))
       '("2023-02-29" "2024-04-31" "2024-13-01" "2024-01-01T25:00:00Z"
         "" "-3h" "1..5m" "30xs" "5m later" "#x12" "2024-01-01x")))))
