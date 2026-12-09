;;; -*- Gerbil -*-
;;; © vyzo
;;; chunked io tests
(import :std/test
        :std/error
        :std/io
        :std/io/bio/buffer
        :std/sync/barrier
        :std/sync/channel
        ./chunked)
(export chunked-test)

(defstruct m23-blocking-src (ch closed-count) final: #t)
(defmethod {read m23-blocking-src}
  (lambda (self out start end need)
    (let ((v (channel-get (m23-blocking-src-ch self))))
      (if (eq? v 'closed)
        (raise-io-closed m23-blocking-src "closed")
        0))))
(defmethod {close m23-blocking-src}
  (lambda (self)
    (set! (m23-blocking-src-closed-count self)
      (fx+ (m23-blocking-src-closed-count self) 1))
    (channel-try-put (m23-blocking-src-ch self) 'closed)))

(def chunked-test
  (test-suite "chunked io"
    (test-case "writer"
      (def mem-writer
        (open-buffered-writer #f))
      (def chunked-writer
        (open-chunked-writer
         mem-writer))

      (check (Writer-write chunked-writer (string->utf8 "the "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "quick "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "brown "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "fox."))
             ? fixnum?)
      (buffer-detach! chunked-writer)

      (check (get-memory-output-string-utf8 mem-writer)
             => "4\r\nthe \r\n6\r\nquick \r\n6\r\nbrown \r\n4\r\nfox.\r\n0\r\n\r\n"))

    (test-case "empty writer"
      (def mem-writer
        (open-buffered-writer #f))
      (def chunked-writer
        (open-chunked-writer
         mem-writer))

      (check (Writer-write chunked-writer (string->utf8 ""))
             => 0)
      (check (get-memory-output-string-utf8 mem-writer #f)
             => "")
      (buffer-detach! chunked-writer)
      (buffer-detach! chunked-writer)

      (check (get-memory-output-string-utf8 mem-writer)
             => "0\r\n\r\n"))

    (test-case "reader"
      (def mem-reader
        (open-buffered-reader
         (string->utf8
          "4\r\nthe \r\n6\r\nquick \r\n6\r\nbrown \r\n4\r\nfox.\r\n0\r\n\r\n")))
      (def chunked-reader
        (open-chunked-reader
         mem-reader))

      (check (utf8->string (read-all-from-reader chunked-reader))
             => "the quick brown fox."))

    (test-case "reader multi-chunk need > remaining, empty chunk rejection, and trailer consumption"
      ;; Read across a 4-byte + 6-byte chunk boundary with need=8 (> first chunk's remaining=4).
      (let* ((mr (open-buffered-reader
                  (string->utf8 "4\r\nABCD\r\n6\r\nEFGHIJ\r\n0\r\n\r\nNEXT")))
             (cr (open-chunked-reader mr))
             (buf (make-u8vector 10 0)))
        (check (Reader-read cr buf 0 10 8) => 10)
        (check (utf8->string buf) => "ABCDEFGHIJ")
        (check (Reader-read cr buf 0 10 0) => 0)
        ;; Terminating CRLF after 0\r\n must be consumed, leaving "NEXT" intact on underlying reader.
        (let ((tail (make-u8vector 4 0)))
          (check (BufferedReader-read mr tail 0 4 4) => 4)
          (check (utf8->string tail) => "NEXT")))
      ;; Empty chunk size line "\r\n" must raise IOError (no silent EOF / smuggling).
      (let* ((mr (open-buffered-reader (string->utf8 "\r\n")))
             (cr (open-chunked-reader mr)))
        (check-exception (read-all-from-reader cr) IOError?)))

    (test-case "SMP concurrent chunked reader/writer close vs detach storm"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores)))
        (let loop ((round 0))
          (when (fx< round 12)
            (let* ((mw (open-buffered-writer #f))
                   (cw (open-chunked-writer mw))
                   (mr (open-buffered-reader
                        (string->utf8 "4\r\ntest\r\n0\r\n\r\n")))
                   (cr (open-chunked-reader mr))
                   (bar (make-barrier (fx+ nworkers 1)))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-chunked ,round ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (case (fxmodulo i 4)
                                   ((0) (ignore-errors (buffer-detach! cw)))
                                   ((1) (ignore-errors (Closer-close cw)))
                                   ((2) (ignore-errors (buffer-detach! cr)))
                                   (else (ignore-errors (Closer-close cr))))
                                 'ok))
                             acc))
                        acc))))
              (Writer-write cw (string->utf8 "hi"))
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
              (ignore-errors (Closer-close mw))
              (ignore-errors (Closer-close mr)))
            (loop (fx+ round 1))))))

    (test-case "M23: mid-chunk PrematureEndOfInput, post-close IOClosed, and non-deadlocking close vs blocked read"
      ;; 1. Truncated mid-chunk EOF raises PrematureEndOfInput (never silent truncation)
      (let* ((mr (open-buffered-reader (string->utf8 "a\r\nabc")))
             (cr (open-chunked-reader mr))
             (buf (make-u8vector 16 0)))
        (check (Reader-read cr buf 0 3 0) => 3)
        (check-exception (Reader-read cr buf 0 16 0) PrematureEndOfInput?))
      ;; 2. Closer-close must not forge EOF (subsequent read raises IOClosed)
      (let* ((mr (open-buffered-reader (string->utf8 "4\r\ntest\r\n0\r\n\r\n")))
             (cr (open-chunked-reader mr))
             (buf (make-u8vector 8 0)))
        (Closer-close cr)
        (check-exception (Reader-read cr buf 0 8 0) Closed?))
      ;; 3. Concurrent close while another thread is blocked inside Reader-read
      ;;    must close the underlying reader outside self.mx without deadlocking
      (let* ((ch (make-channel))
             (src (make-m23-blocking-src ch 0))
             (blocking-reader (open-buffered-reader (Reader src)))
             (cr (open-chunked-reader blocking-reader))
             (started (make-barrier 2))
             (reader-th
              (spawn/name 'm23-chunked-blocked-read
                (lambda ()
                  (barrier-post! started)
                  (barrier-wait! started)
                  (with-catch (lambda (e) (or (Closed? e) (IOError? e)))
                    (lambda ()
                      (Reader-read cr (make-u8vector 8 0) 0 8 1)
                      #f))))))
        (barrier-post! started)
        (barrier-wait! started)
        (thread-sleep! 0.02)
        (Closer-close cr)
        (Closer-close cr)
        (check (thread-join! reader-th 5.0 'hung) => #t)
        (check (m23-blocking-src-closed-count src) => 1)))))
