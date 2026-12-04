;;; -*- Gerbil -*-
;;; (C) Gerbil contributors
;;; Tests for kqueue events and nullable user data

(cond-expand
  (bsd
   (import :std/error
           :std/test
           ./kqueue)
   (export kqueue-test)

   (def kqueue-test
     (test-suite "kqueue"
       (test-case "nullable event user data"
         (def events (make-kevents 1))
         (check (kevent-udata events 0) => #f)
         (set-kevent-udata! events 0 events)
         (check (foreign? (kevent-udata events 0)) => #t)
         (set-kevent-udata! events 0 #f)
         (check (kevent-udata events 0) => #f))
       (test-case "create, poll, and close"
         (def queue (kqueue))
         (def events (make-kevents 1))
         (unwind-protect
           (begin
             (check (foreign-tags events) => '(kevent*))
             (check (kqueue-poll queue events 1) => 0)
             ;; Out-of-bounds event index and nchanges/nevents > capacity must raise cleanly
             (check-exception (kevent-ident events -1) ContractViolation?)
             (check-exception (kevent-ident events 1) ContractViolation?)
             (check-exception (set-kevent-ident! events 1 42) ContractViolation?)
             (check-exception (kevent-set! events 1 ident: 0 filter: 0 flags: 0) ContractViolation?)
             (check-exception (kqueue-poll queue events 2) ContractViolation?)
             (check-exception (kevent queue events 2 events 1) ContractViolation?))
           (kqueue-close queue))
         (check-exception (kqueue-poll queue events 1) io-error?)))))
  (else))
