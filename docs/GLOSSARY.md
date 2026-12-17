# GTCA 4.4 — Canonical Mathematical Glossary

**Baseline:** [GTCA 4.4 — Revised Thesis](../GTCA_4.4_Revised_Thesis.md)  
**Conceptual authority:** [Core Ontology](CORE_ONTOLOGY.md)  
**Status:** Controlled vocabulary for formalisation; not a new theorem or replacement thesis.

## 1. Purpose and authority

This glossary fixes the intended meaning of recurring GTCA terms sufficiently to support mathematical work. It distinguishes:

- **Thesis-defined:** explicitly used or characterised in GTCA 4.4.
- **Ontology-defined:** defined at the conceptual level in the Core Ontology.
- **Conventional mathematical term:** an established term used by the thesis; its standard mathematical meaning still depends on stated hypotheses.
- **Provisional / unresolved:** used by the thesis or ontology, but its operational or formal definition remains open.

The 4.4 thesis remains authoritative for the versioned theory. This glossary is a navigational and consistency instrument. Where a term is not fully specified by 4.4, the gap is recorded rather than silently completed from general literature.

## 2. Foundational entities and modelling boundary

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **System** | The bounded portion of a real or constructed scenario represented in a GTCA model. | Ontology-defined. Declare boundary, included variables, environment and purpose. |
| **Agent** | A modelled entity whose actions or decisions affect state evolution in pursuit of one or more represented objectives. | Ontology-defined. A modelling role; not restricted to humans, organisms or autonomous machines. |
| **Collective** | A plurality of agents whose internal interactions may produce collective-level behaviour. | Ontology-defined. Membership, coupling and persistence must be specified. |
| **Macro-agent** | A collective represented as one higher-order agent for a specified external analytical question. | Thesis-defined principle / ontology-defined entity. It is a task-relative abstraction, not an assertion that members cease to exist. |
| **Environment** | Modelled conditions, resources, disturbances and external constraints affecting agents. | Ontology-defined. Distinguish exogenous, endogenous and controlled variables. |
| **Observer** | A measurement, estimation or certification process or entity. | Ontology-defined. Declare access, bias, uncertainty, incentives and authority. |
| **System boundary** | The declared inclusion/exclusion boundary determining which entities and variables belong to the model. | Ontology-defined. A modelling decision; omissions can conceal relevant interaction. |
| **Abstraction level** | The selected unit of analysis: individual, coalition, institution, network, collective or macro-agent. | Thesis-defined concern. Must be justified against plausible alternatives. |
| **Abstraction map** | A mapping from a detailed system to a coarser representation for a declared purpose. | Ontology-defined. State what is preserved, aggregated, omitted and monitored as residual. |

## 3. State, geometry and temporal structure

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **State** | The variables used to represent a system configuration for the declared question. | Ontology-defined. Specify sufficiency, units, observability and omitted-variable risk. |
| **State space** | The set or structured space of admissible model states. | Thesis uses \(M\); smooth Riemannian geometry is conditional, not universal. |
| **Tangent space** | The local linear space of admissible infinitesimal directions at a state when the relevant manifold structure exists. | Conventional mathematical term. The thesis writes \(T_xM\). |
| **Metric** | A declared geometric structure used to measure lengths, angles and norms. | Thesis uses \(g\) or \(g_x\). Its selection is model-dependent and may itself vary. |
| **Dual metric / dual norm** | The induced metric structure and norm on covectors, used to measure a one-form. | Thesis uses \(g^*\) and \(\|\cdot\|_{g^*}\). Exact regularity and metric hypotheses must be stated by each formal result. |
| **Time / horizon** | The temporal coordinate and interval over which evolution or a claim is evaluated. | Thesis uses \(t\) and \(T\). Specify continuous/discrete time, horizon and sampling. |
| **Mode** | A discrete operating regime in a hybrid or switched model. | Ontology-defined. Specify guards and permitted transitions. |
| **History / memory** | A state component or representation carrying information from past evolution. | Thesis uses \(h\). A finite embedding is an approximation unless sufficiency is established. |
| **Dynamic metric** | A metric that depends on state, history or time. | Thesis explicitly considers \(g=g(x,h,t)\). Distinguish physical capability change from metric-induced measurement change. |
| **Intrinsic dimension** | The dimension of the geometric object or stratum on which a measure is being evaluated. | Thesis uses \(k\) and warns against differentiating raw Hausdorff measures across dimension changes. |
| **Stratified space** | A space assembled from pieces of differing dimensions with specified attachment structure. | Candidate formal setting for dimension-changing models; no single GTCA stratification is fixed. |

