# GTCA — Research and Development Roadmap

**Baseline:** GTCA 4.4 Revised Thesis  
**Status:** Initial, dependency-ordered research programme.

This roadmap consolidates the outstanding work identified in the thesis, fundamental theory and research notes. Completion means that a deliverable and its acceptance criteria have been met; it does not imply that GTCA as a whole has been validated.

**Scope constraint:** This programme formalises and tests the existing GTCA 4.4 problem statement; it is not a mandate to expand the theory into every adjacent field. New constructs or domains require a demonstrated need arising from a failure of the current core. Lower-priority application work is optional and must not be mistaken for foundational scope.

**Formal test surface:** A dependency-free Lean 4 application now captures the minimal semantic core and counterexamples. Its proofs validate the formal definitions and examples only; they do not certify empirical models or settle the agency functional.

## Guiding principles

1. Formalise before extending.
2. Establish measurement validity before claiming predictive or control value.
3. Separate mathematical validity, empirical usefulness, normative legitimacy and implementation feasibility.
4. Treat counterexamples, negative results and out-of-abstraction cases as first-class deliverables.
5. Trace every claim to definitions, assumptions, derivations, sources and tests.
6. Never claim more than the evidence establishes.
7. Prefer deleting or unifying constructs over adding them; a new distinction must prevent a demonstrable error.

## Priority 0 — Research substrate and traceability

- [x] Establish the initial core ontology and typed conceptual vocabulary ([CORE_ONTOLOGY.md](docs/CORE_ONTOLOGY.md)).
- [x] Create a mathematical glossary ([GLOSSARY.md](docs/GLOSSARY.md)).
- [x] Create a notation register recording symbol meanings, indicated types, conventions, collisions and unresolved semantics ([NOTATION.md](docs/NOTATION.md)).
- [ ] Resolve the open symbol definitions, domains, units, sign conventions and regularity assumptions identified by the registers; retain explicit open status where authorial or empirical decisions are required.
- [ ] Create a claim register mapping each substantive thesis claim to epistemic status, assumptions and supporting source or derivation.
- [ ] Add source-intake, derivation and experiment templates.
- [ ] Create a changelog and preserve substantive thesis revisions.
- [ ] Verify bibliographic metadata, DOI links and publisher/preprint distinctions in the initial bibliography.

**Deliverables:** [GLOSSARY.md](docs/GLOSSARY.md), [NOTATION.md](docs/NOTATION.md), CLAIMS_REGISTER.md, templates and changelog.  
**Exit criteria:** Canonical meanings and current notation are indexed; ambiguities and unresolved definitions are explicitly recorded; major propositions have traceable status and provenance.

## Priority 1 — Formalise the agency functional

- [x] Establish a provisional requirements and counterexample specification ([AGENCY_FUNCTIONAL.md](docs/AGENCY_FUNCTIONAL.md)); this is a research scaffold, not completion of the functional.
- [ ] Define the candidate agency functional independently of its interpretation.
- [ ] Specify required properties: non-negativity, domain, invariance/covariance, monotonicity where appropriate, continuity or semicontinuity, compositional behaviour and sensitivity to constraints.
- [ ] Distinguish reachable-set volume from autonomy, freedom, welfare, legitimacy, option quality and practical controllability.
- [ ] Compare intrinsic volume, dimension, topology/connectivity, controllability rank, task-weighted capacity, option diversity and robust reachable subsets.
- [ ] Examine unbounded, non-compact and disconnected reachable sets.
- [ ] Formalise changing intrinsic dimension and stratified spaces; do not differentiate incompatible Hausdorff measures across dimension changes.
- [ ] Separate interaction-induced contraction from metric evolution, geometric focusing/caustics, exogenous resource loss and estimation error.
- [ ] Establish when the local upper-Dini inequality is meaningful and what it actually guarantees.
- [ ] Construct counterexamples where volume increases while meaningful agency decreases, and vice versa.

