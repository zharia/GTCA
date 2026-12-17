# GTCA 4.4 — Mathematical Notation Register

**Baseline:** [GTCA 4.4 — Revised Thesis](../GTCA_4.4_Revised_Thesis.md)  
**Companion vocabulary:** [Canonical Mathematical Glossary](GLOSSARY.md)  
**Status:** Inventory and control register. Entries marked unresolved are not silently assigned a mathematical definition.

## 1. Conventions

1. The 4.4 thesis is the source of the notation inventoried here. This register does not amend its equations.
2. A symbol's appearance in an equation does not establish its type, units, domain or regularity. Missing information is marked **not specified** or **open**.
3. Subscripts often identify agents or roles; they do not, by themselves, define a quantifier over agents.
4. \(A\) and \(B\) are agent labels in many expressions, but \(A\) is also used for the added lifting dimension in the thesis. Context must disambiguate them.
5. The metric \(g\) is not assumed fixed: the thesis explicitly permits \(g=g(x,h,t)\).
6. A regularised computational expression is not automatically the same object as its ideal mathematical counterpart.
7. A formula described as conditional, candidate or illustrative must retain that epistemic status.

## 2. Core state and geometry notation

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(M\) | State space. | Space/manifold where smooth Riemannian geometry is appropriate. | General GTCA models may require other structures; manifold assumptions are conditional. |
| \(x\) | State. | \(x\in M\) in the smooth setting. | State sufficiency, units and observability are model-specific. |
| \(g\), \(g_x\) | Metric at a state. | Riemannian metric in the smooth setting. | May depend on \(x,h,t\); provenance and interpretation must be declared. |
| \(g^*\) | Dual metric used for covector norm. | Dual metric structure. | The thesis uses \(\|F_B\|_{g^*}\); precise regularity assumptions are not enumerated. |
| \(T_xM\) | Tangent space at \(x\). | Vector space of local directions. | Local tangent directions do not capture all non-holonomic reachability. |
| \(v\) | Admissible action direction. | \(v\in\mathcal U_A(x)\subseteq T_xM\) in the thesis's displayed setup. | Relationship between control input and tangent vector requires a model-specific map. |
| \(\mathcal U_A(x)\) | Admissible controls/directions for agent \(A\) at state \(x\). | Set. | The thesis writes \(U_A(x)\) in plain text; this register uses calligraphic styling for consistency with the ontology, not as a substantive change. |
| \(t\) | Time variable. | Temporal coordinate. | Continuous-time notation appears in the differential equations; discrete-time cases need separate notation. |
| \(T\) | Reachability/evaluation horizon. | Non-negative horizon/interval endpoint. | The thesis does not prescribe one universal horizon or monotonicity across horizons. |
| \(h\) | History/memory state. | State component. | Sufficiency, update law and forgetting rule are domain-specific. |
| \(k\) | Fixed intrinsic dimension in the agency-measure expression. | Dimension index. | The formula is conditional on fixed dimension; dimension changes require another treatment. |
| \(m\) | A later intrinsic dimension after a dimension change. | Dimension index. | Not interchangeable with \(k\) across raw Hausdorff measures. |
| \(N\) | Set intersected with the reachable set in \(R_B(x,T)\cap N\). | Set, type/domain not specified. | Must be defined before the measure has a concrete application. |
| \(\mathcal H^k\) | \(k\)-dimensional Hausdorff measure. | Measure on an appropriately defined metric space. | Thesis writes \(\mathcal H^k_{i^*g}\); normalization and precise ambient setting are not fully specified. |
| \(i^*g\) | Metric induced/pulled back by a map \(i\), as indicated by pullback notation. | Pullback metric notation. | The map \(i\) is not defined in the thesis excerpt; identify it before using the measure operationally. |
| \(\det g\) | Determinant of metric components in coordinates. | Coordinate representation. | Coordinate-dependent expression used in the metric-volume-rate formula; do not treat it as a scalar independent of chart without context. |
| \(g^{ij}\) | Components of the inverse metric. | Contravariant components in coordinates. | Indices and coordinate conventions must be stated in derivations. |
| \(\partial_t g_{ij}\) | Time derivative of metric components. | Coordinate components. | Appears when the metric varies in time. |

