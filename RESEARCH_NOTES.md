# GTCA — Research Notes and Open Questions

Living research notebook for GTCA 4.4. Preserve failed ideas and counterexamples rather than silently replacing them.

## Initial position

**GTCA DEFINITION:** Compatibility is navigability under persistent difference, with sufficient preservation of viable future agency.

**GTCA PROPOSITION:** Distinct agents can remain compatible without agreement or convergence of objectives if interaction leaves mutually navigable trajectories and does not destroy the conditions of meaningful future agency.

**SCOPE LIMIT:** This is not a universal theory of cooperation, equity, safety, consensus or conflict resolution.

**4.4 STRUCTURAL CHANGE:** The model must test its own abstraction. Individual agents are not always the correct units for collective phenomena such as flocking, consensus and dense swarms.

## Priority research questions

### 1. Directional compatibility
- Clarify the operational meaning and sign convention of the friction one-form F_B.
- Specify regularity, coordinate invariance and metric dependence.
- Characterise zero-friction and ill-conditioned regimes.
- Test whether the directional statistic adds predictive value beyond scalar objective alignment.

### 2. Friction and integrability
- Define the regularity class of F_B.
- Identify when the one-form is exact, closed or neither.
- Determine which properties of non-exact friction matter to GTCA.
- For physical applications, derive admissibility from passivity and the relevant plant model rather than assigning arbitrary friction fields.

### 3. Agency as reachable capacity
- Compare volume, dimension, connectivity, controllability rank and task-relevant reachable capacity.
- Determine whether option quality matters in addition to option quantity.
- Treat dimension changes and stratified spaces explicitly.
- Separate interaction-induced contraction from metric change, geometric focusing and exogenous resource loss.

**Central open question:** What properties must an agency functional satisfy to represent future agency rather than merely reachable volume?

### 4. Viability and control
- State the system class for each barrier condition.
- Distinguish relative-degree-one, higher-relative-degree and hybrid cases.
- Specify solver selection and infeasibility handling.
- Quantify how slack variables degrade guarantees.
- Include actuator lag, inertia and execution residuals where material.

### 5. Reachability approximation
- Compare certified outer/inner approximations, reachable tubes, sampling and learned surrogates.
- Specify the safety meaning of each approximation.
- Test multi-horizon conflicts, delayed tipping and non-ergodic dynamics.

### 6. Collective regimes and macro-agents
- Define domain-specific indicators for weakly coupled, coordinated and collective regimes.
- Compare individual-agent, cluster, mean-field and macro-agent models.
- Test transitions around flock splitting, milling, consensus and phase changes.
- Preserve internal heterogeneity and dissent measures when a collective is modelled externally as one agent.

**Central open question:** What evidence is sufficient to justify a macro-agent abstraction for a specified external interaction?

## Falsification matrix

| Claim | Test | Evidence against |
|---|---|---|
| Directional compatibility adds predictive value beyond scalar alignment. | Matched experiments separating objective similarity and directional interaction. | No incremental predictive value or consistent harm. |
| Agency-aware constraints improve prediction/prevention of future-choice collapse. | Compare against controls without agency constraints. | No improvement or reliable worsening. |
| Active probing improves prediction at bounded cost. | Measure information gain, action cost and downstream decision quality. | Probing is dominated or yields no net benefit. |
| Strong co-adaptation can destabilise interaction without robust/dissipative structure. | Controlled comparisons across adaptation-rate ratios. | Comparable systems remain stable without the proposed structure. |
| GTCA outperforms scalar/instantaneous baselines where its abstraction is appropriate. | Matched benchmark suite and out-of-sample evaluation. | No robust predictive or control advantage. |
| Abstraction selection distinguishes individual from collective regimes. | Compare predictive performance and residuals across levels. | Competing abstractions consistently outperform. |

## Methodological cautions

- Do not treat formal analogy as derivation.
- Do not infer normative conclusions from mathematical feasibility.
- Do not equate a safe set with an agency-preserving set without proof.
- Do not assume a scalar measure captures topology or quality of future options.
- Do not assume consensus is compatible or disagreement incompatible.
- Do not use a mean-field approximation as an individual guarantee.
- Do not infer that reduced internal degrees of freedom are necessarily coercive or voluntary.
- Do not treat a certificate as proof that the model captures reality.
- Record negative results and counterexamples.

## Source-to-theory map

| GTCA topic | Foundational source cluster |
|---|---|
| Viability and future options | Aubin; viability kernels; differential inclusions |
| Barrier constraints and controller synthesis | Ames et al.; Xu et al. |
| Non-holonomic reachability | Agrachev and Sachkov; Bloch |
| Hybrid flows and resets | Goebel, Sanfelice and Teel |
| Flocking and collective regimes | Olfati-Saber; Cucker and Smale |
| Consensus and network topology | Olfati-Saber, Fax and Murray |
| Bargaining after viability | Nash |
| Metric and agency measures | Riemannian geometry; differential forms; geometric measure theory |

## Research log