**Deliverables:** [AGENCY_FUNCTIONAL.md](docs/AGENCY_FUNCTIONAL.md) as the initial research specification; then a formal agency-functional definition, candidate comparison, worked examples and counterexamples, and a revised agency-preservation proposition.  
**Exit criteria:** Mathematical meaning, assumptions, invariances and failure modes are explicit. Any interpretation as agency is justified narrowly or retained as a hypothesis.

## Priority 2 — Friction geometry and directional compatibility

- [ ] Define the friction one-form's domain, codomain, regularity and sign convention.
- [ ] Clarify covector evaluation, action direction and dual metric norm.
- [ ] Establish coordinate-transformation and metric-dependence properties.
- [ ] Analyse zero-friction, zero-action and ill-conditioned limits separately from numerical regularisation.
- [ ] Determine when the friction one-form is exact, closed or non-integrable.
- [ ] Establish when an energy/potential interpretation is legitimate.
- [ ] For physical systems, impose plant-specific passivity, dissipativity and thermodynamic admissibility.
- [ ] For behavioural and organisational systems, develop operational estimators without importing physical interpretations.
- [ ] Test active-subspace projection for low-variance, null-space and higher-order interference.
- [ ] Test whether directional compatibility adds predictive value beyond scalar alignment and friction magnitude.

**Deliverables:** Formal definition, invariance/regularity analysis, estimation protocol and baseline comparison design.  
**Exit criteria:** The statistic has a clear domain of validity, limiting behaviour and operational interpretation in at least one declared domain.

## Priority 3 — Reachability, viability and control

- [ ] Specify system classes and admissible controls for each formal result.
- [ ] Distinguish local tangent directions from non-holonomic Lie-bracket reachability.
- [ ] State regularity and controllability assumptions.
- [ ] Compare exact, certified outer, certified inner, sampled, statistical and learned reachable-set approximations.
- [ ] Define how approximation error enters agency and viability claims.
- [ ] Distinguish relative-degree-one CBF conditions from higher-relative-degree and hybrid cases.
- [ ] Define behaviour when the safe-control set is empty.
- [ ] Specify slack-variable semantics, barrier relaxation, priority, fallback and negotiated infeasibility.
- [ ] Include actuator dynamics, lag, inertia, execution residuals and switching effects where material.
- [ ] Establish multi-horizon policy semantics; test delayed tipping, non-ergodicity and receding-horizon instability.
- [ ] Define agency and viability mapping across hybrid modes and reset maps.

**Deliverables:** Reachability/viability assumptions catalogue, approximation policy, controller qualification matrix and infeasibility protocol.  
**Exit criteria:** Every guarantee states its system class, assumptions, approximation type, horizon and failure response.

## Priority 4 — Epistemics, observability and adversarial robustness

- [ ] Define observation models for objectives, friction, history, state and reachable capacity.
- [ ] Develop uncertainty representations and propagate them into directional, viability and agency estimates.
- [ ] Clarify observability and identifiability limits.
- [ ] Formalise memory state, sufficient-statistic assumptions, forgetting rules and finite-history approximation error.
- [ ] Analyse active-probing catch-22 cases, including trivial probe null spaces.
- [ ] Define information gain, probing cost and governed objective sacrifice without treating weights as universal constants.
- [ ] Stress-test hidden-state manipulation, strategic reporting, Goodhart effects and distribution shift.
- [ ] Define residual analysis, sensitivity analysis and out-of-distribution detection.
- [ ] Investigate privacy-preserving audit and cryptographic attestation as engineering options, not axioms.

**Deliverables:** Observability and uncertainty framework, estimator requirements, adversarial test suite and certificate evidence schema.  
**Exit criteria:** The theory states what can be known, bounded or not verified, and how measurement failure affects claims.

## Priority 5 — Collective dynamics and abstraction validity

