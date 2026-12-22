;;; -*- Gerbil -*-
;;; © vyzo and Gerbil contributors
;;; Thread debugging utilities

(import (only-in :std/sync/threads thread-group->thread-list*))
(export dump-all-threads!
        dump-all-threads/queue!
        dump-thread!
        dump-thread-group!
        dump-thread-group!*
        dump-thread-stack-trace!
        thread-queue-empty?
        thread-queue-length)

;; Inspect the entire FIFO, independent of the selective receive cursor.
;; Avoid creating a mailbox on a thread which has never needed one.
(extern namespace: #f
  macro-thread-mailbox
  macro-mailbox-mutex
  macro-mailbox-fifo
  macro-fifo->list)

(defrule (inspect-queue thread inspect)
  (let (mb (macro-thread-mailbox thread))
    (if mb
      (do-with-lock (macro-mailbox-mutex mb)
        (inspect (macro-fifo->list (macro-mailbox-fifo mb))))
      (inspect []))))

(def (thread-queue-length (thread : :thread))
  => :fixnum
  (inspect-queue thread length))

(def (thread-queue-empty? (thread : :thread))
  => :boolean
  (inspect-queue thread null?))

;; A thread can exit between enumeration and capture. Use the interrupt
;; primitive that checks liveness even on a single processor. Only capture
;; on the target thread, then print on the caller's port.
(def (capture-stack (thread : :thread))
  => (Maybe :continuation)
  (if (eq? thread (current-thread))
    (continuation-capture identity)
    (try
     (##thread-interrupt! thread (lambda () (continuation-capture identity)))
     (catch (inactive-thread-exception? _) #f)
     (catch (abandoned-mutex-exception? _) #f))))

(def (dump-thread-stack-trace! (thread : :thread)
                               (port   :~ output-port? := (current-error-port)))
  => :void
  (cond
   ((capture-stack thread)
    => (lambda (cont) (display-continuation-backtrace cont port)))
   (else (display "thread inactive\n" port))))

(def (dump-thread! (thread : :thread)
                   (port   :~ output-port? := (current-error-port)))
  => :void
  (unless (eq? thread (current-thread))
    (let (count (thread-queue-length thread))
      (display "thread: " port)
      (display thread port)
      (display " (" port)
      (display count port)
      (display ")" port)
      (newline port))
    (dump-thread-stack-trace! thread port)))

(def (dump-threads! (threads :^ (List :thread))
                    (port    :~ output-port?)
                    (filter  : (Fn (:thread) :t)))
  => :void
  (for-each
   (lambda (thread)
     (when (filter thread)
       (dump-thread! thread port)))
   threads))

(def (dump-thread-group! (group  : :thread-group := (current-thread-group))
                         (port   :~ output-port? := (current-error-port))
                         (filter : (Fn (:thread) :t) := true))
  => :void
  (dump-threads! (thread-group->thread-list group) port filter))

(def (dump-thread-group!* (group  : :thread-group := (current-thread-group))
                          (port   :~ output-port? := (current-error-port))
                          (filter : (Fn (:thread) :t) := true))
  => :void
  (dump-threads! (thread-group->thread-list* group) port filter))

(def (dump-all-threads! (port   :~ output-port? := (current-error-port))
                        (filter : (Fn (:thread) :t) := true))
  => :void
  (dump-thread-group!* (thread-thread-group ##primordial-thread) port filter))

(def (dump-all-threads/queue! (port :~ output-port? := (current-error-port)))
  => :void
  (dump-all-threads! port (lambda (thread) (not (thread-queue-empty? thread)))))
