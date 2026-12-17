# GTCA — Lean 4 formalisation

A dependency-free Lean 4 application for checking the minimal structural
navigation criterion adopted for the GTCA trap-avoidance interpretation.

The theory-to-formalisation correspondence and its limitations are recorded in
[the formalisation audit](../FORMALIZATION_AUDIT.md).

## Build and run

Install the Lean toolchain selected by lean-toolchain, then:

```sh
cd formalization/lean
lake build
lake exe gtca
```

The project uses Lean core only; Mathlib is not required.

## Structural model

GTCA/Model.lean keeps these notions distinct:

- structural possibility: finite reachability under system transitions;
- epistemic access: what an agent knows about structurally possible transitions;
- operational access: what an agent can execute;
- objective predicates: the modelled objectives of agents;
- viability: a domain-supplied predicate for retaining admissible future options.

Knowledge and execution are sound with respect to structural possibility, but
structural possibility does not imply either. Neither knowledge nor execution
is required for structural compatibility.

Both `Reachable` and `ReachableWhile` are inductively defined finite-path
relations. `ReachableWhile` additionally requires the initial state and every
state entered to satisfy a declared admissibility predicate. Neither relation
asserts infinite-horizon persistence.

`endpointCoViable` is retained only as a baseline: it asks whether one
reachable state is viable for both agents. It is explicitly not named or
treated as the GTCA compatibility criterion, because endpoint co-viability
alone says nothing about destructive intermediate transitions.

## Minimal structural compatibility

GTCA/Navigation.lean formalises the bounded interpretation:

1. The agents can reach individually viable states by joint escape, separate
   escape, or a mixture of both. Every transition on these routes is required
   to belong to the declared pair-state structural transition relation.
2. During escape, a transition may not destroy viability an agent already
   possesses. An agent may begin in the trap outside its viable region; once
   viable, that viability must be preserved.
3. From the escaped pair, a finite joint route remains to a state where
   cooperation is structurally possible. Each joint transition on this route
   must also be structurally admissible.
4. Both agents remain viable at the start and every state along that future
   joint route, including its endpoint.

The cooperation condition means **potential**, not actual cooperation,
agreement, convergence, or a required cooperative outcome. It captures the
preservation of a possible future joint interaction. It does not make
cooperation the definition of compatibility; this is consistent with the
separate coordination and bargaining layer in thesis §14.

The viability predicate is supplied by the domain model. Its intended
semantics are that the agent retains admissible options for continuing to
pursue its declared objective. **The Lean model does not derive viability from
the objective predicate.** The relationship between an agent's objective and
its viability predicate is a modelling assumption, and the result is
conditional on that predicate being adequate for the domain.

The single-state model in GTCA/Model.lean and the pair-state navigation model
in GTCA/Navigation.lean are separate formal layers. The navigation criterion
uses pair-state structural, individual and joint transition relations supplied
by the domain modeller. The modeller must ensure these relations are mutually
consistent; the single-state soundness theorems do not automatically certify a
pair-state navigation instance.

The criterion is structural. It does not require either agent to know of the
route or be able to execute it. It asserts finite navigability, not indefinite
persistence or guaranteed real-world discovery.

## Checked examples

GTCA/Examples.lean proves:

1. divergent objective predicates can coexist with a shared viable state;
2. aligned objective predicates do not guarantee a shared viable state;
3. a structurally reachable future can remain unknown and inoperable.

GTCA/NavigationExamples.lean proves:

1. divergent objective predicates do not prevent structural compatibility;
2. separate escape can preserve both agents' viability and a future joint route;
3. joint escape can do the same;
4. one agent can escape independently before a joint transition brings the
   other alongside;
5. acquired viability cannot be destroyed by a later escape transition;
6. separate survival without any structurally possible reconnection is
   insufficient under this criterion;
7. structural navigability does not imply epistemic or operational access.

These are proofs about explicit finite models, not empirical claims about
real agents.

## Correspondence and limits

The formal application captures the minimum structural interpretation adopted
for this project: escape together where possible, otherwise separately, while
preserving each agent's viable future and the structural possibility of future
cooperation.

This is a bounded operational core, not an equivalence proof for every
component of GTCA 4.4. The application does not formalise the thesis's
metric-dependent directional-friction statistic, differential geometry,
non-holonomic control, hybrid-system details, a universal agency functional,
collective-regime detection, or empirical identification of objectives and
viability. Those are domain-specific or wider research components, not
prerequisites for this minimal criterion.

The model also does not prove that agents will discover or realise a route.
That is a separate epistemic and operational question. Structural possibility
is sufficient for the structural classification used here.

## Design rule

Add a formal construct only when it captures an existing GTCA commitment or
prevents a demonstrated category error. Prefer small theorems and explicit
countermodels over a large formal vocabulary.


## Domain instantiation: opposing robots in a single-lane passage

`GTCA/Applications/SingleLanePassage.lean` instantiates the structural
criterion in a finite zone-level robotics scenario:

- Alpha approaches from the west and seeks the east exit.
- Beta approaches from the east and seeks the west exit.
- Alpha yields into a passing bay; Beta traverses the bottleneck; Alpha then
  traverses.
- Both enter distinct slots in a shared staging yard, preserving a possible
  future joint coordination step.

The Lean proofs establish that the declared opposing objectives are divergent,
that the specified route preserves each robot's declared viability, that a
future joint transition remains structurally available, and that the passage
route keeps the robots in distinct zone slots. A further theorem checks every
robot-position used along the route against its own objective-reachability
relation: each is either able to reach its destination region along its
individual transition graph or is already in that region.

**Interpretation limit:** this is a finite graph abstraction, not a continuous
robot model. The transition graph encodes the passage protocol; the viability
predicate is supplied for this domain. No collision geometry, actuator
dynamics, timing, disturbances, controller, physical reachability or empirical
performance is certified. The example demonstrates how to instantiate the
formal criterion; it does not validate GTCA's geometric friction statistic or
the agency functional.
