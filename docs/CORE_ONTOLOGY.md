# GTCA Core Ontology

**Version basis:** GTCA 4.4 — Revised Thesis  
**Status:** Foundational conceptual specification; not a completed mathematical formalisation.

## 1. Purpose

This document defines the conceptual entities, relations, distinctions and dependency structure required to speak precisely about the Geometric Theory of Compatible Agency (GTCA).

Its purpose is to prevent category errors. In particular:

- objective similarity is not compatibility;
- a local directional statistic is not compatibility itself;
- interactional friction is not automatically physical dissipation or a scalar energy gradient;
- reachable-set volume is not automatically agency;
- viability is not equity, legitimacy or welfare;
- a control-safety certificate is not proof of agency preservation;
- a collective abstraction is not permission to erase its members;
- a model result is conditional on its system boundary, assumptions and evidence.

The ontology organises what a GTCA model talks about. It does not settle every mathematical definition required to operationalise those concepts. Open constructs remain explicitly provisional.

## 2. Ontological commitment

GTCA studies **agents and collectives acting through a shared, modelled possibility space over time, under constraints and interaction, where the central question is whether their trajectories remain navigable without interaction destroying the conditions for viable future agency**.

This is a GTCA definition and research commitment, not an established theorem.

The core object is not a static similarity relation between agents. It is a scoped, dynamic interaction among modelled entities, evaluated through possible trajectories and their consequences for future options.

A GTCA claim is therefore incomplete unless it identifies:
1. the entities being modelled;
2. the system boundary and level of abstraction;
3. the state variables and their domains;
4. the time interval or horizon;
5. the admissible actions and constraints;
6. the interaction and dynamical model;
7. the future states considered viable;
8. the chosen representation of agency;
9. the uncertainty and evidence supporting the claim.

## 3. Ontological layers

The layers below are conceptual dependencies, not a mandatory computational pipeline. Some models will require specialised mathematics or omit a layer only by declaring it outside scope.

### Layer A — Model boundary and referents

| Entity | Meaning | Required clarification |
|---|---|---|
| **System** | The bounded portion of reality or constructed scenario under analysis. | Boundary, environment, included/excluded variables and purpose. |
| **Agent** | A modelled entity whose actions or decisions can affect state evolution in pursuit of one or more objectives. | Identity over time, decision authority, capabilities and constraints. |
| **Collective** | A set or organised plurality of agents whose internal interactions may produce collective-level behaviour. | Membership, internal structure, coupling and persistence. |
| **Macro-agent** | A collective represented as one agent for a declared external question. | Abstraction map, validity evidence and retained internal safeguards. |
| **Environment** | Modelled conditions, resources, disturbances and external constraints affecting agents. | Which variables are exogenous, endogenous or controlled. |
| **Observer** | The entity or process that measures, estimates or certifies model quantities. | Access, measurement limits, incentives and authority. |

An agent is a modelling role, not necessarily a human, organism or autonomous machine. A collective is not automatically a macro-agent. A macro-agent is a task-relative abstraction, not a claim that its members cease to exist.

### Layer B — State, geometry and time

| Entity | Meaning | Required clarification |
|---|---|---|
| **State** (x) | Variables sufficient for the declared model and question. | State space, units, observability and omitted-variable risk. |
| **State space** (M) | The space of admissible model states. | Manifold, stratified space, hybrid state space, or other structure. |
| **Metric** (g) | A declared structure for measuring lengths, angles or local magnitudes where appropriate. | Meaning, provenance, regularity, transformations and whether it varies. |
| **Time / horizon** (t,T) | Temporal coordinate and interval over which claims are made. | Continuous/discrete time, horizon and sampling. |
| **Mode** | A discrete operating regime in a hybrid or switched system. | Mode conditions and admissible transitions. |
| **History / memory** (h) | State or representation carrying relevant past information. | Update rule, sufficiency assumptions, forgetting and approximation error. |

The state space is a model of relevant possibilities, not the possibility space in an unrestricted metaphysical sense. The metric is a modelling structure whose choice can affect measured geometry. Neither is neutral merely because it is written mathematically.

### Layer C — Agency, objectives and action

