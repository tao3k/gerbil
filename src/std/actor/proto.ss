;;; -*- Gerbil -*-
;;; © vyzo
;;; standard actor interaction protocols
(import :std/error
        ./message
        ./interaction)
(export #t)

;; Reserved across actor protocols. A low-level caller can recognize a request
;; for authority from the code alone; the caller decides whether to trust it.
(def actor-error-auth-required -1)

;; actor errors
(deferror-class ActorError ((code :? :integer) (protocol :? :string)) actor-error?
  (lambda (self message code: (code :? :integer := #f)
                protocol: (protocol :? :string := #f)
                where: (where #f) irritants: (irritants []))
    (Error:::init! self message where: where irritants: irritants)
    (set! self.code code)
    (set! self.protocol protocol)))
(defrules raise-actor-error ()
  ((_ where message code: code protocol: protocol irritants ...)
   (abort!
    (raise (ActorError message code: code protocol: protocol
                       where: (exception-context where)
                       irritants: ['where irritants ...]))))
  ((_ where message code: code irritants ...)
   (raise-actor-error where message code: code protocol: #f irritants ...))
  ((_ where message irritants ...)
   (raise-actor-error where message code: #f irritants ...)))

(defstruct !Result ())
(defstruct (!OK !Result)
  ((value : :t))
  final: #t)
(defstruct (!Error !Result)
  ((message : :string)
   ;; Other codes are protocol-specific; #f means unspecified.
   (code :? :integer)
   (protocol :? :string))
  constructor: :init!)

(defmethod {:init! !Error}
  (lambda (self (message : :string) (code :? :integer := #f)
                (protocol :? :string := #f))
    (set! self.message message)
    (set! self.code code)
    (set! self.protocol protocol)))

;; actor control protocol
(def proto:/actor/control "/actor/control/v0")
(defstruct !Shutdown () final: #t)
(defstruct !Ping () final: #t)
(defstruct !Status () final: #t)

(defrules with-result ()
  ((_ expr fail!)
   (match expr
     ((!OK value) value)
     ((!Error what code protocol) (fail! what code protocol)))))

(defrules defcall-actor ()
  ((_ (proc arg ...) expr error: error-msg error-irritant ...)
   (def (proc arg ...)
     (with-result expr
       (lambda (what code protocol)
         (raise-actor-error proc (string-append error-msg ": " what)
                            code: code protocol: protocol error-irritant ... what)))))
  ((_ (proc arg ...) expr)
   (defcall-actor (proc arg ...) expr error: "actor error")))

;; reaction macro for ping
(defrule (@ping)
  ((!Ping)
   (--> (!OK 'OK))))

(defcall-actor (ping-actor (dest : Peer))
  (->> dest (!Ping) proto:/actor/control)
  error: "no reply to ping")

;; Reaction macro for status; the body supplies the service-specific reply.
(defrule (@status body ...)
  ((!Status)
   body ...))

;; reaction macro for shutdown
(defrule (@shutdown exit ...)
  ((!Shutdown)
   (--> (!OK 'shutdown))
   exit ...))

(defcall-actor (shutdown-actor (dest : Peer))
  (->> dest (!Shutdown) proto:/actor/control)
  error: "no reply to shutdown")

;; Spliced catch-all reaction; place after the protocol-specific clauses.
(defrule (@unexpected log-it)
  (protocol: _
   (_
    (log-it "unexpected message"
            source: @source
            message: @message
            protocol: @protocol)
    (-->? (!Error "unexpected message")))))
