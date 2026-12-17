# GTCA — Agency Functional: Requirements and Candidate Formalisation

**Version basis:** GTCA 4.4 — Revised Thesis  
**Dependencies:** [Core Ontology](CORE_ONTOLOGY.md), [Canonical Mathematical Glossary](GLOSSARY.md), [Notation Register](NOTATION.md)  
**Status:** Research specification and provisional GTCA proposal. Not a completed definition, theorem or validated measure.

## 1. The problem to be solved

GTCA 4.4 uses a reachable-set measure as a candidate representation of future agency:

\[
V_B^{(k)}(T)=\mathcal H^k_{i^*g}\bigl(R_B(x,T)\cap N\bigr).
\]

It also gives, for fixed intrinsic dimension, the conditional local expression:

\[
D^+V_B(t)\geq-\delta_{\mathrm{agency}}.
\]

The thesis explicitly warns that reachable-set volume is not automatically agency. Volume can increase while meaningful options deteriorate, or decrease while meaningful agency remains intact. Topology, connectivity, controllability, option quality, robustness, metric evolution and dimension changes may matter.

The unresolved problem is therefore not simply to select a better volume formula. It is to specify what mathematical object represents an agent's meaningful future options, what transformations preserve that object, and what comparisons justify saying that agency has been retained or diminished.

**Central research question:** What properties must an agency functional satisfy to represent future agency rather than merely a geometric property of a reachable set?

## 2. Epistemic boundary

This document separates four levels:

1. **GTCA 4.4 source commitment:** compatibility concerns navigability and sufficient preservation of viable future agency; reachable-set measure is a candidate representation.
2. **Mathematical requirements:** a valid agency representation must have a well-defined domain, comparison semantics, assumptions and failure conditions.
3. **Provisional proposal:** represent future agency initially as a structured future-option object, and permit a partially ordered agency profile rather than forcing a universal scalar.
4. **Open research:** identify the domain-specific equivalence of options, task relevance, robustness semantics, and conditions for scalarisation.

Nothing in this note establishes that the proposed structure is uniquely correct. It is intended to make competing formulations comparable and falsifiable.

## 3. Separate the model objects

A future-agency model should not collapse the following objects into one set or number.

### 3.1 Admissible controls

\[
\mathcal U_i(x)
\]

The controls available to agent \(i\) at state \(x\), subject to declared actuator, resource, information and authority constraints.

The cardinality or geometric volume of \(\mathcal U_i(x)\) is not, by itself, an agency measure. Many distinct controls can produce the same outcome; a large control set can also contain options that are unusable, unsafe or irrelevant to the agent's declared purposes.

### 3.2 Reachable states

\[
R_i(x_0,T)
\]

The states attainable from initial state \(x_0\) over horizon \(T\), under a fully specified dynamics and quantifier structure.

A concrete definition must declare at least:
- the dynamics and state space;
- the admissible policies or controls;
- whether disturbances are absent, fixed, stochastic, bounded or adversarial;
- whether the reachability claim is existential, robust or probabilistic;
- the constraints and mode transitions;
- the approximation type and error semantics.

The notation alone does not settle these choices.

### 3.3 Viable states and trajectories

A reachable state need not admit a satisfactory continuation. The model must distinguish:
- states that can be attained;
- states from which constraints can continue to be met;
- trajectories that remain admissible over the relevant horizon;
- trajectories that retain options after the horizon or across a mode transition.

The viability criterion is model-relative. A safe set is not automatically an agency-preserving set.

### 3.4 Meaningful future options

A future option is not necessarily one point in state space. It may be a trajectory class, a policy, a family of continuations, or a distinguishable outcome with a feasible means of attainment.

A model must state when two mathematically different trajectories count as materially different options. Without an equivalence or distinguishability rule, raw set size can count arbitrary parameterisations, redundant controls or negligible perturbations as additional agency.

## 4. Proposed future-option structure

**GTCA PROPOSAL — not yet a canonical definition.**

For agent \(i\), initial condition \(x_0\), horizon \(T\), and a declared model context \(\mathfrak M\), define a future-option structure schematically as:

\[
\mathfrak O_i(x_0,T\mid\mathfrak M)
=
\left(
\Gamma_i,\,
\sim_i,\,
Q_i,\,
K_i,\,
W_i,\,
\mathsf T_i
\right).
\]

