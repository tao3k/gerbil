;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Native available-memory estimates for Darwin and BSD
(import :std/ffi
        :std/os/error)
(export native-available-memory)

(C-include-file "memory-native.h")

(def-C-lambda native-memory-bytes () int64 "gerbil_available_memory")

;; The C boundary returns bytes or negative errno, never a truncated fixnum.
;; do-syscall64 retries EINTR and preserves OS failures as OSError.
(def (native-available-memory)
  => :integer
  (do-syscall64 (native-memory-bytes)))
