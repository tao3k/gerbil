;;; -*- Gerbil -*-
;;; © vyzo
;;; Generic database connection pool
(import :std/error
        :std/log
        :std/sync/mutex-guard
        :std/time/timeout
        ./interface)
(export ConnectionPool ConnectionPool?
        (rename: make-ConnectionPool make-connection-pool)
        connection-pool-get
        connection-pool-put
        connection-pool-release
        connection-pool-close)

(deflogger connection-pool-log name: "/db/connpool")

(defstruct ConnectionPool
  ((connect   :- :procedure)
   (mx        :- :mutex)
   (cv        :- :condvar)
   (conns     :- List)
   (out       :- List)
   (in-flight :- :fixnum)
   (closed?   :- :boolean)
   (max       :? :fixnum))
  constructor: :init!
  final: #t)

(defmethod {:init! ConnectionPool}
  (lambda (self (connect : :procedure) (max :? :fixnum := #f))
    (when (and max (fx<= max 0))
      (raise-bad-argument ConnectionPool "positive max connections or #f" max))
    (set! self.connect connect)
    (set! self.mx (make-mutex 'connection-pool))
    (set! self.cv (make-condition-variable 'connection-pool))
    (set! self.conns [])
    (set! self.out [])
    (set! self.in-flight 0)
    (set! self.closed? #f)
    (set! self.max max)))

(def (connection-pool-get (cp : ConnectionPool)
                          (timeo : :t := !NoTimeout))
  => (:- Driver)
  (let (timeo (timeout->abs-timeout timeo value: seconds->time))
    (let (action
          (with-owned-mutex-wait cp.mx
            (let loop ()
              (cond
                (cp.closed? 'closed)
                ((pair? cp.conns)
                 (let ((conn (car cp.conns) :- Driver)
                       (rest (cdr cp.conns)))
                   (set! cp.conns rest)
                   (set! cp.out (cons conn cp.out))
                   conn))
                ((or (not cp.max)
                     (fx< (fx+ (length cp.out) cp.in-flight) (:- cp.max :fixnum)))
                 (set! cp.in-flight (fx1+ cp.in-flight))
                 'connect)
                ((%cv-wait-relock! cp.mx cp.cv timeo)
                 (loop))
                (else
                 'timeout)))))
      (cond
        ((eq? action 'closed)
         (raise-io-closed connection-pool-get "connection pool has been closed"))
        ((eq? action 'timeout)
         (raise-timeout connection-pool-get "Error getting connection; timeout"))
        ((eq? action 'connect)
         (let ((conn #f)
               (published? #f))
           (unwind-protect
             (begin
               (set! conn (:- (cp.connect) Driver))
               (let (closed?
                     (with-deferred-mutex cp.mx
                       (set! cp.in-flight (fx1- cp.in-flight))
                       (set! published? #t)
                       (if cp.closed?
                         (begin
                           (%cv-signal! cp.cv)
                           #t)
                         (begin
                           (set! cp.out (cons conn cp.out))
                           #f))))
                 (if closed?
                   (begin
                     (ignore-errors (Driver-close (:- conn Driver)))
                     (raise-io-closed connection-pool-get "connection pool has been closed"))
                   (:- conn Driver))))
             (unless published?
               (with-deferred-mutex cp.mx
                 (set! cp.in-flight (fx1- cp.in-flight))
                 (%cv-signal! cp.cv))
               (when conn
                 (ignore-errors (Driver-close (:- conn Driver))))))))
        (else
         (:- action Driver))))))

(def (connection-pool-put (cp : ConnectionPool) (conn : Driver))
  => :void
  (let (close-now?
        (with-deferred-mutex cp.mx
          (cond
            (cp.closed? #t)
            ((memq conn cp.out)
             (set! cp.out (remq1 conn cp.out))
             (set! cp.conns (cons conn cp.conns))
             (%cv-signal! cp.cv)
             #f)
            (else
             #f))))
    (when close-now?
      (ignore-errors (conn.close)))
    (void)))

(def (connection-pool-release (cp : ConnectionPool) (conn : Driver))
  => :void
  (with-deferred-mutex cp.mx
    (when (memq conn cp.out)
      (set! cp.out (remq1 conn cp.out))
      (unless cp.closed?
        (%cv-signal! cp.cv))))
  (ignore-errors (conn.close))
  (void))

(def (connection-pool-close (cp : ConnectionPool))
  => :void
  (def (close-connection (conn :- Driver))
    => :void
    (try
     (conn.close)
     (catch (e)
       (connection-pool-log.error "error closing connection" exception: e))))

  (let (to-close
        (with-deferred-mutex cp.mx
          (if cp.closed?
            []
            (let ((idle cp.conns)
                  (out  cp.out))
              (set! cp.closed? #t)
              (set! cp.conns [])
              (set! cp.out [])
              (%cv-broadcast! cp.cv)
              (append idle out)))))
    (for-each close-connection to-close)
    (void)))
