/-
A deliberately small navigation criterion layered over the minimal core.
It distinguishes escaping a destructive configuration from retaining a
reachable route to renewed cooperation.
-/

import GTCA.Model

namespace GTCA.Navigation

/-- A pair of local states, one for each of two agents. -/
abbrev PairState (State : Type) := State × State

/-- One agent moves while the other holds position. Repetition permits both
agents to take independent escape routes. -/
def separateStep {Agent State : Type}
    (individualStep : Agent → State → State → Prop)
    (a b : Agent) :
    PairState State → PairState State → Prop
  | (a0, b0), (a1, b1) =>
      (individualStep a a0 a1 ∧ b0 = b1) ∨
      (a0 = a1 ∧ individualStep b b0 b1)

/-- A route may combine joint transitions and separate individual transitions. -/
def navigationStep {Agent State : Type}
    (individualStep : Agent → State → State → Prop)
    (jointStep : PairState State → PairState State → Prop)
    (a b : Agent) :
    PairState State → PairState State → Prop :=
  fun start finish =>
    jointStep start finish ∨ separateStep individualStep a b start finish

/--
A witness-based navigation criterion:
1. reach a pair of locally viable states using joint and/or separate moves;
2. retain a joint route from that pair to a state where cooperation is possible.

This is an experimental test criterion, not a replacement for the canonical
GTCA definition. The domain model supplies viability and cooperation semantics.
-/
def navigablyCompatible {Agent State : Type}
    (individualStep : Agent → State → State → Prop)
    (jointStep : PairState State → PairState State → Prop)
    (viable : Agent → State → Prop)
    (cooperationPossible : PairState State → Prop)
    (a b : Agent) (current : PairState State) : Prop :=
  ∃ escaped reunion,
    Reachable (navigationStep individualStep jointStep a b) current escaped ∧
    viable a escaped.1 ∧
    viable b escaped.2 ∧
    Reachable jointStep escaped reunion ∧
    cooperationPossible reunion

end GTCA.Navigation
