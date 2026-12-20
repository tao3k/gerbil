;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote evaluation and debugger values; no expander dependency
(import :std/actor/message
        :std/io/interface/base
        :std/serde/interface
        :std/serde/deserialize
        (only-in :std/ensemble/ucan/interface Token))
(export #t)

(def actor:/sys/repl "/sys/repl/v0")
(def proto:/sys/repl "/sys/repl/v0")
(def current-repl-arguments (make-parameter []))

(defrule (repl-positive? x)
  (and (fixnum? x) (fxpositive? x)))

(defclass ReplConfig
  ((max-sessions :~ repl-positive? :- :fixnum := 16)
   (ttl          :~ repl-positive? :- :fixnum := 3600)
   (io-capacity  :~ repl-positive? :- :fixnum := 65536))
  final: #t)

;; The payload is already serialized, so result serialization failure cannot
;; cause execution to repeat. Printed values represent void by #f.
(defclass EvalResult
  ((mode    :~ (one-of print object))
   (printed : :list := [])
   (payload :? :u8vector := #f)
   (error   :? :string := #f)
   (debug   : :boolean := #f))
  final: #t)

(defclass ReplTicket
  ((peer  : Peer)
   (token : Token))
  final: #t)

(defclass ReplStatus
  ((state    :~ (one-of idle running debugging closing))
   (sessions : :fixnum := 0)
   (thread   :? :integer := #f))
  final: #t)

(defclass ReplThreadInfo
  ((serial : :integer)
   (kind   :~ (one-of thread group))
   (name   : :string)
   (parent :? :integer := #f)
   (state  : :string))
  final: #t)

;; Serializable source annotation. Containers are paths, never open ports.
(defclass ReplSource
  ((code  : :t)
   (path  :? :string := #f)
   (start :? :integer := #f)
   (end   :? :integer := #f))
  final: #t)

(defobject-untaint ReplConfig EvalResult ReplTicket ReplStatus ReplThreadInfo ReplSource)

(interface (ReplSession Closer)
  (eval (code : :t)
        mode: (mode :~ (one-of print object) := 'print)
        pretty: (pretty : :boolean := #f)
        width: (width :~ repl-positive? :- :fixnum := 80)
        serials: (serials : :boolean := #f)
        class-names: (class-names : :boolean := #t)
        debug: (debug : :boolean := #t)
        arguments: (arguments :~ (list-of? string?) :- :list := []))
  => EvalResult
  (inspect (command : :symbol) (target : :t := #f))
  => :t
  (debug (command : :symbol) (argument : :t := #f))
  => :t
  (stdin)
  => Writer
  (stdout)
  => Reader
  (stderr)
  => Reader)

(interface Repl
  (open check-version: (check-version? : :boolean := #t))
  => ReplSession)
