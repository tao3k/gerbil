;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote service administration within the selected console's client scope.
(import :std/actor
        :std/cli/getopt
        :std/error
        :std/io
        :std/log/level
        :std/misc/ports
        :std/net/address
        :std/time/duration
        :std/ensemble/address
        :std/ensemble/auth
        :std/ensemble/client/interface
        (only-in :std/ensemble/client/console console-peer attach-piped-execution print-console-result)
        :std/ensemble/client/shell
        (only-in :std/ensemble/config read-config-object)
        (only-in :std/ensemble/host/interface current-host)
        (only-in :std/ensemble/host/addrbook/codec encode-host-address decode-host-address)
        :std/ensemble/host/publisher/interface
        (only-in :std/ensemble/host/resolver/interface actor:/ensemble/resolver)
        :std/ensemble/svc/proto/data
        :std/ensemble/svc/sys/cap/client
        :std/ensemble/svc/sys/cap/interface
        :std/ensemble/svc/sys/control/client
        :std/ensemble/svc/sys/control/interface
        :std/ensemble/svc/sys/exec/client
        :std/ensemble/svc/sys/exec/interface
        :std/ensemble/svc/sys/fs/client
        :std/ensemble/svc/sys/fs/interface
        :std/ensemble/svc/sys/loader/client
        :std/ensemble/svc/sys/loader/interface
        :std/ensemble/svc/sys/logger/client
        :std/ensemble/svc/sys/logger/interface
        :std/ensemble/svc/sys/resolver/client
        :std/ensemble/svc/sys/resolver/interface
        (only-in :std/ensemble/ucan/interface DELEGATE INVOKE BROADCAST)
        :std/ensemble/ucan/util
        (only-in ./cap grant-recipient grant-subject)
        (only-in ./console call-with-console-client client-logs-list client-logs-get client-logs-tail client-logs-search))
(export fs-handlers resolver-handlers control-handlers loader-handlers cap-handlers
        exec-handlers logs-handlers publisher-handlers)

