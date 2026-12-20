;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Private aggregate and directional admission accounting
(import ./interface)
(export (struct-out NetworkCapacity)
        network-capacity-reserve!
        network-capacity-release!)

;; The capacity mutex is always innermost: never call owners, parents, IO or
;; callbacks while holding it. Owners retain a charge through actual retirement.
;; Immutable ceilings are validated by NetworkLimits. Check before incrementing
;; so unlimited (greatest-fixnum) ceilings cannot overflow a counter.
(defclass NetworkCapacity
  ((limit         : :fixnum)
   (inbound-limit : :fixnum)
   (outbound-limit : :fixnum)
   (total         : :fixnum := 0)
   (inbound       : :fixnum := 0)
   (outbound      : :fixnum := 0)
   (mutex         : :mutex := (make-mutex 'network-capacity)))
  final: #t)

;; Reserve both ceilings atomically, without allocating retained work on refusal.
(def (network-capacity-reserve! (self      : NetworkCapacity)
                                (direction : :fixnum))
  => :boolean
  (do-with-lock self.mutex
    (and (fx< self.total self.limit)
         (if (fx= direction DIRECTION-IN)
           (and (fx< self.inbound self.inbound-limit)
                (begin (set! self.inbound (fx1+ self.inbound)) #t))
           (and (fx< self.outbound self.outbound-limit)
                (begin (set! self.outbound (fx1+ self.outbound)) #t)))
         (begin (set! self.total (fx1+ self.total)) #t))))

;; Exactly one lifetime owner releases each successful reservation.
(def (network-capacity-release! (self      : NetworkCapacity)
                                (direction : :fixnum))
  => :void
  (do-with-lock self.mutex
    (set! self.total (fx1- self.total))
    (if (fx= direction DIRECTION-IN)
      (set! self.inbound (fx1- self.inbound))
      (set! self.outbound (fx1- self.outbound)))))
