;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Compiled native support for ffi-test: a module with C-initialize.
(import :std/ffi)
(export c-initialized)

(C-declare "enum { ffi_test_initial = 4 };"
           "static int ffi_test_initialized = ffi_test_initial;")
(C-initialize "ffi_test_initialized *= 10;"
              "ffi_test_initialized += 2;")

;; 42 only if both fragments ran in source order at module load.
(def-C-lambda c-initialized () int "___return(ffi_test_initialized);")