## 3. Interaction and directional compatibility notation

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(A,B\) | Agent labels in directed interaction expressions. | Modelled agents. | \(A\) is overloaded elsewhere as the lifting dimension. |
| \(F_B\) | Interactional friction experienced by agent \(B\). | One-form/covector field. | Domain, units, sign convention, regularity, estimation and physical/behavioural semantics remain open. |
| \(F_B(v)\) | Evaluation of \(B\)'s friction one-form on direction \(v\). | Scalar evaluation at the relevant state. | Sign and interpretation are not fixed by the notation alone. |
| \(E_B\) | Scalar behavioural cost/potential candidate. | Scalar field/function. | The thesis explicitly does not identify friction with its differential. |
| \(d_xE_B\) | Differential of \(E_B\) at \(x\). | Covector. | If \(F_B=dE_B\), it would be exact; this is not assumed. |
| \(d^2E_B=0\) | Exterior derivative applied twice vanishes in the stated differential-form context. | Identity for a sufficiently smooth scalar field/differential. | The thesis uses this to distinguish a potential differential from a general one-form; exactness on a domain has additional global conditions. |
| \(C^{(g)}_{A\to B}(x;v)\) | Metric-dependent directional compatibility statistic. | Scalar statistic in the non-zero, well-conditioned regime. | Directional; not the full compatibility criterion. Undefined by the unregularised formula at zero friction or ill-conditioned cases. |
| \(\|\cdot\|_g\) | Norm induced by metric \(g\) on tangent vectors. | Vector norm. | Applied to \(v\). |
| \(\|\cdot\|_{g^*}\) | Dual norm induced by \(g^*\) on covectors. | Covector norm. | Applied to \(F_B\). |
| \(C_{\mathrm{reg}}\) | Smooth numerical regularisation of the directional statistic. | Scalar estimator/expression. | Uses \(\varepsilon_F,\varepsilon_v\); does not erase limiting-regime distinctions. |
| \(\varepsilon_F\) | Friction regularisation parameter. | Non-negative numerical parameter in the regularised denominator. | Units and scale must be compatible with \(\|F_B\|_{g^*}\); choose by convergence/stability analysis, not universal convention. |
| \(\varepsilon_v\) | Action regularisation parameter. | Non-negative numerical parameter in the regularised denominator. | Units and scale must be compatible with \(\|v\|_g\). |
| \(\mathcal D\) or \(D\) | Admissible distribution in the non-holonomic discussion. | Distribution \(D\subset TM\). | Distinguish from the Dini derivative \(D^+\) and from dynamics. |
| \(f_i,f_j\) | Vector fields used to express non-holonomic dynamics. | Vector fields. | Their regularity and relation to controls must be supplied by the system model. |
| \([f_i,f_j]\) | Lie bracket of vector fields. | Vector field. | Thesis gives \([f_i,f_j]=D_{f_i}f_j-D_{f_j}f_i\); sign convention follows that expression. |
| \(D_{f_i}f_j\) | Directional derivative of vector field \(f_j\) along \(f_i\). | Vector field under suitable smoothness. | Do not confuse this \(D\) with a distribution. |

The central directional expression is recorded exactly as a thesis construct:

\[
C^{(g)}_{A\to B}(x;v)=
\frac{F_B(v)}
{\|F_B\|_{g^*}\,\|v\|_g}.
\]

Its numerical regularisation is:

\[
C_{\mathrm{reg}}=
\frac{F_B(v)}
{\sqrt{\|F_B\|_{g^*}^{2}+\varepsilon_F^{2}}\,
 \sqrt{\|v\|_g^{2}+\varepsilon_v^{2}}}.
\]

