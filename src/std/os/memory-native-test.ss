;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Native memory probe smoke test for platform QA
(import :std/test
        :std/os/error
        ./memory
        ./memory-native)
(export memory-native-test)

(def memory-native-test
  (test-suite "test :std/os/memory-native"
    (test-case "native probe returns an exact byte count or an OS error"
      (if (or (cond-expand (bsd #t) (else #f))
              ;; DragonFly is not currently included in the expander's bsd feature.
              (string-prefix? "dragonfly" (symbol->string (caddr (system-type)))))
        (begin
         ;; Darwin/BSD QA must exercise the public dispatch as well as the shim.
         ;; Consecutive snapshots need not be equal, and zero is legitimate.
         (for-each
          (lambda (probe)
            (let (bytes (probe))
              (check (exact-integer? bytes) => #t)
              (check (<= 0 bytes #x7fffffffffffffff) => #t)))
          [native-available-memory available-memory]))
        ;; Linux uses procfs; other unimplemented native targets report ENOSYS.
        (check-exception (native-available-memory) OSError?)))))
