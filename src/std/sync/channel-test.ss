;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; :std/sync/channel test

(import ./channel
        :std/test
        :std/error
        :std/iter/interface
        :std/struct/queue)
(export channel-test)

(definstance NumberChannel (ChannelOf :fixnum))
(definstance IterableChannel (ChannelOf Iterable))
(definstance AnyChannel (ChannelOf :t))

(def (channel-reader ch count)
  (let lp ((i 0))
    (if (fx< i count)
      (let (next (channel-get ch))
        (check next => i)
        (lp (fx1+ i)))
      (let (next (channel-get ch))
        (check next => #!eof))))
  (void))

(def (channel-writer ch count)
  (let lp ((i 0))
    (when (fx< i count)
      (channel-put ch i)
      (lp (fx1+ i))))
  (channel-close ch)
  (void))

(def (channel-sync-reader ch count)
  (let lp ((i 0))
    (if (fx< i count)
      (let (next (channel-get ch))
        (match next
          ([thread . token]
           (thread-send thread token)
           (lp i))
          (else
           (check next => i)
           (lp (fx1+ i)))))
      (let (next (channel-get ch))
        (match next
          ([thread . token]
           (thread-send thread token)
           (lp i))
          (else
           (check next => #!eof))))))
  (void))

(def (channel-sync-writer ch count)
  (let lp ((i 0))
    (when (fx< i count)
      (if (channel-try-put ch i)
        (lp (fx1+ i))
        (let (token (gensym))
          (channel-sync ch (cons (current-thread) token))
          (check (thread-receive) => token)
          (lp i)))))
  (channel-close ch)
  (void))

(def (do-thread-join! thr)
  (try
   (thread-join! thr)
   (catch (uncaught-exception? e)
     (raise (uncaught-exception-reason e)))))

(def channel-test
  (test-suite "test :std/sync/channel"
    (test-case "a named channel validates sends before locking or publishing a batch"
      (let (ch (NumberChannel 1))
        (for-each (lambda (put)
                    (check-exception (put ch 'wrong) contract-violation-error?))
                  [channel-put channel-try-put channel-sync])
        (let (send (car [channel-sync*]))
          (check-exception (send ch 1 2 'wrong) contract-violation-error?))
        (check (channel-try-get ch 'empty) => 'empty)
        (check (channel-get ch 0 'timeout) => 'timeout)
        (channel-sync ch 1)
        (channel-sync* ch 2 3)
        (channel-close ch)
        (check (channel-get ch) => 1)
        (check (channel-get ch) => 2)
        (check (channel-try-get ch) => 3)
        (check (channel-get ch) => #!eof)))
    (test-case "batch sends keep adapted values and accept any value for :t"
      (let ((ch (IterableChannel)) (q (Queue)))
        (channel-sync* ch q q)
        (check (channel-get ch) ? Iterable?)
        (check (channel-get ch) ? Iterable?))
      (let (ch (AnyChannel))
        (channel-sync* ch)
        (channel-sync* ch #f 42 'end)
        (check [(channel-get ch) (channel-get ch) (channel-get ch)] => [#f 42 'end])))
    (test-case "test timeouts of a full put and an empty get"
      (def ch (make-channel 1))
      (check (channel-put ch 'a) => #t)
      ;; A deadline read as seconds from now would wait for decades: fail, not hang.
      (let (worker (spawn-thread
                    (lambda ()
                      [(channel-put ch 'b 0.2) (channel-get ch) (channel-get ch 0.2 'empty)])))
        (check (thread-join! worker 10 'timeout) => [#f 'a 'empty])))
    (test-case "test concurrent buffering"
      (def ch (make-channel 10))
      (let ((rd (spawn channel-reader ch 100))
            (wr (spawn channel-writer ch 100)))
        (thread-sleep! 1)
        (check (do-thread-join! rd) ? void?)
        (check (do-thread-join! wr) ? void?)))

    (test-case "test delayed writer buffering"
      (def ch (make-channel 10))
      (let* ((rd (spawn channel-reader ch 100))
             (_ (thread-sleep! 1))
             (wr (spawn channel-writer ch 100)))
        (thread-sleep! 1)
        (check (do-thread-join! rd) ? void?)
        (check (do-thread-join! wr) ? void?)))

    (test-case "test delayed reader buffering"
      (def ch (make-channel 10))
      (let* ((wr (spawn channel-writer ch 100))
             (_ (thread-sleep! 1))
             (rd (spawn channel-reader ch 100)))
        (thread-sleep! 1)
        (check (do-thread-join! rd) ? void?)
        (check (do-thread-join! wr) ? void?)))

    (test-case "test reader-writer sync buffering"
      (def ch (make-channel 10))
      (let* ((wr (spawn channel-sync-writer ch 100))
             (_ (thread-sleep! 1))
             (rd (spawn channel-sync-reader ch 100)))
        (thread-sleep! 1)
        (check (do-thread-join! rd) ? void?)
        (check (do-thread-join! wr) ? void?)))))
