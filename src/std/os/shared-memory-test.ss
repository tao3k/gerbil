;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; tests for std/os/shared-memory
(import :std/error
        :std/io/tempfile
        :std/test
        ./error
        ./shared-memory)
(export shared-memory-test)

;; another process, gxi running expr with this module imported; its output port
(def (open-gxi expr)
  (open-process
   [path: (path-expand "~~bin/gxi") stderr-redirection: #t
    arguments: ["-e" "(import :std/os/shared-memory)" "-e" (object->string expr)]]))

;; its line of output, or #f after 30 seconds, when it is killed
(def (gxi-line p)
  (input-port-timeout-set! p 30)
  (let (line (read-line p))
    (if (string? line)
      line
      (begin
        (shell-command (string-append "kill -KILL " (number->string (process-pid p))))
        #f))))

(def (finish-gxi p)
  (let (status (process-status p))
    (close-port p)
    status))

(def (file-size path)
  (file-info-size (file-info path)))

;; a path where shared memory lives, /dev/shm (tmpfs) when there is one: on an overlay
;; file system a lock can come off with its descriptor, and the tests would not see one kept
(def (call-with-shm-path proc)
  (parameterize ((current-temporary-directory
                  (if (file-exists? "/dev/shm") "/dev/shm" (current-temporary-directory))))
    (call-with-temporary-file-name "gerbil-shm-test-" proc)))

(def shared-memory-test
  (test-suite "test :std/os/shared-memory"
    (test-case "two mappings of one file see the same cells"
      (call-with-shm-path
       (lambda (path)
         (let* ((a (open-shared-memory path cells: 16))
                (b (open-shared-memory path)))
           (check (shared-memory-length a) => 16)
           (check (shared-memory-length b) => 16)
           (check (shared-memory-ref b 3) => 0)
           (shared-memory-set! a 3 42)
           (check (shared-memory-ref b 3) => 42)
           (check (shared-memory-add! b 3 8) => 50)
           (check (shared-memory-ref a 3) => 50)
           (check (shared-memory-ref a 15) => 0)
           (close-shared-memory! a)
           (close-shared-memory! b)))))
    (test-case "compare-and-swap changes a cell only from the value given"
      (call-with-shm-path
       (lambda (path)
         (let (m (open-shared-memory path cells: 2))
           (check (shared-memory-cas! m 0 1 5) => #f)
           (check (shared-memory-ref m 0) => 0)
           (check (shared-memory-cas! m 0 0 5) => #t)
           (check (shared-memory-ref m 0) => 5)
           ;; the largest fixnum is a value like any other
           (shared-memory-set! m 1 1152921504606846975)
           (check (shared-memory-ref m 1) => 1152921504606846975)
           (close-shared-memory! m)))))
    (test-case "opening again keeps the cells; a larger size grows the file with zeros"
      (call-with-shm-path
       (lambda (path)
         (let (m (open-shared-memory path cells: 4))
           (shared-memory-set! m 2 7)
           (close-shared-memory! m))
         (let (m (open-shared-memory path cells: 8))
           (check (shared-memory-length m) => 8)
           (check (shared-memory-ref m 2) => 7)
           (check (shared-memory-ref m 7) => 0)
           (close-shared-memory! m)))))
    (test-case "a handle made by hand touches no memory outside a mapping"
      (call-with-shm-path
       (lambda (path)
         (let* ((m (open-shared-memory path cells: 2))
                (forged (shared-memory 255 path 1000000 #t))
                ;; m's own handle, found by a value only m holds
                (_ (shared-memory-set! m 0 4242))
                (wrong (let loop ((h 0))
                         (let (candidate (shared-memory h path 1000000 #t))
                           (if (= (shared-memory-ref candidate 0) 4242)
                             candidate
                             (loop (fx1+ h)))))))
           (shared-memory-set! m 0 0)
           (check (shared-memory-ref forged 999999) => 0)
           (shared-memory-set! forged 5 1)
           (check (shared-memory-cas! forged 5 0 1) => #f)
           ;; a real handle with a length it does not have: past its cells, nothing
           (check (shared-memory-ref wrong 999999) => 0)
           (shared-memory-set! wrong 999999 1)
           (check (shared-memory-ref m 0) => 0)
           (close-shared-memory! m)))))
    (test-case "out of range, closed, and missing are errors"
      (call-with-shm-path
       (lambda (path)
         (let (m (open-shared-memory path cells: 4))
           (check-exception (shared-memory-ref m 4) ContractViolation?)
           (check-exception (shared-memory-ref m -1) ContractViolation?)
           (close-shared-memory! m)
           (close-shared-memory! m)
           (check-exception (shared-memory-ref m 0) ContractViolation?))
         (check-exception (open-shared-memory (string-append path "-none")) OSError?)
         ;; a sum past the fixnums is an error, not a wrong number
         (let (m (open-shared-memory path cells: 4))
           (shared-memory-set! m 0 1152921504606846975)
           (check-exception (shared-memory-add! m 0 1) ContractViolation?)
           (close-shared-memory! m))
         (check-exception (open-shared-memory path cells: -1) ContractViolation?))))
    (test-case "setup runs once, told whether the file is new; grow: #f maps it as it is"
      (call-with-shm-path
       (lambda (path)
         (let* ((seen [])
                (note (lambda (m new?) (set! seen (cons new? seen)))))
           (close-shared-memory! (open-shared-memory path cells: 4 setup: note))
           (close-shared-memory! (open-shared-memory path cells: 4 setup: note))
           ;; grown is not new
           (close-shared-memory! (open-shared-memory path cells: 6 setup: note))
           (check (reverse seen) => [#t #f #f]))
         (let (m (open-shared-memory path cells: 16 grow: #f))
           (check (shared-memory-length m) => 6)
           (close-shared-memory! m))
         (check (file-size path) => 48))))
    (test-case "a mapping in use leaves the file unlocked"
      (call-with-shm-path
       (lambda (path)
         (let (m (open-shared-memory path cells: 4))
           (shared-memory-set! m 1 5)
           (let (p (open-gxi `(let (m (open-shared-memory ,path))
                                (displayln (shared-memory-ref m 1)))))
             (check (gxi-line p) => "5")
             (check (finish-gxi p) => 0))
           (close-shared-memory! m)))))
    (test-case "a setup that raises leaves nothing mapped and the file unlocked"
      (call-with-shm-path
       (lambda (path)
         (let (kept #f)
           (check-exception
            (open-shared-memory path cells: 4
                                setup: (lambda (m new?) (set! kept m) (error "not this one")))
            Error?)
           (check-exception (shared-memory-ref kept 0) ContractViolation?))
         ;; another process can open it at once
         (let (p (open-gxi `(let (m (open-shared-memory ,path cells: 4))
                              (displayln (shared-memory-length m)))))
           (check (gxi-line p) => "4")
           (check (finish-gxi p) => 0)))))
    (test-case "another process waits while the file is sized and set up, and finds it set up"
      (call-with-shm-path
       (lambda (path)
         (let* ((other #f)
                (m (open-shared-memory
                    path cells: 4
                    setup: (lambda (m new?)
                             (set! other
                               (open-gxi `(let (m (open-shared-memory
                                                   ,path cells: 1000
                                                   setup: (lambda (m new?) (display new?) (display " "))))
                                            (displayln (shared-memory-length m) " " (shared-memory-ref m 0)))))
                             ;; it has started, and waits on the lock
                             (thread-sleep! 2)
                             (check (char-ready? other) => #f)
                             (shared-memory-set! m 0 77)))))
           ;; it saw the cell set up, and grew the file; ours keeps its 4 cells
           (check (gxi-line other) => "#f 1000 77")
           (check (finish-gxi other) => 0)
           (check (shared-memory-length m) => 4)
           (check (file-size path) => 8000)
           (close-shared-memory! m)))))
    (test-case "two processes opening at once with different sizes: the larger stays"
      (for-each
        (lambda (round)
          (call-with-shm-path
           (lambda (path)
             ;; each writes its last cell: a file shrunk under a mapping would kill it (SIGBUS)
             (let* ((open-at (lambda (cells)
                               (open-gxi `(let (m (open-shared-memory ,path cells: ,cells))
                                            (shared-memory-set! m ,(fx1- cells) 1)
                                            (displayln (shared-memory-length m))))))
                    (large (open-at 4096))
                    (small (open-at 8)))
               (check (gxi-line large) => "4096")
               (check (gxi-line small) => "8")
               (check (finish-gxi large) => 0)
               (check (finish-gxi small) => 0)
               (check (file-size path) => 32768)))))
        (iota 20)))))