The thesis gives precedence near the frictionless limit to friction magnitude, reachability and agency evidence rather than an unstable angular statistic.

## 4. Reachability, agency and asymmetry notation

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(R_i(x,T)\) | Reachable set for agent \(i\) from state \(x\) over horizon \(T\). | Set of states. | Control/disturbance quantifiers, joint constraints and approximation semantics must be supplied. |
| \(R_B(x,T)\cap N\) | Reachable states intersected with a further set \(N\). | Set intersection. | The thesis does not define \(N\); it must not be guessed. |
| \(V_B^{(k)}(T)\) | Candidate fixed-dimension reachable-set measure for agent \(B\). | \(k\)-dimensional Hausdorff measure in the metric \(i^*g\). | Candidate agency representation, not a settled agency functional. |
| \(D^+V_B(t)\) | Upper right Dini derivative of the agency-measure quantity. | Generalised one-sided derivative when defined. | Thesis condition is conditional and local; regularity and time dependence must be specified. |
| \(\delta_{\mathrm{agency}}\) | Allowed agency loss/tolerance in the local inequality. | Governance/model parameter. | Requires authority, units, calibration and sensitivity analysis. |
| \(\eta_{(A,B)}\) | Structural asymmetry ratio. | \(\operatorname{Vol}(R_A)/\operatorname{Vol}(R_B)\) as written. | Volume measure, common comparison space and zero-denominator handling are not specified; not a normative score. |
| \(\operatorname{Vol}(R_A)\) | Volume of agent \(A\)'s reachable set. | Measure/volume. | Must specify metric, dimension, normalization and boundedness. |
| \(\mathcal A_i\) | Candidate agency functional for agent \(i\). | Functional/measure not yet defined. | Ontology signature only; required properties remain open. |

The thesis's candidate expression and local condition are:

\[
V_B^{(k)}(T)=\mathcal H^k_{i^*g}\bigl(R_B(x,T)\cap N\bigr),
\qquad
D^+V_B(t)\geq-\delta_{\mathrm{agency}}.
\]

Do not infer that the second inequality follows from the first without additional dynamics, regularity and comparison assumptions. Do not identify \(V_B^{(k)}\) with the final agency functional.

## 5. Control and optimisation notation

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(B(x)\) | Barrier function evaluated at state \(x\). | Scalar function. | The symbol \(B\) is also an agent label; context must disambiguate. |
| \(\dot B(x,v)\) | Time derivative of barrier along the relevant dynamics/action. | Scalar derivative. | The thesis writes \(\dot B(x,v)\); the underlying plant/dynamics map must be declared. |
| \(\alpha(B(x))\) | Barrier margin term in the relative-degree-one condition. | Scalar function of barrier value. | The thesis does not fully state the function class or assumptions on \(\alpha\); do not silently assume a class-\(\mathcal K\) function. |
| \(\mathcal U_{\mathrm{safe}}(x)\) | Safe-control set at state \(x\). | Set of controls. | Can be empty; joint constraints and actuator limits determine feasibility. |
| \(v_{\mathrm{prev}}\) | Previous action/direction in the nominal smoothing term. | Control/direction variable. | Units and coordinate comparison must match \(v\). |
| \(\mu\) | Control-smoothing weight. | Scalar parameter. | Governance/calibration parameter; not universal. |
| \(I_A\) | Quantity whose directional derivative appears in the nominal controller. | Not specified. | The thesis does not define whether this is an objective, value, information or other function. Resolve before formal derivation. |
| \(dI_A(v)\) | Directional/differential evaluation of \(I_A\) on \(v\). | Scalar if \(I_A\) is differentiable and \(v\) is in its tangent domain. | Depends on the unresolved definition and type of \(I_A\). |
| \(\min_v\) | Minimisation over candidate directions/controls. | Optimisation operator. | Feasible domain, constraints and existence conditions must be stated. |
| \(\varnothing\) | Empty set. | Set-theoretic symbol. | Used to denote safe-control infeasibility. |

