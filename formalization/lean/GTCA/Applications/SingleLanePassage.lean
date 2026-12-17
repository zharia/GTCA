import GTCA.Navigation

/-!
# Single-lane passage: a minimal GTCA domain instantiation

Two autonomous mobile robots approach a narrow, single-lane passage from
opposite ends. Alpha uses a passing bay while Beta traverses; Alpha then
traverses. Once both have cleared the bottleneck, they can enter separate
slots in a shared staging area, preserving the possibility of later joint
coordination.

This is a finite, zone-level transition model. It is not a continuous robot
dynamics model, a collision-avoidance controller, or a physical certificate.
-/

namespace GTCA.Applications.SingleLanePassage

open GTCA
open GTCA.Navigation

inductive Robot where
  | alpha
  | beta
  deriving DecidableEq, Repr

inductive Zone where
  | westMouth
  | eastMouth
  | passingBay
  | westExit
  | eastExit
  | yardAlpha
  | yardBeta
  deriving DecidableEq, Repr

open Robot Zone

abbrev Pair := PairState Zone

/-- Alpha travels west-to-east; Beta travels east-to-west. -/
def individualStep : Robot → Zone → Zone → Prop
  | .alpha, .westMouth, .passingBay => True
  | .alpha, .passingBay, .eastExit => True
  | .beta, .eastMouth, .westExit => True
  | _, _, _ => False

/-- The final coordinated move places the robots in distinct slots in one yard. -/
def jointStep : Pair → Pair → Prop
  | (eastExit, westExit), (yardAlpha, yardBeta) => True
  | _, _ => False

/--
The pair-state transition relation admits only the intended passage sequence.
Its explicit states encode the single-lane exclusion: the robots do not occupy
the passage simultaneously, and the staging yard has distinct slots.
-/
def structuralStep : Pair → Pair → Prop
  | (westMouth, eastMouth), (passingBay, eastMouth) => True
  | (passingBay, eastMouth), (passingBay, westExit) => True
  | (passingBay, westExit), (eastExit, westExit) => True
  | (eastExit, westExit), (yardAlpha, yardBeta) => True
  | _, _ => False

/--
Viability means that the robot can still reach its declared destination, or
has reached it and entered its assigned staging slot.
This is an explicit domain assumption over the finite zone abstraction.
-/
def viable : Robot → Zone → Prop
  | .alpha, .westMouth => True
  | .alpha, .passingBay => True
  | .alpha, .eastExit => True
  | .alpha, .yardAlpha => True
  | .beta, .eastMouth => True
  | .beta, .westExit => True
  | .beta, .yardBeta => True
  | _, _ => False

/-- Distinct destinations: Alpha seeks the east exit; Beta seeks the west exit. -/
def objective : Robot → Zone → Prop
  | .alpha, .eastExit => True
  | .alpha, .yardAlpha => True
  | .beta, .westExit => True
  | .beta, .yardBeta => True
  | _, _ => False

/-- The declared destination can be reached along the robot's individual graph. -/
def objectiveReachable (robot : Robot) (start : Zone) : Prop :=
  ∃ goal, objective robot goal ∧ Reachable (individualStep robot) start goal

theorem alpha_west_mouth_reaches_objective :
    objectiveReachable alpha westMouth := by
  refine ⟨eastExit, by simp [objective], ?_⟩
  have h1 : individualStep alpha westMouth passingBay := by simp [individualStep]
  have h2 : individualStep alpha passingBay eastExit := by simp [individualStep]
  exact Reachable.tail (Reachable.tail (Reachable.refl westMouth) h1) h2

theorem alpha_passing_bay_reaches_objective :
    objectiveReachable alpha passingBay := by
  refine ⟨eastExit, by simp [objective], ?_⟩
  exact Reachable.tail (Reachable.refl passingBay) (by simp [individualStep])

theorem alpha_east_exit_is_objective_reachable :
    objectiveReachable alpha eastExit := by
  exact ⟨eastExit, by simp [objective], Reachable.refl eastExit⟩

theorem alpha_yard_slot_is_objective_reachable :
    objectiveReachable alpha yardAlpha := by
  exact ⟨yardAlpha, by simp [objective], Reachable.refl yardAlpha⟩

theorem beta_east_mouth_reaches_objective :
    objectiveReachable beta eastMouth := by
  refine ⟨westExit, by simp [objective], ?_⟩
  exact Reachable.tail (Reachable.refl eastMouth) (by simp [individualStep])

theorem beta_west_exit_is_objective_reachable :
    objectiveReachable beta westExit := by
  exact ⟨westExit, by simp [objective], Reachable.refl westExit⟩

theorem beta_yard_slot_is_objective_reachable :
    objectiveReachable beta yardBeta := by
  exact ⟨yardBeta, by simp [objective], Reachable.refl yardBeta⟩

