# GTCA — Fundamental Theory and Definition

**Fundamental proposition: Compatibility is not alignment. It is navigable difference.**

## Core ontology

The typed conceptual vocabulary, entity relations, dependency structure and unresolved foundational definitions are specified in the [GTCA Core Ontology](CORE_ONTOLOGY.md). The ontology clarifies the conceptual architecture; it does not turn provisional constructs into established mathematical results. The [Canonical Mathematical Glossary](GLOSSARY.md) controls terminology, while the [Mathematical Notation Register](NOTATION.md) records symbols, types, known collisions and unresolved definitions against the 4.4 thesis. The open agency-measure problem is developed in the [Agency Functional research specification](AGENCY_FUNCTIONAL.md), which remains provisional and does not amend the thesis.

## Definition

**Geometric Theory of Compatible Agency (GTCA)** is a framework for analysing whether distinct agents, possessing potentially divergent objectives, can navigate a shared possibility space while preserving sufficient viable future agency for their interaction to remain compatible.

Compatibility is not defined by agreement, preference similarity, common values, equal utility or objective alignment. It is analysed through the geometry and dynamics of interaction: whether agents' actions and trajectories interfere; how that interference evolves; which future states remain reachable; whether meaningful agency is preserved; how reliable the measurements are; and whether the selected model represents the phenomenon at the correct level.

Agents need not become alike to remain compatible. They must be able to coexist and act without their interaction destroying the conditions of meaningful future agency.

This is a **GTCA definition**, not an established theorem of mathematics or a result attributed to the foundational literature.

## Core question

Not merely: "Do these agents want the same thing?"

Rather: "Can these agents continue to act, adapt and pursue their respective objectives without interaction eliminating the viable futures that make their agency meaningful?"

Two agents may agree on an outcome while their paths interfere. They may disagree about outcomes while their trajectories remain mutually navigable. Objective similarity is therefore neither a sufficient nor a necessary measure of compatibility in this framework.

## Object of analysis

A GTCA model must declare:

1. Agents and the level of analysis: individual, coalition, institution or collective.
2. State space and the variables required by the decision problem.
3. Objectives, without presuming they are commensurable.
4. Admissible controls and real actuator, institutional and resource constraints.
5. Interactional friction, its measurement model and uncertainty.
6. Dynamics, history, memory and adaptation.
7. Reachability and viability: which future states remain possible.
8. The agency functional and its limitations.
9. Epistemic status: observed, estimated, assumed, approximated or unknown.
10. The abstraction level and why it is appropriate.

A state-space representation is not neutral: omitted variables can conceal the very interference the model purports to measure.

## Layered architecture

### 1. Direction — local interaction

In the well-conditioned geometric regime, GTCA 4.4 defines a metric-dependent directional statistic:

\[
C^{(g)}_{A\to B}(x;v)=
\frac{F_B(v)}{\|F_B\|_{g^*}\,\|v\|_g}.
\]

Here g is the metric, v an admissible action direction, and F_B the interactional friction one-form experienced by B. The statistic is not defined by this expression in the zero-friction or ill-conditioned limit. The thesis supplies a smooth numerical regularisation and requires friction magnitude, reachability and agency evidence to take precedence near the frictionless limit.

The friction one-form is not automatically the differential of a scalar energy. Physical and behavioural interpretations require different admissibility arguments.

### 2. Geometry and dynamics

A local direction is not a complete account of interaction. GTCA must represent how friction, state, memory and adaptation evolve. Where smooth Riemannian geometry is unsuitable, nonsmooth, hybrid, differential-inclusion or control-distribution formalisms may be required. Dynamic metrics require separating genuine capability change from measurement change caused by the metric itself.

### 3. Reachability and viability

The framework asks which states remain reachable under admissible controls and interaction constraints. Local compatibility does not establish long-horizon viability. Non-holonomic bracket effects, delayed tipping, actuator dynamics, hybrid resets, approximation error and horizon selection can change the reachable future.

