import GTCA.Navigation

namespace GTCA.NavigationExamples

inductive Agent where
  | ada
  | bert
  deriving DecidableEq, Repr

inductive Place where
  | origin
  | adaEscape
  | bertEscape
  | isolatedAda
  | isolatedBert
  | reunion
  | trap
  deriving DecidableEq, Repr

open Agent Place
open GTCA
open GTCA.Navigation

abbrev Pair := PairState Place

def individualStep : Agent → Place → Place → Prop
  | .ada, .origin, .adaEscape => True
  | .bert, .origin, .bertEscape => True
  | _, _, _ => False

/-- Declared structural transitions for the separate-escape scenario. -/
def separateStructuralStep : Pair → Pair → Prop
  | (origin, origin), (adaEscape, origin) => True
  | (adaEscape, origin), (adaEscape, bertEscape) => True
  | (adaEscape, bertEscape), (reunion, reunion) => True
  | _, _ => False

def jointStep : Pair → Pair → Prop
  | (.adaEscape, .bertEscape), (.reunion, .reunion) => True
  | _, _ => False

def viable : Agent → Place → Prop
  | .ada, .adaEscape => True
  | .bert, .bertEscape => True
  | .ada, .reunion => True
  | .bert, .reunion => True
  | _, _ => False

def cooperationPossible : Pair → Prop
  | (.reunion, .reunion) => True
  | _ => False

/-- Separate escape preserves viability and a later route to cooperation. -/
theorem separate_escape_can_preserve_future_cooperation :
    navigablyCompatible separateStructuralStep individualStep jointStep viable
      cooperationPossible ada bert (origin, origin) := by
  refine ⟨(adaEscape, bertEscape), (reunion, reunion), ?_, ?_, ?_, ?_, ?_⟩
  · have h1 : viabilityPreservingNavigationStep separateStructuralStep individualStep jointStep viable ada bert
        (origin, origin) (adaEscape, origin) := by
      simp [viabilityPreservingNavigationStep, separateStructuralStep, navigationStep, separateStep, individualStep, viable]
    have h2 : viabilityPreservingNavigationStep separateStructuralStep individualStep jointStep viable ada bert
        (adaEscape, origin) (adaEscape, bertEscape) := by
      simp [viabilityPreservingNavigationStep, separateStructuralStep, navigationStep, separateStep, individualStep, viable]
    exact Reachable.tail
      (Reachable.tail (Reachable.refl (origin, origin)) h1) h2
  · simp [viable]
  · simp [viable]
  · exact ReachableWhile.tail
      (ReachableWhile.refl (adaEscape, bertEscape) (by simp [viable]))
      (by simp [jointStep, separateStructuralStep])
      (by simp [viable])
  · simp [cooperationPossible]


/-- A model whose agents have distinct objective predicates on this same state space. -/
def divergentObjectiveModel : Model Agent Place where
  objective := fun agent state =>
    match agent, state with
    | .ada, .adaEscape => True
    | .bert, .bertEscape => True
    | _, _ => False
  viable := viable
  structuralStep := fun start finish =>
    (start = origin ∧ finish = adaEscape) ∨
    (start = origin ∧ finish = bertEscape)
  jointStep := fun _ _ => False
  jointStep_sound := by
    intro start finish h
    exact False.elim h
  knowsPossible := fun _ _ _ => False
  canExecute := fun _ _ _ => False
  knowledge_sound := by
    intro agent start finish h
    exact False.elim h
  execution_sound := by
    intro agent start finish h
    exact False.elim h

/-- Distinct declared objectives do not prevent structural compatibility. -/
theorem divergent_objectives_can_be_navigably_compatible :
    objectivesDiverge divergentObjectiveModel ada bert ∧
    navigablyCompatible separateStructuralStep individualStep jointStep viable
      cooperationPossible ada bert (origin, origin) := by
  constructor
  · refine ⟨adaEscape, Or.inl ⟨?_, ?_⟩⟩
    · simp [divergentObjectiveModel]
    · simp [divergentObjectiveModel]
  · exact separate_escape_can_preserve_future_cooperation

/-- A joint transition can also carry both agents out of the trap together. -/
def jointEscapeAndReunion : Pair → Pair → Prop
  | (origin, origin), (adaEscape, bertEscape) => True
  | (adaEscape, bertEscape), (reunion, reunion) => True
  | _, _ => False

