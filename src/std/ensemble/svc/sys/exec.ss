;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Native process execution service
(import ./exec/interface
        ./exec/service
        ./exec/client)
(export actor:/sys/exec
        proto:/sys/exec
        (interface-out Exec)
        (interface-out Execution)
        (interface-out ExecutionGroup)
        (interface-out ExecutionIO)
        (struct-out ExecConfig ExecParams ExecModule ExecStatus ExecutionInfo ExecutionExit ExecutionPosition)
        (struct-out ExecutionSpec ExecutionMember ExecutionGroupStatus)
        (struct-out ExecSubserver SubserverInfo ExecContainer ExecPort)
        new-exec-params
        new-exec-client)