| Entity | Meaning | Required clarification |
|---|---|---|
| **Objective** (J_i) | A criterion, preference structure or goal representation associated with agent (i). | Scalar/vector/ordinal form, uncertainty and whether objectives are commensurable. |
| **Admissible control** (u_i) | An action available to agent (i) under the model. | Control set, actuator limits, resources, authority and timing. |
| **Control policy** (pi_i) | A rule mapping available information/state to actions. | Information set, adaptation and implementation constraints. |
| **Trajectory** (gamma_i) | A time-indexed evolution generated by dynamics and admissible actions. | Initial condition, policy, disturbances and mode transitions. |
| **Agency** | The capacity of an agent to select and realise meaningful future courses of action within its constraints. | Domain-specific operational meaning; not yet reducible to one universal scalar. |
| **Agency functional** (mathcal A_i) | A proposed quantitative representation of some declared aspect of future agency. | Properties, units, invariance, horizon, quality/quantity and failure modes. |

Objectives need not be aligned, scalar or mutually comparable. An objective function is not the same thing as an agent's entire identity, values or agency. The existence of admissible controls does not by itself establish that an agent has meaningful agency.

### Layer D — Interaction and friction

| Entity | Meaning | Required clarification |
|---|---|---|
| **Interaction** | A causal or modelled coupling through which one entity's state or action affects another or the shared system. | Direction, mechanism, delay, scope and causal evidence. |
| **Interactional friction** (F_B) | In GTCA 4.4, a one-form representing the interactional friction experienced by (B), evaluated against an action direction in the stated geometric regime. | Domain, codomain, regularity, sign, units, estimation and admissibility. |
| **Directional compatibility statistic** (C^{(g)}_{A\to B}) | A metric-dependent statistic comparing the evaluation of (B)'s friction one-form on (A)'s action direction with the corresponding norms. | Non-zero/well-conditioned domain, sign convention, metric dependence and regularisation. |
| **Adaptation** | Change in policy, state, objective representation or interaction in response to experience or other agents. | Timescale, mechanism, observability and stability assumptions. |
| **Co-adaptation** | Coupled adaptation among agents. | Rate, information structure, feedback and model error. |

The thesis gives, in its well-conditioned regime,

\[
C^{(g)}_{A\to B}(x;v)=
\frac{F_B(v)}{\|F_B\|_{g^*}\,\|v\|_g}.
\]

This statistic is directional: (A\to B) need not equal (B\to A). It is not defined by the unregularised expression at zero friction or in ill-conditioned cases. Its regularised numerical form does not erase the distinction between the limiting mathematical object and the estimator used in computation.

**Critical separation:** (F_B) is not automatically (dE_B), and behavioural friction is not automatically thermodynamic dissipation. Physical applications require constraints from the relevant plant and physical laws; behavioural applications require empirical interpretation.

### Layer E — Dynamics, reachability and viability

| Entity | Meaning | Required clarification |
|---|---|---|
| **Dynamics** | The rule or relation governing state evolution. | ODE, inclusion, stochastic process, hybrid system, network dynamics or other model class. |
| **Disturbance** | An exogenous or unmodelled influence on evolution. | Bounds, distribution, adversarial status and observability. |
| **Reachable set** (R_i(x,T)) | States agent (i) can reach from a declared initial condition within a horizon under specified controls and dynamics. | Quantifiers over policies/disturbances, constraints and approximation type. |
| **Viable set / kernel** | States from which specified constraints can continue to be satisfied under an admissible strategy. | Constraints, time horizon, information and control authority. |
| **Safe-control set** (U_{safe}(x)) | Controls satisfying the declared safety/barrier conditions at a state. | Barrier assumptions, relative degree, actuator model and feasibility. |
| **Reachability approximation** | A computational or analytical representation of a reachable set when exact calculation is unavailable. | Certified outer/inner, sampled, statistical or learned; error semantics. |
| **Hybrid reset** | A discrete state transition between modes. | Reset map, guard conditions and cross-mode semantics. |

Reachability and viability are related but not interchangeable. Reachability asks what can be attained; viability asks what can be maintained while satisfying declared constraints. A safe set is defined by those constraints and is not automatically an agency-preserving set.

Local tangent directions do not exhaust reachability in non-holonomic systems. Lie-bracket effects, actuator dynamics, delayed effects and hybrid jumps may be material.

### Layer F — Agency preservation and compatibility

| Entity | Meaning | Required clarification |
|---|---|---|
| **Future option** | A distinguishable, feasible future course or outcome available to an agent. | Distinguishability, feasibility, quality, cost and time horizon. |
| **Agency preservation** | Retention of a declared sufficient level or structure of future agency under interaction. | Which agency properties, baseline, tolerance and authority. |
| **Compatibility** | A scoped judgement about whether interacting trajectories remain mutually navigable without destroying the conditions required for viable future agency. | Agents, directionality, horizon, model, threshold and evidence. |
| **Incompatibility / navigability failure** | A condition in which the declared interaction and constraints leave no acceptable jointly navigable continuation, or breach the specified agency-preservation criterion. | Whether failure is local, temporal, unilateral, mutual, structural or due to model limits. |
| **Structural asymmetry** | Difference in modelled reachable capacity or other declared agency-related properties among agents. | Measure and scope; not a normative judgement. |