Any approximation must identify whether it is a certified enclosure, outer approximation, inner approximation, statistical estimate or learned surrogate.

### 4. Agency — future options

The thesis uses reachable-set measure as one candidate representation:

\[
V_B^{(k)}(T)=\mathcal{H}^{k}_{i^*g}
\bigl(R_B(x,T)\cap N\bigr).
\]

For fixed intrinsic dimension, a local condition may be written:

\[
D^+V_B(t)\geq-\delta_{\mathrm{agency}}.
\]

These are conditional modelling constructs. Reachable-set volume is not automatically autonomy, welfare, freedom, legitimacy or equity. Geometric focusing, changing metrics and dimension transitions must be treated separately. The asymmetry ratio is diagnostic, not a normative verdict.

### 5. Epistemics

Friction, objectives, history and reachable sets are rarely known exactly. GTCA requires uncertainty bounds, declared memory representations, residual analysis, sensitivity analysis and adversarial testing where manipulation is plausible. A compatibility indicator is a measurement, not reality itself.

### 6. Governance

Metrics, thresholds, horizons, tolerances and trade-offs encode choices. Mathematical feasibility does not determine who has authority to choose them or whether those choices are legitimate. Parameters require provenance and declared authority. A certificate is conditional on its model, assumptions, approximations, uncertainty bounds and scope; it is not a universal guarantee or legal safe harbour.

### 7. Abstraction and collective dynamics

GTCA 4.4 asks whether individual agents are the correct units of analysis. Flocking, consensus and swarms can exhibit emergent collective dynamics in which reduced individual degrees of freedom may be part of coordinated capability rather than evidence of coercion.

A collective may be modelled as a macro-agent for an external interaction while remaining a multi-agent system internally. This abstraction is legitimate only when material individual safety, heterogeneity and dissent are independently constrained or irrelevant to the declared question.

**Governing rule:** GTCA should model the level at which the relevant incompatibility actually occurs.

## What GTCA is not

GTCA is not, by itself, a universal theory of cooperation, conflict resolution, equity, legitimacy, welfare, consensus, flocking or safety. It does not require shared values or aligned objectives. It does not supply a unique bargaining solution. A viable region may contain Pareto-suboptimal outcomes. A control certificate does not prove that meaningful agency has been preserved.

Compatibility, cooperation, consensus, equity and safety are related but distinct questions.

## Epistemic labels

- **ESTABLISHED RESULT** — supported by an external source under stated assumptions.
- **GTCA DEFINITION** — terminology or structure defined by GTCA.
- **GTCA PROPOSITION** — a claim advanced by GTCA but not thereby proved.
- **ASSUMPTION** — a condition required for a model or derivation.
- **HYPOTHESIS** — a falsifiable claim requiring testing.
- **INFERENCE** — a reasoned interpretation connecting sources or constructs.
- **CONJECTURE** — a plausible but unsupported extension.
- **OPEN QUESTION** — unresolved.
- **COUNTEREXAMPLE / FAILURE** — evidence that a claim, model or abstraction fails.

A cited result must not be represented as proof of GTCA. A GTCA connection is an interpretation unless formally derived.

## Research hypotheses

The 4.4 thesis proposes tests of whether directional compatibility adds predictive value beyond scalar alignment; agency-aware constraints improve prediction or prevention of future-choice collapse; active probing improves prediction at bounded cost; co-adaptation can destabilise interaction absent robust structure; GTCA outperforms scalar and instantaneous-interference baselines where its abstraction is appropriate; and abstraction selection correctly distinguishes individual from collective regimes.

These are hypotheses, not established findings. Each requires operational definitions, matched baselines, uncertainty treatment and explicit refutation criteria.

## Relationship to the thesis

This is the concise conceptual entry point. The full formulation, assumptions, equations, vulnerability matrix, certificate semantics and research programme belong in [GTCA 4.4 — Revised Thesis](../GTCA_4.4_Revised_Thesis.md). When versions diverge, the versioned thesis is authoritative for that version. Update this document deliberately and record the change.
