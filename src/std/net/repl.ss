;;; -*- Gerbil -*-
;;; © gerbil-mcp contributors
;;; Network debug REPL — remote introspection over TCP.

(import :std/error
        :std/log
        :std/crypto/libcrypto
        :std/sync/atomic
        :std/sync/threads)
(export start-repl-server!
        stop-repl-server!
        taint! untaint!)

(extern namespace: #f
  macro-repl-context-level
  macro-repl-channel-last-owner-set!
  ##user-interrupt-current-thread!
  replx)

(deflogger log name: "/net/repl")

(defstruct repl-server-state
  ((mutex   : :mutex)
   (clients : :list)
   (closed? : :boolean)
   (sock    :- :t))
  final: #t)

(defstruct repl-state
  ((client          :- :t)
   (channel         : :t)
   (reader          :? :thread)
   (reader-started? : :boolean)
   (eof             : :boolean)
   (in-rd           :- :t)
   (in-wr           :- :t)
   (phase           : :fixnum)
   (exit-repl       :- :t)
   (thread          :? :thread))
  final: #t)

(def __taint-mx (make-mutex 'repl-taint))

(def (repl-state-close-in-wr! (state : repl-state))
  => :void
  (let ((in-wr (struct-atomic-swap! repl-state state in-wr #f acquire-release)))
    (when in-wr (ignore-errors (close-output-port in-wr)))
    (void)))

(def (repl-state-close-ports! (state : repl-state))
  => :void
  (let ((in-wr  (struct-atomic-swap! repl-state state in-wr  #f acquire-release))
        (in-rd  (struct-atomic-swap! repl-state state in-rd  #f acquire-release))
        (client (struct-atomic-swap! repl-state state client #f acquire-release)))
    (when in-wr  (ignore-errors (close-output-port in-wr)))
    (when in-rd  (ignore-errors (close-input-port in-rd)))
    (when client (ignore-errors (close-port client)))
    (void)))

(def (start-repl-server!
      password: (passwd :? :string := #f)
      address: (address : :string := "127.0.0.1:7000"))
  => :thread
  ;; The returned server owns the listener; the catch closes startup failures.
  ; gerbil-security: suppress port-open-no-unwind-protect
  (let (sock (open-tcp-server [server-address: address
                               eol-encoding: 'cr-lf
                               reuse-address: #t]))
    (try
     (let* ((tgroup (make-detached-thread-group 'repl-server))
            (state (make-repl-server-state (make-mutex 'repl-server) [] #f sock))
            (server (make-thread (cut repl-server sock passwd state)
                                 'repl-server tgroup)))
       (thread-group-specific-set! tgroup state)
       (thread-specific-set! server sock)
       (thread-start! server)
       server)
     (catch (e)
       (ignore-errors (close-port sock))
       (raise e)))))

(def (stop-repl-server! (server : :thread))
  => :void
  (let* ((self (current-thread))
         (tgroup (thread-thread-group server))
         (state (thread-group-specific tgroup)))
    (when (eq? self server)
      (raise-context-error stop-repl-server!
                           "Cannot stop REPL server from the server thread"))
    (let ((clients
           (if (repl-server-state? state)
             (with-lock (repl-server-state-mutex state)
               (lambda ()
                 (when (find (lambda (ctg)
                               (memq self (thread-group->thread-list* ctg)))
                             (repl-server-state-clients state))
                   (raise-context-error stop-repl-server!
                                        "Cannot stop REPL server from a client thread"))
                 ;; Publish closed? FIRST under state.mutex so no newly accepted client
                 ;; can register after shutdown begins.
                 (struct-atomic-set! repl-server-state state closed? #t release)
                 (let ((cs (repl-server-state-clients state)))
                   (set! (repl-server-state-clients state) [])
                   cs)))
             [])))
      ;; Single-winner atomic claim & close of listener port.
      (let ((sock (if (repl-server-state? state)
                    (struct-atomic-swap! repl-server-state state sock #f acquire-release)
                    (thread-specific server))))
        (when sock
          (ignore-errors (close-port sock))))
      ;; Cooperative join: closing the listener wakes accept and terminates repl-server cleanly.
      (ignore-errors (thread-join! server 5.0 'timeout))
      (for-each stop-repl-client! clients)
      (void))))

(def (stop-repl-client! (tgroup : :thread-group))
  (let ((state (thread-group-specific tgroup))
        (self (current-thread)))
    (when (repl-state? state)
      (using (state : repl-state)
        ;; Signal EOF and close the string-pipe writer first so an active (replx)
        ;; receives #!eof cleanly without faulting Gambit's REPL channel on closed ports.
        (struct-atomic-set! repl-state state eof #t sequentially-consistent)
        (repl-state-close-in-wr! state)
        (let ((prev (struct-atomic-cas! repl-state state phase 0 2 sequentially-consistent))
              (reader state.reader)
              (thr state.thread))
          (if (not (fx= prev 1))
            ;; Not inside (replx): safe to close client/in-rd immediately (wakes auth/reader).
            (repl-state-close-ports! state)
            ;; Inside (replx): wait for cooperative EOF exit; if stuck in user eval,
            ;; unwind via escape continuation before closing client/in-rd.
            (when (and thr (not (eq? thr self)))
              (when (eq? (with-catch (lambda (_) 'timeout)
                           (cut thread-join! thr 0.25 'timeout))
                         'timeout)
                (let ((esc (struct-atomic-ref repl-state state exit-repl acquire)))
                  (when esc
                    ;; Re-check live phase and active escape token INSIDE the target
                    ;; thread interrupt thunk so stale escapes never re-enter teardown (Model 62).
                    (ignore-errors
                     (thread-interrupt!
                      thr
                      (lambda ()
                        (when (and (fx= (struct-atomic-ref repl-state state phase acquire) 1)
                                   (eq? (struct-atomic-ref repl-state state exit-repl acquire) esc))
                          (esc (void))))))))
                (ignore-errors (thread-join! thr 5.0 'timeout)))
              (repl-state-close-ports! state)))
          (when (and thr (not (eq? thr self)))
            (ignore-errors (thread-join! thr 5.0 'timeout)))
          (when (and reader
                     (not (eq? reader self))
                     (struct-atomic-ref repl-state state reader-started? acquire))
            (ignore-errors (thread-join! reader 2.0 'timeout)))))))
  (void))

(def (repl-server (sock : :port)
                  (passwd :? :string)
                  (state : repl-server-state))
  (def (accept)
    (if (struct-atomic-ref repl-server-state state closed? acquire)
      #!eof
      (try
       (read sock)
       (catch (e)
         (if (and (not (struct-atomic-ref repl-server-state state closed? acquire))
                  (input-port-open? sock))
           (begin
             (log.error "error accepting REPL connection"
                        exception: (exception->string e))
             (thread-sleep! 0.05)
             (accept))
           #!eof)))))

  (let loop ()
    (let (client (accept))
      (unless (eof-object? client)
        (try
         (let (sinfo (tcp-client-peer-socket-info client))
           (log.debug "accepted REPL connection"
                      peer: (object->string sinfo)))
         (output-port-readtable-set!
          client
          (readtable-sharing-allowed?-set
           (output-port-readtable client) #t))
         (start-repl-client! client passwd state)
         (catch (e)
           (ignore-errors (close-port client))
           (log.error "error starting REPL client"
                      exception: (exception->string e))))
        (loop)))))

(def (start-repl-client! (client : :port)
                         (passwd :? :string)
                         (server-state : repl-server-state))
  (let* ((tgroup (make-detached-thread-group 'repl-client))
         (thread (make-thread
                  (cut repl-client client passwd server-state tgroup)
                  'repl-client tgroup))
         (state #f))
    (try
     (set! state (make-repl-client-state client thread tgroup))
     (thread-group-specific-set! tgroup state)
     (if (repl-server-state-add-client! server-state tgroup)
       (begin
         (thread-start! thread)
         thread)
       (begin
         (struct-atomic-set! repl-state state eof #t release)
         (repl-state-close-ports! state)
         #f))
     (catch (e)
       (repl-server-state-remove-client! server-state tgroup)
       (if (repl-state? state)
         (begin
           (struct-atomic-set! repl-state state eof #t release)
           (repl-state-close-ports! state))
         (ignore-errors (close-port client)))
       (raise e)))))

(def (repl-client (client : :port)
                  (passwd :? :string)
                  (server-state : repl-server-state)
                  (tgroup : :thread-group))
  (let ((state #f)
        (reader-started? #f))
    (try
     (set! state (repl-client-state))
     (unless state
       (raise-context-error repl-client "No REPL state"))
     (using (state : repl-state)
       (when passwd
         (let ((expected-bytes (string->utf8 passwd)))
           (let loop ((attempts 0))
             (when (fx>= attempts 5)
               (raise-context-error repl-client
                                    "Too many failed authentication attempts"))
             (display "Password: " client)
             (force-output client)
             (let (input (read-line client #\newline #f 4096))
               (cond
                ((eof-object? input)
                 (raise-context-error repl-client
                                      "Client disconnected during authentication"))
                ((not (fx= (CRYPTO_memcmp (string->utf8 input) expected-bytes) 0))
                 (loop (fx+ attempts 1))))))))

       (when (fx= (struct-atomic-cas! repl-state state phase 0 1 sequentially-consistent) 0)
         (unwind-protect
           (unless (struct-atomic-ref repl-state state eof acquire)
             (struct-atomic-set! repl-state state reader-started? #t release)
             (thread-start! state.reader)
             (set! reader-started? #t)
             (parameterize ((current-input-port  (##repl-input-port))
                            (current-output-port (##repl-output-port))
                            (current-error-port  (##repl-output-port))
                            (current-user-interrupt-handler
                             (cut ##user-interrupt-current-thread! #f)))
               (let/cc escape
                 (struct-atomic-set! repl-state state exit-repl escape release)
                 (unless (struct-atomic-ref repl-state state eof acquire)
                   (replx)))))
           (begin
             (struct-atomic-set! repl-state state exit-repl #f release)
             (struct-atomic-set! repl-state state phase 2 sequentially-consistent)))))
     (catch (e)
       (log.error "REPL client error"
                  exception: (exception->string e)))
     (finally
      (when (repl-state? state)
        (struct-atomic-set! repl-state state exit-repl #f release)
        (struct-atomic-set! repl-state state phase 2 sequentially-consistent)
        (struct-atomic-set! repl-state state eof #t sequentially-consistent)
        (repl-state-close-ports! state))
      (repl-server-state-remove-client! server-state tgroup)
      (unless (repl-state? state)
        (ignore-errors (close-port client)))
      (when (and reader-started? (repl-state? state))
        (let ((reader (repl-state-reader state)))
          (when (and reader (not (eq? reader (current-thread))))
            (ignore-errors (thread-join! reader 2.0 'timeout)))))))))

(def (repl-client-reader (state : repl-state)
                         (in : :port)
                         (out : :port)
                         (repl-thread : :thread))
  (def (loop telnet-state)
    (let (c (read-char in))
      (if (eof-object? c)
        (begin
          (struct-atomic-set! repl-state state eof #t release)
          (ignore-errors (close-output-port out)))
        (case telnet-state
          ((input)
           (cond
            ((char=? c #\xff)           ; telnet IAC
             (loop c))
            ((char=? c #\x04)           ; C-d
             (close-output-port out)
             (loop telnet-state))
            (else
             (write-char c out)
             (force-output out)
             (loop telnet-state))))
          ((#\xfb #\xfc #\xfe)          ; WILL/WONT/DONT
           (loop 'input))
          ((#\xfd)                       ; DO
           (when (char=? c #\x06)        ; timing mark
             (let ((cli (struct-atomic-ref repl-state state client acquire)))
               (when cli
                 (write-u8vector '#u8(#xff #xfb #x06) cli)
                 (force-output cli))))
           (loop 'input))
          ((#\xff)                       ; IAC
           (case c
             ((#\xf4)                    ; INTERRUPT (C-c)
              ;; Re-verify phase == 1 and not-eof INSIDE the interrupt thunk on
              ;; repl-thread so teardown in finally is never interrupted (Model 62).
              (when (and (not (struct-atomic-ref repl-state state eof acquire))
                         (fx= (struct-atomic-ref repl-state state phase acquire) 1))
                (ignore-errors
                 (thread-interrupt!
                  repl-thread
                  (lambda ()
                    (when (and (not (struct-atomic-ref repl-state state eof acquire))
                               (fx= (struct-atomic-ref repl-state state phase acquire) 1))
                      (##user-interrupt!))))))
              (loop 'input))
             ((#\xfa)                    ; SB (subnegotiation begin)
              (loop 'subneg))
             ((#\xfb #\xfc #\xfd #\xfe) ; WILL/WONT/DO/DONT
              (loop c))
             (else
              (loop 'input))))
          ((subneg)
           (if (char=? c #\xff)
             (loop 'subneg-iac)
             (loop 'subneg)))
          ((subneg-iac)
           (cond
            ((char=? c #\xf0)            ; SE (subnegotiation end)
             (loop 'input))
            ((char=? c #\xff)
             (loop 'subneg-iac))
            (else
             (loop 'subneg))))
          (else
           (loop 'input))))))

  (try
   (loop 'input)
   (catch (e)
     (unless (struct-atomic-ref repl-state state eof acquire)
       (log.debug "REPL reader error"
                  exception: (exception->string e)))
     (struct-atomic-set! repl-state state eof #t release)
     (ignore-errors (close-output-port out)))))

(def (make-repl-client-state (client : :port)
                             (thread : :thread)
                             (tgroup : :thread-group))
  (let* (((values in-rd in-wr)
          (open-string-pipe '(direction: input permanent-close: #f)))
         (_ (##port-name-set! in-rd (lambda (_) '(repl))))
         (channel (##make-repl-channel-ports in-rd client client))
         (_ (macro-repl-channel-last-owner-set! channel thread))
         (state (make-repl-state client channel #f #f #f in-rd in-wr 0 #f thread))
         (reader
          (make-thread (cut repl-client-reader state client in-wr thread)
                       'repl-client-reader tgroup)))
    (using (state : repl-state)
      (set! state.reader reader)
      state)))

(def (repl-server-state-add-client! (state : repl-server-state)
                                    (tgroup : :thread-group))
  (with-lock state.mutex
    (lambda ()
      (if (struct-atomic-ref repl-server-state state closed? acquire)
        #f
        (begin
          (set! state.clients (cons tgroup state.clients))
          #t)))))

(def (repl-server-state-remove-client! (state : repl-server-state)
                                       (tgroup : :thread-group))
  (with-lock state.mutex
    (lambda ()
      (set! state.clients (remq1 tgroup state.clients)))))

(def (repl-server-state-client-snapshot (state : repl-server-state))
  (with-lock state.mutex
    (lambda () state.clients)))

(def (repl-server-state-take-clients! (state : repl-server-state))
  (with-lock state.mutex
    (lambda ()
      (struct-atomic-set! repl-server-state state closed? #t release)
      (let (clients state.clients)
        (set! state.clients [])
        clients))))

;;; REPL internals

;; Handle EOF without allowing the built-in REPL command to exit the process.
(def (repl-context-command repl-context src)
  (if (eof-object? src)
    (cond
     ((repl-client-state)
      => (lambda (state)
           (using (state : repl-state)
             (if (struct-atomic-ref repl-state state eof acquire)
               (##repl-context-return repl-context (void))
               (begin
                 (##repl-channel-newline)
                 (cond
                  ((fx< 0 (macro-repl-context-level repl-context))
                   (##repl-cmd-d repl-context))
                  ((##repl-channel-really-exit?)
                   (##repl-context-return repl-context (void)))
                  (else
                   (##repl-context-prompt repl-context))))))))
     (else
      (##default-repl-context-command repl-context src)))
    (##default-repl-context-command repl-context src)))

(##repl-context-command-set! repl-context-command)

;; Recover the network channel for REPL and tainted thread groups.
(def (make-repl-channel (thread : :thread))
  (cond
   ((repl-client-state thread)
    => repl-state-channel)
   (else
    (##default-thread-make-repl-channel thread))))

(##thread-make-repl-channel-set! make-repl-channel)

;; Retrieve the REPL state associated with a thread group or its parents.
(def (repl-client-state (thread : :thread := (current-thread)))
  (let loop ((tgroup (thread-thread-group thread)))
    (cond
     ((not tgroup) #f)
     ((thread-group-specific tgroup)
      => (lambda (state)
           (if (repl-state? state)
             state
             (loop (thread-group-parent tgroup)))))
     (else
      (loop (thread-group-parent tgroup))))))

(def (primordial-thread-group)
  (thread-thread-group ##primordial-thread))

;; Install this REPL's state on an arbitrary thread group for debugging.
;; This is needed before visiting a thread outside the network REPL's group:
;; make-repl-channel must find this state to route the visited thread's REPL
;; through the same network connection. The state also applies to descendants.
;; TODO: Add a hook for Gambit's visit-thread command so it can propagate the
;; network REPL state automatically, without requiring explicit taint! calls.
(def (taint! (tgroup :? :thread-group := #f))
  => :t
  (cond
   ((repl-client-state)
    => (lambda (state)
         (let ((tgroup (or tgroup (primordial-thread-group))))
           (do-with-lock __taint-mx
             (let ((old-state (thread-group-specific tgroup)))
               (thread-group-specific-set! tgroup state)
               old-state)))))
   (else
    (raise-context-error taint! "No REPL state"))))

;; Restore a thread group's state after taint!.
(def (untaint! (tgroup :? :thread-group := #f)
               (state : :t := #f))
  => :void
  (let (tgroup (or tgroup (primordial-thread-group)))
    (do-with-lock __taint-mx
      (if (repl-state? (thread-group-specific tgroup))
        (thread-group-specific-set! tgroup state)
        (raise-context-error untaint!
                             "No tainted REPL state in thread group"
                             tgroup)))))