/--
Every robot position used along the declared passage route is viable and has
a finite individual route to its own destination region (or is already there).
This checks the domain viability assignments against the explicit objective
and individual transition graph for this scenario.
-/
theorem route_viability_is_backed_by_objective_reachability :
    (viable alpha westMouth ∧ objectiveReachable alpha westMouth) ∧
    (viable alpha passingBay ∧ objectiveReachable alpha passingBay) ∧
    (viable alpha eastExit ∧ objectiveReachable alpha eastExit) ∧
    (viable alpha yardAlpha ∧ objectiveReachable alpha yardAlpha) ∧
    (viable beta eastMouth ∧ objectiveReachable beta eastMouth) ∧
    (viable beta westExit ∧ objectiveReachable beta westExit) ∧
    (viable beta yardBeta ∧ objectiveReachable beta yardBeta) := by
  simp [viable]
  exact ⟨alpha_west_mouth_reaches_objective,
    alpha_passing_bay_reaches_objective,
    alpha_east_exit_is_objective_reachable,
    alpha_yard_slot_is_objective_reachable,
    beta_east_mouth_reaches_objective,
    beta_west_exit_is_objective_reachable,
    beta_yard_slot_is_objective_reachable⟩

/-- Both robots can later coordinate from their separate slots in the shared yard. -/
def cooperationPossible : Pair → Prop
  | (yardAlpha, yardBeta) => True
  | _ => False

/-- The one-agent transition graph underlying the declared zone-level model. -/
def robotModel : Model Robot Zone where
  objective := objective
  viable := viable
  structuralStep := fun start finish =>
    (start = westMouth ∧ finish = passingBay) ∨
    (start = passingBay ∧ finish = eastExit) ∨
    (start = eastMouth ∧ finish = westExit) ∨
    (start = eastExit ∧ finish = yardAlpha) ∨
    (start = westExit ∧ finish = yardBeta)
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

/--
A complete finite route: Alpha yields to the bay, Beta traverses, Alpha
traverses, and the pair then enters the shared staging yard.
-/
theorem opposite_objectives_remain_navigably_compatible :
    objectivesDiverge robotModel alpha beta ∧
    navigablyCompatible structuralStep individualStep jointStep viable
      cooperationPossible alpha beta (westMouth, eastMouth) := by
  constructor
  · refine ⟨eastExit, Or.inl ⟨?_, ?_⟩⟩
    · simp [robotModel, objective]
    · simp [robotModel, objective]
  · refine ⟨(eastExit, westExit), (yardAlpha, yardBeta), ?_, ?_, ?_, ?_, ?_⟩
    · have h1 :
          viabilityPreservingNavigationStep structuralStep individualStep jointStep
            viable alpha beta (westMouth, eastMouth) (passingBay, eastMouth) := by
        simp [viabilityPreservingNavigationStep, structuralStep, navigationStep,
          separateStep, individualStep, jointStep, viable]
      have h2 :
          viabilityPreservingNavigationStep structuralStep individualStep jointStep
            viable alpha beta (passingBay, eastMouth) (passingBay, westExit) := by
        simp [viabilityPreservingNavigationStep, structuralStep, navigationStep,
          separateStep, individualStep, jointStep, viable]
      have h3 :
          viabilityPreservingNavigationStep structuralStep individualStep jointStep
            viable alpha beta (passingBay, westExit) (eastExit, westExit) := by
        simp [viabilityPreservingNavigationStep, structuralStep, navigationStep,
          separateStep, individualStep, jointStep, viable]
      exact Reachable.tail
        (Reachable.tail
          (Reachable.tail (Reachable.refl (westMouth, eastMouth)) h1) h2) h3
    · simp [viable]
    · simp [viable]
    · exact ReachableWhile.tail
        (ReachableWhile.refl (eastExit, westExit) (by simp [viable]))
        (by simp [jointStep, structuralStep])
        (by simp [viable])
    · simp [cooperationPossible]

/-- Every state on the specified passage-and-staging route keeps the robots in distinct slots. -/
theorem route_preserves_distinct_occupancy :
    ReachableWhile
      (fun start finish =>
        viabilityPreservingNavigationStep structuralStep individualStep jointStep
          viable alpha beta start finish)
      (fun state => state.1 ≠ state.2)
      (westMouth, eastMouth) (eastExit, westExit) := by
  have h1 :
      viabilityPreservingNavigationStep structuralStep individualStep jointStep
        viable alpha beta (westMouth, eastMouth) (passingBay, eastMouth) := by
    simp [viabilityPreservingNavigationStep, structuralStep, navigationStep,
      separateStep, individualStep, jointStep, viable]
  have h2 :
      viabilityPreservingNavigationStep structuralStep individualStep jointStep
        viable alpha beta (passingBay, eastMouth) (passingBay, westExit) := by
    simp [viabilityPreservingNavigationStep, structuralStep, navigationStep,
      separateStep, individualStep, jointStep, viable]
  have h3 :
      viabilityPreservingNavigationStep structuralStep individualStep jointStep
        viable alpha beta (passingBay, westExit) (eastExit, westExit) := by
    simp [viabilityPreservingNavigationStep, structuralStep, navigationStep,
      separateStep, individualStep, jointStep, viable]
  exact ReachableWhile.tail
    (ReachableWhile.tail
      (ReachableWhile.tail
        (ReachableWhile.refl (westMouth, eastMouth) (by decide))
        h1 (by decide))
      h2 (by decide))
    h3 (by decide)

end GTCA.Applications.SingleLanePassage
