import GTCA.Model

namespace GTCA.Examples

inductive Agent where
  | ada
  | bert
  deriving DecidableEq, Repr

inductive World where
  | origin
  | shared
  | adaGoal
  | bertGoal
  | trap
  deriving DecidableEq, Repr

open Agent World

/--
Different objectives can coexist: Ada and Bert have distinct goal predicates,
yet a shared reachable state preserves both agents' declared viability.
-/
def divergentButCompatible : Model Agent World where
  objective := fun agent state =>
    match agent, state with
    | .ada, .adaGoal => True
    | .bert, .bertGoal => True
    | _, _ => False
  viable := fun agent state =>
    match agent, state with
    | .ada, .shared => True
    | .bert, .shared => True
    | _, _ => False
  structuralStep := fun start finish =>
    (start = .origin ∧ finish = .shared) ∨
    (start = .shared ∧ (finish = .adaGoal ∨ finish = .bertGoal))
  jointStep := fun start finish =>
    start = .origin ∧ finish = .shared
  jointStep_sound := by
    intro start finish h
    exact Or.inl h
  knowsPossible := fun _ _ _ => False
  canExecute := fun _ _ _ => False
  knowledge_sound := by
    intro agent start finish h
    exact False.elim h
  execution_sound := by
    intro agent start finish h
    exact False.elim h

/-- A concrete counterexample to "objective divergence implies incompatibility". -/
theorem divergent_objectives_can_be_compatible :
    objectivesDiverge divergentButCompatible ada bert ∧
    endpointCoViable divergentButCompatible ada bert origin := by
  constructor
  · refine ⟨adaGoal, Or.inl ⟨?_, ?_⟩⟩
    · simp [divergentButCompatible]
    · simp [divergentButCompatible]
  · refine ⟨shared, ?_, ?_, ?_⟩
    · exact Reachable.tail (start := origin) (middle := origin) (finish := shared)
        (Reachable.refl origin) (by simp [divergentButCompatible])
    · simp [divergentButCompatible]
    · simp [divergentButCompatible]

/-- A structurally possible future can remain unknown to an agent. -/
theorem structural_possibility_can_be_unknown :
    structurallyPossible divergentButCompatible origin adaGoal ∧
    ¬ epistemicallyAccessible divergentButCompatible ada origin adaGoal ∧
    ¬ operationallyAccessible divergentButCompatible ada origin adaGoal := by
  constructor
  · exact Reachable.tail (start := origin) (middle := shared) (finish := adaGoal)
      (Reachable.tail (start := origin) (middle := origin) (finish := shared)
        (Reachable.refl origin) (by simp [divergentButCompatible]))
      (by simp [divergentButCompatible])
  constructor
  · simp [epistemicallyAccessible, divergentButCompatible]
  · simp [operationallyAccessible, divergentButCompatible]

/--
Aligned objectives do not guarantee compatibility. Each agent has an
individually reachable viable future, but those futures are distinct: there
is no single reachable state at which both agents remain viable.
-/
def alignedButIncompatible : Model Agent World where
  objective := fun _ state => state = adaGoal ∨ state = bertGoal
  viable := fun agent state =>
    match agent, state with
    | .ada, .adaGoal => True
    | .bert, .bertGoal => True
    | _, _ => False
  structuralStep := fun start finish =>
    (start = .origin ∧ finish = .adaGoal) ∨
    (start = .origin ∧ finish = .bertGoal) ∨
    (start = .origin ∧ finish = .trap)
  jointStep := fun start finish => start = .origin ∧ finish = .trap
  jointStep_sound := by
    intro start finish h
    exact Or.inr (Or.inr h)
  knowsPossible := fun _ _ _ => False
  canExecute := fun _ _ _ => False
  knowledge_sound := by
    intro agent start finish h
    exact False.elim h
  execution_sound := by
    intro agent start finish h
    exact False.elim h

/--
A concrete counterexample to "objective alignment implies compatibility",
even though each agent individually retains a reachable viable future.
-/
theorem aligned_objectives_can_be_incompatible :
    objectivesAligned alignedButIncompatible ada bert ∧
    structurallyPossible alignedButIncompatible origin adaGoal ∧
    alignedButIncompatible.viable ada adaGoal ∧
    structurallyPossible alignedButIncompatible origin bertGoal ∧
    alignedButIncompatible.viable bert bertGoal ∧
    ¬ endpointCoViable alignedButIncompatible ada bert origin := by
  constructor
  · intro state
    rfl
  constructor
  · exact Reachable.tail (Reachable.refl origin) (by simp [alignedButIncompatible])
  constructor
  · simp [alignedButIncompatible]
  constructor
  · exact Reachable.tail (Reachable.refl origin) (by simp [alignedButIncompatible])
  constructor
  · simp [alignedButIncompatible]
  · intro h
    rcases h with ⟨future, reachable, adaViable, bertViable⟩
    cases future <;> simp [alignedButIncompatible] at adaViable bertViable

end GTCA.Examples
