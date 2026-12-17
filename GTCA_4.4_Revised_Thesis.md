# GTCA 4.4 — Geometric Theory of Compatible Agency

**Compatibility is not alignment. It is navigable difference.**

**Craig Peacock**  
**August 2026**

## Abstract

GTCA 4.4 proposes that compatibility between agents need not require agreement, common values, or convergent objectives. Its central claim is that compatibility is a property of trajectories through a shared possibility space: distinct agents may remain distinct while pursuing their own objectives, provided their interaction remains sufficiently navigable and does not destroy the other's viable future agency.

Version 4.4 incorporates the mathematical, computational, control-theoretic, epistemic, topological, thermodynamic, hybrid-system, governance and strategic objections previously raised against GTCA 4.1–4.3, and adds an explicit boundary for collective dynamics such as flocking, consensus and swarm behaviour.

The resulting theory is narrower and stronger. GTCA is not a universal theory of cooperation, equity, safety, consensus, flocking or conflict resolution. It is a framework for analysing navigability under persistent difference, while explicitly testing whether the individual-agent abstraction remains valid.

## 1. Introduction and Epistemic Scope

Most theories of cooperation begin by asking how different agents can be brought toward a common objective. GTCA begins when they remain different.

A marriage, firm, institution, market, political system, human-AI relationship or robotic collective may contain agents whose objectives do not coincide and need not be made to coincide. The relevant question is whether difference can remain navigable.

Two agents may agree about an outcome while their paths interfere. Conversely, they may disagree about outcomes while possessing trajectories that coexist well. Compatibility is therefore treated as a property of motion through a possibility space rather than as a similarity score between preferences.

GTCA separates mathematical identities, modelling assumptions, algorithmic mechanisms, falsifiable hypotheses and conjectures. Sophisticated notation does not convert an assumption into a theorem.

GTCA 4.4 adds an explicit abstraction-validity question: is the phenomenon actually an individual-agent compatibility problem? A dense flock can be a counterexample. Treating every member of an emergent collective as an independent negotiation problem can manufacture apparent agency conflicts that are properties of the wrong level of description.

## 2. Core Proposition

Compatibility is not alignment. It is navigable difference.

Compatibility is not equality of objectives, equality of utilities, or absence of interaction. It is the existence of trajectories through which agents can continue to pursue their modelled objectives without interaction destroying the conditions required for future movement.

The framework asks, in sequence:

Direction — does an action interfere?  
Dynamics — how does interference evolve?  
Viability — what future trajectories remain?  
Agency — does the other retain meaningful options?  
Epistemology — how certain are these measurements?  
Abstraction — are we modelling the system at the correct level?

The final question prevents GTCA from becoming a dogma. Compatibility is a framework for navigability, not a command to preserve maximal individual differentiation in every system.

## 3. Local Geometry of Compatible Agency

Let M be a state space with metric g_x where smooth Riemannian geometry is appropriate. Agent A has admissible controls U_A(x).

x ∈ M,   v ∈ U_A(x) ⊆ T_xM

Let F_B be the interactional friction one-form experienced by B. A scalar behavioural cost may exist, but GTCA does not identify friction with its differential:

F_B ≠ d_x E_B,   d²E_B = 0.

Physical applications must impose passivity or thermodynamic admissibility; behavioural applications require empirical interpretation.

For non-zero, well-conditioned friction and action:

C^(g)_(A→B)(x;v) =
F_B(v) / (||F_B||_(g*) ||v||_g).

Near zero friction, the angular statistic is treated as undefined rather than forcing a discontinuous threshold. A smooth numerical regularisation may be used:

C_reg =
F_B(v) /
[sqrt(||F_B||²_(g*)+ε_F²) sqrt(||v||²_g+ε_v²)].

Near the frictionless limit, friction magnitude, reachability and agency evidence take precedence over an unstable angular statistic.

Active-subspace projection is explicitly treated as lossy. Low-variance nonlinear modes, null-space coercion and higher-order effects must be bounded or declared outside scope.

## 4. Non-Holonomic and Higher-Order Reachability

In non-holonomic systems, admissible motion is governed by a distribution D ⊂ TM. Reachability can depend on Lie brackets:

