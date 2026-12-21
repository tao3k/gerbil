;;; -*- Gerbil -*-
;;; © vyzo
;;; homogeneous vector utilities
(export hvector-type-index)

;; the position of the type of v in: s8 u8 s16 u16 s32 u32 f32 s64 u64 f64
(cond-expand
  (,(compilation-target? C)
   (definline (hvector-type-index (v : :hvector))
     => :fixnum
     (fx- (##subtype v) (##subtype '#s8()))))
  (else
   (def (hvector-type-index (v : :hvector))
     => :fixnum
     (cond
      ((s8vector?  v) 0)
      ((u8vector?  v) 1)
      ((s16vector? v) 2)
      ((u16vector? v) 3)
      ((s32vector? v) 4)
      ((u32vector? v) 5)
      ((f32vector? v) 6)
      ((s64vector? v) 7)
      ((u64vector? v) 8)
      (else           9)))))
