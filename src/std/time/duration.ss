;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/string/misc
        :std/text/pregexp
        ./date
        ./time)
(export string->duration
        string->expiry)

(def quantity-rx
  (pregexp "^([0-9]+(?:\\.[0-9]+)?|\\.[0-9]+)(ns|us|ms|s|m|h|d)?$"))

;; Keep decimal fractions exact, including when scaling subsecond units.
(def (decimal-value str)
  (string->number (string-append "#e" str)))

(def (duration-seconds count unit)
  (* (decimal-value count)
     (case unit
       (("ns") 1/1000000000)
       (("us") 1/1000000)
       (("ms") 1/1000)
       (("s")  1)
       (("m")  60)
       (("h")  3600)
       (("d")  86400))))

(def (string->duration (str : :string))
  => (:- :real)
  (match (pregexp-match quantity-rx (string-trim str))
    ([_ count (? string? unit)] (duration-seconds count unit))
    (else (raise-bad-argument string->duration "expected a duration with a unit" str))))

(def (utc-date-seconds text)
  (def fmt
    (case (string-length text)
      ((10) "%Y-%m-%d")
      ((19) (if (char=? (string-ref text 10) #\T) "%Y-%m-%dT%H:%M:%S" "%Y-%m-%d %H:%M:%S"))
      ((20) "%Y-%m-%dT%H:%M:%SZ")
      (else (raise-bad-argument string->expiry "expected Unix seconds, a UTC date or a duration" text))))
  (let (seconds (date->seconds (string->date text fmt)))
    ;; timegm normalizes invalid dates such as April 31.
    (unless (equal? (date->string (seconds->date seconds) fmt) text)
      (raise-bad-argument string->expiry "invalid UTC date" text))
    seconds))

;; An unsuffixed number is an absolute Unix time. Only a duration uses base.
(def (string->expiry (str  : :string)
                     (base : :real := (##current-time-point)))
  => (:- :real)
  (let (text (string-trim str))
    (match (pregexp-match quantity-rx text)
      ([_ count #f] (decimal-value count))
      ([_ count unit] (+ (exact base) (duration-seconds count unit)))
      (else (utc-date-seconds text)))))