[f_i,f_j] = D_(f_i)f_j − D_(f_j)f_i.

A first-order friction-neutral action can participate in a bracket-generated trajectory that later changes another agent's reachable set. GTCA therefore cannot claim completeness for wheeled robots, underactuated systems, attitude control or similar domains unless the admissible distribution and relevant Lie closure are included.

Navigability means actual reachable geometry, not merely instantaneous tangent geometry.

## 5. Agency Preservation and Dynamic Dimension

A sequence of locally mild actions can progressively eliminate another agent's future options. For fixed intrinsic dimension k:

V_B^(k)(T) = H^k_(i*g)(R_B(x,T) ∩ N)

and a local condition may be written:

D⁺V_B(t) ≥ −δ_agency.

This is conditional, because exact reachable sets are generally unavailable in real time and volume can change for reasons unrelated to coercion.

GTCA separates interaction-induced contraction, geometric focusing such as conjugate points and caustics, and metric-induced measurement change.

If the intrinsic dimension changes from k to m, raw Hausdorff measures cannot simply be differentiated across the transition. A dimension-aware agency functional, stratified measure or normalised capacity is required.

The asymmetry ratio η_(A,B)=Vol(R_A)/Vol(R_B) diagnoses structural asymmetry. It does not determine equity or legitimacy. Viability is not equity.

## 6. Viability, Control and Solver Qualification

For a relative-degree-one system:

Ḃ(x,v)+α(B(x)) ≥ 0.

A nominal controller may be:

min_v [−dI_A(v)+μ||v−v_prev||²_g].

However, normalised directional constraints can be non-convex. The controller therefore must declare whether it uses a convex QP, conservative convexification, nonlinear optimisation, receding-horizon method or heuristic.

Higher relative-degree systems require higher-order barrier constructions or equivalent dynamic treatment. Actuator lag, inertia and force/torque dynamics must be represented before certification.

Competing barriers and actuator limits can make U_safe(x)=∅. Implementations must define priority, relaxation, fallback, negotiation or explicit non-navigability. Slack variables restore feasibility by degrading guarantees; they do not preserve them for free.

Sliding-mode execution is optional. High-frequency switching can itself become interactional friction and must enter the residual model where used.

## 7. Reachability, Horizons and Non-Ergodicity

Exact reachable sets in nonlinear multi-agent systems can be computationally prohibitive. GTCA therefore requires an approximation hierarchy: certified enclosures where feasible; outer approximations for conservative safety reasoning; inner approximations for known viable actions; and statistical or learned surrogates for large stochastic systems.

Short horizons can miss delayed collapse. Long horizons can become computationally diffuse. Multi-horizon certificates are not assumed monotonic, so a policy must specify safety-critical horizons and resolve conflicting certificates without receding-horizon thrashing.

Non-ergodic systems can enter delayed tipping basins while remaining locally compatible. Scenario stress testing and long-horizon analysis are candidate extensions, not automatic cures.

## 8. History, Epistemics and Co-Adaptation

GTCA represents memory through:

ẋ=f(x,h,u,t),   ḣ=q(x,h,u,t).

Finite history embeddings are approximations; indefinitely accumulating history is computationally unbounded. A declared memory representation, forgetting rule or sufficient-statistic assumption is required.

Co-adaptation is represented by ρ=τ_B/τ_A. When ρ≈1, Level-k truncation is conditional and requires evidence of contraction or bounded modelling error.

Active probing exposes an epistemic catch-22. v_probe∈ker dI_A may collapse to zero in full-rank objective landscapes, while information friction is partly unknown precisely because probing is required.

GTCA therefore permits governed objective sacrifice:

max [G_info − λ_I C_info − λ_J J_sacrifice].

The weights are exchange conventions between incommensurable quantities, not universal constants. They require normalisation, provenance and sensitivity analysis.

## 9. Multi-Agent Scaling

Higher-order interactions may require directed hypergraphs, but exhaustive enumeration is generally impossible. Sparsification based solely on interaction magnitude is unsafe because weak edges can be structural bridges. Topology, centrality, uncertainty and perturbation sensitivity must therefore enter pruning decisions.

