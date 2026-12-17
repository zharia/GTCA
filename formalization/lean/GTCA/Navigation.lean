/-
The minimal structural navigation criterion used for the GTCA trap-avoidance
interpretation: agents may escape jointly or separately, retain individual
viability, and preserve a structurally reachable route to possible future
cooperation. No knowledge, execution, or persistence condition is imposed.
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
A navigation transition that does not destroy viability already possessed by
either agent. An agent may begin outside its viable region while escaping a
trap; once viable, its viability must be preserved by subsequent transitions.
-/
def viabilityPreservingNavigationStep {Agent State : Type}
    (structuralStep : PairState State → PairState State → Prop)
    (individualStep : Agent → State → State → Prop)
    (jointStep : PairState State → PairState State → Prop)
    (viable : Agent → State → Prop)
    (a b : Agent) :
    PairState State → PairState State → Prop :=
  fun start finish =>
    structuralStep start finish ∧
    navigationStep individualStep jointStep a b start finish ∧
    (viable a start.1 → viable a finish.1) ∧
    (viable b start.2 → viable b finish.2)

/--
Structural compatibility under the minimal escape-and-reconnection reading.

There must be:
1. a finite route from the current pair to individually viable escaped states,
   using joint and/or separate transitions;
2. a finite joint route from those states to a state where cooperation is
   structurally possible;
3. individual viability at the start and every state along that future joint
   route.

The escape route itself need not be viable at every intermediate state: it may
begin in the very trap from which the agents are escaping. The subsequent
reconnection route must not pass through a state that destroys either agent's
declared viability.

cooperationPossible denotes structural potential, not actual cooperation.
This criterion is finite-horizon and does not assert persistence, awareness,
or operational access.
-/
def navigablyCompatible {Agent State : Type}
    (structuralStep : PairState State → PairState State → Prop)
    (individualStep : Agent → State → State → Prop)
    (jointStep : PairState State → PairState State → Prop)
    (viable : Agent → State → Prop)
    (cooperationPossible : PairState State → Prop)
    (a b : Agent) (current : PairState State) : Prop :=
  ∃ escaped reunion,
    Reachable (viabilityPreservingNavigationStep structuralStep individualStep jointStep viable a b) current escaped ∧
    viable a escaped.1 ∧
    viable b escaped.2 ∧
    ReachableWhile
      (fun start finish => jointStep start finish ∧ structuralStep start finish)
      (fun state => viable a state.1 ∧ viable b state.2)
      escaped reunion ∧
    cooperationPossible reunion

end GTCA.Navigation
