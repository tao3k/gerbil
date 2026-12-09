(declare
  (block)
  (standard-bindings)
  (extended-bindings)
  (inlining-limit 0)
  (not inline-primitives))
(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")
(define |gerbil/core/sugar~Quasiquote[:0:]#quasiquote| (lambda (_%stx$8f102115$$3201%_) (let* ((_%$%g$8f102115$3$8f102115$$3203%_ (lambda (_%$%g$8f102115$4$8f102115$$3202%_) (gx#raise-syntax-error '#f '"Bad syntax; invalid match target" _%$%g$8f102115$4$8f102115$$3202%_))) (_%$%g$8f102115$2$8f102115$$3210%_ (lambda (_%$%g$8f102115$4$8f102115$$3204%_) (let ((_%$%tl$8f102115$6$8f102115$$3205%_ (gx#stx-pair-cdr _%$%g$8f102115$4$8f102115$$3204%_ gx#+stx-not-pair+))) (if (let ((__tmp$0 (let () (declare (not safe)) (##eq? _%$%tl$8f102115$6$8f102115$$3205%_ gx#+stx-not-pair+)))) (declare (not safe)) (##not __tmp$0)) (let ((_%$%e$8f102115$7$8f102115$$3206%_ (gx#stx-pair-e _%$%tl$8f102115$6$8f102115$$3205%_))) (if _%$%e$8f102115$7$8f102115$$3206%_ (let ((_%$%hd$8f102115$8$8f102115$$3207%_ (let () (declare (not safe)) (##car _%$%e$8f102115$7$8f102115$$3206%_))) (_%$%tl$8f102115$9$8f102115$$3208%_ (let () (declare (not safe)) (##cdr _%$%e$8f102115$7$8f102115$$3206%_)))) (if (gx#stx-null? _%$%tl$8f102115$9$8f102115$$3208%_) (let () (declare (not safe)) (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand _%$%hd$8f102115$8$8f102115$$3207%_)) (_%$%g$8f102115$3$8f102115$$3203%_ _%$%g$8f102115$4$8f102115$$3204%_))) (_%$%g$8f102115$3$8f102115$$3203%_ _%$%g$8f102115$4$8f102115$$3204%_))) (_%$%g$8f102115$3$8f102115$$3203%_ _%$%g$8f102115$4$8f102115$$3204%_)))))) (_%$%g$8f102115$2$8f102115$$3210%_ _%stx$8f102115$$3201%_))))