;; Resolve and authorize inside the borrowed client. Print a result or return
;; the remote exit code only after the owning console has released its client.
(def (remote-command opt actor operation proc)
  (let (result
        (call-with-console-client opt
          (lambda (_ (client : Client))
            (let (server (hash-ref opt 'server))
              (parameterize ((current-ensemble-auth-context [actor operation server]))
                (proc (Handle (console-peer client server) actor)))))))
    (cond
     ((ExecutionExit? result)
      (using (result : ExecutionExit)
        (let (code (or result.code (+ 128 result.signal)))
          (unless (zero? code) (exit code)))))
     ((not (void? result)) (print-console-result result)))))

(defrule (defremote table actor constructor type (remote opt arg)
           (operation body ...) ...)
  (defgetopt-dispatch table
    (operation =>
      (lambda (opt)
        (remote-command opt actor 'operation
          (lambda (peer)
            (using (remote (constructor peer) : type)
              (let (arg (cut hash-get opt <>))
                body ...)))))) ...))

(def (natural text)
  (let (n (string->number text))
    (if (and (fixnum? n) (fx>= n 0)) n
      (raise-bad-argument gxensemble "nonnegative integer" text))))

(def (log-level text)
  (let (n (string->log-level (string-upcase text) (fx1+ VERBOSE)))
    (if (fx<= n VERBOSE) n
      (raise-bad-argument gxensemble "log level" text))))

(def (source-level text)
  (let (offset (string-rindex text #\:))
    (unless offset (raise-bad-argument gxensemble "SOURCE:LEVEL" text))
    (cons (substring text 0 offset)
          (log-level (substring text (fx1+ offset) (string-length text))))))

(def (receive-file (ticket : DataTransfer))
  (using (source (open-data-reader (current-host) ticket.token.issuer ticket) : Reader)
    (unwind-protect!
      (with-buffered-writer (out (current-output-port))
        (io-copy! source out)
        (void))
      (source.close))))

(def (upload-file path offer)
  (call-with-file-reader path
    (lambda (reader)
      (using (ticket (offer (file-info-size (file-info path))) : DataTransfer)
        (send-data! (current-host) ticket.token.issuer ticket reader)))))

(defremote fs-handlers actor:/sys/fs new-fs-client FS (fs opt arg)
  (status (fs.status))
  (roots (fs.roots))
  (list (fs.list (arg 'root) (arg 'path)))
  (stat (fs.stat (arg 'root) (arg 'path)))
  (get (using (download (fs.get-file (arg 'root) (arg 'path) encoding: (arg 'encoding))
                        : FSDownload)
         (receive-file download.transfer)))
  (put (upload-file (arg 'file)
         (cut fs.put-file (arg 'root) (arg 'path) <> encoding: (arg 'encoding))))
  (touch (fs.touch (arg 'root) (arg 'path)))
  (mkdir (fs.mkdir (arg 'root) (arg 'path)))
  (delete (fs.delete (arg 'root) (arg 'path) recursive: (arg 'recursive))))

(defremote resolver-handlers actor:/sys/resolver new-resolver-client Resolver (resolver opt arg)
  (addresses (map address->string (resolver.lookup-addresses (arg 'did))))
  (hosts (resolver.lookup-hosts (arg 'alias) limit: (and (arg 'limit) (natural (arg 'limit)))))
  (add-host (resolver.add-host! (arg 'did) (map string->address (arg 'addresses))
                                aliases: (arg 'aliases)))
  (upstreams (resolver.upstreams))
  (add-upstream (resolver.add-upstream! (Handle (arg 'did) (arg 'actor))))
  (remove-upstream (resolver.remove-upstream! (Handle (arg 'did) (arg 'actor)))))

(defremote control-handlers actor:/sys/control new-control-client Control (control opt arg)
  (status (control.status))
  (start-service (control.start-service! (arg 'name) (and (arg 'module) (read-config-object (arg 'module)))
                                         (arg 'persist)))
  (stop-service (control.stop-service! (arg 'name)))
  (shutdown (control.shutdown!))
  (restart (control.restart! (and (or (arg 'executable) (arg 'gerbil-home))
                                  (RestartParams executable: (arg 'executable) gerbil-home: (arg 'gerbil-home))))))

(defremote loader-handlers actor:/sys/loader new-loader-client Loader (loader opt arg)
  (uploads (loader.list-uploads))
  (modules (loader.list-loaded-modules))
  (upload
   (let (path (arg 'file))
     (upload-file path
       (lambda (size)
         (loader.upload (arg 'name) (arg 'module-name) (or (arg 'linker) (path-strip-directory path))
                        (or (arg 'version) (gerbil-version-string)) (or (arg 'arch) (system-type-string))
                        size encoding: 'zlib)))))
  (delete (loader.delete-upload (arg 'name)))
  (load (loader.load-module (arg 'name) check-version: (not (arg 'ignore-version))))
  (reload (loader.reload-module (arg 'name) check-version: (not (arg 'ignore-version)))))

(def (read-tokens path)
  (map base64->token (if path (call-with-input-file path read-all-as-lines)
                       (read-all-as-lines (current-input-port)))))

(def (display-token token)
  (displayln (token->base64 token)))

(def (issue-token (cap : Cap) opt)
  (let* ((kind (hash-ref opt 'type))
         (type (case kind
                 (("delegate") DELEGATE) (("invoke") INVOKE) (("broadcast") BROADCAST)
                 (else (raise-bad-argument gxensemble "delegate, invoke or broadcast" kind))))
         (audience (grant-recipient opt))
         (subject (or (grant-subject opt) "*"))
         (protocol (hash-ref opt 'protocol))
         (expire (exact (ceiling (string->expiry (hash-ref opt 'expiration)))))
         (group (hash-get opt 'group)))
    (display-token
     (cond
      ((hash-get opt 'parent)
       => (lambda (path)
            (match (read-tokens path)
              ([parent] (cap.delegate! parent type audience subject protocol expire group))
              (else (raise-bad-argument gxensemble "exactly one parent token" path)))))
      (else (cap.grant! type audience subject protocol expire group))))))

(defremote cap-handlers actor:/sys/cap new-cap-client Cap (cap opt arg)
  (principals (cap.principals))
  (roots (cap.roots (not (arg 'explicit))))
  (add-root (cap.add-root! (arg 'did)))
  (remove-root (cap.remove-root! (arg 'did)))
  (tokens (for-each display-token (cap.list-tokens)))
  (input-anchors (for-each display-token (cap.input-anchors)))
  (output-anchors (for-each display-token (cap.output-anchors)))
  (add-input (for-each (cut cap.add-input-anchor! <>) (read-tokens (arg 'tokens))))
  (remove-input (for-each (cut cap.remove-input-anchor! <>) (read-tokens (arg 'tokens))))
  (add-output (for-each (cut cap.add-output-anchor! <>) (read-tokens (arg 'tokens))))
  (remove-output (for-each (cut cap.remove-output-anchor! <>) (read-tokens (arg 'tokens))))
  (verify (for-each (lambda (token) (print-console-result (cap.verify token)))
                    (read-tokens (arg 'tokens))))
  (grant (issue-token cap opt))
  (delegate (issue-token cap opt)))

(def (resume-position out err)
  (and (or out err)
       (ExecutionPosition stdout: (if out (natural out) 0) stderr: (if err (natural err) 0))))

(def (attach-job (job : Execution) resume)
  (using (info (job.status) : ExecutionInfo)
    (if info.terminal
      (using (result (attach-shell job resume: resume) : ShellResult)
        (or result.exit result.position))
      (attach-piped-execution job resume))))

(defremote exec-handlers actor:/sys/exec new-exec-client Exec (exec opt arg)
  (status (exec.status))
  (execute (using (job (exec.execute (read-config-object (arg 'file))) : Execution)
             (job.status)))
  (list (exec.executions))
  (info (using (job (exec.execution (arg 'id)) : Execution) (job.status)))
  (wait (using (job (exec.execution (arg 'id)) : Execution)
          (job.wait timeout: (and (arg 'timeout) (natural (arg 'timeout))))))
  (signal (using (job (exec.execution (arg 'id)) : Execution)
            (job.signal (natural (arg 'signal)) group: (not (arg 'process-only)))))
  (stop (using (job (exec.execution (arg 'id)) : Execution) (job.stop)))
  (attach (attach-job (exec.execution (arg 'id)) (resume-position (arg 'stdout-offset) (arg 'stderr-offset))))
  (execute-group (using (group (exec.execute-group (read-config-object (arg 'file))) : ExecutionGroup)
                   (group.status)))
  (groups (exec.groups))
  (group (using (group (exec.group (arg 'name)) : ExecutionGroup) (group.status)))
  (members (using (group (exec.group (arg 'name)) : ExecutionGroup) (group.members)))
  (member (using ((group (exec.group (arg 'name)) : ExecutionGroup)
                  (job (group.execution (natural (arg 'index))) : Execution))
            (job.status)))
  (restart-group (using (group (exec.group (arg 'name)) : ExecutionGroup) (group.restart)))
  (stop-group (using (group (exec.group (arg 'name)) : ExecutionGroup) (group.stop)))
  (remove-group (using (group (exec.group (arg 'name)) : ExecutionGroup) (group.remove))))

(def (follow-log (ticket : DataTransfer))
  (using (reader (open-buffered-reader (open-data-reader (current-host) ticket.token.issuer ticket))
                 : BufferedReader)
    (unwind-protect!
      (let loop ()
        (let (line (reader.read-line-utf8))
          (unless (eof-object? line)
            (displayln line)
            (force-output)
            (loop))))
      (reader.close))))

(defremote logger-admin actor:/sys/logger new-logger Logger (logger opt arg)
  (status (logger.status))
  (level (log-level->string (logger.level)))
  (set-level (logger.set-level! (log-level (arg 'level))))
  (sources (logger.sources))
  (set-source-level (logger.set-source-level! (arg 'name) (log-level (arg 'level))))
  (sinks (logger.sinks))
  (set-sink-level (logger.set-sink-level! (arg 'name) (log-level (arg 'level))))
  (attach-sink (logger.attach-sink! (read-config-object (arg 'file))))
  (remove-sink (logger.remove-sink! (arg 'name)))
  (stream (follow-log (logger.stream (arg 'name) (log-level (arg 'level)) (map source-level (arg 'sources))))))

(defgetopt-dispatch log-files
  (list => client-logs-list) (get => client-logs-get) (tail => client-logs-tail) (search => client-logs-search))

(def logs-handlers
  (delay-atomic (hash-merge (force logger-admin) (force log-files))))

(defcall-actor (publisher-request (peer : Peer) message)
  (service-request peer message proto:/ensemble/publisher/control)
  error: "publisher request failed")

(def (registry-handle name)
  (let (slash (string-index name #\/))
    (if slash (Handle (substring name 0 slash) (substring name slash (string-length name)))
      (Handle name actor:/ensemble/resolver))))

(def (publication-result result)
  (def (addresses blobs)
    (map (lambda (blob) (address->string (decode-host-address blob))) blobs))
  (match result
    ((!PublicationState addresses: routes aliases: aliases registries: registries)
     [addresses: (addresses routes) aliases: aliases registries: registries])
    ((!RegistryAddressesResult registry: peer addresses: routes)
     [registry: peer addresses: (addresses routes)])))

(defremote publisher-handlers actor:/ensemble/publisher identity Handle (peer opt arg)
  (show (publication-result (publisher-request peer (!GetPublication))))
  (announce (publication-result
             (publisher-request peer (!SetAnnouncement aliases: (arg 'aliases)
                                       addresses: (map (lambda (s) (encode-host-address (string->address s)))
                                                       (arg 'addresses))))))
  (registries (using (state (publisher-request peer (!GetPublication)) : !PublicationState)
                state.registries))
  (set-registries (publication-result
                   (publisher-request peer (!SetRegistries registries: (map registry-handle (arg 'registries))))))
  (addresses (publication-result
              (publisher-request peer (!GetRegistryAddresses registry: (Handle (arg 'did) (arg 'actor))))))
  (set-addresses (publication-result
                  (publisher-request peer (!SetRegistryAddresses registry: (Handle (arg 'did) (arg 'actor))
                                            addresses: (map (lambda (s) (encode-host-address (string->address s)))
                                                            (arg 'addresses)))))))