The thesis's displayed relative-degree-one condition and nominal controller are:

\[
\dot B(x,v)+\alpha(B(x))\geq 0,
\]

\[
\min_v\left[-dI_A(v)+\mu\|v-v_{\mathrm{prev}}\|_g^2\right].
\]

These expressions are not a complete controller specification. Solver class, feasible set, relative degree, actuator model and infeasibility policy remain explicit requirements.

## 6. Memory, adaptation and active probing notation

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(\dot x\) | Time derivative of state. | State tangent/vector. | Continuous-time formulation. |
| \(f(x,h,u,t)\) | State dynamics. | Vector field or dynamics map. | System class and regularity are application-specific. |
| \(\dot h\) | Time derivative of memory/history state. | Memory-state tangent/vector. | Requires a declared memory space. |
| \(q(x,h,u,t)\) | Memory update dynamics. | Dynamics map. | Sufficiency and forgetting assumptions remain open. |
| \(u\) | Control input in the state/memory dynamics. | Control variable. | Relationship to agent-specific controls must be declared. |
| \(\rho\) | Co-adaptation timescale ratio. | \(\rho=\tau_B/\tau_A\). | The thesis notes \(\rho\approx1\) as a condition where Level-\(k\) truncation needs contraction/error evidence. |
| \(\tau_A,\tau_B\) | Adaptation timescales for agents \(A\) and \(B\). | Positive timescale parameters. | Estimation and interpretation are domain-specific. |
| \(v_{\mathrm{probe}}\) | Probe action/direction used to gain information. | Action/direction. | Its admissibility and cost must be specified. |
| \(I_A\) | Also appears in \(\ker dI_A\) in the probing discussion. | Unresolved information/objective-related map. | Same symbol as the undefined quantity in the nominal controller; likely central ambiguity requiring author resolution. |
| \(\ker dI_A\) | Kernel/null space of the differential of \(I_A\). | Subspace where the differential evaluates to zero. | Only meaningful once the domain/codomain and differentiability of \(I_A\) are specified. |
| \(G_{\mathrm{info}}\) | Information-gain term in the governed probing objective. | Scalar criterion/quantity. | Units, estimator and relation to information theory are not specified. |
| \(\lambda_I\) | Weight on information cost. | Scalar governance parameter. | Requires normalization/provenance/sensitivity; not universal. |
| \(C_{\mathrm{info}}\) | Information-related cost term. | Scalar criterion/quantity. | Not the directional compatibility statistic \(C^{(g)}_{A\to B}\). |
| \(\lambda_J\) | Weight on objective sacrifice. | Scalar governance parameter. | Requires normalization/provenance/sensitivity. |
| \(J_{\mathrm{sacrifice}}\) | Objective-sacrifice term. | Scalar criterion/quantity in the displayed objective. | Exact relation to agent objective \(J_i\) is not specified. |
| \(N\) | Population size in the multi-agent scaling discussion. | Integer/count. | Distinct from \(N\), the undefined set in \(R_B(x,T)\cap N\). This is an explicit symbol collision in the thesis. |

The thesis gives:

\[
\dot x=f(x,h,u,t),\qquad \dot h=q(x,h,u,t),
\]

\[
\rho=\frac{\tau_B}{\tau_A},
\]

\[
\max\left[G_{\mathrm{info}}-\lambda_I C_{\mathrm{info}}
-\lambda_J J_{\mathrm{sacrifice}}\right].
\]

The two uses of \(N\) (set versus population size) and the multiple uses of \(I_A\) should be resolved in a future thesis revision.