- [ ] Define domain-specific observables for weak coupling, coordination, flocking, consensus, milling, splitting and phase transitions.
- [ ] Compare individual-agent, cluster, network, mean-field and macro-agent descriptions on common scenarios.
- [ ] Establish explicit conditions for introducing a macro-agent.
- [ ] Preserve internal heterogeneity, individual safety and material dissent constraints when using collective-level models.
- [ ] Distinguish imposed, negotiated, voluntary and emergent reductions in individual degrees of freedom.
- [ ] Test mean-field failure near phase transitions and quantify individual residuals.
- [ ] Examine hypergraph churn, structural sparsification and weak but critical interaction bridges.
- [ ] Analyse dense-packing barrier infeasibility and collective control limits.
- [ ] Develop nested assurance: external collective navigability plus internal collective constraints.
- [ ] Define OUT-OF-ABSTRACTION criteria distinct from model failure.

**Deliverables:** Abstraction-selection protocol, collective-regime benchmarks, macro-agent conditions and nested assurance model.  
**Exit criteria:** The selected level is justified against alternatives and does not silently erase material individual constraints.

## Priority 6 — Dynamic geometry, hybrid systems and physical admissibility

- [ ] Derive metric-rate corrections for time- and state-dependent metrics.
- [ ] Separate genuine capability change from metric-induced volume change.
- [ ] Investigate conjugate points, caustics and geometric focusing as confounders.
- [ ] Specify stratified/geometric treatment of dimension changes.
- [ ] Formalise flow and jump conditions for hybrid systems and reset maps.
- [ ] Establish cross-mode agency mappings and identify when no meaningful mapping exists.
- [ ] For physical applications, establish plant-appropriate passivity, dissipativity and entropy-production constraints.
- [ ] Keep behavioural friction distinct from literal thermodynamic dissipation.

**Deliverables:** Technical notes and worked examples for dynamic metrics, stratified agency measures, hybrid resets and physical admissibility.  
**Exit criteria:** Covered regimes, specialised extensions and out-of-scope cases are explicit.

## Priority 7 — Strategic interaction, bargaining and governance

- [ ] Formalise the boundary between a viable feasible region and bargaining within it.
- [ ] Compare Nash bargaining, repeated games, incomplete-information bargaining and mechanism design as separate coordination layers.
- [ ] Model disagreement points, holdout behaviour, asymmetric information and deception.
- [ ] Record provenance and authority for metrics, thresholds, horizons, tolerances and residual-risk acceptance.
- [ ] Define governance for agency-loss tolerances, regularisation constants, controller weights and approximation budgets.
- [ ] Analyse metric manipulation and metric gerrymandering.
- [ ] Specify CERTIFIED-SCOPE, BOUNDED, EXPLORATORY, UNVERIFIED, FAILED and OUT-OF-ABSTRACTION precisely.
- [ ] State why mathematical certification does not establish legal liability, legitimacy, equity or moral acceptability.

**Deliverables:** Governance/parameter register, strategic-interaction note and certificate-semantics specification.  
**Exit criteria:** Normative parameters are not presented as consequences of geometry; certificates state bounded claims and residual risks.

## Priority 8 — Empirical and computational falsification

- [ ] Select a domain where individual-agent navigable difference is plausibly the correct abstraction.
- [ ] Define matched scalar-alignment and instantaneous-interference baselines.
- [ ] Operationalise directional compatibility, friction, reachability and agency measures.
- [ ] Predefine hypotheses, metrics, scenario design and refutation conditions.
- [ ] Test H1: directional compatibility adds predictive value beyond scalar alignment.
- [ ] Test H2: agency-aware constraints improve prediction or prevention of future-choice collapse.
- [ ] Test H3: active probing improves prediction at bounded cost.
- [ ] Test H4: strong co-adaptation can destabilise interaction absent robust/dissipative structure.
- [ ] Test H5: GTCA outperforms simpler baselines where its abstraction is appropriate.
- [ ] Test H6: abstraction selection distinguishes individual from collective regimes.
- [ ] Include negative controls, ablations, sensitivity analysis, uncertainty intervals and out-of-sample evaluation.
- [ ] Publish counterexamples and negative results alongside positive results.

**Deliverables:** Reproducible benchmarks, experiment reports, datasets or generation scripts and claim-by-claim evidence assessment.  
**Exit criteria:** Claims are classified as supported within a bounded domain, unsupported, contradicted or underdetermined.

