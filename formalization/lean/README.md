# GTCA — Lean 4 formalisation

A dependency-free Lean 4 application for defining and checking a small formal
core of GTCA 4.4.

## Build and run

Install the Lean toolchain selected by `lean-toolchain`, then:

```sh
cd formalization/lean
lake build
lake exe gtca
```

The project uses Lean core only; Mathlib is not required.

## Core model

`GTCA/Model.lean` defines:

- structural possibility as reachability under a system transition relation;
- epistemic access as an agent-relative knowledge relation;
- operational access as an agent-relative execution relation;
- soundness conditions requiring knowledge and execution claims to refer only
  to structurally possible transitions;
- objective alignment and objective divergence;
- a constraint that every joint transition is also a structurally possible
  transition, with a checked theorem lifting joint reachability to structural
  reachability;
- a deliberately minimal structural-compatibility predicate: a structurally
  reachable future state at which both agents retain their declared viability;
  agent knowledge and execution are not prerequisites for this classification.

The three access notions remain distinct. Structural possibility does not imply
that an agent knows of a transition or can execute it.

## Navigation test model

`GTCA/Navigation.lean` adds an experimental, witness-based criterion over
paired local agent states:

1. the agents reach individually viable local states through joint and/or
   separate moves;
2. from those states, a joint route remains to a state where cooperation is
   possible.

The criterion does not require every possible transition to preserve viability.
It is a bounded test surface, not a replacement for the canonical GTCA 4.4
definition.

## Checked examples

`GTCA/Examples.lean` proves:

1. divergent objectives can be compatible;
2. aligned objectives can be incompatible;
3. a structural possibility can remain unknown and inoperable for an agent;

`GTCA/NavigationExamples.lean` proves:

1. separate escape can preserve individual viability and future cooperation;
2. joint escape can preserve individual viability and future cooperation;
3. separate survival without any cooperative reconnection is insufficient under
   the navigation criterion;
4. structural navigability does not imply epistemic or operational access:
   the reunion route exists in the model although Bert neither knows of nor can
   execute that reconnection transition.

These are proofs about explicitly instantiated models, not empirical claims
about real agents. The core examples test structural compatibility, objective
(non-)alignment, and the distinction between structural possibility and
agent-relative access; they do not introduce a persistence requirement.

## Deliberate limits

The application does not yet formalise the thesis's metric-dependent
directional-friction statistic, differential geometry, non-holonomic control,
hybrid-system details, a universal agency functional, or empirical
identification of objectives and viability.

The minimal `compatible` predicate remains a baseline. The navigation
criterion is experimental and does not silently replace the canonical GTCA 4.4
definition. Its access countermodel establishes that structural navigability
can hold even when an agent neither knows of nor can execute the reconnection
route. Under the adopted GTCA interpretation, that structural possibility is
sufficient for structural compatibility when the declared viability and
interaction conditions are met; epistemic and operational access do not gate
that classification.

The model still does not establish that the agents will discover or realise
the route. That is a separate question about access and execution, not a reason
to deny structural compatibility. Do not infer a theorem about real agents
from a theorem about an instantiated model.

## Correspondence audit against GTCA 4.4

The Lean application is **not an equivalence formalisation of the thesis's canonical compatibility proposition**. The current core predicate is a deliberately narrow witness:

- one model state is structurally reachable from the current state;
- both agents are declared viable at that same destination.

This checks shared endpoint co-viability. It does not yet establish the trajectory-level claim in Sections 2 and 24 that agents can continue pursuing their modelled objectives without interaction destroying the conditions for future movement.

| Thesis commitment | Lean coverage | Audit result |
|---|---|---|
| Distinct objectives need not be aligned | Objective predicates and aligned/divergent examples | Covered as a distinction; objective predicates do not constrain the compatibility witness. |
| Structural possibility is independent of agent knowledge or execution | Separate structural, epistemic and operational relations; soundness theorems | Covered at the declared relational level. |
| A viable future remains for both agents | Shared reachable state satisfying both viability predicates | Partially covered: endpoint co-viability only. |
| Agents can continue pursuing their modelled objectives | No objective-pursuit relation in the compatibility witness | Not formalised. |
| Interaction must not destroy conditions for future movement | No path-wise viability or interaction-induced agency-loss condition in the core predicate | Not formalised. |
| Navigability may involve joint or separate escape | Pair-state navigation relation and examples | Scenario tested, not canonical semantics. |
| Compatibility is not cooperation | Thesis Section 14 distinguishes them | The navigation test's required cooperative reunion is a scenario-specific extra condition, not a general compatibility requirement. |

Two modelling boundaries follow.

First, `compatible` is a **shared-destination co-viability test**, not a complete trajectory predicate. A model can satisfy it even if the path to the witness obstructs an objective or passes through states that destroy viable future agency. Conversely, its single shared-state representation may not capture domains in which agents' distinct local states and trajectories are the appropriate state description.

Second, `navigablyCompatible` is an **escape-and-reconnection test**. It is useful for the specific trap scenario in which agents may escape together or separately and retain a route to possible future cooperation. Its cooperation condition is intentionally stronger and more specific than GTCA compatibility in general. It must not be read as redefining compatibility as cooperation.

These limitations do not invalidate the checked Lean theorems. They delimit what those theorems establish. The build proves the formal statements from their assumptions; it does not prove that those assumptions exhaust the thesis's meaning.

### Closure status

- **Implementation closure:** the current Lean project builds and its stated examples are checked by CI.
- **Scope closure:** the application is intentionally a minimal formal test surface, not a formalisation of every thesis component.
- **Correspondence closure:** not achieved. The present predicates have not been shown equivalent to the thesis's trajectory-level proposition.

No additional theory is introduced by this audit. A stronger formal predicate would require an explicit domain model for trajectories, objective pursuit, interaction, and the relevant condition for preserving future agency. Until those semantics are supplied, asserting equivalence would be false precision. The current baseline should therefore remain intact and be described by its actual coverage.

## Design rule

Add a formal construct only when it captures an existing GTCA commitment or
prevents a demonstrated category error. Prefer small theorems and explicit
countermodels over a large formal vocabulary.
