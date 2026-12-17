# GTCA 4.4 — theory-to-formalisation audit

**Audit target:** `GTCA_4.4_Revised_Thesis.md`  
**Formal reference:** `formalization/lean/`  
**Scope:** correspondence of the bounded structural escape-and-reconnection criterion with the thesis. This is not a claim that the Lean application formalises all of GTCA 4.4.

## Executive finding

The Lean application captures a coherent, finite, relational core for the project's adopted structural interpretation:

- agents may escape jointly, separately, or by a mixture;
- transitions must belong to the declared pair-state structural transition relation;
- viability already acquired during escape cannot be destroyed;
- both agents must be viable after escape;
- a finite, structurally admissible joint route must remain, preserving both agents' viability, to a state where future cooperation is structurally possible;
- neither awareness nor present ability to execute the route is required.

This is consistent with the project's explicit interpretation of compatibility as preserving navigable difference and the structural possibility of future cooperation. It is not an equivalence proof for the whole thesis.

The principal semantic dependency is the domain-supplied `viable` predicate. Lean does not prove that this predicate accurately represents an agent's capacity to continue pursuing its declared objective. That relationship is an assumption made by the model author.

## Proposition correspondence

| GTCA 4.4 proposition | Lean representation | Status and qualification |
|---|---|---|
| Compatibility is not objective alignment | `objectivesAligned`, `objectivesDiverge`; `divergent_objectives_can_be_navigably_compatible` in `GTCA/NavigationExamples.lean` | Directly represented. The navigation example now proves full structural compatibility with distinct objective predicates on the same state space. |
| Structural possibility is distinct from knowledge and execution | `structurallyPossible`, `epistemicallyAccessible`, `operationallyAccessible`; soundness theorems | Directly represented at the finite transition-relation level. Structural possibility does not imply either form of access. |
| Agents retain viable future agency | `viable`; pathwise preservation in `viabilityPreservingNavigationStep` and `ReachableWhile` | Represented as a domain-supplied predicate. Its substantive meaning and adequacy are not derived by Lean. |
| Escape may be joint or separate | `navigationStep`, `separateStep` | Directly represented in the pair-state transition model. A route may mix the two forms. |
| Interaction must not destroy viability already acquired | `viabilityPreservingNavigationStep` | Directly enforced on every escape transition. An agent may begin outside viability; once viable, it cannot lose that status during the escape route. |
| A viable future route must remain | `ReachableWhile` over joint, structurally admissible steps | Directly represented as a finite route on which both agents remain viable at every state, including the endpoint. |
| Future cooperation must remain structurally possible | `cooperationPossible` at the end of the future joint route | Represented as a declared predicate. The route and endpoint are structural; actual cooperation is not required. |
| Compatibility is not actual cooperation or bargaining success | `cooperationPossible` is only a terminal possibility predicate | Consistent with thesis §14. The model does not require agreement, convergence, surplus sharing, or execution of cooperation. |
| Directional friction and local geometric interference | No Lean representation | Outside the bounded relational core. The thesis's metric-dependent statistic is not formalised. |
| Non-holonomic reachability and Lie-bracket effects | No Lean representation | Outside scope. The abstract transition relation must already encode relevant admissible reachability if used in such a domain. |
| Agency-volume measures, changing dimension, dynamic metrics | No Lean representation | Outside scope. A Boolean viability predicate is not a substitute for these quantities. |
| Control barriers, solver qualification, actuator dynamics and infeasibility | No Lean representation | Outside scope. No controller or continuous plant is certified. |
| Horizons, approximation error, stochastic reachability and delayed tipping | No Lean representation | The current reachability relation is finite and exact relative to the supplied transition relation. |
| History, co-adaptation and active probing | No Lean representation | Epistemic access is a simple relation, not a model of inference, learning or history. |
| Multi-agent scaling and collective-regime abstraction | No Lean representation | The navigation criterion is pairwise. It does not establish collective compatibility or abstraction validity. |
| Metric/parameter governance, Goodhart effects, liability and certificates | No Lean representation | These remain thesis-level methodological and governance commitments. |
| Thermodynamic admissibility and hybrid flow/jump conditions | No Lean representation | Domain models must encode these in their transition semantics before the structural criterion can be applied to them. |
| Empirical hypotheses H1–H6 and falsifiability programme | No Lean representation | These require empirical designs and evidence, not merely proof over an abstract model. |

