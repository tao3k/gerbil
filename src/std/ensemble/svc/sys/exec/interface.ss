;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Native execution service and per-execution control
(import :std/io/interface/base
        :std/net/address/types
        :std/ensemble/address
        (only-in :std/ensemble/server/config execution-name? server-name?)
        (only-in :std/ensemble/host/supervisor/interface SupervisorConfig)
        :std/os/signal
        :std/serde/interface
        :std/serde/deserialize)
(export #t)

(def actor:/sys/exec "/sys/exec/v0")
(def proto:/sys/exec actor:/sys/exec)

(defrule (exec-positive? n) (and (fixnum? n) (fxpositive? n)))
(defrule (terminal-size? n) (and (fixnum? n) (fx<= 0 n 65535)))

;; The prefix includes '=' so an explicitly empty value also wins.
(def (env-default (env : :list) (prefix : :string) (value :? :string))
  => :list
  (if (and value (not (ormap (cut string-prefix? prefix <>) env)))
    (cons (string-append prefix value) env)
    env))

;; A portable reference to a completed deployment in the Server's share.
(defclass ExecModule
  ((library :~ server-name? :- :string)
   (name    :  :string)
   (entry   :  :string)
   (version :  :string)
   (arch    :  :string))
  final: #t)

(defclass SubserverInfo
  ((name      : :string)
   (did       : :string)
   (addresses :~ (list-of? Address?) :- :list))
  final: #t)

(def (port-announcement? (address : :t))
  => :boolean
  (or (InetAddress? address)
      (DNSAddress? address)
      (and (ScopedAddress? address)
           (using (route address :- ScopedAddress)
             (port-announcement? route.address)))))

(defclass ExecPort
  ((container-port :~ (? (and inet-port? fxpositive?)) :- :fixnum)
   (bind           :  InetAddress := (InetAddress localhost4 0))
   (protocol       :~ (one-of tcp udp) := 'tcp)
   (announce       :~ (maybe (list-of? port-announcement?)) := #f))
  final: #t)

(defclass ExecContainer
  ((image      : :string)
   (entrypoint :? :string := #f)
   (pull       : :boolean := #f)
   (ports      :~ (maybe (list-of? ExecPort?)) := []))
  final: #t)

(defclass ExecSubserver
  ((name        :~ server-name? :- :string)
   (provisioned :  :boolean := #f)
   (listen      :? IPAddress := #f)
   ;; A bare IP from an existing launch descriptor inherits the listener port.
   (announce    :~ (maybe (? (or IPAddress? (list-of? port-announcement?)))) := #f)
   (container   :? ExecContainer := #f)
   (port        :~ (maybe (? (and inet-port? fxpositive?))) :- (Maybe :fixnum) := #f))
  final: #t)

(def (execution-container program)
  => (Maybe ExecContainer)
  (cond
   ((ExecContainer? program) program)
   ((ExecSubserver? program) (using (program :- ExecSubserver) program.container))
   (else #f)))

(def (subserver-port (program : ExecSubserver))
  => :fixnum
  (or program.port 8443))

(def (subserver-announcements (program : ExecSubserver))
  => (Maybe :list)
  (let (announce program.announce)
    (if (IPAddress? announce) [(InetAddress announce 0)] announce)))

(defclass ExecParams
  ((program                :~ (lambda (x) (or (string? x) (ExecModule? x) (ExecSubserver? x) (ExecContainer? x))))
   (arguments              :~ (list-of? string?) :- :list := [])
   (environment            :~ (maybe (list-of? string?)) := #f)
   (directory              :? :string := #f)
   (terminal               :  :boolean := #f)
   (term                   :? :string := #f)
   (rows                   :~ terminal-size? :- :fixnum := 24)
   (columns                :~ terminal-size? :- :fixnum := 80)
   (on-disconnect          :~ (one-of stop detach) := 'stop)
   (cgroup                 :  :boolean := #f)
   (allow-version-mismatch :  :boolean := #f))
  final: #t)

(defclass ExecutionExit
  ((code   :? :fixnum := #f)
   (signal :? :fixnum := #f))
  final: #t)

(defrule (replica-count? n) (or (eq? n 'cpus) (exec-positive? n)))

(defclass ExecutionSpec
  ((name         :~ execution-name? :- :string)
   (params       :  ExecParams)
   (replicas     :~ replica-count? := 1)
   (restart      :~ (one-of permanent transient temporary) := 'temporary)
   (supervisor   :  SupervisorConfig := (SupervisorConfig))
   (dependencies :~ (list-of? string?) :- :list := [])
   (private      :  :boolean := #t)
   (shared       :? :string := #f))
  final: #t)

(defclass ExecConfig
  ((capacity    :~ exec-positive? :- :fixnum := 32)
   (replay-size :~ exec-positive? :- :fixnum := 65536)
   (grant-ttl   :~ exec-positive? :- :fixnum := 3600)
   (environment :~ (list-of? string?) :- :list := [])
   (helper      :  :string := "~~bin/gxexec")
   (grace       :~ (lambda (n) (and (real? n) (<= 0 n 2147483))) :- :real := 5)
   (cgroup-root :? :string := #f)
   ;; Older persisted configs have no executions slot and read it as false.
   (executions  :~ (maybe (list-of? ExecutionSpec?)) := [])
   (podman      :? :string := #f)
   (registry    :? :string := #f))
  final: #t)

(defclass ExecutionInfo
  ((id       : :string)
   (pid      : :fixnum)
   (program  : :string)
   (started  : :integer)
   (finished :? :integer := #f)
   (exit     :? ExecutionExit := #f)
   (terminal : :boolean)
   (attached : :boolean)
   (scope    :~ (one-of group contained) := 'group)
   (subserver :? SubserverInfo := #f)
   (container-id :? :string := #f)
   (ports        :~ (list-of? ExecPort?) :- :list := []))
  final: #t)

(defclass ExecStatus
  ((running  : :fixnum)
   (retained : :fixnum)
   (podman   : :boolean := #f))
  final: #t)

(defclass ExecutionMember
  ((index     :  :fixnum)
   (state     :~ (one-of waiting starting running stopping stopped failed))
   (restarts  :  :fixnum)
   (execution :? ExecutionInfo)
   (failure   :? :string))
  final: #t)

(defclass ExecutionGroupStatus
  ((name    :  :string)
   (state   :~ (one-of waiting starting running stopping stopped failed))
   (desired :  :fixnum)
   (running :  :fixnum)
   (members :  :list))
  final: #t)

;; Absolute byte positions for the next read, independently for each output.
(defclass ExecutionPosition
  ((stdout :~ nonnegative-fixnum? :- :fixnum := 0)
   (stderr :~ nonnegative-fixnum? :- :fixnum := 0))
  final: #t)

(defobject-untaint ExecConfig ExecParams ExecModule ExecSubserver SubserverInfo ExecPort ExecContainer ExecutionExit ExecutionInfo ExecStatus ExecutionPosition
                   ExecutionSpec ExecutionMember ExecutionGroupStatus)

(interface (ExecutionIO Closer)
  (start)
  => ExecutionPosition
  (stdin)
  => Writer
  (stdout)
  => Reader
  (stderr)
  => (Maybe Reader)
  (resize (rows :~ terminal-size? :- :fixnum) (columns :~ terminal-size? :- :fixnum))
  => :void)

(interface Execution
  (status)
  => ExecutionInfo
  (wait timeout: (timeout :? :real := #f))
  => ExecutionExit
  (signal (signo :~ (in-range? 1 SIGMAX) :- :fixnum) group: (group? : :boolean := #t))
  => :void
  (stop)
  => :void
  (attach resume: (resume :? ExecutionPosition := #f))
  => ExecutionIO
  (detach)
  => :void)

(interface ExecutionGroup
  (status)
  => ExecutionGroupStatus
  (members)
  => :list
  (execution (index :~ nonnegative-fixnum? :- :fixnum))
  => Execution
  (stop)
  => :void
  (restart)
  => :void
  (remove)
  => :void)

(interface Exec
  (status)
  => ExecStatus
  (execute (params : ExecParams))
  => Execution
  (executions)
  => :list
  (execution (id : :string))
  => Execution
  (execute-group (spec : ExecutionSpec))
  => ExecutionGroup
  (groups)
  => :list
  (group (name : :string))
  => ExecutionGroup)
