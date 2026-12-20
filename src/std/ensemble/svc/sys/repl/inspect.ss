;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Runtime thread inventory and continuation inspection
(import :std/error
        (only-in :std/list/list append-map)
        ./interface
        ./code)
(export inspect-repl-threads
        inspect-repl-frame
        repl-frame)

(def (all-groups (root : :thread-group))
  => :list
  (cons root (append-map all-groups (thread-group->thread-group-list root))))

(def (group-name (group : :thread-group))
  => :string
  (let (name (thread-group-name group))
    (if (string? name) name (repl-print name))))

;; Names may be ambiguous. Return candidate serials in the error rather than
;; selecting an arbitrary group. Numeric references are resolved only here.
(def (resolve-target (target : :t))
  => :t
  (cond
   ((not target) (current-thread-group))
   ((and (exact-integer? target) (>= target 0))
    (let (object (##serial-number->object target #f))
      (unless (or (thread? object) (thread-group? object))
        (raise-bad-argument resolve-target "live thread or group serial number" target))
      object))
   ((or (string? target) (symbol? target))
    (let* ((name (if (string? target) target (symbol->string target)))
           (groups (filter (lambda (group) (string=? (group-name group) name))
                           (all-groups (thread-thread-group ##primordial-thread)))))
      (unless (= (length groups) 1)
        (raise-bad-argument resolve-target "unique thread group name"
                            name (map object->serial-number groups)))
      (car groups)))
   (else (raise-bad-argument resolve-target "thread/group serial number or group name" target))))

(def (thread-info (object : :t))
  => ReplThreadInfo
  (let* ((group? (thread-group? object))
         (parent (if group? (thread-group-parent object) (thread-thread-group object)))
         (name (if group? (thread-group-name object) (thread-name object))))
    (ReplThreadInfo serial: (object->serial-number object)
                    kind: (if group? 'group 'thread)
                    name: (if (string? name) name (repl-print name))
                    parent: (and parent (object->serial-number parent))
                    state: (call-with-output-string "" (cut write-thread-state object <>)))))

;; Inspect the mutex directly; ownership is a snapshot and may change while
;; printing. Never acquire the mutex whose owner we are trying to diagnose.
(def (write-thread-state (object : :t)
                         (port : :port))
  => :void
  (##cmd-st object port)
  (for-each
   (lambda (thread)
     (let (state (thread-state thread))
       (when (thread-state-waiting? state)
         (let (mutex (thread-state-waiting-for state))
           (when (mutex? mutex)
             (let (owner (mutex-state mutex))
               (parameterize ((current-output-port port))
                 (displayln "  thread #" (object->serial-number thread)
                          " mutex #" (object->serial-number mutex) " " (repl-print (mutex-name mutex))
                          " owner "
                          (if (thread? owner)
                            (string-append "#" (number->string (object->serial-number owner))
                                           " " (repl-print (thread-name owner)))
                            (repl-print owner))))))))))
   (if (thread? object) [object]
       (append-map thread-group->thread-list (all-groups object)))))

(def (inspect-repl-threads (command : :symbol)
                           (target : :t))
  => :t
  (case command
    ((groups)
     (let (root (if target (resolve-target target) (thread-thread-group ##primordial-thread)))
       (unless (thread-group? root)
         (raise-bad-argument inspect-repl-threads "thread group" target))
       (map thread-info (all-groups root))))
    ((threads)
     (let (groups (if target [(resolve-target target)]
                      (all-groups (thread-thread-group ##primordial-thread))))
       (map thread-info
            (append-map (lambda (group)
                          (unless (thread-group? group)
                            (raise-bad-argument inspect-repl-threads "thread group" target))
                          (thread-group->thread-list group))
                        groups))))
    ((state)
     (call-with-output-string "" (cut write-thread-state (resolve-target target) <>)))
    ((backtrace)
     (let (thread (resolve-target target))
       (unless (thread? thread)
         (raise-bad-argument inspect-repl-threads "thread" target))
       (call-with-output-string ""
         (lambda (port)
           (display-continuation-backtrace (##thread-continuation-capture thread) port)))))
    (else (raise-bad-argument inspect-repl-threads "inspection command" command))))

(def (repl-frame (continuation : :t)
                 (index : :fixnum))
  => :t
  (unless (fx>= index 0)
    (raise-bad-argument repl-frame "nonnegative frame number" index))
  (let loop ((frame (##continuation-first-frame continuation #f)) (n index))
    (unless frame (raise-bad-argument repl-frame "existing frame number" index))
    (if (fxzero? n) frame
        (loop (##continuation-next-frame frame #f) (fx1- n)))))

(def (inspect-repl-frame (continuation : :t)
                         (index : :fixnum)
                         (command : :symbol)
                         (exception : :t))
  => :string
  (if (eq? command 'exception)
    (exception->string exception)
    (let (frame (repl-frame continuation index))
      (call-with-output-string ""
        (lambda (port)
          (case command
            ((b be bed)
             (##cmd-b (repl-frame continuation 0) port index
                      (case command ((b) 1) ((be) 2) (else 3))))
            ((e ed) (##cmd-e frame port (if (eq? command 'e) 2 3)))
            ((y) (##cmd-y frame port index))
            ((i) (##cmd-i frame port))
            (else (raise-bad-argument inspect-repl-frame "debugger command" command))))))))