/-- Declared structural transitions for the joint-escape scenario. -/
def jointEscapeStructuralStep : Pair → Pair → Prop
  | (origin, origin), (adaEscape, bertEscape) => True
  | (adaEscape, bertEscape), (reunion, reunion) => True
  | _, _ => False

/-- Joint escape preserves individual viability and a later cooperative route. -/
theorem joint_escape_can_preserve_future_cooperation :
    navigablyCompatible jointEscapeStructuralStep individualStep jointEscapeAndReunion viable
      cooperationPossible ada bert (origin, origin) := by
  refine ⟨(adaEscape, bertEscape), (reunion, reunion), ?_, ?_, ?_, ?_, ?_⟩
  · have h1 : viabilityPreservingNavigationStep jointEscapeStructuralStep individualStep jointEscapeAndReunion viable ada bert
        (origin, origin) (adaEscape, bertEscape) := by
      simp [viabilityPreservingNavigationStep, jointEscapeStructuralStep, navigationStep, jointEscapeAndReunion, viable]
    exact Reachable.tail (Reachable.refl (origin, origin)) h1
  · simp [viable]
  · simp [viable]
  · exact ReachableWhile.tail
      (ReachableWhile.refl (adaEscape, bertEscape) (by simp [viable]))
      (by simp [jointEscapeAndReunion, jointEscapeStructuralStep])
      (by simp [viable])
  · simp [cooperationPossible]

/--
Mixed escape: Ada first leaves the trap independently; a joint transition
then brings Bert alongside her, followed by a viable future joint route.
-/
def mixedJointStep : Pair → Pair → Prop
  | (adaEscape, origin), (adaEscape, bertEscape) => True
  | (adaEscape, bertEscape), (reunion, reunion) => True
  | _, _ => False

def mixedStructuralStep : Pair → Pair → Prop
  | (origin, origin), (adaEscape, origin) => True
  | (adaEscape, origin), (adaEscape, bertEscape) => True
  | (adaEscape, bertEscape), (reunion, reunion) => True
  | _, _ => False

theorem one_agent_can_escape_before_joint_reconnection :
    navigablyCompatible mixedStructuralStep individualStep mixedJointStep viable
      cooperationPossible ada bert (origin, origin) := by
  refine ⟨(adaEscape, bertEscape), (reunion, reunion), ?_, ?_, ?_, ?_, ?_⟩
  · have h1 : viabilityPreservingNavigationStep mixedStructuralStep individualStep mixedJointStep viable ada bert
        (origin, origin) (adaEscape, origin) := by
      simp [viabilityPreservingNavigationStep, mixedStructuralStep, navigationStep, separateStep, individualStep, viable]
    have h2 : viabilityPreservingNavigationStep mixedStructuralStep individualStep mixedJointStep viable ada bert
        (adaEscape, origin) (adaEscape, bertEscape) := by
      simp [viabilityPreservingNavigationStep, mixedStructuralStep, navigationStep, mixedJointStep, separateStep, individualStep, viable]
    exact Reachable.tail (Reachable.tail (Reachable.refl (origin, origin)) h1) h2
  · simp [viable]
  · simp [viable]
  · exact ReachableWhile.tail
      (ReachableWhile.refl (adaEscape, bertEscape) (by simp [viable]))
      (by simp [mixedJointStep, mixedStructuralStep])
      (by simp [viable])
  · simp [cooperationPossible]


/--
Once Ada has reached a viable state, a transition that returns her to the
non-viable trap is excluded even if Bert remains viable.
-/
def destructiveJointStep : Pair → Pair → Prop
  | (adaEscape, bertEscape), (trap, reunion) => True
  | _, _ => False

theorem acquired_viability_cannot_be_destroyed :
    ¬ viabilityPreservingNavigationStep destructiveJointStep individualStep destructiveJointStep
        viable ada bert (adaEscape, bertEscape) (trap, reunion) := by
  simp [viabilityPreservingNavigationStep, navigationStep,
    destructiveJointStep, separateStep, individualStep, viable]

/-- No joint escape is available directly from the initial configuration. -/
theorem no_joint_escape_at_origin :
    ∀ next, ¬ jointStep (origin, origin) next := by
  intro next h
  cases next with
  | mk a b =>
    cases a <;> cases b <;> simp [jointStep] at h