### 2026-12-17 — Repository initialisation
- Established the supplied GTCA 4.4 thesis as the intended versioned baseline.
- Added the canonical definition and layered conceptual overview.
- Added an initial annotated bibliography spanning viability, control barriers, geometric control, hybrid systems, collective dynamics and bargaining.
- No new theorem or empirical validation is claimed.


### 2026-12-18 — Core ontology
- Added `docs/CORE_ONTOLOGY.md` to define the model boundary, entities, typed relations, conceptual layers and dependency structure.
- Separated primitive modelling inputs from derived quantities, interpretations, governance choices and evidence claims.
- Explicitly retained agency functional, friction semantics, compatibility criteria, mutuality/composition and macro-agent validity as open formalisation questions.
- Linked the ontology from the README and Fundamental Theory; recorded the initial ontology milestone in the roadmap.
- No new theorem, empirical validation or completed agency functional is claimed.

### 2026-12-18 — Mathematical glossary and notation register
- Added `docs/GLOSSARY.md` as the controlled vocabulary for GTCA 4.4, distinguishing thesis-defined, ontology-defined, conventional mathematical and unresolved terms.
- Added `docs/NOTATION.md` as a symbol inventory with indicated types, domains, conventions, version provenance and explicit symbol collisions.
- Recorded unresolved meanings rather than silently supplying definitions, including `I_A`, `N`, `i` in the pullback metric, `\chi`, `\alpha` and the friction one-form semantics.
- Linked both registers from the README and Fundamental Theory; updated Priority 0 in the roadmap.
- No equation was changed, no theorem was added, and no empirical validation is claimed.

### 2026-12-18 — Agency functional research specification
- Added `docs/AGENCY_FUNCTIONAL.md` to separate admissible controls, reachable states, viable trajectories and materially distinguishable future options.
- Proposed a structured future-option object and partially ordered agency profile as research scaffolds; neither is promoted to the canonical GTCA definition.
- Specified candidate acceptance properties and counterexample programmes for reachable-set volume.
- Flagged the upper-Dini-derivative convention in the thesis's local agency inequality as a proof obligation: a lower bound on a limsup derivative is not automatically the required finite-horizon lower bound. Recorded an integrated inequality and an absolutely-continuous derivative condition as alternatives requiring explicit assumptions.
- Preserved open decisions around option identity, task relevance, robustness, information, scalarisation, composition and governance.
- No final agency functional, theorem or empirical validation is claimed.

## Next work

**Scope is fixed to the GTCA 4.4 problem statement.** The next work is consolidation and falsification, not the addition of new theoretical domains.

1. Audit the existing agency constructions against simple counterexamples. Retain only distinctions required to avoid a demonstrated category error.
2. Decide whether the policy-quotient construction is useful as a bounded operational model. Do not promote it to the definition of agency.
3. Clarify the thesis's existing agency-preservation inequality: establish its assumptions and actual implication before proposing any replacement.
4. Test the core compatibility claim against a small number of discriminating examples, including divergent objectives with navigable interaction and aligned objectives with destructive interaction.
5. Revise the core definition only where those tests expose a genuine defect.

No universal agency scalar, exhaustive taxonomy, additional foundational layer or new application domain is a prerequisite. Unresolved questions may remain unresolved where the theory can state its limits honestly.

### 2026-12-18 — GTCA-specific symbol namespace

- Added a provisional Malayalam symbol registry using single Unicode code-point identifiers as an opaque GTCA namespace.
- Explicitly excluded lexical meanings, transliteration and dictionary treatment from the notation scheme.
- Separated provisional primitive construct-family assignments from unallocated reserve symbols and derived constructs.
- Preserved conventional mathematical notation and existing 4.4 symbol meanings; no thesis equation was renamed or changed.
- Added uniqueness, typing, versioning and rendering requirements. Assignments remain provisional pending formal construct definitions and acceptance.
- No mathematical theorem or empirical validation is claimed.


### 2026-12-18 — Candidate policy-based agency operationalisation

- Extended the agency research specification with a typed model record for state, controls, disturbances, dynamics, constraints, information, outcomes and outcome mapping.
- Defined a candidate robust-feasible policy set with explicit universal disturbance quantification, non-empty solution requirements, path constraints and an optional terminal/continuation set.
- Proposed a task-relative equivalence relation over policies using signatures induced by a declared partition of the outcome space; the quotient is a candidate robust option space, not an agency functional.
- Distinguished scalar preservation bounds from structured-profile preservation claims. The finite-horizon scalar inequality is stated directly; the existing thesis Dini expression remains a proof obligation and has not been rewritten.
- Added provisional vocabulary to the glossary. No canonical agency functional, theorem, empirical validation or amendment to the 4.4 thesis is claimed.

### Next formalisation sequence

1. Attack the policy-quotient construction with counterexamples: redundant policies, hidden information, inaccessible choices, non-unique solutions, delayed collapse, disturbance-set misspecification and collective coupling.
2. Decide whether the outcome partition is agent-relative, task-relative, observer-relative or explicitly multi-perspective.
3. Determine which profile components admit a meaningful partial order and which remain incomparable.
4. Resolve the exact preservation claim and its scalar/profile distinction before revising any thesis equation.
5. Only then assess whether a scalar agency proxy can be justified for a bounded application.