Compatibility is not a primitive similarity score. It is a higher-level, model-relative assessment built from dynamics, interaction, reachability/viability and a declared account of agency preservation.

The thesis proposes reachable-set measure as one candidate agency representation:

\[
V_B^{(k)}(T)=\mathcal H^k_{i^*g}(R_B(x,T)\cap N).
\]

For fixed intrinsic dimension, it gives a conditional local expression:

\[
D^+V_B(t)\geq-\delta_{\mathrm{agency}}.
\]

These expressions do **not** settle the ontology of agency. The agency functional remains an open foundational problem. Volume can increase while meaningful options deteriorate, or decrease while meaningful agency remains intact. Topology, connectivity, controllability, option quality, robustness and dimension changes may matter.

### Layer G — Epistemics, evidence and governance

| Entity | Meaning | Required clarification |
|---|---|---|
| **Observation** | Recorded information about a system. | Sensor/process, sampling, bias and provenance. |
| **Estimate** | An inferred value or state derived from observations and a model. | Estimator, assumptions, uncertainty and residuals. |
| **Uncertainty** | Incompleteness or variability in state, model, parameters or measurement. | Type, bounds/distribution and propagation. |
| **Assumption** | A condition adopted for a model or derivation. | Scope, justification and consequences if false. |
| **Approximation** | A deliberate simplification of a model or computation. | Error bounds, direction of conservatism and validity domain. |
| **Certificate** | A scoped statement that specified conditions are supported by declared evidence. | Model, assumptions, horizon, bounds, residual risks and status. |
| **Governance parameter** | A value or rule selected by an authority or process, including tolerances, horizons and trade-offs. | Provenance, decision authority, sensitivity and review. |
| **Abstraction map** | A mapping from a more detailed system to a selected analytical level. | Preserved/lost properties, residuals and validity evidence. |

GTCA distinguishes the following epistemic statuses:

- **ESTABLISHED RESULT:** supported by an external source under stated assumptions.
- **GTCA DEFINITION:** a term or structure defined by GTCA.
- **GTCA PROPOSITION:** a claim advanced by GTCA but not thereby proved.
- **ASSUMPTION:** a condition required by a model or derivation.
- **HYPOTHESIS:** a falsifiable claim requiring testing.
- **INFERENCE:** a reasoned interpretation connecting constructs or sources.
- **CONJECTURE:** a plausible but unsupported extension.
- **OPEN QUESTION:** unresolved.
- **COUNTEREXAMPLE / FAILURE:** evidence that a claim, model or abstraction fails.

A certificate is evidence about a declared model and scope, not a guarantee about reality in its entirety. Mathematical feasibility does not determine legitimacy, equity, liability or moral acceptability.

## 4. Core relations

The following relations form the conceptual backbone. They are typed relations; the same word must not be used interchangeably for different relations.

| Relation | Typed form | Meaning |
|---|---|---|
| **acts-in** | Agent × System | Agent is represented within a system boundary. |
| **has-state** | Agent/System × State | State variables represent the entity at a time. |
| **has-objective** | Agent × Objective | Objective representation is associated with an agent. |
| **has-control-set** | Agent × ControlSet | Controls admissible to the agent under stated conditions. |
| **acts-with** | Agent × Control/Policy | Agent selects or executes a control or policy. |
| **evolves-under** | State × Dynamics | Dynamics determine permitted state evolution. |
| **interacts-with** | Agent × Agent/System | A coupling exists; it may be directed, delayed or higher-order. |
| **experiences-friction** | Agent × FrictionField | Friction is represented as experienced by an agent. |
| **evaluates-direction** | FrictionField × ActionDirection | A one-form is evaluated on a tangent/action direction. |
| **generates-trajectory** | InitialState × Policy/Dynamics | A trajectory follows under stated conditions. |
| **can-reach** | Agent × StateSet × Horizon | A state set is reachable under declared quantifiers and constraints. |
| **is-viable-within** | State × ConstraintSet × Horizon | A state admits continued satisfaction of constraints. |
| **has-agency-measure** | Agent × AgencyFunctional | A declared functional represents a selected aspect of agency. |
| **preserves-agency-under** | Agent × Interaction/Policy × Criterion | Agency criterion remains satisfied under the specified interaction. |
| **compatible-with** | ModelledEntity × ModelledEntity × Scope | The declared navigability/agency criterion is met within a stated scope. |
| **abstracted-as** | DetailedSystem × MacroAgent × Purpose | A detailed collective is represented at a higher level for a specific question. |
| **supported-by** | Claim × Evidence | Evidence supports a claim within stated limits. |
| **governed-by** | Model/Decision × Parameter/Authority | A choice is set or authorised by a declared process. |