## 7. Metric evolution, thermodynamics and hybrid transitions

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(g(x,h,t)\) | State/history/time-dependent metric. | Metric field family. | Declare differentiability and coordinate chart. |
| \(g_{ij}\) | Metric tensor components. | Covariant coordinate components. | Coordinate representation. |
| \(\partial_t g_{ij}\) | Time derivative of metric components. | Coordinate components. | Used to separate metric-induced volume change. |
| \(\sqrt{\det g}\) | Coordinate volume-density factor. | Density in a coordinate chart. | Its derivative alone is not a coordinate-free agency statement. |
| \(S_{\mathrm{gen}}\) | Entropy generation quantity. | Physical thermodynamic quantity. | Only relevant in physical applications; constitutive/thermodynamic model required. |
| \(\dot S_{\mathrm{gen}}\geq0\) | Non-negative entropy-generation condition. | Physical admissibility inequality. | GTCA does not derive this law; domain physics supplies it. |
| \(x^+\) | Post-reset state. | State after a discrete transition. | Distinct from continuous-time derivative. |
| \(\phi(x,u_d)\) | Reset map. | Map from pre-reset state and discrete input to post-reset state. | Guard, domain and codomain must be specified. |
| \(u_d\) | Discrete control/input associated with reset. | Discrete input. | Application-specific. |
| \(\chi_\gamma^{(M\times A)}\), \(\chi_\gamma^M\) | Quantities compared before and after lifting the state space. | Not specified. | The thesis does not define \(\chi\), its dependence on \(\gamma\), or whether it is topological, geometric or another invariant/measure. |
| \(\Delta\Phi(A)\) | Candidate net value of adding a lifting dimension \(A\). | Scalar difference/trade-off expression. | Depends on unresolved \(\chi\), cost and weight semantics. |
| \(\operatorname{Cost}(A)\) | Cost of constructing/using the added dimension. | Cost functional/quantity. | Units and valuation are domain/governance-specific. |
| \(\lambda\) | Weight on lifting cost in the displayed trade-off. | Scalar parameter. | Distinct from \(\lambda_I,\lambda_J\); interpretation and normalization are contextual. |

The metric-rate expression is:

\[
\frac{d}{dt}\sqrt{\det g}
=\frac12\sqrt{\det g}\,g^{ij}\partial_t g_{ij}.
\]

The lifting expression is:

\[
\Delta\Phi(A)=
\left[\chi_\gamma^{(M\times A)}-\chi_\gamma^M\right]
-\lambda\operatorname{Cost}(A).
\]

Neither expression by itself defines a universal agency measure or a universally optimal lifting choice.

## 8. Collective, coordination and hypothesis notation

| Symbol | Meaning in GTCA 4.4 | Type / domain indicated by source | Convention, limitation or open point |
|---|---|---|---|
| \(N\) | Number of agents in a multi-agent system. | Positive integer/count. | Collides with the set \(N\) in the reachable-measure expression. |
| \(\Delta J_{\mathrm{coop}}\) | Improvement sought by a separate coordination layer. | Change in a cooperative objective. | Not part of compatibility itself; objective and baseline must be specified. |
| \(\mathcal H\) / hypergraph | Higher-order interaction structure. | Hypergraph/network structure. | Sparsification cannot rely solely on interaction magnitude. |
| \(\varepsilon_{\mathrm{mf}}\) | Mean-field residual/tolerance. | Approximation parameter. | Thesis names it in parameter governance; exact estimator and bound are not specified. |
| \(\varepsilon_{\mathrm{proj}}\) | Projection residual/tolerance. | Approximation parameter. | Requires adversarial low-variance-mode testing. |
| \(\delta_{\mathrm{agency}}\) | Allowed agency loss. | Tolerance/parameter. | Same parameter as in the Dini inequality. |
| \(H1\)–\(H6\) | Six falsifiable GTCA hypotheses. | Claim identifiers. | Each has an explicit refutation criterion in the thesis; they are not results. |
| \(QP\) | Quadratic-program solver class. | Optimisation method. | The thesis warns normalised directional constraints may be non-convex; QP use requires qualification. |
| Level-\(k\) | Bounded-depth strategic reasoning approximation. | Modelling/algorithmic convention. | Thesis requires contraction or bounded modelling-error evidence when adaptation timescales are comparable. |