## 4. Objectives, actions and trajectories

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **Objective** | A represented criterion, preference structure or goal associated with an agent. | Thesis/ontology use \(J_i\). It may be scalar, vector or ordinal; do not assume commensurability. |
| **Admissible control** | An action available under the model's control, resource, actuator and authority constraints. | Thesis uses \(u_i\in\mathcal U_i(x)\) in substance. State the admissible set and its quantifiers. |
| **Action direction** | A tangent or control-induced direction against which interactional friction is evaluated. | Thesis uses \(v\). Its relationship to a physical control input must be specified. |
| **Control policy** | A rule mapping an agent's available information/state to an action. | Ontology uses \(\pi_i\). Declare information set, feedback and adaptation. |
| **Trajectory** | A time-indexed evolution generated from an initial condition under dynamics, policies, disturbances and transitions. | Ontology uses \(\gamma_i\). It is not merely a path chosen independently of the dynamics. |
| **Nominal controller** | A proposed action-selection objective before all compatibility/safety constraints are imposed. | Thesis gives one candidate optimisation expression; \(I_A\) is not fully defined there and remains unresolved. |
| **Actuator dynamics** | The physical or institutional dynamics linking commanded inputs to realised actions. | Required in relevant applications; lag, inertia and execution residuals cannot be ignored where material. |

## 5. Interaction, friction and directional statistic

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **Interaction** | A causal or modelled coupling through which an entity's state/action affects another entity or the shared system. | Ontology-defined. Specify direction, delay, mechanism and evidence. |
| **Interactional friction** | A one-form representing the interactional friction experienced by an agent, evaluated on an action direction in the stated geometric regime. | Thesis-defined construct \(F_B\); its operational semantics, sign, units, regularity and estimator remain open. |
| **Friction one-form** | A covector field assigning a scalar evaluation to a tangent/action direction. | Conventional mathematical type adopted by GTCA. The thesis does not establish that every application admits such a representation. |
| **Directional compatibility statistic** | A metric-dependent local statistic comparing the friction one-form's evaluation on an action direction with the corresponding norms. | Thesis-defined as \(C^{(g)}_{A\to B}(x;v)\) in the non-zero, well-conditioned regime. It is not compatibility itself. |
| **Regularisation** | A numerical modification used to avoid unstable division or computation near degenerate inputs. | Thesis gives \(C_{\mathrm{reg}}\) using \(\varepsilon_F,\varepsilon_v\). It is not a redefinition of the unregularised limiting object. |
| **Exact one-form** | A one-form that is the differential of a scalar potential on the stated domain. | Conventional mathematical term. GTCA explicitly does not assume \(F_B=dE_B\). |
| **Closed one-form** | A one-form whose exterior derivative vanishes. | Conventional mathematical term. Exactness implies closedness under the usual differential-form setting; the converse requires additional domain/topological conditions. |
| **Behavioural friction** | An application-level interpretation of interactional resistance in behavioural or organisational settings. | Thesis distinguishes it from literal thermodynamic dissipation; operational measurement is domain-specific. |
| **Physical admissibility** | Compliance of a physical friction/dynamics model with relevant plant constraints, passivity or thermodynamic conditions. | Required gate in physical applications; GTCA does not derive thermodynamics. |
| **Active-subspace projection** | A reduced representation retaining selected directions or modes of variation. | Thesis treats projection as lossy; low-variance, null-space and higher-order effects require bounds or explicit scope exclusion. |
| **Adaptation / co-adaptation** | Changes in an agent's policy/state/objective representation, and coupled changes among agents, in response to interaction or experience. | Ontology-defined. Timescales, feedback, observability and stability conditions remain model-specific. |