The components are:

| Component | Intended role | Required specification |
|---|---|---|
| \(\Gamma_i\) | Feasible and/or viable future trajectories or policies. | Initial condition, horizon, dynamics, constraints, information and disturbance quantifiers. |
| \(\sim_i\) | Equivalence relation identifying trajectories that count as the same material option for the declared task. | Task, outcome resolution, tolerance and observer/agent perspective. |
| \(Q_i\) | Quality or task-relevance ordering over options. | Objective interpretation, partial/total order, uncertainty and non-commensurability. |
| \(K_i\) | Resource and execution burden associated with options. | Units, budgets, opportunity costs, actuator limits and feasibility. |
| \(W_i\) | Robustness of options to disturbances, uncertainty and model error. | Perturbation class, probability/bounds and required guarantee. |
| \(\mathsf T_i\) | Structural relations among options, such as adjacency, transition, connectivity or substitutability. | Topology/graph/metric and its empirical or mathematical justification. |

This tuple is a schema for information that may matter, not a claim that every application requires exactly six components. Some components may be represented by relations or constraints rather than numeric functions.

The quotient \(\Gamma_i/{\sim_i}\) gives a candidate collection of materially distinguishable options. It is not automatically finite, measurable or well-behaved. Those properties must be established for the application.

### 4.1 Nominal and robust options

Do not mix nominal reachability and robust viability.

A nominal option may exist for one model trajectory or disturbance realisation. A robust option must satisfy a declared condition over a disturbance set or uncertainty class. A probabilistic option instead carries a probability or confidence statement.

These are different epistemic and mathematical objects. A robust option count, nominal reachable volume and probability of successful execution must not be substituted for one another.

### 4.2 Agent-relative and observer-relative distinctions

An observer may distinguish two trajectories that the agent cannot meaningfully choose between, or may fail to observe distinctions material to the agent. The equivalence relation \(\sim_i\) must therefore state whose distinctions matter and for what question.

The ontology does not yet decide whether GTCA's canonical option equivalence should be agent-relative, task-relative, observer-relative or a combination. This remains open.

## 5. Agency representation: scalar or structured profile?

**GTCA PROPOSAL:** begin with a structured agency profile and treat a scalar as a derived projection requiring justification.

Let \(\mathbb A_i\) be a declared space of agency profiles with a comparison relation \(\preceq_i\). Then:

\[
\mathcal A_i:
\mathfrak O_i(x_0,T\mid\mathfrak M)
\longrightarrow
\mathbb A_i.
\]

The relation \(\preceq_i\) means “no greater than” under the declared agency criteria. It need not be a total order. Two future-option structures may be incomparable: one may offer more options but lower robustness, while another offers fewer options with better quality or controllability.

A scalar score can be introduced only through an explicit map:

\[
a_i=\varphi_i\!\left(\mathcal A_i(\mathfrak O_i)\right),
\]

where \(\varphi_i\) states the aggregation rule, weights, normalization, authority and sensitivity. A scalarisation is therefore an additional modelling/governance choice, not an automatic consequence of geometry.

### 5.1 Candidate profile dimensions

The following are candidate dimensions for investigation, not a fixed mandatory vector:

- **Feasibility:** existence of at least one admissible continuation.
- **Distinguishability/diversity:** materially distinct future options after quotienting redundant representations.
- **Connectivity:** ability to move between options or regions without violating constraints.
- **Task relevance/quality:** whether options support declared purposes, without presuming all purposes are commensurable.
- **Controllability/executability:** whether options can be realised with available control authority and resources.
- **Robustness:** persistence of options under declared disturbances and model uncertainty.
- **Temporal persistence:** whether options remain available over the required horizon and after transitions.
- **Information dependence:** whether the agent has sufficient information to identify and select the option.

No component should be included merely because it is easy to measure. Its relationship to the declared concept of agency must be argued.

## 6. Candidate properties and acceptance tests

A proposed agency representation should be evaluated against the following requirements. These are research criteria; whether each is universal, conditional or domain-specific remains to be established.