### 2026-12-18 — Structural freedom is not epistemic or operational access

- Adopted the user's correction: unknown degrees of freedom remain structurally valuable and may affect system behaviour regardless of agent awareness.
- Reframed the policy-quotient construction as an operational-access model, not the complete ontology of future possibility.
- Added distinct typed layers: structural possibility space, epistemic access relation and operationally realisable option space.
- Explicitly distinguished option discovery (epistemic change) from option creation (change to system feasibility).
- Prohibited collapsing these layers into a single score by default. Any later profile, partial order or scalarisation requires explicit typing and a declared purpose.
- Added counterexample obligations for latent structural capacity, discoverability, knowledge without authority, unreflective control capability and collective options.


### 2026-12-18 — Theoretical compression

- Replaced the former open-ended next-work sequence with a bounded consolidation and falsification programme.
- Set the scope to the existing GTCA 4.4 problem statement; new theoretical domains are not presumed.
- The fundamental theory is now being treated as a concise kernel, with detailed ontology and research scaffolding subordinate to it.
- No new mathematical construct, theorem or empirical claim is introduced.


### 2026-12-18 — Lean 4 core formalisation

- Added a dependency-free Lean 4/Lake application under `formalization/lean`, pinned to Lean 4.19.0.
- Formalised structural reachability, epistemic access, operational access, objective alignment/divergence, viability and a deliberately minimal compatibility predicate.
- Proved counterexamples showing divergent objectives can remain compatible and aligned objectives can be incompatible; also proved that a structural possibility can remain unknown to an agent.
- Added a dedicated GitHub Actions build and linked the application from the README, Fundamental Theory and roadmap.
- The formal model is a test surface for the core semantics, not a universal compatibility theorem, empirical certificate, geometric formalisation or completed agency functional.


### 2026-12-18 — Existential compatibility counterexample

- Added a Lean countermodel in which both agents are viable at a jointly reachable intermediate state, satisfying the current existential compatibility predicate.
- Proved that every immediate joint successor of that witness is non-viable for both agents.
- This establishes that the current predicate cannot, by itself, support a claim of persistent compatibility or guaranteed preservation of future agency.
- The result does not introduce a new theoretical dimension. It exposes a quantifier/horizon gap in the existing formal criterion. Any revision must be grounded in the thesis's existing commitment to viable future agency.


### 2026-12-18 — Escape and reconnection formalisation
- Added an experimental Lean navigation criterion over paired local agent states.
- The escape witness permits a route composed of joint transitions and separate individual moves; both agents must be viable at the reached pair of local states.
- The criterion additionally requires a jointly reachable state at which cooperation is possible. This separates independent survival from retained cooperative potential.
- Added a positive countermodel: Ada and Bert escape independently, remain viable, and later reach a cooperative reunion state, despite no direct joint escape from the origin.
- Added the negative counterpart: independently viable isolated states do not satisfy the criterion when no cooperative reconnection is possible.
- The criterion is explicitly experimental and does not replace `compatible` or revise the canonical GTCA 4.4 thesis.
- Important modelling boundary: the example represents future cooperation as a jointly reachable reunion state. This is a sufficient toy representation, not a claim that every real form of renewed cooperation requires literal state reunion.
- CI is pending for the new Lean examples at the time of this entry.


### 2026-12-18 — Structural reconnection without agent access

- Added a Lean countermodel in which separate escape preserves individual viability and a structurally reachable cooperative reunion.
- In the same model, Bert neither knows of nor can execute the reconnection transition.
- Proved that structural navigability does not imply epistemic or operational access.
- This preserves the distinction between latent structural possibility and an agent's known or executable options.
- Decision: structural compatibility is sufficient for compatibility. A structurally available route may establish compatibility when it satisfies the declared viability and interaction conditions, whether or not an agent knows of it or can execute it. Access affects discovery and realisation, not the structural classification.
- No separate effective-compatibility category is introduced. The navigation criterion remains experimental; this decision does not silently promote it or revise the canonical GTCA 4.4 definition.


### 2026-12-18 — First bounded domain instantiation: single-lane robot passage
- Added `formalization/lean/GTCA/Applications/SingleLanePassage.lean`.
- Modelled two robots approaching a narrow passage from opposite ends, with distinct destination objectives.
- The route has Alpha yield into a passing bay, Beta traverse, Alpha traverse, and both enter separate slots in a shared staging yard.
- Proved that the divergent objectives coexist with structural compatibility under the declared transition and viability predicates.
- Proved that the passage route preserves distinct zone occupancy, and that a future joint staging transition remains available.
- Added the application to the Lean executable and documented its assumptions and limitations.
- Lean CI passed on the resulting repository head.
- **Limit:** this is a finite zone-level graph, not continuous robot dynamics, a collision controller, a physical reachability certificate or empirical evidence. It does not validate the GTCA directional-friction statistic or agency functional.
- This is the first domain instantiation, not completion of the robotic case study in Priority 10.
