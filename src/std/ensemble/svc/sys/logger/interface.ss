;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Logger service configuration and administrative protocol
(import :std/actor/message
        :std/actor/serde
        :std/log/level
        (only-in :std/ensemble/svc/proto/data DataTransfer)
        (only-in :std/ensemble/ucan/interface Token)
        (only-in :std/number/misc uint? positive-integer?)
        (only-in :std/ensemble/host/util positive-finite-real?)
        :std/serde/interface
        :std/serde/deserialize)
(export #t)

(def actor:/sys/logger "/sys/logger/v0")
(def proto:/sys/logger "/sys/logger/v0")
(def sink:/system/log/rotate "/system/log/rotate")

(defrule (search-limit? value)
  (and (fixnum? value) (fx>= value 0)))

(defrule (positive-ttl? value)
  (and (fixnum? value) (fxpositive? value)))

(defrule (log-source-levels? value)
  ((list-of? (lambda (entry)
               (and (pair? entry) (string? (car entry)) (fixnum? (cdr entry))))) value))

(defclass LogStreamConfig
  ((ttl         :~ positive-ttl? :- :fixnum := 300)
   (buffer      :~ positive-ttl? :- :fixnum := 256)
   (max-streams :~ positive-ttl? :- :fixnum := 16))
  final: #t)

(defclass LogSearchConfig
  ((ttl           :~ positive-ttl? :- :fixnum := 300)
   (page-matches  :~ search-limit? :- :fixnum := 100)
   (page-chars    :~ search-limit? :- :fixnum := 16384)
   (scan-chars    :~ search-limit? :- :fixnum := 1048576)
   (max-files     :~ search-limit? :- :fixnum := 64)
   (max-searches  :~ search-limit? :- :fixnum := 8))
  final: #t)

;; Paths are relative to the service's working directory. Runtime compressor and
;; writer procedures belong to the sink factory, never to persisted configuration.
(defclass LogFileConfig
  ((directory   :  :string := "log")
   (file        :  :string := "gerbil.log")
   (level       :  :fixnum := INFO)
   (size        :~ uint?                 :- :integer := (expt 2 22))
   (backlog     :~ uint?                 :- :integer := (expt 2 24))
   (flush       :~ positive-finite-real? :- :real := .1)
   (compression :~ (one-of gzip none) := 'gzip))
  final: #t)

;; kind selects a factory supplied locally by the Server, not remotely loaded code.
(defclass LoggerSinkConfig
  ((name     : :string)
   (kind     : :symbol := 'rotate)
   (options  : :t := (LogFileConfig))
   (required : :boolean := #f))
  final: #t)

(defclass LoggerConfig
  ((level        :  :fixnum := INFO)
   (file         :  LogFileConfig := (LogFileConfig))
   (sinks        :~ (list-of? LoggerSinkConfig?) :- :list := [])
   (download-ttl :~ positive-ttl? :- :fixnum := 300)
   (search       :  LogSearchConfig := (LogSearchConfig))
   (stream       :  LogStreamConfig := (LogStreamConfig)))
  final: #t)

(defclass LoggerSinkStatus
  ((name      :  :string)
   (level     :  :fixnum)
   (required  :  :boolean)
   (state     :~ (one-of starting running failed))
   (exception :? :string := #f))
  final: #t)

(defclass LoggerStatus
  ((state :~ (one-of starting running failed))
   (sinks :~ (list-of? LoggerSinkStatus?) :- :list))
  final: #t)

(defclass LogFile
  ((name        :  :string)
   (size        :~ uint? :- :integer)
   (modified    :  :real)
   (active      :  :boolean)
   (compression :~ (one-of none gzip)))
  final: #t)

;; The size is captured from the opened file, independent of the inventory.
;; Compression describes the file bytes; transfer.encoding is wire compression.
(defclass LogDownload
  ((name        :  :string)
   (size        :~ uint? :- :integer)
   (compression :~ (one-of none gzip))
   (transfer    :  DataTransfer))
  final: #t)

(defclass LogMatch
  ((name :  :string)
   (line :~ positive-integer? :- :integer)
   (text :  :string))
  final: #t)

(defclass LogSearchCursor
  ((peer  : Handle)
   (token : Token))
  final: #t)

(defclass LogSearchPage
  ((matches :~ (list-of? LogMatch?) :- :list)
   (cursor  :? LogSearchCursor := #f))
  final: #t)

(defobject-untaint LogFileConfig LoggerSinkConfig LoggerConfig LogStreamConfig
                  LoggerSinkStatus LoggerStatus LogFile LogDownload
                  LogSearchConfig LogMatch LogSearchCursor LogSearchPage)

(interface Logger
  (stream (name : :string)
          (level : :fixnum)
          (sources :~ log-source-levels? :- :list := []))
  => DataTransfer
  (status)
  => LoggerStatus
  (list-logs (sink : :string := sink:/system/log/rotate))
  => :list
  (get-log (name : :string)
           (sink : :string := sink:/system/log/rotate))
  => LogDownload
  (follow-log (name : :string)
              (lines :~ search-limit? :- :fixnum := 20)
              (sink : :string := sink:/system/log/rotate))
  => DataTransfer
  (search-logs (pattern : :string)
               (sink : :string := sink:/system/log/rotate))
  => LogSearchPage
  (search-next (cursor : LogSearchCursor))
  => LogSearchPage
  (close-search! (cursor : LogSearchCursor))
  => :void
  (level)
  => :fixnum
  (set-level! (level : :fixnum))
  => :void
  (sources)
  => :list
  (set-source-level! (name : :string) (level : :fixnum))
  => :void
  (sinks)
  => :list
  (set-sink-level! (name : :string) (level : :fixnum))
  => :void
  (attach-sink! (config : LoggerSinkConfig))
  => :void
  (remove-sink! (name : :string))
  => :void)