| ID | Candidate requirement | Meaning | Test or qualification |
|---|---|---|---|
| AF-1 | Well-posedness | The input object, output type and comparison semantics are defined. | State domains, codomains, measurability, finiteness and assumptions. |
| AF-2 | Admissibility fidelity | Only options feasible under the declared dynamics, controls and constraints count as available options. | Construct examples with infeasible nominal paths and verify exclusion. |
| AF-3 | Inclusion monotonicity | Under an unchanged model and unchanged option semantics, adding feasible options should not reduce the represented agency. | If \(\mathfrak O_0\) is embedded in \(\mathfrak O_1\) without degrading existing options, test \(\mathcal A(\mathfrak O_0)\preceq\mathcal A(\mathfrak O_1)\). |
| AF-4 | Dominance sensitivity | A profile should be able to register improvements in quality, cost or robustness when feasibility and other relevant properties are held appropriately fixed. | Compare option structures under controlled pointwise dominance. |
| AF-5 | Representation invariance | A mere relabelling or structure-preserving coordinate change should not change the agency assessment. | Define the class of admissible isomorphisms; do not assume invariance under substantive metric changes. |
| AF-6 | Task validity | The representation must track options material to the declared agent/task, not arbitrary state-space volume. | Compare against task-specific outcome and execution criteria. |
| AF-7 | Robustness semantics | Nominal, robust and probabilistic options must remain distinguishable. | Perturb disturbances, model error and information assumptions. |
| AF-8 | Temporal validity | Horizon changes and continuation after the horizon must be represented explicitly. | Test delayed collapse and post-horizon viability; do not assume horizon monotonicity without an extension relation. |
| AF-9 | Structural sensitivity | The representation should not silently erase topology, connectivity or meaningful option equivalence. | Compare connected/disconnected and redundant/non-redundant option structures. |
| AF-10 | Dimension validity | The representation must remain interpretable when intrinsic dimension changes. | Test stratified spaces and mode transitions; do not compare incompatible raw Hausdorff measures without a mapping. |
| AF-11 | Compositional qualification | Group agency must not be inferred by summing individual measures without a composition theorem. | Construct coupled systems with shared constraints and higher-order interactions. |
| AF-12 | Epistemic traceability | The result must expose uncertainty, approximation and observability limitations. | Propagate estimator and reachable-set approximation errors into the profile. |
| AF-13 | Governance transparency | Normative weights and thresholds must be explicit and attributable. | Record authority, provenance, sensitivity and disagreement over parameter values. |

### 6.1 Inclusion monotonicity is conditional

AF-3 is not a claim that every larger set is always better in every conceivable interpretation. It is a controlled test: if the same agent, model, task, horizon, constraints and option semantics are retained, and the new structure merely adds feasible options without degrading existing ones, the agency representation should not report a loss.

If the new options alter risk, impose obligations, consume shared resources or remove existing choices, this is not pure set inclusion and must be modelled as a substantive change.

### 6.2 Invariance is not metric indifference

Representation invariance concerns a change of coordinates or labels that preserves the full declared structure. It does not mean that changing the metric \(g\), task weights, costs or disturbance model must leave the result unchanged. Those may be substantive model changes and require sensitivity analysis.

## 7. Why reachable-set volume is insufficient on its own

The thesis's candidate measure is useful because it can quantify geometric extent under a declared metric and fixed intrinsic dimension. It is insufficient as a universal agency functional for the following reasons.

| Failure mode | Construction to test | What volume misses |
|---|---|---|
| Topological fracture | Two reachable regions with equal measure, one connected and one split into isolated components. | Whether options can be traversed or substituted. |
| Option redundancy | Many controls map to the same material outcome. | Duplicate parameterisations can inflate apparent option count/volume. |
| Quality collapse | A large set of reachable states remains, but all useful/task-relevant outcomes disappear. | Volume does not encode option quality or purpose. |
| Execution burden | A region remains geometrically large but requires unavailable resources or prohibitive control effort. | Geometric existence is not practical executability. |
| Robustness collapse | Nominal reachable volume is unchanged while tiny disturbances destroy most trajectories. | Nominal extent does not encode resilience. |
| Information loss | Options exist physically but the agent cannot identify or select them with available information. | Reachability is not informed choice. |
| Metric manipulation | The metric changes and rescales volume while the underlying feasible trajectories remain the same. | Measured volume can change through the measuring structure. |
| Dimension transition | The reachable set moves between strata of different intrinsic dimension. | Raw Hausdorff measures of different dimensions are not directly interchangeable. |
| Delayed collapse | Short-horizon volume remains high while viable continuations disappear later. | A single horizon can conceal future loss. |
| Collective coupling | Individual reachable regions look large in isolation but shared constraints make joint options infeasible. | Independent volumes do not encode coupled feasibility. |