Relations such as `compatible-with` are not assumed symmetric, transitive or timeless. Whether a particular compatibility relation is directed, mutual or compositional must be specified by the model. Pairwise compatibility does not automatically imply group compatibility.

## 5. Minimal GTCA model signature

A minimally interpretable GTCA model can be represented schematically as:

\[
\mathfrak G =
(\mathcal I,\mathcal L,\mathcal X,\mathcal U,\mathcal J,
\mathcal D,\mathcal F,\mathcal R,\mathcal V,
\mathcal A,\mathcal E,\mathcal P).
\]

Where:

- \(\mathcal I\): modelled agents and collectives;
- \(\mathcal L\): system boundary and selected level(s) of abstraction;
- \(\mathcal X\): state spaces, state variables, modes and memory;
- \(\mathcal U\): admissible controls and policies;
- \(\mathcal J\): objective representations;
- \(\mathcal D\): dynamics, disturbances and transition rules;
- \(\mathcal F\): interaction structure and friction fields;
- \(\mathcal R\): reachable sets and their approximation semantics;
- \(\mathcal V\): viability constraints, kernels and safe-control conditions;
- \(\mathcal A\): agency representation and preservation criterion;
- \(\mathcal E\): observations, estimates, uncertainty and evidence;
- \(\mathcal P\): parameters, governance choices and provenance.

This is an organising signature, not a claim that every component has already been mathematically defined or that the tuple alone guarantees a valid model. A concrete instantiation must supply types, domains, mappings, dynamics, quantifiers, assumptions and evidence.

## 6. Dependency structure

The conceptual dependency can be read as:

1. **Boundary and abstraction** determine which entities and variables exist in the model.
2. **State, geometry and time** determine how configurations and changes are represented.
3. **Objectives and admissible controls** describe what agents pursue and can do.
4. **Dynamics and interaction** determine how actions affect the shared system and one another.
5. **Reachability and viability** describe possible and maintainable futures.
6. **Agency representation** selects which properties of those futures count as meaningful future agency.
7. **Compatibility assessment** evaluates navigability and agency preservation within a declared scope.
8. **Epistemics and governance** qualify the strength, authority and limits of every assessment.

This ordering is conceptual, not necessarily computational. In practice, modelling is iterative: observations can force a new boundary; reachability analysis can expose missing state; and collective residuals can invalidate an abstraction.

## 7. Essential non-equivalences

The following distinctions are constitutive safeguards:

| Do not equate | Why |
|---|---|
| Compatibility = alignment | GTCA permits persistent objective difference. |
| Compatibility = cooperation | Agents can be compatible without cooperating or maximising joint surplus. |
| Compatibility = absence of conflict | Some conflict may be navigable; apparent calm may conceal future collapse. |
| Directional statistic = compatibility | It is a local, metric-dependent indicator within a restricted regime. |
| Friction = energy gradient | The one-form need not be exact. |
| Behavioural friction = thermodynamic dissipation | Physical admissibility is domain-specific. |
| Reachability = viability | Attainable states and maintainable constraint-satisfying states differ. |
| Reachable volume = agency | Quantity of states does not settle their quality, structure or practical accessibility. |
| Safety = agency preservation | A safe set may preserve a constraint while eliminating meaningful choice. |
| Agency = autonomy/welfare/equity | These constructs may relate but require separate definitions. |
| Pairwise compatibility = collective compatibility | Higher-order interaction and group constraints can invalidate pairwise composition. |
| Macro-agent = literal unitary agent | It is a task-relative abstraction with internal structure. |
| Mathematical certificate = truth or legitimacy | Certification is conditional and normative authority remains separate. |

## 8. Scope and abstraction rules

Every application must declare whether its primary unit is an individual agent, coalition, institution, network, collective or macro-agent.

A macro-agent abstraction is admissible only for a specified external question and only when the model addresses the internal properties material to that question. At minimum, the analyst must state:

- which internal variables are aggregated or omitted;
- which individual constraints remain binding;
- how heterogeneity and dissent are represented;
- what residuals or anomalies invalidate the abstraction;
- what evidence supports the chosen level over competing levels.

If the model cannot represent a material phenomenon at the selected level, the correct status is **OUT-OF-ABSTRACTION**, not a forced compatibility verdict.

## 9. Foundational questions deliberately left open

