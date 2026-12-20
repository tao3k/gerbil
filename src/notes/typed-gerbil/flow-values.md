# Experimental Whole-Bundle Value Flow

This is an **opt-in derived view** of the structured control graph in
`compiler/optimize-flow`. It makes result producers, guarded joins, and discarded
results explicit without introducing lexical bindings or changing executable
lowering. It is not scalar SSA, an arity solver, or a new optimization pass.

## Representation

Control-block IDs and value IDs occupy separate namespaces. A value ID denotes an
entire result bundle, possibly containing zero, one, or multiple values. It never
implicitly boxes results or coerces them to one value.

| Record | Meaning |
| --- | --- |
| `flow-value (id)` | Base for definition IDs; a bare base instance is not a valid definition. |
| `flow-bundle (id block)` | Opaque expression result, originating at a control block. |
| `flow-value-join (id branch inputs)` | Logical result of a conditional, originating at its branch block. |
| `flow-value-input (arm value)` | The bundle supplied by one branch arm, identified by its entry block. |
| `flow-discard (value target)` | Discard the whole bundle before continuing at the target control block. |
| `flow-values (graph definitions discards result)` | Underlying graph plus result-routing metadata. |

Join inputs are guarded alternatives, **not eagerly evaluated operands**. They
appear in consequent/alternate order, omitting arms without a structural normal
exit. A tail conditional has a logical result join even though there is no
physical continuation block. Nested joins forward bundles to their enclosing
join; only the completed nonfinal expression's bundle is discarded at its shared
continuation. A conditional with no structurally returning arms has no result
join. Normally evaluated prefixes before an abort can still produce/discard
bundles.

`result = #f` means no structural normal result. A zero-value result still has a
value ID; it is not represented by `#f`. Definition storage order is not execution
order, and IDs can be renumbered if all uses are updated consistently.

## Scope and evidence

Calls, tests, annotations, binding forms, and procedure values remain opaque.
Consequently, the view represents **potential structural routes**, not proof that
an expression actually returns. In particular, the existence of a bundle producer
for an opaque call does not contradict an inferred `(abort)` return summary.
The existing normal-path analysis still queries current call summaries and cuts
such paths. No result counts, component types, or effect summaries are cached here.

Only `flow-abort` exits remove a route in this structural view. Their `resume`
edges preserve unreachable syntax and are not normal value-flow edges. An opaque
test can itself fail or escape; its branch inputs describe outcomes conditional
on that test completing normally. Literal-condition folding and effect-based
pruning are not added by this increment.

## API and verification

- `flow-graph-values`: derive a view from a verified control graph.
- `lower-flow-values`: lower core syntax and derive its value view.
- `verify-flow-values`: validate the graph and all result routes.
- `flow-values->syntax`: verify, then reify the underlying control graph.
- `apply-flow-values-roundtrip`: recursively exercise the view at sequence and
  conditional boundaries in normal compiler context. This remains opt-in.

Verification indexes definitions by ID and control origin, then walks structured
normal regions. It requires each arm's actual final bundle at the corresponding
join, and the correct discard before every continuing sequence. It rejects
missing, duplicate, crossed, dangling, and orphan routes, wrong returned bundles,
and stale metadata after incompatible control-flow mutation. Value IDs need not
match control IDs or appear in topological storage order.

This is a whole-bundle routing verifier, not a proof of individual-value
availability, dominance, types, arity, or safe unchecked access. Field-shape errors
use checked contracts; structural violations use contextual `CompilerBug` errors.
As with the control graph, callers must not mutate the representation during a
walk. Revalidate it after changes.

Reification deliberately uses the original opaque core operations and structured
control syntax. There are no generated temporaries, packing calls, closures, or
new arity checks. Source origins, evaluation order, multiple-value behavior, tail
positions, and continuation behavior therefore remain obligations of the existing
backend, exercised by direct/control-only/value-view round-trip tests.

## Validation and next boundary

Tests independently check nested join forwarding and discard placement, whole
bundles with differing result counts, abrupt arms/resume syntax, renumbered IDs,
and adversarial metadata mutations. A bounded corpus covers 108 nested shapes.
Existing semantic tests now run all three variants, including native compilation,
zero/multiple values, lexical locations, tail recursion, exceptions, cleanup, and
continuation reentry. Completed build/test evidence is recorded in
[implementation notes](implementation-notes.md).

The next boundary is explicit bundle consumption by binding forms and explicit
call operand sequencing. Those require preserving lexical locations, argument
order, and arity-check placement. Only after that should scalar definitions,
block parameters, dominance, or SSA rewrites be claimed. The production analysis
and optimization consumers are unchanged by this view.