These are counterexample programmes. Each should be instantiated mathematically before it is used to reject a particular candidate measure.

## 8. The Dini-inequality issue requires explicit resolution

The thesis writes:

\[
D^+V_B(t)\geq-\delta_{\mathrm{agency}}.
\]

Before treating this as an agency-preservation guarantee, the notation \(D^+\) and the regularity assumptions must be fixed.

A common convention defines the upper right Dini derivative by:

\[
D^+V(t)=
\limsup_{h\downarrow0}
\frac{V(t+h)-V(t)}{h}.
\]

A lower bound on this upper derivative is not, by itself, the usual comparison statement that every finite-horizon decrement is bounded below. A limsup records the largest limiting forward slope, not the smallest one. The thesis must state the intended derivative convention and prove the implication it needs; otherwise the local inequality risks being weaker than its verbal interpretation.

A more direct candidate preservation condition is the finite-horizon inequality:

\[
V(t_2)\geq V(t_1)-\delta_{\mathrm{agency}}(t_2-t_1),
\qquad t_2\geq t_1,
\]

for the interval and regime over which the condition is claimed.

Alternatively, if \(V\) is absolutely continuous and:

\[
\dot V(t)\geq-\delta_{\mathrm{agency}}
\quad\text{for almost every }t,
\]

then integration yields the corresponding finite-horizon lower bound. This statement still requires:
- a fixed and meaningful agency measure over the interval;
- finite values and the stated absolute-continuity assumption;
- fixed intrinsic dimension, or a valid cross-dimension mapping;
- separation of metric-induced change from capability change;
- separate treatment of hybrid jumps;
- a justified interpretation of \(\delta_{\mathrm{agency}}\).

A lower right Dini derivative may be another route, but its notation and comparison theorem must be stated explicitly. This note does not silently amend the thesis's \(D^+\) expression. It identifies a proof obligation for the next revision.

## 9. Metric, dimension and hybrid qualifications

### 9.1 Metric dependence

If the agency candidate is a metric measure, the metric is part of the measurement definition. When \(g=g(x,h,t)\), measured volume can change because the metric changes. Any preservation claim must separate:
- change in the underlying feasible option structure;
- change in the metric used to measure it;
- change in the map or embedding used to induce the metric;
- change in estimation or approximation.

A metric-independent agency functional is not assumed possible or desirable. The relevant question is whether the metric is justified for the declared domain and whether the result is robust to defensible alternatives.

### 9.2 Dimension changes

The expression \(V_B^{(k)}\) is conditional on fixed intrinsic dimension \(k\). If a reachable set moves between strata of dimensions \(k\) and \(m\), the raw measures \(\mathcal H^k\) and \(\mathcal H^m\) do not automatically form a comparable time series.

Candidate approaches include:
- a stratified measure with declared cross-stratum weights;
- a task-specific capacity or option profile;
- a normalized measure with an explicit reference scale;
- a structure-preserving mapping between modes/strata.

Each introduces choices that require mathematical and governance justification. No choice is selected here.

### 9.3 Hybrid transitions

For a reset \(x^+=\phi(x,u_d)\), the agency representation needs a cross-mode mapping or an explicit statement that the pre- and post-reset profiles are incomparable. A discrete jump must not be hidden inside a continuous derivative condition.

## 10. Composition and collective agency

Individual agency profiles do not automatically compose into a collective profile.

Shared resources, coupling constraints, higher-order interactions, bargaining, information asymmetry and collective modes can make the jointly feasible set differ radically from the product of individual feasible sets.

A collective or macro-agent assessment therefore needs:
1. an explicit internal system model or retained constraints;
2. a declared external question and abstraction map;
3. a joint feasibility/viability construction;
4. safeguards for individual safety, heterogeneity and material dissent;
5. residual tests showing when the abstraction ceases to be valid.

A mean-field or aggregate measure is not an individual guarantee. Pairwise compatibility is not a group compatibility theorem.

## 11. Proposed research sequence

