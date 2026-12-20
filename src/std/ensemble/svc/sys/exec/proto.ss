;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Exec wire requests and capability handoffs
(import :std/actor/message
        :std/serde/interface
        :std/serde/deserialize
        (only-in :std/ensemble/ucan/interface Token)
        ./interface)
(export #t)

(defclass ExecutionTicket
  ((peer  : Handle)
   (token : Token))
  final: #t)
(defclass AttachmentTicket
  ((token    : Token)
   (start    : ExecutionPosition)
   (terminal : :boolean))
  final: #t)

(defstruct !ExecRequest ())
(defclass (!Execute !ExecRequest) ((params : ExecParams)) final: #t)
(defclass (!Executions !ExecRequest) () final: #t)
(defclass (!Execution !ExecRequest) ((id : :string)) final: #t)
(defclass (!ExecuteGroup !ExecRequest) ((spec : ExecutionSpec)) final: #t)
(defclass (!Groups !ExecRequest) () final: #t)
(defclass (!Group !ExecRequest) ((name : :string)) final: #t)

(defstruct (!GroupRequest !ExecRequest) ((id : :string)))
(defclass (!GroupStatus !GroupRequest) () final: #t)
(defclass (!GroupMember !GroupRequest) ((index :~ nonnegative-fixnum? :- :fixnum)) final: #t)
(defclass (!GroupStop !GroupRequest) () final: #t)
(defclass (!GroupRestart !GroupRequest) () final: #t)
(defclass (!GroupRemove !GroupRequest) () final: #t)

(defstruct !ExecutionRequest ())
(defclass (!Wait !ExecutionRequest) () final: #t)
(defclass (!Stop !ExecutionRequest) () final: #t)
(defclass (!Signal !ExecutionRequest)
  ((number : :fixnum)
   (group  : :boolean))
  final: #t)
(defclass (!Attach !ExecutionRequest)
  ((resume :? ExecutionPosition := #f))
  final: #t)
(defclass (!Detach !ExecutionRequest)
  ((attachment : :string)
   (preserve   : :boolean))
  final: #t)
(defclass (!Resize !ExecutionRequest)
  ((attachment :  :string)
   (rows       :~ terminal-size? :- :fixnum)
   (columns    :~ terminal-size? :- :fixnum))
  final: #t)

(defobject-untaint ExecutionTicket AttachmentTicket !Execute !Executions !Execution
                   !ExecuteGroup !Groups !Group !GroupStatus !GroupMember !GroupStop !GroupRestart !GroupRemove
                   !Wait !Stop !Signal !Attach !Detach !Resize)
