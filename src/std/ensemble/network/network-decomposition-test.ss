;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Regression and concurrency tests for decomposed network orchestration modules
(import :std/build-config
        :std/test
        :std/error
        :std/io
        :std/interface
        :std/crypto/pkey
        :std/net/address
        :std/sync/threads
        :std/time/time
        :std/time/timeout
        ../ucan/did
        ./config
        ./network
        (only-in ./network/owner
                 network-prune!
                 network-owner-work?
                 network-opening-deadline)
        ./network/types
        (only-in ./network/setup
                 network-seal-session!
                 network-session-finished!))
(cond-expand
  (config-have-sqlite
   (import ../keystore/interface
           ../keystore/memory
           ../ucan/interface
           ../ucan/context
           ../ucan/ext
           (only-in ../network
                    Network
                    Network-host
                    Network-listen!
                    Network-listening
                    Network-connect!
                    Network-connections
                    Network-peers
                    Network-close
                    NetworkMonitor
                    Connection?)))
  (else))
(export network-decomposition-test)

(def (make-sorted-dids (count : :fixnum))
  (let loop ((i 0) (acc []))
    (if (fx= i count)
      (list-sort string<? acc)
      (let* ((key (generate-ed25519-key))
             (did (private-key->did key)))
        (foreign-release! (PrivKey-key key))
        (loop (fx+ i 1) (cons did acc))))))