1. **Resolve the object:** define the domain of feasible/viable trajectories and the control/disturbance quantifiers.
2. **Resolve option identity:** specify when two trajectories are materially distinct for a declared task.
3. **Build counterexamples:** construct the volume failure modes in Section 7 with explicit state spaces and dynamics.
4. **Compare candidate profiles:** volume, topology/connectivity, task-weighted options, controllability, robust reachable subsets and execution cost.
5. **Specify ordering:** determine when two agency profiles are comparable and when they must remain incomparable.
6. **Resolve temporal semantics:** prove a valid preservation bound and settle the Dini-derivative convention.
7. **Test composition:** compare individual and joint/collective option structures.
8. **Select a domain:** operationalise the profile in one application before claiming generality.
9. **Falsify:** define matched baselines, negative controls and explicit refutation conditions.

## 12. Open decisions

The following decisions must not be made by notation alone:

- What counts as a materially distinct future option?
- Is agency evaluated relative to the agent's own purposes, an externally declared task, or both?
- Which aspects of option quality are intrinsic to agency and which belong to separate welfare or normative evaluations?
- What disturbance quantifier defines robust future agency?
- Which information must be available to the agent for an option to count as available?
- Is the canonical agency representation a scalar, vector, partially ordered profile, set-valued object or a family of domain-specific functionals?
- Which transformations should leave agency invariant?
- How should option structures compose across agents and macro-agents?
- What exact regularity and derivative convention makes the agency-preservation inequality valid?
- Who sets \(\delta_{\mathrm{agency}}\), and how is disagreement over it represented?

## 13. Acceptance criteria for a formal agency functional

A future definition is ready to be treated as a formal GTCA construct only when it includes:

- a precise mathematical input object and output type;
- a declared notion of materially distinct options;
- explicit state, dynamics, control, disturbance and constraint assumptions;
- domain/codomain, units and temporal scope;
- comparison and monotonicity semantics;
- invariance and sensitivity statements;
- treatment of quality, robustness, information and execution burden;
- dimension-change and hybrid-transition semantics;
- collective composition limits;
- uncertainty and approximation propagation;
- counterexamples and failure modes;
- a valid agency-preservation theorem or a clearly bounded empirical hypothesis;
- explicit epistemic status and version provenance.

Until then, \(\mathcal A_i\) remains a candidate notation in the ontology, not a completed universal agency functional.


## 14. Candidate operational skeleton: policies before volumes

The current future-option schema needs an operational construction that distinguishes a feasible choice from a state that happens to be reachable. The following is a **candidate formalisation**, not yet a canonical GTCA definition.

### 14.1 Declared system model

For agent \(i\), use a model record:

\[
\mathfrak M_i=
(X_i,U_i,W_i,F_i,K_i,\mathcal I_i,Y_i,H_i).
\]

Here:

- \(X_i\): state space;
- \(U_i\): admissible control values;
- \(W_i\): declared disturbance/uncertainty paths;
- \(F_i\): dynamics or solution relation;
- \(K_i(t)\subseteq X_i\): state constraints over the horizon;
- \(\mathcal I_i\): information available to the policy;
- \(Y_i\): task-outcome space;
- \(H_i\): declared map from a system trajectory to task outcomes.

The record must also state the initial condition \(z_0\), horizon \(T\), terminal/continuation condition, and the model's time structure (continuous, discrete or hybrid). The tuple is a checklist of typed ingredients; it does not presume that every application has a smooth vector field.

Let \(\Pi_i(\mathfrak M_i)\) be the set of admissible policies. Policies must respect \(\mathcal I_i\); in particular, they cannot depend on future disturbance information unavailable at decision time. For a policy \(\pi\) and disturbance path \(w\), let:

\[
\operatorname{Sol}_i(z_0,\pi,w)
\]

denote the set of trajectories admitted by the declared dynamics. This is a set rather than a single trajectory so that non-uniqueness is not silently excluded.

### 14.2 Robust feasibility

A policy is robustly feasible over \([0,T]\) only relative to a declared disturbance class and constraint set. A candidate definition is:

\[
\Pi_i^{\mathrm{rob}}(z_0,T)=
\left\{
\pi\in\Pi_i:
\begin{array}{l}
\forall w\in W_i:\;
\operatorname{Sol}_i(z_0,\pi,w)\ne\varnothing,\\
\text{and }\forall x\in\operatorname{Sol}_i(z_0,\pi,w),\\
x(t)\in K_i(t)\quad\forall t\in[0,T],\\
x(T)\in K_i^{\mathrm{term}}
\end{array}
\right\}.
\]

