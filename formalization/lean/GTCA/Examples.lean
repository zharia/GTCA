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
    compatible divergentButCompatible ada bert origin := by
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
Aligned objectives do not guarantee compatibility: the only joint future is
a trap in which neither agent retains its declared viable agency.
-/
def alignedButIncompatible : Model Agent World where
  objective := fun _ state => state = adaGoal
  viable := fun _ _ => False
  structuralStep := fun start finish => start = origin ∧ finish = trap
  jointStep := fun start finish => start = origin ∧ finish = trap
  knowsPossible := fun _ _ _ => False
  canExecute := fun _ _ _ => False
  knowledge_sound := by
    intro agent start finish h
    exact False.elim h
  execution_sound := by
    intro agent start finish h
    exact False.elim h

/-- A concrete counterexample to "objective alignment implies compatibility". -/
theorem aligned_objectives_can_be_incompatible :
    objectivesAligned alignedButIncompatible ada bert ∧
    ¬ compatible alignedButIncompatible ada bert origin := by
  constructor
  · intro state
    rfl
  · intro h
    rcases h with ⟨future, reachable, adaViable, bertViable⟩
    exact adaViable

end GTCA.Examples