Mean-field reduction can be useful at large N, but it is an aggregate approximation. It can suppress individual anomalies, small groups and asymmetric power, so it cannot by itself constitute an individual agency guarantee. Residual analysis and outlier safeguards are required.

## 10. Collective Dynamics: Flocking, Consensus and Swarms

GTCA 4.4 introduces an explicit collective-dynamics boundary.

Flocking and consensus systems can generate coherent macroscopic motion from simple local rules. Their defining phenomenon is emergent order: agents may deliberately reduce relative velocity, become tightly coupled, and surrender some individual degrees of freedom in exchange for collective capability.

This exposes an alignment paradox if individual GTCA agency is applied naively. A reduction in an individual's relative-motion space may be coercion, but it may also be voluntary coordination, an imposed formation constraint, a control law, or an emergent collective mode.

Therefore:

reduced individual freedom ≠ agency violation.

GTCA must distinguish imposed restriction from endogenous or mutually selected coordination.

Dense swarms introduce five further limits:

1. Hypergraph churn. Neighbour sets change rapidly, making exhaustive higher-order friction estimation impractical.
2. Mean-field failure near phase transitions. Flock splitting, milling and abrupt order-disorder transitions can make individual residuals exceed aggregate bounds.
3. Projection blindness. Low-amplitude orthogonal modes can carry collective information despite low variance.
4. Barrier infeasibility. Dense packing can make pairwise safety constraints jointly infeasible.
5. Wrong abstraction. The swarm may be better represented as a macro-agent with internal collective dynamics.

The macro-agent principle is therefore introduced:

When intra-collective dynamics are intentionally coordinated, strongly coupled, and substantially regular relative to the external interaction of interest, the collective may be modelled as a higher-order agent. GTCA then evaluates the collective's external navigability while a separate collective-dynamics model governs internal cohesion and consensus.

This is not permission to erase individual agency. The abstraction is valid only where individual safety, heterogeneity and material dissent are either independently constrained or irrelevant to the declared question.

A flock navigating an external obstacle can therefore be one macro-agent while remaining a multi-agent system internally. GTCA modelling is nested rather than ontologically singular.

The governing rule is:

GTCA should model the level at which the relevant incompatibility actually occurs.

## 11. Dynamic Metrics and Governance

If g=g(x,h,t), measured volume changes partly because the metric itself changes:

d/dt sqrt(det g)
= 1/2 sqrt(det g) g^(ij) ∂_t g_ij.

GTCA must separate genuine capability change from metric-induced measurement change. Christoffel symbols and covariant derivatives matter where trajectories or accelerations are modelled on a dynamic metric.

A social metric is a modelling choice. Its observables, transformations, justification, uncertainty and governance authority must be declared.

Full disclosure can expose strategy; full secrecy defeats audit. Privacy-preserving audit, cryptographic attestation and trusted measurement are candidate engineering mechanisms rather than axioms.

## 12. Thermodynamic Admissibility

In physical applications, arbitrary inexact one-forms can encode impossible dynamics. Dissipation must respect the relevant physical model, including passivity and entropy production where applicable:

Ṡ_gen ≥ 0.

GTCA does not derive thermodynamics. It requires the physical model to constrain the friction field.

Behavioural friction is not automatically thermodynamic friction. The same formalism may describe organisational or psychological resistance without claiming literal entropy production.

## 13. Hybrid Systems

Continuous differential geometry does not by itself describe hybrid systems. For a reset x⁺=φ(x,u_d), the jump receives its own conditions:

B(x) ≥ 0 on flows,
B(φ(x,u_d)) ≥ 0 on admissible jumps.

Agency measures require a declared cross-mode mapping. A discrete reset is not an infinite derivative to be interpreted by a continuous Dini condition; it is a different class of transition.

## 14. Coordination and Bargaining

Compatibility is not cooperation.

A mutually viable region can contain Pareto-suboptimal equilibria. A separate coordination layer may seek ΔJ_coop>0, but the interior of the viable region can itself be a bargaining game involving holdout tactics, threat points, asymmetric information and deception.

GTCA does not manufacture a unique bargaining solution. Geometry defines the feasible arena; bargaining theory, mechanism design and institutions determine how surplus is negotiated.