\(K_i^{\mathrm{term}}\) is an optional declared terminal/continuation set. If no terminal condition is intended, that absence must be explicit; it must not be mistaken for guaranteed viability after \(T\).

The non-empty-solution requirement prevents an undefined or impossible evolution from satisfying the condition vacuously. This is a robust, universal-disturbance definition. It is not interchangeable with:
- nominal feasibility for one disturbance realisation;
- probabilistic feasibility under a specified probability law;
- existential reachability of a state;
- viability for an indefinite or different horizon.

Each of those requires its own quantifiers and status label.

### 14.3 Materially distinct options

Counting policies directly overcounts options whenever different policies produce the same task-relevant consequences. Conversely, state-space distance alone may merge or split options for reasons unrelated to the task.

A candidate construction therefore requires a declared partition \(\mathcal P_i\) of the outcome space \(Y_i\). Its cells encode the resolution at which outcomes count as materially distinct for the declared question. The partition is a modelling choice and must have provenance.

For each policy and disturbance, define its attainable outcome set:

\[
Y_i(\pi,w)=
\left\{
H_i(x):x\in\operatorname{Sol}_i(z_0,\pi,w)
\right\}.
\]

Let the partition signature be:

\[
L_i(\pi,w)=
\left\{
P\in\mathcal P_i:
P\cap Y_i(\pi,w)\ne\varnothing
\right\}.
\]

Then define:

