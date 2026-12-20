;;; -*- Gerbil -*-
;;; An optional value is #f when absent and (Some value) when present.
(import (only-in :std/error raise-context-error))
(export SomeOf Some Some::t make-Some Some? Some-value option? value->option
        option-ref option-get option-ref/else option->list
        option-map option-map/list option-bind option-for-each)

(deftemplate {T} SomeOf
  (struct ()
    ((value : T))
    transparent: #t final: #t))

(definstance Some (SomeOf :t))

(def (option? obj)
  => :boolean
  (or (not obj) (SomeOf::instance? obj)))

(definline {T :> Result : (SomeOf T) := Some}
  (value->option value (absent #f))
  => (Maybe Result)
  (and (not (eqv? value absent)) (Result value)))

(def* {T D} option-ref
  (((opt :? (SomeOf T)))
   => (:- T)
   (if opt
     opt.value
     (raise-context-error option-ref "option is absent and no default was supplied")))
  (((opt :? (SomeOf T)) (default : D))
   => (:- (U T D))
   (if opt opt.value default)))

(def {T} (option-get (opt :? (SomeOf T)))
  => (:- (Maybe T))
  (and opt opt.value))

(def {T D} (option-ref/else (opt      :? (SomeOf T))
                            (fallback : (Fn () D)))
  => (:- (U T D))
  (if opt opt.value (fallback)))

(def {T} (option->list (opt :? (SomeOf T)))
  => (:- (List T))
  (if opt [opt.value] []))

(def {T} (map-present (f   : :procedure)
                      (opt : (SomeOf T)))
  (let* ((klass (##structure-type opt) :- :class)
         (result (new-instance klass) :- (SomeOf T)))
    (set! result.value (f opt.value))
    result))

(def {S} (option-map (f   : :procedure)
                     (opt : S))
  => (:- S)
  (and opt (map-present f opt)))

(def {T R} (option-map/list (f     : (Fn (T) (Maybe (SomeOf R))))
                            (items :^ (List T)))
  => (Maybe Some)
  (let loop ((rest (:~ items list?)) (acc []))
    (match rest
      ([] (Some (reverse! acc)))
      ([item . tail]
       (let (result (f item) : (Maybe SomeOf::template))
         (and result (loop tail (cons result.value acc))))))))

(def {T S} (option-bind (opt :? (SomeOf T))
                        (f   : (Fn (T) S)))
  => (:- (Maybe S))
  (and opt (: (f opt.value) (Maybe SomeOf::template))))

(def {T} (option-for-each (f   : (Fn (T) :t))
                          (opt :? (SomeOf T)))
  => :void
  (when opt (f opt.value))
  (void))
