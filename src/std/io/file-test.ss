;;; -*- Gerbil -*-
;;; © vyzo
;;; file io test
(import :std/error
        :std/os/device
        :std/os/error
        :std/os/fcntl
        :std/os/file
        :std/os/flock
        :std/os/pipe
        :std/sync/barrier
        :std/time/timeout
        :std/test
        ./interface
        ./bio/api
        ./file
        ./tempfile)
(export file-io-test)

(def text "the quick brown fox jumped over the fence")
(def text-length (string-length text))
(def file-lock-test-flags (fxior O_RDWR O_CREAT))
(def file-lock-test-mode #o600)

(def (try-file-lock (path : :string) (op : :fixnum))
  => (Maybe :fixnum)
  (let (dev (open-file-device path file-lock-test-flags file-lock-test-mode))
    (unwind-protect
      (flock dev op)
      (device-close dev))))

(def file-io-test
  (test-suite "file io"
    (test-case "file-reader"
      (call-with-temporary-file-name "text"
       (lambda (tmp)
         ;; first create the input file
         (call-with-output-file tmp
           (lambda (port) (display text port)))
         ;; read the file using a reader
         (let* ((buf (make-u8vector 1024))
                (rd (open-file-reader tmp)))
           (check (Reader-read rd buf) => text-length)
           (check (subu8vector buf 0 text-length) => (string->utf8 text))
           (Reader-close rd)))))

    (test-case "buffered file reader"
      (call-with-temporary-file-name "text"
       (lambda (tmp)
         ;; first create the input file
         (call-with-output-file tmp
           (lambda (port) (display text port)))
         ;; read the file one char at a time using a buffered reader
         (let* ((rd (open-file-reader tmp))
                (brd (open-buffered-reader rd)))
           (let lp ((i 0))
             (when (fx< i text-length)
               (check (BufferedReader-read-char-utf8 brd)  => (string-ref text i))
               (lp (fx+ i 1))))
           (check (BufferedReader-read-char-utf8 brd) ? eof-object?)
           (BufferedReader-close brd)))))

    (test-case "file writer"
      (call-with-temporary-file-name "text"
       (lambda (tmp)
         ;; write the file
         (let (wr (open-file-writer tmp))
           (check (Writer-write wr (string->utf8 text)) => text-length)
           (Writer-close wr))
         ;; read the file and make sure it matches the expected text
         (check (read-file-string tmp) => text))))

    (test-case "buffered file writer"
      (call-with-temporary-file-name "text"
       (lambda (tmp)
         ;; write the file
         (let* ((wr (open-file-writer tmp))
                (bwr (open-buffered-writer wr)))
           (check (BufferedWriter-write bwr (string->utf8 text)) => text-length)
           (BufferedWriter-close bwr))
         ;; read the file and make sure it matches the expected text
         (check (read-file-string tmp) => text))))

    (test-case "file seek"
      (call-with-temporary-file-name "text"
        (lambda (tmp)
          (let* ((wr (open-file-writer tmp))
                 (re (open-file-reader tmp))
                 (buf (make-u8vector 3)))
            (Seeker-seek wr 8 SEEK_SET)
            (check (Writer-write wr #u8(1 123 255)) => 3)
            (Reader-read re buf)
            (check buf => #u8(0 0 0))
            (Seeker-seek re 8 SEEK_SET)
            (Reader-read re buf)
            (check buf => #u8(1 123 255))
            (Seeker-seek wr -1 SEEK_CUR)
            (Writer-write wr #u8(55))
            (Seeker-seek re 8 SEEK_SET)
            (Reader-read re buf)
            (check buf => #u8(1 123 55))
            (Seeker-seek re -3 SEEK_CUR)
            (Seeker-seek wr -2 SEEK_CUR)
            (Writer-write wr #u8(6))
            (Reader-read re buf)
            (check buf => #u8(1 6 55))))))

    (test-case "locked file io"
      (call-with-temporary-file-name "text"
        (lambda (tmp)
          (call-with-output-file tmp
            (lambda (port) (display text port)))

          (let (io (open-input-file-io/lock tmp O_RDONLY 0))
            (unwind-protect
              (begin
                (check (InputFileIO? io) => #t)
                (check (try-file-lock tmp LOCK_SH) => 0)
                (check (try-file-lock tmp LOCK_EX) => #f))
              (Closer-close io)))
          (check (try-file-lock tmp LOCK_EX) => 0)

          (let (io (open-output-file-io/lock tmp O_WRONLY 0))
            (unwind-protect
              (begin
                (check (OutputFileIO? io) => #t)
                (check (try-file-lock tmp LOCK_SH) => #f))
              (Closer-close io)))
          (check (try-file-lock tmp LOCK_EX) => 0)

          (let (io (open-input-output-file-io/lock tmp O_RDWR 0))
            (unwind-protect
              (begin
                (check (InputOutputFileIO? io) => #t)
                (check (try-file-lock tmp LOCK_SH) => #f))
              (Closer-close io)))
          (check (try-file-lock tmp LOCK_EX) => 0))))

    (test-case "locked file reader and writer"
      (call-with-temporary-file-name "text"
        (lambda (tmp)
          (call-with-output-file tmp
            (lambda (port) (display text port)))

          (let* ((buf (make-u8vector 1024))
                 (reader (open-file-reader/lock tmp)))
            (unwind-protect
              (begin
                (check (try-file-lock tmp LOCK_SH) => 0)
                (check (try-file-lock tmp LOCK_EX) => #f)
                (check (Reader-read reader buf) => text-length)
                (check (subu8vector buf 0 text-length) => (string->utf8 text)))
              (Reader-close reader)))
          (check (try-file-lock tmp LOCK_EX) => 0)

          (let (writer (open-file-writer/lock tmp))
            (unwind-protect
              (begin
                (check (try-file-lock tmp LOCK_SH) => #f)
                (check (Writer-write writer (string->utf8 text)) => text-length))
              (Writer-close writer)))
          (check (try-file-lock tmp LOCK_EX) => 0)
          (check (read-file-string tmp) => text))))

    (test-case "locked file timeout"
      (call-with-temporary-file-name "text"
        (lambda (tmp)
          (call-with-output-file tmp (lambda (port) (void)))
          (let (owner (open-output-file-io/lock tmp O_WRONLY 0))
            (unwind-protect
              (check-exception (open-file-reader/lock tmp .01) Timeout?)
              (Closer-close owner)))
          (check (try-file-lock tmp LOCK_EX) => 0))))

    (test-case "locked writer truncates only after acquiring the lock"
      (call-with-temporary-file-name "text"
        (lambda (tmp)
          (call-with-output-file tmp
            (lambda (port) (display text port)))
          (let (owner (open-output-file-io/lock tmp O_WRONLY 0))
            (unwind-protect
              (begin
                (check-exception
                 (let (writer (open-file-writer/lock tmp .01))
                   (Writer-close writer))
                 Timeout?)
                ;; Check while the original owner still holds its lock.
                (check (read-file-string tmp) => text)
                (check (try-file-lock tmp LOCK_EX) => #f))
              (Closer-close owner)))
          (let (writer (open-file-writer/lock tmp))
            (unwind-protect
              (begin
                (check (read-file-string tmp) => "")
                (check (try-file-lock tmp LOCK_EX) => #f)
                (check (Writer-write writer (string->utf8 "new")) => 3))
              (Writer-close writer)))
          (check (read-file-string tmp) => "new")
          (check (try-file-lock tmp LOCK_EX) => 0))))

    (test-case "call-with locked files"
      (call-with-temporary-file-name "text"
        (lambda (tmp)
          (call-with-output-file tmp
            (lambda (port) (display text port)))

          (check
           (call-with-file-reader/lock
            tmp
            (lambda (reader)
              (check (try-file-lock tmp LOCK_SH) => 0)
              (check (try-file-lock tmp LOCK_EX) => #f)
              'reader-result))
           => 'reader-result)
          (check (try-file-lock tmp LOCK_EX) => 0)

          (check-exception
           (call-with-file-writer/lock
            tmp
            (lambda (writer)
              (check (try-file-lock tmp LOCK_SH) => #f)
              (error "expected test error")))
           true)
          (check (try-file-lock tmp LOCK_EX) => 0))))

    (test-case "SMP concurrent FileIO read/write vs close and OS fd recycling"
      (let ((nworkers 8))
        (let round-loop ((round 0))
          (when (fx< round 16)
            (let-values (((in-dev out-dev) (pipe)))
              (let* ((reader (Reader (InputFileIO dev: in-dev)))
                     (writer (Writer (OutputFileIO dev: out-dev)))
                     (bar (make-barrier (fx+ nworkers 1)))
                     (workers
                      (map (lambda (i)
                             (spawn/name `(smp-file-io ,round ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (with-catch
                                  (lambda (e)
                                    (unless (or (io-closed-error? e)
                                                (io-error? e)
                                                (os-error? e))
                                      (raise e)))
                                  (lambda ()
                                    (case (fxmodulo i 4)
                                      ((0)
                                       (let ((buf (make-u8vector 16 0)))
                                         (Reader-read reader buf 0 16 0)))
                                      ((1)
                                       (Writer-write writer #u8(1 2 3 4)))
                                      ((2)
                                       (Reader-close reader)
                                       (Writer-close writer))
                                      (else
                                       ;; Open and close a fresh pipe concurrently to stress OS fd reuse
                                       (let-values (((r2 w2) (pipe)))
                                         (unwind-protect
                                           (begin
                                             (device-write w2 #u8(42) 0 1)
                                             (let ((b (make-u8vector 1 0)))
                                               (device-wait-input! r2 (timeout->deadline 1))
                                               (check (device-read r2 b 0 1) => 1)
                                               (check (u8vector-ref b 0) => 42)))
                                           (begin
                                             (device-close r2)
                                             (device-close w2))))))))
                                 'ok)))
                           (iota nworkers))))
                (barrier-post! bar)
                (barrier-wait! bar)
                (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                (ignore-errors (Reader-close reader))
                (ignore-errors (Writer-close writer))))
            (round-loop (fx+ round 1))))))

    (test-case "M21: InputFileIO partial read followed by EOF raises PrematureEndOfInput"
      (let ((path (string-append "/tmp/gerbil-m21-eof-" (number->string (##os-getpid)) ".bin")))
        (unwind-protect
          (begin
            (call-with-output-file path (lambda (p) (write-subu8vector #u8(1 2 3) 0 3 p)))
            (let ((rd (open-file-reader path)))
              (unwind-protect
                (let ((buf (make-u8vector 10 0)))
                  ;; Requesting 5 required bytes from a 3-byte file must raise PrematureEndOfInput
                  (check-exception (Reader-read rd buf 0 10 5) PrematureEndOfInput?))
                (Reader-close rd))))
          (when (file-exists? path)
            (ignore-errors (delete-file path))))))

    (test-case "M24: tempfile dir mode 0700, raw is-Writer? open-buffered-writer, string-port buf >= 4"
      (call-with-temporary-directory "m24-mode"
        (lambda (dir)
          (check (fxand (file-info-mode (file-info dir)) #o777) => #o700)))
      (call-with-temporary-file-name "m24-raw-wr"
        (lambda (tmp)
          (let* ((raw-io (open-output-file-io tmp (fxior O_WRONLY O_CREAT O_TRUNC) #o600))
                 (bw (open-buffered-writer raw-io)))
            (unwind-protect
              (begin
                (BufferedWriter-write bw (string->utf8 "raw-ok"))
                (BufferedWriter-flush bw))
              (BufferedWriter-close bw)))
          (check (read-file-string tmp) => "raw-ok")))
      (check-exception
       (open-string-port-buffered-reader (open-input-string "hi") 3)
       ContractViolation?)
      (check-exception
       (open-string-port-buffered-reader (open-input-string "hi") (make-u8vector 2))
       ContractViolation?)
      (check-exception
       (let ((spw (open-string-port-buffered-writer (open-output-string))))
         (BufferedWriter-write-u8 spw #xc3)
         (BufferedWriter-close spw))
       IOError?))))