This ontology clarifies categories; it does not pretend that all categories are solved. The following remain open research tasks:

1. **Agency functional:** What mathematical properties distinguish meaningful future agency from mere reachable-set size?
2. **Friction semantics:** What operational procedure identifies and estimates the friction one-form in each application domain?
3. **Compatibility criterion:** What exact conditions are necessary and sufficient for a scoped compatibility judgement, and when is a threshold justified?
4. **Mutuality and composition:** Under what conditions can directed pairwise results compose into group-level results?
5. **Metric governance:** How can a metric be justified, audited and compared when it encodes domain-dependent valuations?
6. **Viability versus agency:** Which viability constraints are necessary, and which are insufficient, for agency preservation?
7. **Abstraction validity:** What evidence is sufficient to justify a macro-agent representation for a declared external interaction?
8. **Epistemic sufficiency:** What uncertainty bounds and residual tests are needed before a claim can receive a given certificate status?

These are not editorial gaps to be hidden. They define the next formalisation programme.

## 10. How to use this ontology

When adding a construct to GTCA:

1. Assign it to an ontological layer.
2. State whether it is a primitive modelling input, a derived quantity, an interpretation, a governance choice or an evidence claim.
3. Give its type, domain, codomain, units and temporal scope where applicable.
4. Identify its dependencies and assumptions.
5. State what it is not equivalent to.
6. Record unresolved semantics and counterexamples.
7. Link any mathematical claim to a derivation or an external result under its actual assumptions.

Do not promote a provisional construct to a primitive merely because it appears in an equation. Do not promote a modelling convention to a theorem. Do not promote a convenient scalar to the meaning of the phenomenon.

## 11. Relationship to the other GTCA documents

- The **4.4 thesis** remains the versioned source for the theory's current formulation and claims.
- The **Fundamental Theory** document is the concise conceptual introduction.
- This **Core Ontology** supplies the typed conceptual vocabulary and dependency structure.
- The **Research Notes** retain open questions, methodological cautions and working hypotheses.
- The **Roadmap** schedules the work needed to formalise and test unresolved constructs.

When these documents differ, record and resolve the discrepancy explicitly; do not silently rewrite the thesis or treat this ontology as proof of its propositions.


## 12. Structural freedom and agent-relative access

GTCA distinguishes the system's structural possibility from an agent's knowledge of, and ability to act upon, that possibility.

### 12.1 Structural possibility

Structural possibility is determined by the declared system dynamics, actual constraints, resources and physically or institutionally admissible intervention channels. It includes feasible degrees of freedom whether or not any particular agent currently recognises them.

An unrecognised structural possibility is not erased by ignorance. It may affect latent capacity, redundancy, resilience, response to disturbances, reachable envelopes and future transitions. This does not mean every structural possibility is desirable, robust, persistent or an option the agent can presently choose.

### 12.2 Epistemic access

Epistemic access describes the relation between an agent's epistemic state and structural possibilities it can identify, model or anticipate. It may be uncertain, partial, probabilistic or dependent on observations and inference.

Learning may enlarge or refine epistemic access without changing the system's structural possibility space.

### 12.3 Operational access

Operational access describes the possibilities an agent can select and execute given its information, authority, resources, control channels and execution constraints. Knowledge alone does not imply operational authority; reliable execution need not imply explicit conceptual awareness of every underlying trajectory.

### 12.4 Non-collapse principle

These are distinct typed dimensions, not sequential definitions of one set and not quantities to be summed by default.

- Structural possibility: what the declared system can realise.
- Epistemic access: what the agent can identify or represent.
- Operational access: what the agent can select and execute.

Option discovery changes epistemic access. Option creation changes the system's feasible structure. An intervention may do both, but the two effects must be identified separately.

The phrase **structural freedom** refers to degrees of freedom in the system, not automatically to realised individual agency. Any agency claim must state which agent, which relation to the structural possibility space, and which layer is being assessed.

The candidate policy quotient in docs/AGENCY_FUNCTIONAL.md is consequently an operational-access construction, not a complete ontology of future possibility.

### 12.5 Structural compatibility

Compatibility is assessed against the system's structural possibility space. A route may establish structural compatibility when it satisfies the declared interaction and viable-future conditions, even if no agent currently knows of it or can execute it. Epistemic and operational access qualify the agents' ability to discover or realise the route; they do not gate the structural compatibility judgement.

This does not make every mathematically imaginable path relevant. The route must belong to the declared system model and satisfy its actual dynamics, constraints, resources and admissible channels. Nor does structural compatibility assert that agents will discover, select or realise the route. Those are access and execution questions, not additional categories of compatibility.