## 15. Minimal Lifting and the Bootstrap Constraint

When local navigability fails, GTCA permits an additional state dimension A representing timing, communication, spatial separation, institutional structure or resource partitioning:

ΔΦ(A)=[χ^(M×A)_γ−χ^M_γ]−λCost(A).

But if U_A(x)=∅, agents may be unable to construct the very dimension that would make U_A non-empty. Lifting therefore requires a bridge: a third party, existing institution, low-risk seed action, temporary relaxation, escrow, communication mechanism or transition protocol. Without a bridge, the result is non-navigability.

## 16. Goodhart, Adversarial Behaviour and Liability

Once compatibility indicators become targets, strategic agents may optimise the indicator rather than the underlying property. Observable state can be manipulated, hidden dimensions can be omitted, and measured volume can be preserved while unobserved agency is reduced.

GTCA therefore treats C, V and related quantities as measurements, not reality itself. Adversarial perturbation tests, hidden-state audits, residual analysis and distribution-shift testing are required where manipulation is plausible.

A compatibility certificate is not a legal safe harbour. It asserts only that specified mathematical and empirical conditions held within declared bounds. Residual risk and deployment responsibility remain external governance questions.

## 17. Parameter Governance

GTCA contains λ, μ, δ_agency, ε_F, ε_v, approximation tolerances and horizons. Agents may disagree about these just as they disagree about objectives. Parameter selection is therefore part of governance.

δ_agency — allowed agency loss: governance and sensitivity analysis.  
ε_F — friction regularisation: convergence and chattering analysis.  
μ — control smoothing: closed-loop sensitivity.  
T — reachability horizon: explicit multi-horizon policy.  
λ — lifting trade-off: domain-specific valuation.  
ε_mf — mean-field residual: calibration and phase-transition stress testing.  
ε_proj — projection residual: adversarial low-variance-mode testing.

There is no universal geometry-internal law assigning normative values to these quantities. Numerical parameters require numerical validation; normative parameters require governance.

## 18. Epistemic Status and Certificates

GTCA 4.4 uses scoped status:

CERTIFIED-SCOPE — declared conditions support the specified claim.  
BOUNDED — conservative evidence exists but full certification is unavailable.  
EXPLORATORY — action proceeds under an explicitly accepted residual-risk policy.  
UNVERIFIED — evidence is insufficient for the requested claim.  
FAILED — a required condition is known to be violated.  
OUT-OF-ABSTRACTION — the model class is not appropriate to the phenomenon.

OUT-OF-ABSTRACTION is important: a flocking system need not be a failed GTCA system. It may simply require a collective-dynamics model at the relevant level.

A certificate never certifies reality itself. It is conditional on the declared model, metric, approximations, uncertainty bounds, plant dynamics, horizon and governance parameters.

## 19. Falsifiability

H1 — Directional compatibility adds predictive value beyond scalar alignment. Refutation: matched experiments show no incremental predictive value or consistent harm.

H2 — Agency-aware constraints improve prediction or prevention of future-choice collapse. Refutation: they fail to improve or reliably worsen collapse.

H3 — Active probing improves prediction at bounded cost. Refutation: probing is systematically dominated or yields no net information benefit.

H4 — Strong co-adaptation can destabilise interaction absent robust or dissipative structure. Refutation: comparable systems remain stable without the claimed structure.

H5 — In domains where individual navigable difference is the correct abstraction, GTCA outperforms scalar or instantaneous-interference baselines. Refutation: the added geometry provides no robust predictive or control benefit.

H6 — The abstraction-selection rule correctly separates individual compatibility problems from collective-regime problems. Refutation: competing levels of description consistently predict the phenomenon better.

Counterexamples remain central: strict zero-sum systems without beneficial lifting, delayed tipping, adversarial observability, topological fracture, non-holonomic bracket effects, strategic metric manipulation, hybrid resets, non-passive friction and collective phase transitions.

## 20. Integrated Vulnerability Matrix

Geometry — singularities, dynamic metrics, caustics: regularisation, metric-rate decomposition and geometric correction.

Control — non-convexity, infeasibility, relative degree: solver qualification, explicit fallback policy and higher-order CBFs.