## Priority 9 — Expand the foundational source library

- [ ] Riemannian geometry, differential forms, dual norms and geometric measure theory.
- [ ] Viability kernels, differential inclusions and set-valued analysis.
- [ ] Nonlinear reachability, Hamilton–Jacobi methods and certified approximations.
- [ ] Observability, robust estimation, active learning and information theory.
- [ ] Mean-field limits, interacting particle systems and phase transitions.
- [ ] Hypergraphs, dynamic networks and structural sparsification.
- [ ] Passivity, dissipativity and thermodynamic admissibility.
- [ ] Goodhart effects, performative measurement and adversarial specification.
- [ ] Mechanism design, repeated games and incomplete-information bargaining.
- [ ] Human-AI interaction, automation bias and longitudinal changes in human decision capacity.

**Deliverables:** Annotated primary-source bibliography and source-to-claim map.  
**Exit criteria:** Major constructs have primary foundational sources, limitations and explicit separation between established results and GTCA synthesis.

## Priority 10 — Domain instantiation and external scrutiny

- [ ] Develop a human-AI case study with longitudinal human decision-capacity measures.
- [ ] Develop an organisational/institutional case study with explicit agent boundaries and governance.
- [ ] Develop a full robotic or multi-agent case study with non-holonomic and collective-regime transitions.
- [x] Establish a finite discrete robotics pilot: two robots with opposing destinations negotiate a single-lane passage using a passing bay. This is a formal domain instantiation only; it does not satisfy the continuous-dynamics, empirical or independent-scrutiny criteria for a completed case study.
- [ ] Compare which formal constructs transfer and which require domain-specific definitions.
- [ ] Invite independent mathematical, control-theoretic, collective-dynamics and social-science criticism.
- [ ] Maintain a public objections and responses register.
- [ ] Revise claims where scrutiny reveals overreach.

**Deliverables:** Domain case studies, independent review notes and revised scope statement.  
**Exit criteria:** At least one application demonstrates bounded usefulness under independent scrutiny, with limitations and counterexamples documented.

## Cross-cutting registers

Maintain these throughout the programme:

- **Claim register:** proposition, epistemic status, assumptions, evidence, counterexamples and revision history.
- **Notation register:** symbol, definition, units, domain, conventions and first use.
- **Parameter register:** value/range, meaning, source, authority, sensitivity and domain.
- **Source register:** full citation, stable link, claim relevance, limitations and verification status.
- **Failure register:** counterexample, failed assumption, consequence, affected claims and remediation.
- **Experiment register:** hypothesis, protocol, baseline, result, uncertainty, reproducibility and conclusion.
- **Abstraction register:** selected system boundary, alternatives, justification and residual risks.

## Recommended execution order

1. Research substrate and notation (Priority 0).
2. Agency functional (Priority 1).
3. Friction geometry (Priority 2).
4. Reachability/control semantics (Priority 3).
5. Epistemics and adversarial robustness (Priority 4).
6. Collective abstraction (Priority 5).
7. Dynamic geometry, hybrid and physical regimes (Priority 6).
8. Strategic governance (Priority 7).
9. Empirical falsification (Priority 8).
10. Source expansion and domain scrutiny (Priorities 9–10, in parallel where useful).

Literature collection should continue throughout. It must not substitute for resolving foundational definitions. A bounded empirical pilot may begin once its constructs and baselines are operationally specified; it need not wait for every advanced extension.

## What roadmap completion means

Checkbox completion alone is insufficient. Report maturity by evidence class:

- **Formally defined:** terms and constructs have precise definitions.
- **Mathematically established:** results have valid derivations or proofs under explicit assumptions.
- **Computationally demonstrated:** reproducible implementations behave as specified.
- **Empirically supported:** hypotheses survive appropriate tests within a declared domain.
- **Independently scrutinised:** external reviewers have examined claims and limitations.
- **Unresolved / contradicted:** open questions and counterevidence remain visible.

The aim is not to make GTCA unfalsifiable by adding qualifications. The aim is to define its domain of validity precisely enough that it can be meaningfully challenged.
