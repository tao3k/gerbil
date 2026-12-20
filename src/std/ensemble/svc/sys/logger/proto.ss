;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Typed Logger administration requests
(import :std/serde/interface
        :std/serde/deserialize
        (only-in ./interface LoggerSinkConfig log-source-levels? search-limit?))
(export #t)

(defclass !Stream
  ((name    :  :string)
   (level   :  :fixnum)
   (sources :~ log-source-levels? :- :list))
  final: #t)

(defclass !ListLogs
  ((sink : :string))
  final: #t)
(defclass !GetLog
  ((name : :string)
   (sink : :string))
  final: #t)
(defclass !FollowLog
  ((name  :  :string)
   (lines :~ search-limit? :- :fixnum)
   (sink  :  :string))
  final: #t)
(defclass !SearchLogs
  ((pattern : :string)
   (sink    : :string))
  final: #t)
(defclass !SearchNext () final: #t)
(defclass !SearchClose () final: #t)
(defclass !GetLevel () final: #t)
(defclass !SetLevel
  ((level : :fixnum))
  final: #t)
(defclass !GetSources () final: #t)
(defclass !SetSourceLevel
  ((name  : :string)
   (level : :fixnum))
  final: #t)
(defclass !GetSinks () final: #t)
(defclass !SetSinkLevel
  ((name  : :string)
   (level : :fixnum))
  final: #t)
(defclass !AttachSink
  ((config : LoggerSinkConfig))
  final: #t)
(defclass !RemoveSink
  ((name : :string))
  final: #t)

(defobject-untaint !Stream !ListLogs !GetLog !FollowLog !SearchLogs !SearchNext !SearchClose
                  !GetLevel !SetLevel !GetSources
                  !SetSourceLevel !GetSinks !SetSinkLevel !AttachSink !RemoveSink)