Reachability — curse of dimensionality and horizon conflict: approximation hierarchy and temporal policy.

Non-holonomic systems — Lie-bracket reachability: distribution-aware analysis.

History — memory explosion: declared memory representation and residual analysis.

Multi-agent scaling — hypergraph explosion and unsafe pruning: structural sparsification and individual safeguards.

Collective dynamics — flocking, consensus, phase transitions and dense packing: regime detection, collective observables and nested macro-agent abstraction.

Epistemics — probing catch-22, Level-k regress and adversarial masking: robust exploration and adversarial tests.

Governance — parameter conflict, metric gerrymandering and privacy: provenance and privacy-preserving audit.

Strategy — bargaining traps and Goodhart effects: separate coordination and adversarial metric validation.

Physics — non-passive friction: physical admissibility gate.

Hybrid systems — discrete resets: flow/jump conditions.

Liability — certificate moral hazard: conditional certificate semantics.

The crucial 4.4 change is that some failures are not implementation bugs. They are abstraction failures.

## 21. Human-AI and Organisational Instantiation

Human-AI systems remain natural GTCA candidates because humans and artificial agents can possess distinct objectives, different adaptation timescales and asymmetric observability.

Automation can preserve immediate task performance while narrowing human interpretive agency over time. GTCA treats this as a potential agency-volume problem rather than assuming that low instantaneous interference proves compatibility.

Organisations can, however, enter collective regimes. Teams may standardise behaviour; markets may coordinate; autonomous fleets may form tightly coupled formations. GTCA must therefore identify whether the relevant unit is the individual, institution, coalition or collective.

## 22. Synthesis

GTCA is best understood as a layered framework:

Direction — does this action interfere?  
Geometry — what does interference mean?  
Dynamics — how does interaction evolve?  
Reachability — what future trajectories remain?  
Agency — can the other still move later?  
Epistemology — can the measurements be trusted?  
Governance — who chooses the metric, parameters and residual-risk policy?  
Abstraction — are we modelling the right system?

Compatible Agency is a conceptual conjunction of navigable difference, viability, agency preservation, epistemic robustness and abstraction validity. It is not an additive numerical identity.

The scarce resource is not agreement. It is navigable degrees of freedom — but in a coordinated collective, surrendering individual degrees of freedom may be the mechanism by which a higher-order system acquires new capability. The question is therefore not merely how much individual freedom remains, but what system has emerged, what agency remains at each level, and whether the transition is viable and legitimately governed.

## 23. Research Programme

Stage I — Formalisation: define domain-specific state spaces, controls, friction fields, agency measures, collective observables, metrics and governance parameters.

Stage II — Geometric validation: test regularisation, metric dependence, active-subspace residuals, non-holonomic reachability, caustics and dimension transitions.

Stage III — Estimation: develop robust estimators for friction, history, uncertainty and adversarial observation.

Stage IV — Control: implement solver selection, higher-order CBFs, infeasibility handling, hybrid reset conditions and approximation budgets.

Stage V — Collective validation: compare individual-agent GTCA, mean-field, consensus/flocking and macro-agent models across density regimes and phase transitions.

Stage VI — Empirical falsification: compare scalar alignment, instantaneous interference and GTCA under matched objectives and controlled directional geometry.

Stage VII — Coordination: integrate bargaining and mechanism design after compatibility has been separately validated.

Stage VIII — Governance: define metric provenance, parameter authority, audit mechanisms and residual-risk policy.

Stage IX — Abstraction validation: test whether the selected modelling level predicts the phenomenon better than competing levels.

## 24. Conclusion

GTCA began with a simple objection to a powerful assumption: that compatibility requires agents to become aligned.

Version 4.4 retains that objection while becoming more severe about what follows from it.

A local angle is not enough.  
A volume derivative is not enough.  
A CBF-QP is not enough.  
A certificate is not enough.  
A mean-field approximation is not enough.  
A viable region is not enough.  
And individual agency is not always the correct level of analysis.

What remains is the central insight.

Compatibility can be treated as a problem of navigability: whether agents possessing distinct objectives can move through a shared possibility space without destroying one another's viable future agency.

