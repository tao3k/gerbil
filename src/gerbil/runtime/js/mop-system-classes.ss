;;; -*- Gerbil -*-
;;; The parts of mop-system-classes.ss for the js target, which it includes.

(def (__js-sequence? obj)
  (or (##vector? obj)
      (##string? obj)
      (##box? obj)
      (##values? obj)
      (hvector? obj)))

(def (__js-hvector? obj)
  (or (##u8vector? obj)
      (##s8vector? obj)
      (##u16vector? obj)
      (##s16vector? obj)
      (##u32vector? obj)
      (##s32vector? obj)
      (##u64vector? obj)
      (##s64vector? obj)
      (##f32vector? obj)
      (##f64vector? obj)))
