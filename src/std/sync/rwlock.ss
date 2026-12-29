;;; -*- Gerbil -*-
;;; © vyzo
;;; read-write locks (async-interrupt-safe owned-mutex SMP hardening)
(import :std/error
        :std/interface
        ./mutex-guard)
(export RWLock RWLock?
        (rename: make-RWLock make-rwlock)
        rwlock-read-lock!
        rwlock-read-unlock!
        rwlock-write-lock!
        rwlock-write-unlock!
        with-read-lock
        with-write-lock
        do-with-read-lock
        do-with-write-lock
        do-with-rwlock)

(defstruct RWLock ((mx              :- :mutex)
                   (rcv             :- :condvar)
                   (wcv             :- :condvar)
                   (readers         :- :fixnum)
                   (writer          :- :thread)
                   (writers-waiting :- :fixnum))
  final: #t
  constructor: :init!)

(defmethod {:init! RWLock}
  (lambda (self (name 'rwlock))
    (let ((mx (make-mutex name))
          (rcv (make-condition-variable (make-symbol name "-read-lock")))
          (wcv (make-condition-variable (make-symbol name "-write-lock"))))
      (set! self.mx mx)
      (set! self.rcv rcv)
      (set! self.wcv wcv)
      (set! self.readers 0)
      (set! self.writer #f)
      (set! self.writers-waiting 0))))

(def (rwlock-read-lock! (rw : RWLock))
  (with-owned-mutex-wait rw.mx
    (let loop ()
      (if (or rw.writer (fx> rw.writers-waiting 0))
        (begin
          (%cv-wait-relock! rw.mx rw.rcv)
          (loop))
        (set! rw.readers (fx+ rw.readers 1))))))

(def (rwlock-read-unlock! (rw : RWLock))
  (with-deferred-mutex rw.mx
    (let* ((readers rw.readers)
           (readers-1 (fx- readers 1)))
      (unless (fx> readers 0)
        (raise-context-error rwlock-read-unlock! "rwlock is not read locked" rw))
      (set! rw.readers readers-1)
      (when (and (fx= readers-1 0) (fx> rw.writers-waiting 0))
        (%cv-signal! rw.wcv)))))

(def (rwlock-write-lock! (rw : RWLock))
  (let ((registered? #f)
        (acquired? #f))
    (with-unwind-protect
      (lambda ()
        (with-owned-mutex-wait rw.mx
          (let loop ()
            (cond
             ((or (fx> rw.readers 0) rw.writer)
              (unless registered?
                (set! rw.writers-waiting (fx+ rw.writers-waiting 1))
                (set! registered? #t))
              (%cv-wait-relock! rw.mx rw.wcv)
              (loop))
             (else
              (when registered?
                (set! rw.writers-waiting (fx- rw.writers-waiting 1))
                (set! registered? #f))
              (set! rw.writer (current-thread))
              (set! acquired? #t))))))
      (lambda ()
        ;; If an async interrupt cancels a queued writer before acquisition,
        ;; unregister it and wake waiting readers so they never starve.
        (when (and registered? (not acquired?))
          (with-deferred-mutex rw.mx
            (when (fx> rw.writers-waiting 0)
              (set! rw.writers-waiting (fx- rw.writers-waiting 1)))
            (when (and (not rw.writer) (fx= rw.writers-waiting 0))
              (%cv-broadcast! rw.rcv))))))))

(def (rwlock-write-unlock! (rw : RWLock))
  (with-deferred-mutex rw.mx
    (unless rw.writer
      (raise-context-error rwlock-write-unlock! "rwlock is not write locked" rw))
    (set! rw.writer #f)
    (if (fx> rw.writers-waiting 0)
      (%cv-signal! rw.wcv)
      (%cv-broadcast! rw.rcv))))

;; Pair only completed entry with exit; entry may itself release a read lock.
(defrule (do-with-rwlock rw expr enter! exit!)
  (let (handler (current-exception-handler))
    (enter! rw)
    (with-exception-handler
     (lambda (e)
       (with-catch void
         (lambda ()
           (exit! rw)
           (handler e)))
       ;; if the handler returns here the state is inconsistent -- we need to bail
       (##thread-end-with-uncaught-exception! e))
     (lambda ()
       (let (result expr)
         (exit! rw)
         result)))))

(defrules do-with-read-lock ()
  ((_ rw expr)
   (do-with-rwlock rw expr rwlock-read-lock! rwlock-read-unlock!))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (do-with-rwlock rw expr rwlock-read-lock! rwlock-read-unlock!)
      type)))

(defrules do-with-write-lock ()
  ((_ rw expr)
   (do-with-rwlock rw expr rwlock-write-lock! rwlock-write-unlock!))
  ((_ rw expr ~ type)
   (and (identifier? #'~)
        (member #'~ '(: :-) free-identifier=?))
   (~ (do-with-rwlock rw expr rwlock-write-lock! rwlock-write-unlock!)
      type)))

(def {R} (with-read-lock (rw : RWLock) (proc : (Fn () R)))
  => R
  (do-with-read-lock rw (proc)))

(def {R} (with-write-lock (rw : RWLock) (proc : (Fn () R)))
  => R
  (do-with-write-lock rw (proc)))