## 9. Explicit symbol collisions and unresolved notation

| Symbol / expression | Collision or gap | Required resolution |
|---|---|---|
| \(A\) | Agent label in \(A\to B\); added state dimension in lifting expression. | Use a distinct symbol for the lifting dimension in a future revision (for example, a clearly declared \(\mathsf L\)); do not silently change 4.4. |
| \(B\) | Agent label \(B\); barrier function \(B(x)\). | Distinguish by syntactic context or rename barrier function in a future revision. |
| \(C\) | Directional compatibility statistic; \(C_{\mathrm{info}}\) information cost. | Preserve full subscripts/superscripts; never use bare \(C\) where ambiguity matters. |
| \(D\) | Non-holonomic distribution; \(D^+\) upper Dini derivative; \(D_f\) directional derivative. | Use explicit decorated forms and define each operator. |
| \(F\) | Friction one-form \(F_B\); generic functions/vector fields may also be denoted \(f\). | Preserve case and subscript; specify type at each introduction. |
| \(g\) | Metric and metric components. | State when \(g\) denotes tensor field versus coordinate matrix/components. |
| \(I_A\) | Appears in both nominal controller and active probing, but is not defined. | Author-level semantic decision required before formalisation. |
| \(N\) | Set in \(R_B(x,T)\cap N\); population count in multi-agent scaling. | Use distinct symbols in a future revision and define both. |
| \(V\) | Candidate reachable-set measure; viability notation also appears in ontology signature as \(\mathcal V\). | Preserve calligraphic and indexed forms; do not conflate agency measure and viability set. |
| \(A\) in \(\Delta\Phi(A)\) | Lifting dimension and possibly agent label. | Resolve as above. |
| \(\chi_\gamma\) | Used in lifting expression without definition. | Define object, type, domain, codomain and dependence before derivation. |
| \(N\) in reachable measure | Set is not identified. | State whether target, admissible region, constraint set or another object; do not infer. |
| \(i\) in \(i^*g\) | Pullback map is not introduced. | Define map and geometric spaces. |
| \(I_A\) | No declared domain/codomain or interpretation. | Define whether objective, information, value or another construct; separate meanings if necessary. |
| \(\alpha\) | Barrier margin function appears without full class specification. | State regularity, monotonicity and domain/codomain assumptions in the applicable theorem. |
| \(\operatorname{Vol}\) | Volume measure in asymmetry ratio unspecified. | Declare common metric, dimension, normalization and treatment of unbounded/zero-volume sets. |
| \(\mathcal U_A(x)\) vs \(U_A(x)\) | Plain and calligraphic typography varies between thesis and ontology. | Treat as the same intended admissible-control object unless a future revision explicitly distinguishes them. |

## 10. Minimal notation record for new work

For every new symbol, record:

- symbol and canonical name;
- mathematical type;
- domain and codomain;
- units/dimensions;
- index/subscript meaning;
- regularity assumptions;
- temporal scope;
- dependencies and parameter provenance;
- first defining equation;
- epistemic status;
- known collisions and deprecated aliases.

Do not reuse a symbol merely because it is conventional in another field. Local consistency and explicit typing take precedence.

## 11. Versioning rule

This register describes GTCA 4.4. If a later thesis version changes a symbol or equation:

1. retain the 4.4 entry as historical provenance;
2. add the new version-specific meaning;
3. record whether the change is typographical, semantic or mathematical;
4. identify all affected derivations, claims and code;
5. do not silently back-port later meanings into 4.4.



## 12. GTCA-specific Malayalam symbol namespace

GTCA-specific opaque identifiers are governed by [the Malayalam Symbol Registry](MALAYALAM_SYMBOLS.md). These glyphs identify GTCA construct families only; they are not operators and do not replace conventional mathematical notation. Their assignments remain provisional until the registry's formal-definition and acceptance requirements are met.