(def (make-dummy-setup-network (host : :string))
  (let* ((owner (make-network-owner host (NetworkLimits)))
         (self (make-object EnsembleNetwork::t 13)))
    (set! (EnsembleNetwork-owner self) owner)
    (set! (EnsembleNetwork-mutex self) (make-mutex 'test-network))
    (set! (EnsembleNetwork-cv self) (make-condition-variable 'test-network))
    (set! (EnsembleNetwork-sessions self) (make-hash-table))
    (set! (EnsembleNetwork-jobs self) [])
    (set! (EnsembleNetwork-closed? self) #f)
    self))

(def network-decomposition-test
  (test-suite "ensemble/network decomposed modules and lock coalescing"
    (test-case "facade exports core constructors and owner operations"
      (check (procedure? new-network) => #t)
      (check (procedure? make-network-owner) => #t)
      (check (procedure? network-outgoing!) => #t)
      (check (procedure? network-finish-outgoing!) => #t)
      (check (procedure? network-reserve!) => #t)
      (check (procedure? network-identify!) => #t)
      (check (procedure? network-attach!) => #t)
      (check (procedure? network-ready!) => #t)
      (check (procedure? network-claim-opening!) => #t)
      (check (procedure? network-commit!) => #t)
      (check (procedure? network-retire!) => #t)
      (check (procedure? network-shutdown!) => #t)
      (check (procedure? network-opening-deadline) => #t))

    (test-case "network-prune! empty-pending and unidentified-only equivalence"
      (let* ((dids (make-sorted-dids 4))
             (host (car dids))
             (p1 (cadr dids))
             (p2 (caddr dids))
             (p3 (cadddr dids))
             (limits (NetworkLimits pending-connections: 16 election-history: 16))
             (owner (make-network-owner host limits))
             (now 100)
             (dl 5000))
        ;; Empty peers no-op
        (network-prune! owner)
        (check (NetworkOwner-commits owner) => 0)
        (check (hash-length (NetworkOwner-peers owner)) => 0)

        ;; Empty pending clears commit-cutoff and deletes idle peer
        (let ((r1 (network-reserve! owner #f dl)))
          (network-identify! owner r1 p1)
          (network-ready! owner r1 dl)
          (check (network-claim-opening! owner r1 now) => 'opening)
          (network-commit! owner r1 now)
          (check (NetworkOwner-commits owner) => 1)
          (network-retire! owner r1)
          (check (NetworkOwner-commits owner) => 0)
          (check (hash-length (NetworkOwner-peers owner)) => 0))

        ;; Active outgoing work retains peer and commit-cutoff even with empty pending
        (let* ((w1 (network-outgoing! owner p1 dl 0))
               (r1 (network-reserve! owner w1 dl)))
          (check (network-owner-work? owner p1) => #t)
          (network-identify! owner r1 p1)
          (network-ready! owner r1 dl)
          (check (network-claim-opening! owner r1 now) => 'opening)
          (network-commit! owner r1 now)
          (network-retire! owner r1)
          (check (NetworkOwner-commits owner) => 1)
          (check (hash-length (NetworkOwner-peers owner)) => 1)
          (network-finish-outgoing! owner w1)
          (check (network-owner-work? owner p1) => #f)
          (check (NetworkOwner-commits owner) => 0)
          (check (hash-length (NetworkOwner-peers owner)) => 0))

        ;; Unidentified pending reservation older than cutoff pins commit-cutoff;
        ;; identifying it to another peer releases p1's tombstone immediately.
        (let* ((older-unid (network-reserve! owner #f dl))
               (r1 (network-reserve! owner #f dl)))
          (network-identify! owner r1 p1)
          (network-ready! owner r1 dl)
          (check (network-claim-opening! owner r1 now) => 'opening)
          (network-commit! owner r1 now)
          (network-retire! owner r1)
          ;; Still pinned by older-unid (gen < cutoff, unidentified-only pending path)
          (check (NetworkOwner-commits owner) => 1)
          (check (hash-key? (NetworkOwner-peers owner) p1) => #t)
          ;; Resolving older-unid to p2 releases p1
          (network-identify! owner older-unid p2)
          (check (NetworkOwner-commits owner) => 0)
          (check (hash-key? (NetworkOwner-peers owner) p1) => #f)
          (network-retire! owner older-unid)
          (check (hash-length (NetworkOwner-peers owner)) => 0))

        ;; Newer unidentified pending reservation (gen > cutoff) does NOT pin cutoff
        (let* ((r1 (network-reserve! owner #f dl)))
          (network-identify! owner r1 p1)
          (network-ready! owner r1 dl)
          (check (network-claim-opening! owner r1 now) => 'opening)
          (network-commit! owner r1 now)
          (let ((newer-unid (network-reserve! owner #f dl)))
            (network-retire! owner r1)
            (check (NetworkOwner-commits owner) => 0)
            (check (hash-key? (NetworkOwner-peers owner) p1) => #f)
            (network-identify! owner newer-unid p3)
            (network-retire! owner newer-unid)
            (check (hash-length (NetworkOwner-peers owner)) => 0)))))

    (test-case "atomic network-session-finished! rethrow? decision matrix"
      (let* ((dids (make-sorted-dids 2))
             (host (car dids))
             (peer (cadr dids))
             (net (make-dummy-setup-network host))
             (sessions (EnsembleNetwork-sessions net))
             (e1 (list 'err-1))
             (e2 (list 'err-2)))
        ;; Pre-identify failure (session = #f) never rethrows
        (let ((s0 (NetworkSetup network: net job: (NetworkJob))))
          (check (network-session-finished! s0 #t e1) => #f)
          (check (network-session-finished! s0 #f #f) => #f))

        ;; Published winner rethrows unexpected worker failure
        (let* ((sess (NetworkSession peer: peer deadline: 999 active: 1 state: 'ready))
               (setup (NetworkSetup network: net job: (NetworkJob) session: sess published?: #t)))
          (hash-put! sessions peer sess)
          (check (network-session-finished! setup #t e1) => #t)
          (check (NetworkSession-active sess) => 0)
          (check (hash-key? sessions peer) => #f))

        ;; Terminal sealed with e1: matching e1 swallowed, distinct e2 rethrown
        (let* ((sess1 (NetworkSession peer: peer deadline: 999 active: 1))
               (st1 (NetworkSetup network: net job: (NetworkJob) session: sess1)))
          (hash-put! sessions peer sess1)
          (network-seal-session! st1)
          (set! (NetworkSession-failed? sess1) #t)
          (set! (NetworkSession-error sess1) e1)
          (check (network-session-finished! st1 #t e1) => #f)
          (check (NetworkSession-state sess1) => 'failed)
          (check (hash-key? sessions peer) => #f))

        (let* ((sess2 (NetworkSession peer: peer deadline: 999 active: 1))
               (st2 (NetworkSetup network: net job: (NetworkJob) session: sess2)))
          (hash-put! sessions peer sess2)
          (network-seal-session! st2)
          (set! (NetworkSession-failed? sess2) #t)
          (set! (NetworkSession-error sess2) e1)
          (check (network-session-finished! st2 #t e2) => #t)
          (check (NetworkSession-error sess2) => e1)
          (check (NetworkSession-state sess2) => 'failed))

        ;; Terminal sealed without error stores failure and returns #f
        (let* ((sess3 (NetworkSession peer: peer deadline: 999 active: 1))
               (st3 (NetworkSetup network: net job: (NetworkJob) session: sess3)))
          (hash-put! sessions peer sess3)
          (network-seal-session! st3)
          (check (network-session-finished! st3 #t e1) => #f)
          (check (NetworkSession-failed? sess3) => #t)
          (check (NetworkSession-error sess3) => e1)
          (check (NetworkSession-state sess3) => 'failed))

        ;; Non-terminal loser keeps pending while another member is active; last marks failed
        (let* ((sess4 (NetworkSession peer: peer deadline: 999 active: 2))
               (loser (NetworkSetup network: net job: (NetworkJob) session: sess4))
               (lastm (NetworkSetup network: net job: (NetworkJob) session: sess4)))
          (hash-put! sessions peer sess4)
          (check (network-session-finished! loser #t e1) => #f)
          (check (NetworkSession-state sess4) => 'pending)
          (check (NetworkSession-error sess4) => e1)
          (check (network-session-finished! lastm #t e2) => #f)
          (check (NetworkSession-state sess4) => 'failed)
          (check (NetworkSession-error sess4) => e1)
          (check (hash-key? sessions peer) => #f))))

    (test-case "12-thread concurrent NetworkOwner commit and prune stress"
      (let* ((dids (make-sorted-dids 13))
             (host (car dids))
             (peers (list->vector (cdr dids)))
             (limits (NetworkLimits pending-connections: 64 election-history: 64))
             (owner (make-network-owner host limits))
             (now 100)
             (dl 9999999999)
             (threads
              (let loop ((t 0) (acc []))
                (if (fx= t 12) acc
                    (let ((peer (vector-ref peers t)))
                      (loop (fx+ t 1)
                            (cons (spawn-thread
                                   (lambda ()
                                     (let inner ((i 0))
                                       (when (fx< i 1500)
                                         (let ((r (network-reserve! owner #f dl)))
                                           (when r
                                             (network-identify! owner r peer)
                                             (network-ready! owner r dl)
                                             (when (eq? (network-claim-opening! owner r now) 'opening)
                                               (network-commit! owner r now))
                                             (network-retire! owner r)))
                                         (inner (fx+ i 1))))))
                                  acc)))))))
        (for-each thread-join! threads)
        (check (NetworkOwner-pending owner) => [])
        (check (NetworkOwner-commits owner) => 0)
        (check (hash-length (NetworkOwner-peers owner)) => 0)))

    (cond-expand
      (config-have-sqlite
       (test-case "12-thread coalesced Network-listen! and cached Network-connect! reuse"
         (defclass simple-monitor () final: #t)
         (def (sm-allow-conn? self peer dir) #t)
         (def (sm-allow-stream? self peer proto dir) #t)
         (def (sm-noop self obj) (void))
         (implement NetworkMonitor simple-monitor
           (allow-connection? sm-allow-conn?)
           (allow-stream? sm-allow-stream?)
           (on-open-connection sm-noop)
           (on-close-connection sm-noop)
           (on-open-stream sm-noop)
           (on-close-stream sm-noop))
         (let* ((sr (make-memory-keystore #u8(1 2 3)))
                (s1 (make-memory-keystore #u8(4 5 6)))
                (s2 (make-memory-keystore #u8(7 8 9)))
                (dr (Keystore-generate-key! sr))
                (d1 (Keystore-generate-key! s1))
                (d2 (Keystore-generate-key! s2))
                (cr (open-capability-context ":memory:" sr))
                (c1 (open-capability-context ":memory:" s1))
                (c2 (open-capability-context ":memory:" s2))
                (exp (+ (current-time-seconds) 3600))
                (cfg (NetworkConfig connection-ttl: 600 stream-ttl: 600
                                    handshake-timeout: 10 stream-open-timeout: 10
                                    stream-input-timeout: (IOTimeout 30)
                                    stream-output-timeout: (IOTimeout 30))))
           (CapabilityContext-add-root! c1 dr)
           (CapabilityContext-add-root! c2 dr)
           (CapabilityContext-add-output-anchor! c1 (CapabilityContext-grant! cr DELEGATE dr d1 "/" exp))
           (CapabilityContext-add-output-anchor! c2 (CapabilityContext-grant! cr DELEGATE dr d2 "/" exp))
           (let ((n1 (new-network d1 c1 (NetworkMonitor (simple-monitor)) config: cfg))
                 (n2 (new-network d2 c2 (NetworkMonitor (simple-monitor)) config: cfg)))
             (unwind-protect
               (let* ((addr (Network-listen! n1 (InetAddress localhost4 0)))
                      (conn (Network-connect! n2 d1 [addr])))
                 (check (Network-listening n1) => [addr])
                 (check (Connection? conn) => #t)
                 (check (Network-peers n2) => [d1])
                 (let ((workers
                        (let loop ((t 0) (acc []))
                          (if (fx= t 12) acc
                              (loop (fx+ t 1)
                                    (cons (spawn-thread
                                           (lambda ()
                                             (let inner ((i 0))
                                               (when (fx< i 500)
                                                 (unless (eq? (Network-connect! n2 d1 []) conn)
                                                   (error "unexpected connection identity"))
                                                 (inner (fx+ i 1))))))
                                          acc))))))
                   (for-each thread-join! workers))
                 (check (Network-connections n2) => [conn]))
               (begin
                 (let ((t1 (spawn-thread (cut Network-close n1)))
                       (t2 (spawn-thread (cut Network-close n2))))
                   (thread-join! t1)
                   (thread-join! t2))
                 (check-exception (Network-connect! n2 d1 []) Closed?)
                 (CapabilityContext-close c1)
                 (CapabilityContext-close c2)
                 (CapabilityContext-close cr)
                 (Closer-close s1)
                 (Closer-close s2)
                 (Closer-close sr)))))))
      (else))))
