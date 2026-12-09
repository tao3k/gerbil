(declare
  (block)
  (standard-bindings)
  (extended-bindings)
  (inlining-limit 0)
  (not inline-primitives))
(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")
(define |gx[:0:]#+invalid-bind+| (lambda (_%$stx$5150ed3c$$1082%_) (let* ((_%$%g$5150ed3c$4$5150ed3c$$1084%_ (lambda (_%$%g$5150ed3c$5$5150ed3c$$1083%_) (let () (declare (not safe)) (gx#raise-syntax-error '#f '"Bad syntax; invalid match target" _%$%g$5150ed3c$5$5150ed3c$$1083%_)))) (_%$%g$5150ed3c$3$5150ed3c$$1087%_ (lambda (_%$%g$5150ed3c$5$5150ed3c$$1085%_) (let ((_%$%tl$5150ed3c$6$5150ed3c$$1086%_ (let () (declare (not safe)) (gx#stx-pair-cdr__% _%$%g$5150ed3c$5$5150ed3c$$1085%_ gx#+stx-not-pair+)))) (if (let ((__tmp$0 (let () (declare (not safe)) (##eq? _%$%tl$5150ed3c$6$5150ed3c$$1086%_ gx#+stx-not-pair+)))) (declare (not safe)) (##not __tmp$0)) (if (let () (declare (not safe)) (gx#stx-null? _%$%tl$5150ed3c$6$5150ed3c$$1086%_)) '0 (_%$%g$5150ed3c$4$5150ed3c$$1084%_ _%$%g$5150ed3c$5$5150ed3c$$1085%_)) (_%$%g$5150ed3c$4$5150ed3c$$1084%_ _%$%g$5150ed3c$5$5150ed3c$$1085%_)))))) (_%$%g$5150ed3c$3$5150ed3c$$1087%_ _%$stx$5150ed3c$$1082%_))))