/-- Independent survival without any cooperative reconnection is insufficient. -/
def isolatedIndividualStep : Agent → Place → Place → Prop
  | .ada, .origin, .isolatedAda => True
  | .bert, .origin, .isolatedBert => True
  | _, _, _ => False

def noJointTransitions : Pair → Pair → Prop := fun _ _ => False

/-- Structural transitions for the isolated-survival counterexample. -/
def isolatedStructuralStep : Pair → Pair → Prop
  | (origin, origin), (isolatedAda, origin) => True
  | (isolatedAda, origin), (isolatedAda, isolatedBert) => True
  | _, _ => False


def remoteCooperationPossible : Pair → Prop
  | (.reunion, .reunion) => True
  | _ => False

def isolatedViability : Agent → Place → Prop
  | .ada, .isolatedAda => True
  | .bert, .isolatedBert => True
  | .ada, .reunion => True
  | .bert, .reunion => True
  | _, _ => False

/-- No declared escape transition enters the remote reunion. -/
theorem no_isolated_structural_step_to_reunion (state : Pair) :
    ¬ isolatedStructuralStep state (reunion, reunion) := by
  cases state with
  | mk a b =>
      cases a <;> cases b <;> simp [isolatedStructuralStep]

/-- The escape transitions in this model cannot reach the remote reunion. -/
theorem isolated_escape_cannot_reach_reunion {finish : Pair}
    (h : Reachable
      (viabilityPreservingNavigationStep isolatedStructuralStep isolatedIndividualStep
        noJointTransitions isolatedViability ada bert)
      (origin, origin) finish) :
    finish ≠ (reunion, reunion) := by
  intro hEq
  cases h with
  | refl => simp at hEq
  | tail hReach hStep =>
      rcases hStep with ⟨hStructural, hNavigation, hPreserved⟩
      rw [hEq] at hStructural
      exact no_isolated_structural_step_to_reunion _ hStructural

/-- With no joint transitions, every admissible joint path is reflexive. -/
theorem no_joint_route_changes_no_state {start finish : Pair}
    (h : ReachableWhile
      (fun x y => noJointTransitions x y ∧ isolatedStructuralStep x y)
      (fun state => isolatedViability ada state.1 ∧ isolatedViability bert state.2)
      start finish) :
    start = finish := by
  cases h with
  | refl => rfl
  | tail hPath hStep hAdmissible =>
      exact False.elim hStep.1

/--
Both agents can escape and remain viable, and a viable reunion exists elsewhere,
but no structurally admissible joint route connects the escaped pair to it.
-/
theorem separate_survival_without_reconnection_is_not_compatibility :
    ¬ navigablyCompatible isolatedStructuralStep isolatedIndividualStep noJointTransitions
        isolatedViability remoteCooperationPossible ada bert (origin, origin) := by
  intro h
  rcases h with ⟨escaped, reunionState, hEscape, hAda, hBert, hFuture, hCoop⟩
  have hSame : escaped = reunionState := no_joint_route_changes_no_state hFuture
  have hRemote : reunionState = (reunion, reunion) := by
    cases reunionState with
    | mk a b =>
        cases a <;> cases b <;> simp [remoteCooperationPossible] at hCoop ⊢
  have hEscaped : escaped = (reunion, reunion) := hSame.trans hRemote
  exact isolated_escape_cannot_reach_reunion hEscape hEscaped


/--
The reunion route is structurally present even though Bert neither knows
about nor can execute that reconnection transition. This is a countermodel
to the implication from structural navigability to agent-relative access.
-/
def knowsReconnection : Agent → Pair → Pair → Prop := fun _ _ _ => False

def canExecuteReconnection : Agent → Pair → Pair → Prop := fun _ _ _ => False

theorem structural_navigability_does_not_imply_access :
    navigablyCompatible separateStructuralStep individualStep jointStep viable
        cooperationPossible ada bert (origin, origin) ∧
      ¬ knowsReconnection bert (adaEscape, bertEscape) (reunion, reunion) ∧
      ¬ canExecuteReconnection bert (adaEscape, bertEscape) (reunion, reunion) := by
  exact ⟨separate_escape_can_preserve_future_cooperation,
    by simp [knowsReconnection],
    by simp [canExecuteReconnection]⟩

end GTCA.NavigationExamples
