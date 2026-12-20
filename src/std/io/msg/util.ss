;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Message I/O implementation utilities
(import :std/error)
(export maximum-message-size-limit
        check-message-size-limit
        message-buffer-capacity)

;; 32-bit Gambit has signed 30-bit fixnums. The rounded frame capacity
;; must stay below 2^29, so payload plus prefix is at most 2^28.
(def maximum-message-size-limit 268435452)

(def (check-message-size-limit (where : :t)
                              (limit : :fixnum))
  => :fixnum
  (unless (fx<= 0 limit maximum-message-size-limit)
    (raise-contract-violation where "message limit exceeds portable frame capacity"
                              limit maximum: maximum-message-size-limit))
  limit)

(def (message-buffer-capacity (size : :fixnum))
  => :fixnum
  (fxshift 1 (fxlength (fx- size 1))))