\[
\pi\sim_i\pi'
\quad\Longleftrightarrow\quad
L_i(\pi,w)=L_i(\pi',w)
\quad\forall w\in W_i.
\]

Equality of these signatures makes \(\sim_i\) an equivalence relation on the declared policy set. The resulting candidate robust option space is:

\[
\mathfrak O_i^{\mathrm{rob}}(z_0,T\mid\mathfrak M_i)
=
\Pi_i^{\mathrm{rob}}(z_0,T)/\sim_i.
\]

This construction is deliberately task-relative: changing \(H_i\), \(\mathcal P_i\), \(W_i\), the information structure or the horizon can change the option space. It does not establish that the agent itself recognises, prefers or can practically select every represented class.

### 14.4 What this construction does and does not establish

It establishes a candidate way to:
- exclude policies that violate declared constraints under the chosen robust quantifiers;
- avoid counting policies as distinct solely because their internal parameterisations differ;
- make task resolution explicit rather than hiding it inside a metric;
- expose where disturbance, information and terminal-continuation assumptions enter.

It does **not** yet establish:
- a universal definition of agency;
- that robust feasibility is sufficient for agency;
- that all task-relevant outcomes are agent-relevant options;
- that the quotient is finite, compact, measurable or computationally enumerable;
- that two agents' option spaces are directly comparable;
- that the chosen outcome partition is normatively legitimate;
- that the model's policy set corresponds to choices the agent can actually understand or execute.

The next formal task is to test this construction against the counterexamples in Sections 6–7 and determine whether the policy quotient should be retained, refined or rejected.

## 15. Preservation claims: scalar and profile forms must not be conflated

The thesis's \(V_B^{(k)}\) is a candidate geometric measure. It is not yet the structured agency profile \(\mathcal A_i\). Therefore a bound on \(V_B^{(k)}\) is, at most, a bound on that declared scalar proxy under its assumptions.

For a scalar agency proxy \(a_i(t)\), a direct finite-interval preservation requirement can be stated as:

\[
a_i(t_2)\geq a_i(t_1)
-\delta_i(t_2-t_1),
\qquad t_2\geq t_1.
\]

This is a definition of the bound being claimed, not a theorem that follows from the current thesis inequality. Its use requires a fixed scalar meaning, units, horizon, regime and parameter authority. If the scalar is obtained from a profile by \(a_i=\varphi_i(\mathcal A_i)\), the scalarisation \(\varphi_i\) and its information loss must be disclosed.

For a structured profile, a corresponding preservation statement cannot be written merely by replacing \(a_i\) with \(\mathcal A_i\). It requires:
1. a partial order on profiles;
2. a defined degradation or tolerance operation on that ordered space;
3. a comparison rule across time and, where relevant, across modes;
4. explicit treatment of incomparable profiles.

Until those objects exist, the thesis's scalar derivative inequality must not be presented as a theorem about the full agency profile.

## 16. Decisions required before canonicalisation

The operational skeleton above leaves the following decisions open:

1. **Policy or outcome ontology:** Are future options fundamentally policies, outcome classes, controllable trajectory classes, or a structured combination?
2. **Agent-relative distinction:** Which outcome distinctions must be available to the agent, rather than merely observable to an external modeller?
3. **Partition construction:** Who specifies \(\mathcal P_i\), at what resolution, and how is sensitivity to that partition tested?
4. **Robustness level:** Is universal disturbance robustness the default, or one profile dimension alongside nominal and probabilistic alternatives?
5. **Continuation:** What terminal condition is required to prevent a horizon boundary from disguising delayed collapse?
6. **Information and execution:** What evidence establishes that a represented policy is knowable, selectable and executable by the agent?
7. **Comparison:** Which profile dimensions admit partial ordering, and which remain incommensurable?
8. **Composition:** Under what conditions can individual option structures be coupled without assuming product structure?

These are substantive mathematical and modelling choices. They must not be settled by the Malayalam symbol assignments or by notation convenience.


## 17. Structural freedom, epistemic access and operational access

**FOUNDATIONAL DISTINCTION — adopted as the working ontology for further formalisation.**

GTCA must not identify the system's actual degrees of freedom with the subset an agent knows about or can currently exploit. An unrecognised feasible degree of freedom remains part of the system's structure. It can affect system behaviour, resilience, latent capacity, responses to disturbances and future transitions even when no agent represents it.

Accordingly, retain three distinct objects. They are related, but must not be collapsed into a single filtered option set or scalar.

### 17.1 Structural possibility

Let \(\mathfrak M\) specify the physical or institutional system, its actual dynamics, constraints, resources, and physically admissible control/intervention channels. Let \(\mathcal U_{\mathrm{phys}}\) denote the controls that the system can in fact receive, whether or not a particular agent knows how to select them.

Define the structural trajectory family schematically by:

\[
\Gamma^{\mathrm{str}}(z_0,T\mid\mathfrak M)
=
\bigcup_{u\in\mathcal U_{\mathrm{phys}}}
\bigcup_{w\in\mathcal W}
\operatorname{Sol}(z_0,u,w).
\]

The disturbance set \(\mathcal W\) is included to expose the system's response envelope; disturbance realisations are not thereby reclassified as agent choices. The model must tag controllable inputs, endogenous variables and exogenous disturbances separately.

A structural outcome map \(H_{\mathrm{str}}\) and a declared equivalence relation \(\sim_{\mathrm{str}}\) induce a structural possibility space:

\[
\Omega^{\mathrm{str}}
=
\Gamma^{\mathrm{str}}/\sim_{\mathrm{str}}.
\]

This is an ontology of what the declared system can physically or institutionally realise under its actual constraints. It is not a claim that every element is known, selectable by a given agent, robust, desirable or guaranteed to persist. The outcome resolution and equivalence relation remain explicit modelling choices.

### 17.2 Epistemic access

For agent \(i\), let \(\mathcal K_i\) represent its epistemic state: observations, internal model, beliefs, memory, inferential capacity and uncertainty. Define an epistemic access relation:

\[
\mathsf E_i\subseteq
\mathcal K_i\times\Omega^{\mathrm{str}}.
\]

The relation records which structural possibilities the agent can identify or represent, and at what confidence or resolution. It need not be a crisp subset: partial observability, uncertain beliefs and imperfect models may require a probability, possibility or confidence structure.

An option outside current epistemic access is **not removed from** \(\Omega^{\mathrm{str}}\). It remains structurally real under the model. Discovery, learning or communication may change \(\mathcal K_i\) and \(\mathsf E_i\) without changing the underlying system's feasible set.

Epistemic access can affect the agent's ability to anticipate consequences and select actions. It does not determine whether the underlying degree of freedom exists.

### 17.3 Operational access

Let \(\Pi_i^{\mathrm{op}}\) be the policies the agent can actually implement, given its control authority, information available at decision time, computational and physical resources, and execution constraints. These policies must be adapted to the agent's information structure; they cannot rely on unavailable future information.

The operationally realisable outcomes are:

\[
\Omega_i^{\mathrm{op}}
=
\left\{
[H_{\mathrm{str}}(x)]_{\sim_{\mathrm{str}}}:
\begin{array}{l}
\pi\in\Pi_i^{\mathrm{op}},\;
w\in\mathcal W,\\
x\in\operatorname{Sol}(z_0,\pi,w),\\
x\text{ satisfies the declared execution constraints}
\end{array}
\right\}.
\]

Under a common system model and outcome map, \(\Omega_i^{\mathrm{op}}\) is a subset of \(\Omega^{\mathrm{str}}\). The inclusion is a relationship between typed sets, not an assertion that every structural option can be selected by the agent. If the two sets use different outcome resolutions, a declared mapping is required before comparison.

Operational access is not identical to epistemic awareness. An agent may know a possibility but lack the means to execute it; conversely, an agent may have a reliable habitual or automated control capability without an explicit conceptual representation of every underlying trajectory.

### 17.4 Non-collapse rule

The working agency representation must retain at least the tuple:

\[
\mathfrak A_i=
\left(
\Omega^{\mathrm{str}},
\mathsf E_i,
\Pi_i^{\mathrm{op}},
\Omega_i^{\mathrm{op}}
\right),
\]

together with the relevant uncertainty, robustness, quality, resource and temporal descriptors. This tuple is an information architecture, not yet a scalar or fully ordered functional.

Three statements must remain logically distinct:

- **Structural:** a possibility exists in the declared system.
- **Epistemic:** the agent can identify or represent that possibility.
- **Operational:** the agent can select and realise it under declared execution conditions.

No implication between epistemic and operational access is assumed without additional premises. Structural possibility is prior to both.

An unrecognised structural option can still alter the system's reachable envelope, redundancy, resilience, controllability under future discoveries, response to disturbances and transition pathways. Its contribution must therefore not be erased merely because present knowledge or control access is absent. Whether it counts as *realised individual agency* is a separate question from whether it contributes to structural freedom and latent system capacity.

### 17.5 Relationship to the policy-quotient proposal

The policy quotient in Sections 14–16 is now understood as a candidate construction for **operational access**, not as the complete ontology of future possibility. Its information-adapted policy set necessarily excludes actions that the agent cannot currently select. That is appropriate for operational agency but insufficient for describing structural freedom.

The earlier construction must therefore be evaluated alongside, not in place of, \(\Omega^{\mathrm{str}}\). The outcome partition may differ by layer, but any comparison must specify a common refinement or an explicit mapping. The structural quotient must not be defined using the agent's current knowledge, or it would reproduce the very collapse this distinction is intended to prevent.

### 17.6 Consequences for measurement

Do not add the three layers into a single score by default. They have different types and answer different questions.

A system may have:
- large structural possibility but low epistemic access;
- high epistemic awareness but little operational authority;
- substantial operational capability over a narrow structural region;
- latent structural options that become operational after learning, investment, coordination or a change in control authority.

A later application may define a vector/profile, partial order, conditional projection or task-specific scalarisation. It must disclose which layer it measures and what information is lost. Structural capacity, epistemic access and operational agency must not be treated as interchangeable units.

## 18. Revised research obligations

The policy-quotient proposal must now be tested against the structural/epistemic/operational distinction. At minimum:

1. **Unknown but dynamically consequential freedom:** construct two systems with equal currently known options but different structural option spaces; test whether their future responses and resilience differ.
2. **Discoverability:** model an epistemic update that reveals an existing structural option without changing the physical system, then distinguish this from an intervention that creates a new option.
3. **Knowledge without authority:** an agent correctly identifies an option but lacks the actuator, resource or institutional authority to execute it.
4. **Unreflective capability:** a controller reliably executes a policy without the agent explicitly representing the full structural trajectory family.
5. **Latent versus robust freedom:** distinguish an option that exists for one disturbance realisation from one that persists over a declared disturbance class.
6. **Option creation versus option discovery:** separate changes to the system's feasible set from changes to the agent's epistemic relation.
7. **Collective structure:** distinguish freedoms available to a coupled group from the options individually selectable by its members.

These are not merely measurement refinements. They determine what the theory means by a possibility, a choice, a capability and an agent.
