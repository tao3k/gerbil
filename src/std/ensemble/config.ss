;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared profile names and atomic format-object configuration IO
(import :std/format
        :std/io/file
        :std/io/tempfile
        :std/os/device
        :std/os/file
        :std/os/flock
        (only-in :std/net/address/parser dns-host-rx)
        (only-in :std/string/path absolute-path? path-enough subpath)
        (only-in :std/text/pregexp pregexp-match))
(export ensemble-name?
        profile-directory
        profile-console-directory
        ensemble-directory
        call-with-config-lock
        read-config-object
        portable-profile-config
        write-config-object!)

(def (ensemble-name? (name : :string))
  => :boolean
  (and (pregexp-match dns-host-rx name) #t))

(def (profile-directory (name :~ ensemble-name? :- :string)
                        (base : :string := (path-expand "gerbil/ensemble"
                                            (getenv "XDG_CONFIG_HOME" (path-expand "~/.config")))))
  => :string
  (path-expand name base))

(def (profile-console-directory (profile : :string)
                                (name    :~ ensemble-name? :- :string))
  => :string
  (path-expand name (path-expand "console" profile)))

(def (ensemble-directory (name :~ ensemble-name? :- :string)
                         (kind :~ (one-of servers clients) := 'servers)
                         root: (root :? :string := #f))
  => :string
  (let* ((data (getenv "XDG_DATA_HOME" #f))
         (base (if (absolute-path? data) data
                 (cond-expand (linux (path-expand "~/.local/share")) (else #f)))))
    (if (and (not root) base)
      (subpath base "gerbil" "ensemble" (symbol->string kind) name)
      (subpath (or root (gerbil-path)) "ensemble" name))))

;; A stable profile-wide lock survives atomic replacement of configuration files.
(def {R} (call-with-config-lock (directory : :string)
                                (operation : :fixnum)
                                (proc      : (Fn () R)))
  => R
  (let (lock (open-output-file/lock (path-expand "config.lock" directory)
                                   op: operation mode: #o600))
    (unwind-protect
      (proc)
      (device-close lock))))

(def (read-config-object (path : :string))
  => :t
  (call-with-file-reader path
    (lambda (input)
      (using (reader (open-buffered-reader input) : BufferedReader)
        (unwind-protect
          (read-object reader)
          (reader.close))))))

;; ClientConfig and ServerConfig both embed HostConfig. Share the original
;; objects when the stored address-book path already has its portable spelling.
(defrule (portable-profile-config type profile directory)
  (using (source profile : type)
    (let* ((path source.host-config.address-book-path)
           (stored-path (path-enough path (path-expand directory))))
      (if (equal? path stored-path)
        source
        (using (stored (struct-copy source) : type)
          (set! stored.host-config (struct-copy source.host-config))
          (set! stored.host-config.address-book-path stored-path)
          stored)))))

;; The caller holds the profile lock. Failed serialization preserves the old file.
(def (write-config-object! (directory : :string)
                           (path      : :string)
                           (object    : :t))
  => :void
  (call-with-temporary-file (path-expand ".config-" directory)
    (lambda ((io : InputOutputFileIO))
      (using (writer (open-buffered-writer io) : BufferedWriter)
        (unwind-protect
          (begin
            (write-object writer object)
            (writer.write-newline)
            (writer.flush))
          (writer.close)))
      (rename-file (FileDevice-path io.dev) path #t)
      path))
  (void))