## Semantic findings

### A. Viability is assumed, not derived

`Model.objective` and `Model.viable` are independent fields. The navigation criterion receives `viable` directly and does not receive an objective predicate. Consequently, Lean can prove that viability is preserved, but cannot prove that preserved viability means continued capacity to pursue the declared objective.

This is the most important limitation to make explicit. It is not a Lean defect: the thesis itself requires domain-specific interpretation and measurement of agency. It does mean that a proof is conditional on the modeller having supplied an adequate viability predicate.

No additional objective-reachability axiom is introduced by this audit. Doing so would choose a particular operational meaning of objective pursuit that the thesis does not universally prescribe.

### B. The navigation model is a separate pair-state layer

`GTCA.Model.Model` describes single-state structural transitions and agent-relative knowledge/execution. `GTCA.Navigation.navigablyCompatible` operates on pairs of local states and takes its own pair-state structural, joint and individual transition relations.

The navigation predicate does require each escape transition and each future joint transition to be admitted by its declared pair-state structural relation. However, the two layers are not bundled into one structure, and the generic single-state `Model` does not automatically constrain the pair-state relations. The domain modeller is responsible for supplying mutually consistent relations.

This separation is mathematically permissible. The README now states explicitly that the single-state model's soundness theorems do not automatically certify a navigation instance.

### C. The reachability relation is finite

`Reachable` and `ReachableWhile` are inductively generated finite-path relations. An earlier comment in `Model.lean` described `Reachable` as “Finite or infinite reachability”; this audit corrected it to “Finite reachability”. The inductive definition proves finite reachability only.

The navigation criterion is therefore a finite escape-and-reconnection condition. It makes no claim of indefinite persistence, infinite-horizon viability, or recurrent availability of routes.

### D. The cooperation condition is potential, not performance

The criterion requires a finite viable joint route to a state satisfying `cooperationPossible`. This is a structural opportunity condition. It does not require agents to take that route, cooperate, agree, or realise a cooperative outcome. This is compatible with thesis §14, which distinguishes compatibility from cooperation and places bargaining/coordination in a separate layer.

The exact scope is narrower than an unconstrained reading of “future agency”: it tests the specific escape-and-reconnection interpretation adopted for this project.

### E. Pairwise scope is explicit

The criterion is for two agents. It does not establish that all pairs in a group can be compatible simultaneously, nor that a collective regime is correctly represented by individual agents. This is consistent with the thesis's multi-agent and collective-dynamics qualifications.

## Counterexample coverage

The current examples establish:

1. divergent objective predicates can coexist with full structural compatibility;
2. aligned objectives do not guarantee shared viability (endpoint baseline);
3. separate escape can preserve viability and a future joint route;
4. joint escape can preserve viability and a future joint route;
5. already-acquired viability cannot be destroyed during escape;
6. separate survival without reconnection is insufficient;
7. structural navigability need not be known or executable.

The two additional boundary cases are now explicit:

- **Mixed escape:** `one_agent_can_escape_before_joint_reconnection` has Ada escape independently, followed by a joint transition that brings Bert alongside, and then a viable future joint route.
- **Escape without reconnection:** `separate_survival_without_reconnection_is_not_compatibility` gives both agents individually viable escape states and declares a viable reunion elsewhere, but provides no joint transition connecting the escaped pair to that reunion. The proof establishes the missing route rather than relying on cooperation being impossible everywhere.

The case where neither agent can escape alone but joint escape is possible is represented by `joint_escape_can_preserve_future_cooperation` together with `no_joint_escape_at_origin`: neither individual transition is available from the origin, while a joint transition is.

## Audit disposition

**Pass, with declared limits.**

The bounded criterion is internally coherent and consistent with the project's adopted structural interpretation. The audit found no basis for expanding it into a universal formalisation of GTCA 4.4.

The following are specification dependencies, not hidden theorems:

- adequacy of the domain state space and pair-state transition relation;
- adequacy and interpretation of each agent's viability predicate;
- adequacy of the declared future-cooperation predicate;
- adequacy of the two-agent abstraction for the phenomenon;
- finite-horizon scope.

The audit, modelling-boundary documentation, and requested boundary counterexamples are complete. The Lean application is the executable reference for this bounded criterion. Further formal work should begin only if a concrete theoretical defect or a necessary new domain application is identified; no general agent ontology or broader theory expansion is warranted.