## 6. Dynamics, reachability, viability and control

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **Dynamics** | A rule or relation governing state evolution. | May be an ODE, inclusion, stochastic process, hybrid system or network model. Declare the class. |
| **Disturbance** | An exogenous or unmodelled influence on system evolution. | Specify bounds/distribution, adversarial status and observability. |
| **Reachable set** | The set of states attainable from a declared initial condition within a horizon under specified controls, dynamics and disturbance quantifiers. | Thesis/ontology use \(R_i(x,T)\). Quantifiers and constraints are essential to its definition. |
| **Viable set / viability kernel** | The set of states from which specified constraints can continue to be satisfied under an admissible strategy. | Distinct from a reachable set. Constraints, horizon, information and control authority must be declared. |
| **Safe set** | The set satisfying a declared safety predicate or constraint. | Not automatically an agency-preserving set. |
| **Safe-control set** | Controls satisfying the stated barrier/safety conditions at a state. | Thesis uses \(\mathcal U_{\mathrm{safe}}(x)\). Feasibility can fail; an empty set must be handled explicitly. |
| **Control barrier condition** | A condition imposed on dynamics to maintain a declared safe set. | Thesis gives a relative-degree-one form; higher-relative-degree and hybrid cases need distinct treatment. |
| **Barrier function** | A function \(B\) whose sign/level sets encode a declared constraint. | Thesis uses \(B(x)\), but does not fully specify the admissible function class in the excerpted formulation. |
| **Reachability approximation** | A computational/analytical substitute for an exact reachable set. | Must be labelled certified outer, certified inner, sampled, statistical or learned, with error semantics. |
| **Non-holonomic reachability** | Reachability in systems where admissible motion is constrained by a distribution and may include Lie-bracket-generated directions. | Thesis explicitly rejects treating instantaneous tangent directions as a complete account. |
| **Hybrid reset** | A discrete state transition between modes, represented by a reset map. | Thesis writes \(x^+=\phi(x,u_d)\). Flow and jump conditions are distinct. |
| **Multi-horizon assessment** | Evaluation over more than one time horizon. | Thesis does not assume certificates are monotonic in horizon; conflict policy must be specified. |
| **Infeasibility** | Absence of any control satisfying the jointly imposed constraints at a state. | Thesis highlights \(\mathcal U_{\mathrm{safe}}(x)=\varnothing\); slack restores numerical feasibility only by relaxing guarantees. |