Geometry gives direction and distance.  
Dynamics gives history and adaptation.  
Reachability gives the future.  
Epistemology gives uncertainty.  
Governance determines acceptable measurements and risks.  
Abstraction determines which system we are actually talking about.

The theory does not promise harmony. It offers a way to describe the conditions under which harmony is unnecessary — and a way to recognise when the concept of individual compatibility must yield to a higher-order collective dynamic.

Compatibility is not alignment.  
It is navigable difference.

Craig Peacock

## Appendix A — Core Mathematical Primitives

d²E_B = 0  
F_B ≠ d_xE_B  
C^(g)_(A→B)=F_B(v)/(||F_B||_(g*)||v||_g) [well-conditioned regime]  
C_reg=F_B(v)/[sqrt(||F_B||²_(g*)+ε_F²)sqrt(||v||²_g+ε_v²)]  
V_B^(k)(T)=H^k_(i*g)(R_B(x,T)∩N)  
D⁺V_B≥−δ_agency [fixed intrinsic dimension]  
ẋ=f(x,h,u,t), ḣ=q(x,h,u,t)  
ρ=τ_B/τ_A  
Ḃ+α(B)≥0 [relative degree 1 only]  
B(x⁺)≥0 [hybrid reset]  
η_A,B=Vol(R_A)/Vol(R_B)  
ΔΦ(A)=[χ^(M×A)_γ−χ^M_γ]−λCost(A)

Collective-regime detection is domain-specific and is not asserted here as a universal theorem.

## Appendix B — Formal Assumptions

A1. The state representation is sufficiently expressive for the declared decision problem.  
A2. Dynamics use the appropriate smooth, nonsmooth, hybrid, differential-inclusion or control-distribution formalism.  
A3. Admissible controls and actuator limits are explicit.  
A4. The metric is declared, justified and auditable to the required degree.  
A5. Friction estimates carry uncertainty bounds.  
A6. Reachability measures use the appropriate intrinsic, stratified or normalised capacity.  
A7. Computational approximations carry error, robustness or calibration analysis.  
A8. Normative claims are not inferred from mathematical feasibility alone.  
A9. Non-holonomic systems use the admissible distribution and relevant Lie closure.  
A10. Dynamic metrics are separated from genuine capability changes.  
A11. Physical friction satisfies relevant passivity and thermodynamic constraints.  
A12. Hybrid systems include flow and jump conditions.  
A13. Parameter choices have provenance and declared authority.  
A14. Certificates are conditional and scope-qualified.  
A15. Approximation is never silently substituted for exactness.  
A16. Collective regimes are not forced into an individual-agent ontology without validation.  
A17. Macro-agent abstraction does not erase material individual safety or agency constraints.  
A18. Regime transitions and phase changes are stress-tested.  
A19. Residuals from projection, mean-field reduction and sparsification are bounded or declared.  
A20. The selected abstraction level is itself a falsifiable modelling choice.

## Appendix C — Certificate Semantics

GTCA certificates assert bounded claims under declared assumptions. They do not certify reality itself.

A certificate may fail under model misspecification, distribution shift, hidden state, adversarial manipulation, metric error, approximation error, unmodelled collective dynamics or violated assumptions.

CERTIFIED-SCOPE therefore means precisely what it says. It is not a universal safety guarantee, legal safe harbour, equity certification or proof that no unobserved coercion exists.

OUT-OF-ABSTRACTION is distinct from FAILED: the latter means a required condition is violated; the former means that the phenomenon belongs to another modelling regime.

## Appendix D — Selected Foundations

GTCA sits at the intersection of differential and Riemannian geometry, non-holonomic controllability, optimal control, control-barrier functions, reachability, hybrid systems, game theory, numerical optimisation, collective dynamics, bounded rationality and human-AI organisational research.

Relevant foundations include Chow and Rashevskii on non-holonomic controllability; Riemannian geometry and Morse theory on conjugate points; thermodynamic foundations of dissipation; hybrid dynamical systems; numerical optimisation; equilibrium and bargaining theory; and the literature on flocking, consensus and mean-field collective dynamics.

Bibliographic metadata should be verified against the final source library before formal academic submission.
