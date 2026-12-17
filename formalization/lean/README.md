# GTCA — Lean 4 formalisation

This is a dependency-free Lean 4 application for defining and checking a
small formal core of GTCA 4.4.

## Build and run

Install the Lean toolchain selected by `lean-toolchain`, then:

```sh
cd formalization/lean
lake build
lake exe gtca
```

The project intentionally uses Lean's core libraries only; Mathlib is not
required for this first semantic kernel.

## What is formalised

`GTCA/Model.lean` defines:

- structural possibility as reachability under the system transition relation;
- epistemic access as an agent-relative relation over those possibilities;
- operational access as an agent-relative execution relation;
- soundness conditions requiring known and executable transitions to be
  structurally possible;
- objective alignment and objective divergence;
- a minimal compatibility predicate: a jointly reachable future state at
  which both agents retain their declared viability.

The three access notions are separate relations. The model does not infer
that a structural possibility is known or executable. It only requires
knowledge and execution claims to be grounded in structural possibility.

## Checked examples

`GTCA/Examples.lean` proves three small results:

1. **Divergent objectives can be compatible.** Two agents have distinct
   objective predicates while a shared future preserves both viability
   predicates.
2. **Aligned objectives can be incompatible.** Two agents have identical
   objective predicates, but the only jointly reachable future fails both
   viability predicates.
3. **Structural possibility can be unknown.** A future is reachable in the
   system model while the agent's epistemic-access relation does not contain it.

These are counterexamples to invalid implications, not proofs that every
divergent pair is compatible or every aligned pair is incompatible.

## Deliberate limits

This first kernel does **not** claim to formalise the full geometric theory.
In particular, it does not yet formalise:

- the thesis' metric-dependent directional friction statistic;
- differential geometry, non-holonomic control or hybrid-system details;
- a universal agency functional or a validated agency-preservation theorem;
- empirical identification of objectives, viability or transition relations;
- normative authority for selecting model boundaries, objectives or viability.

The compatibility predicate is intentionally a minimal formal test surface.
Its adequacy must be challenged against the thesis and counterexamples before
it is promoted as the canonical GTCA criterion. Do not infer a theorem about
real agents from a theorem about an instantiated model.

## Design rule

Add a formal construct only when it captures an existing GTCA commitment or
prevents a demonstrated category error. Prefer small theorems and explicit
countermodels over a large formal vocabulary.