## 7. Agency, compatibility and collective dynamics

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **Agency** | Capacity to select and realise meaningful future courses of action within constraints. | Ontology definition; domain-specific operational meaning remains unresolved. |
| **Agency functional** | A mathematical functional representing a declared aspect of future agency. | Candidate notation \(\mathcal A_i\); required properties and interpretation are an open foundational problem. |
| **Reachable-set measure** | A measure of a reachable set, such as a fixed-dimensional Hausdorff measure. | Thesis candidate \(V_B^{(k)}(T)\), not a settled universal agency measure. |
| **Agency preservation** | Retention of a declared sufficient level or structure of future agency under interaction. | Requires baseline, criterion, tolerance and authority. |
| **Compatibility** | A scoped assessment of whether interacting trajectories remain navigable without destroying conditions for viable future agency. | GTCA definition/proposition. Not alignment, agreement, cooperation or absence of conflict. |
| **Navigability** | The existence of admissible trajectories/continuations through the modelled possibility space under declared constraints. | Thesis core concept. It must be assessed through actual reachability, not tangent geometry alone. |
| **Structural asymmetry** | Difference between agents in reachable capacity or another declared agency-related property. | Thesis uses \(\eta_{(A,B)}\) as one diagnostic ratio. It is not a verdict about equity or legitimacy. |
| **Collective dynamics** | Emergent group-level behaviour such as flocking, consensus, milling or swarm transitions. | Thesis 4.4 scope boundary. May invalidate a naive individual-agent abstraction. |
| **Macro-agent abstraction** | Treating a coordinated collective as a higher-order agent for an external interaction while retaining an internal model. | Nested abstraction; does not erase individual safety, heterogeneity or material dissent. |
| **Out-of-abstraction** | A status indicating that the selected model class/level is unsuitable for the phenomenon under consideration. | Thesis certificate status. Distinct from failure of a correctly specified model. |
| **Lifting** | Adding a state dimension, such as timing, communication, separation or institutional structure, to restore navigability. | Thesis proposes a candidate value expression; construction may require a bridge when no seed action is feasible. |

## 8. Epistemics, governance and evidence

| Term | Canonical meaning | Status and formalisation note |
|---|---|---|
| **Observation** | Recorded information about a system. | Declare source, sampling, bias and provenance. |
| **Estimate** | A value/state inferred from observations and a model. | Declare estimator, assumptions, uncertainty and residuals. |
| **Uncertainty** | Incompleteness or variability in state, model, parameters or measurement. | Specify type, bounds/distribution and propagation. |
| **Assumption** | A condition adopted for a model or derivation. | State scope, justification and consequence if false. |
| **Approximation** | A deliberate simplification of model or computation. | State error, conservatism and validity domain. |
| **Certificate** | A scoped statement that specified conditions are supported by declared evidence. | Conditional on model, assumptions, bounds, horizon and governance; never certifies reality itself. |
| **Governance parameter** | A threshold, weight, tolerance, horizon or rule selected by an authority/process. | Requires provenance, authority, sensitivity and review. |
| **Goodhart effect** | Strategic optimisation of a measured indicator in a way that degrades its relationship to the underlying property. | Thesis vulnerability; indicators are measurements, not reality. |
| **Epistemic status** | A label describing the evidential standing of a claim. | Use the controlled vocabulary in the ontology and thesis; do not collapse proposition, assumption, hypothesis and result. |

## 9. Epistemic labels

Use these labels exactly and consistently:

| Label | Meaning |
|---|---|
| **ESTABLISHED RESULT** | Supported by an external source under stated assumptions. |
| **GTCA DEFINITION** | Terminology or structure defined by GTCA. |
| **GTCA PROPOSITION** | A claim advanced by GTCA but not thereby proved. |
| **ASSUMPTION** | A condition required for a model or derivation. |
| **HYPOTHESIS** | A falsifiable claim requiring testing. |
| **INFERENCE** | A reasoned interpretation connecting constructs or sources. |
| **CONJECTURE** | A plausible but unsupported extension. |
| **OPEN QUESTION** | An unresolved matter. |
| **COUNTEREXAMPLE / FAILURE** | Evidence that a claim, model or abstraction fails. |

## 10. Required definition record

Every new formal construct should be introduced with this minimum record:

1. **Name and symbol.**
2. **Epistemic status:** established result, GTCA definition/proposition, assumption, hypothesis, inference, conjecture or open question.
3. **Type:** scalar, vector, covector, set, map, functional, relation, process or other explicit type.
4. **Domain and codomain.**
5. **Units / dimensions**, where applicable.
6. **Temporal scope and horizon.**
7. **Regularity and structural assumptions.**
8. **Dependencies and parameter provenance.**
9. **Operational interpretation and estimator**, if empirical.
10. **Non-equivalences and known failure modes.**
11. **Source, derivation or evidence.**
12. **Version introduced and change history.**

