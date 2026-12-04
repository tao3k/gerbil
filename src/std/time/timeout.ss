;;; -*- Gerbil -*-
;;; © vyzo
;;; timeouts
(import :std/interface
        ./time)
(export #t)

(defstruct IOTimeout (t)
  transparent: #t
  final: #t)

(def !NoTimeout (IOTimeout #f))

(interface AbsTimeout
  (abs-timeout) => :t ;; false, absolute seconds, or a time object
  )

(defcall-interface-method AbsTimeout abs-timeout
  (__abs-timeout obj))

(implement AbsTimeout
  (IOTimeout
   (abs-timeout
    (lambda (self)
      (cond
       (self.t => (cut __abs-timeout <>))
       (else #f)))))
  (InexactTime
   (abs-timeout &InexactTime-time))
  (:flonum
   (abs-timeout
    (lambda (self)
      (fl+ self (##current-time-point)))))
  (:real
   (abs-timeout
    (lambda (self)
      (fl+ (inexact self) (##current-time-point)) )))
  (:time
   (abs-timeout time->seconds)))

(def (timeout? obj)
  (or (not obj)
      (is-AbsTimeout? obj)))

(def (%abs-timeout->flonum t)
  => :flonum
  (if (time? t)
    (time->seconds t)
    (: t :flonum)))

(def (timeout->deadline timeo)
  => IOTimeout
  (if timeo
    (cond
     ((__abs-timeout timeo)
      => (lambda (t) (IOTimeout (InexactTime (%abs-timeout->flonum t)))))
     (else !NoTimeout))
    !NoTimeout))

(def (timeout->abs-timeout timeo (none #!void)
                           value: (value : :procedure := identity))
  (defrule (no-timeout)
    (if (void? none)
      absent-obj
      none))

  (if timeo
    (let (timeo (__abs-timeout timeo))
      (if timeo
        (value (%abs-timeout->flonum timeo))
        (no-timeout)))
    (no-timeout)))
