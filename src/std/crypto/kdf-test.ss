;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; test for :std/crypto/kdf
(import :std/test
        :std/error
        :std/crypto/kdf
        :std/crypto/error
        :std/encoding/hex)
(export kdf-test)

(def (hash pass salt size N r p . options)
  (hex-encode (apply scrypt (string->utf8 pass) (string->utf8 salt) size N r p options)))

;; The number of open file descriptors, where /proc says it.
(def (open-fds)
  (and (file-exists? "/proc/self/fd")
       (length (directory-files "/proc/self/fd"))))

(def kdf-test
  (test-suite "test :std/crypto/kdf"
    (test-case "the vectors of RFC 7914"
      (check (hash "" "" 64 16 1 1)
             => (string-append "77d6576238657b203b19ca42c18a0497f16b4844e3074ae8dfdffa3fede21442"
                               "fcd0069ded0948f8326a753a0fc81f17e8d3e0fb2e0d3628cf35e20c38d18906"))
      (check (hash "password" "NaCl" 64 1024 8 16)
             => (string-append "fdbabe1c9d3472007856e7190d01e9fe7c6ad7cbc8237830e77376634b373162"
                               "2eaf30d92e22a3886ff109279d9830dac727afb94a83ee6d8360cbdfa2cc0640")))
    (test-case "a short output"
      (check (hash "password" "NaCl" 8 1024 8 16) => "fdbabe1c9d347200"))
    ;; in JavaScript, scrypt runs on the calling thread, and the others wait for it
    (cond-expand
     (,(compilation-target? C)
      (test-case "the other threads run while it works"
        (let* ((ticks 0)
               (ticker (spawn (lambda ()
                                (let loop ()
                                  (thread-sleep! .01)
                                  (set! ticks (+ ticks 1))
                                  (loop)))))
               (start (time->seconds (current-time))))
          (scrypt (string->utf8 "password") (string->utf8 "salt") 32 131072 8 1)
          (let (seconds (- (time->seconds (current-time)) start))
            (thread-terminate! ticker)
            ;; a tick every 10 ms; half of them is plenty, none if it blocks
            (check (> ticks (* 50 seconds)) => #t)))))
     (,(compilation-target? js)))
    (test-case "several at once, with one worker and with four"
      (def (four-at-once)
        (let* ((one (lambda (salt) (hash "password" salt 32 65536 8 1)))
               (alone (one "salt 0"))
               (threads (map (lambda (n)
                               (spawn (lambda () (one (string-append "salt " (number->string n))))))
                             [0 1 2 3]))
               (hashes (map thread-join! threads)))
          (check (car hashes) => alone)
          (let (distinct (make-hash-table))
            (for-each (cut hash-put! distinct <> #t) hashes)
            (check (hash-length distinct) => 4))))
      (four-at-once)
      (parameterize ((scrypt-workers 4))
        (four-at-once))
      ;; the workers over one exit, and the one left still works
      (check (hash "password" "NaCl" 8 1024 8 16) => "fdbabe1c9d347200"))
    (test-case "without workers, on the calling thread"
      (parameterize ((scrypt-workers 0))
        (check (hash "password" "NaCl" 8 1024 8 16) => "fdbabe1c9d347200")
        (check-exception (scrypt (string->utf8 "p") (string->utf8 "s") 32 1000 8 1)
                         libcrypto-error?)
        (cond-expand
         (,(compilation-target? C)
          ;; With a single processor, synchronous scrypt holds up other Scheme
          ;; threads; under multi-processor SMP other processors continue to run.
          (when (fx= (##current-vm-processor-count) 1)
            (let* ((ticks 0)
                   (ticker (spawn (lambda ()
                                    (let loop ()
                                      (thread-sleep! .01)
                                      (set! ticks (+ ticks 1))
                                      (loop))))))
              (scrypt (string->utf8 "password") (string->utf8 "salt") 32 131072 8 1)
              (let (seen ticks)
                (thread-terminate! ticker)
                (check (< seen 3) => #t)))))
         (,(compilation-target? js)))))
    (test-case "the number of workers is a fixnum, 0 or more"
      (check-exception (parameterize ((scrypt-workers -1)) #t) error?)
      (check-exception (parameterize ((scrypt-workers (expt 2 31))) #t) error?)
      (check-exception (parameterize ((scrypt-workers 'many)) #t) error?))
    (test-case "invalid numeric arguments fail before submission"
      ;; Call through apply to exercise the checked entry even when compiled.
      (def (rejected . args)
        (let (e (with-catch values (lambda () (apply scrypt #u8(1 2) #u8(3 4) args))))
          (check (ContractViolation? e) => #t)
          (check (ormap u8vector? (Error-irritants e)) => #f)))
      (let (before (open-fds))
        (rejected -1 16 1 1)
        (rejected 8 -1 1 1)
        (rejected 8 16 -1 1)
        (rejected 8 16 1 -1)
        (rejected 8 16 1 1 maxmem: -1)
        (rejected 8 16 1 1 maxmem: (expt 2 64))
        (check (open-fds) => before)))
    (test-case "a job that fails in OpenSSL leaks nothing"
      ;; N must be a power of 2; the worker reports the error, or the calling thread does
      (def (failed)
        (let (e (with-catch values (cut scrypt #u8(1 2) #u8(3 4) 32 1000 1 1)))
          (check (libcrypto-error? e) => #t)
          (check (ormap u8vector? (Error-irritants e)) => #f)))
      ;; a C thread closes its end of the pipe just after it wakes the caller
      (def (settled-fds) (thread-sleep! .2) (open-fds))
      (let (before (settled-fds))
        (for-each (lambda (workers)
                    (parameterize ((scrypt-workers workers))
                      (for-each (lambda (n) (failed)) (iota 20))))
                  [0 1 4])
        (check (settled-fds) => before)))
    (test-case "errors are LibCryptoErrors"
      ;; N must be a power of 2, and the memory has a limit
      (check-exception (scrypt (string->utf8 "p") (string->utf8 "s") 32 1000 8 1)
                       libcrypto-error?)
      (check-exception (scrypt (string->utf8 "p") (string->utf8 "s") 32 131072 8 1
                               maxmem: (* 1024 1024))
                       libcrypto-error?))
    (test-case "no file descriptors stay open"
      ;; a C thread closes its end of the pipe just after it wakes the caller
      (def (settled-fds) (thread-sleep! .2) (open-fds))
      (let (before (settled-fds))
        (for-each (lambda (n) (scrypt (string->utf8 "p") (string->utf8 "s") 16 16 1 1))
                  (iota 200))
        (with-catch void (cut scrypt (string->utf8 "p") (string->utf8 "s") 16 1000 1 1))
        (check (settled-fds) => before)))
    (test-case "a thread that waits for it can be terminated"
      (let (waiting (spawn (lambda ()
                             (scrypt (string->utf8 "password") (string->utf8 "salt") 32
                                     131072 8 1))))
        (thread-sleep! .05)
        (thread-terminate! waiting)
        ;; the C thread finishes on its own, then another call works
        (thread-sleep! 1)
        (check (hash "password" "NaCl" 8 1024 8 16) => "fdbabe1c9d347200")))))