A symbol appearing in an equation is not, by that fact alone, a complete definition.

## 11. Unresolved terms register

The following are deliberately not completed by this glossary:

- The operational semantics, sign convention, units and estimation procedure for \(F_B\).
- The precise mathematical and empirical agency functional \(\mathcal A_i\).
- Necessary and sufficient conditions for a scoped compatibility verdict.
- The quantifier structure of reachable sets under disturbances and multiple agents.
- The domain \(N\) appearing in the reachable-set intersection in the thesis.
- The exact definition and intended role of \(I_A\) in the nominal controller.
- The precise meaning and construction of the \(\chi\)-quantity in the lifting expression.
- The formal class and assumptions for \(\alpha\) in the barrier condition.
- The conditions under which pairwise directed compatibility composes into collective compatibility.
- The evidence threshold for a macro-agent abstraction and each certificate status.

These gaps are research tasks, not invitations to infer a convenient definition.

## 12. Relationship to companion documents

- [Core Ontology](CORE_ONTOLOGY.md): entities, relations, layers and conceptual dependencies.
- [Notation Register](NOTATION.md): symbols, types, domains, conventions and unresolved uses.
- [Fundamental Theory](FUNDAMENTAL_THEORY.md): concise theory entry point.
- [GTCA 4.4 Revised Thesis](../GTCA_4.4_Revised_Thesis.md): versioned source of the current formulation.
- [Research Notes](../RESEARCH_NOTES.md): open questions, cautions and working hypotheses.


## 13. Provisional agency-operational terms

The following terms are used in the candidate construction in [Agency Functional](AGENCY_FUNCTIONAL.md), Sections 14–16. They are **provisional operational vocabulary**, not yet canonical GTCA definitions.

| Term | Provisional meaning | Qualification |
|---|---|---|
| Admissible policy | A control-selection rule respecting the declared control set and information structure. | Policy class, regularity and information constraints are model-specific. |
| Solution set | All trajectories admitted by the declared dynamics for an initial condition, policy and disturbance. | May contain multiple trajectories; existence and regularity must be established. |
| Robustly feasible policy | A policy for which at least one solution exists for every declared disturbance and every such solution satisfies the constraints and terminal condition. | Universal quantification is relative to the declared disturbance set; not a probabilistic guarantee. |
| Outcome partition | A declared partition of task outcomes into materially distinguishable classes. | Resolution and authority require justification and sensitivity analysis. |
| Policy-equivalence relation | Equality of the outcome-partition signatures of two policies for every declared disturbance. | Candidate task-relative quotient; does not establish agent awareness or practical executability. |
| Robust option space | The quotient of robustly feasible policies by the declared policy-equivalence relation. | Candidate object, not an agency functional. |

These terms must retain their provisional status until the candidate construction has survived counterexample analysis and domain-specific operationalisation.


## 14. Structural, epistemic and operational agency terms

These terms preserve distinct layers of the agency ontology. They are not synonyms and must not be collapsed into one option set.

| Term | Working meaning | Boundary |
|---|---|---|
| Structural possibility space | Outcomes/trajectory classes admitted by the declared system's actual dynamics, constraints and physically admissible channels. | Does not imply agent awareness, choice, desirability or robustness. |
| Epistemic access | Relation between an agent's epistemic state and structural possibilities it can identify or represent. | Does not create or erase structural possibilities. |
| Operational access | Possibilities an agent can select and execute with available information, authority, resources and control channels. | Does not exhaust the system's structural possibility space. |
| Latent structural capacity | Structurally available degrees of freedom not presently represented or exploited by the agent. | May still affect system dynamics, resilience and future response. |
| Option discovery | Change in epistemic access to an already existing structural possibility. | Must be distinguished from a physical/institutional intervention that creates a new possibility. |
| Option creation | Change in the system model or actual constraints/dynamics that adds or removes structural possibilities. | Is not merely a change in the agent's knowledge. |

