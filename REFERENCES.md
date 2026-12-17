# GTCA — Foundational References

Selective initial bibliography. Inclusion means a source is relevant to investigate; it does not imply that its authors endorse GTCA. Each source establishes only what its authors actually prove or report.

## Viability, reachability and control

### Aubin — Viability theory

Jean-Pierre Aubin. *Viability Theory*. Birkhäuser, 2009 edition.  
https://doi.org/10.1007/978-0-8176-4910-4  
Publisher: https://link.springer.com/book/10.1007/978-0-8176-4910-4

**GTCA relevance:** Viable sets, viability kernels, controlled invariance and trajectories that remain within constraints. Relevant to the question of whether agents retain admissible future trajectories.

**Boundary:** Does not define compatible agency, GTCA friction or normative agency preservation. GTCA must specify its own states, controls, constraints and interpretation of viable options.

### Ames, Xu, Grizzle and Tabuada — Control barrier functions

Aaron D. Ames, Xiangru Xu, Jessy W. Grizzle and Paulo Tabuada. “Control Barrier Function Based Quadratic Programs for Safety Critical Systems.” *IEEE Transactions on Automatic Control* 62(8), 2017, 3861–3876.  
https://doi.org/10.1109/TAC.2016.2638961  
Institutional record: https://authors.library.caltech.edu/records/jnhr0-1ww05

**GTCA relevance:** Forward-invariance safety conditions expressed through control barrier functions and combined with performance objectives in optimisation-based controllers.

**Boundary:** CBF guarantees are conditional on model and assumptions. They do not establish preservation of another agent's agency, fairness or feasibility of a multi-agent GTCA controller.

### Xu, Tabuada, Grizzle and Ames — Robust CBFs

Xiangru Xu, Paulo Tabuada, Jessy W. Grizzle and Aaron D. Ames. “Robustness of Control Barrier Functions for Safety Critical Control.” *IFAC-PapersOnLine* 48(27), 2015, 54–61.  
https://doi.org/10.1016/j.ifacol.2015.11.152  
Preprint: https://arxiv.org/abs/1612.01554

**GTCA relevance:** Disturbances, robustness margins and invariance under perturbed dynamics.

**Boundary:** Robust safety of a set is not equivalent to robust preservation of meaningful agency.

## Geometric and non-holonomic control

### Agrachev and Sachkov — Geometric control

Andrei A. Agrachev and Yuri L. Sachkov. *Control Theory from the Geometric Viewpoint*. Encyclopaedia of Mathematical Sciences, vol. 87. Springer, 2004.  
https://doi.org/10.1007/978-3-662-06404-7  
Publisher: https://link.springer.com/book/10.1007/978-3-662-06404-7

**GTCA relevance:** Manifolds, controllability and Lie-bracket methods. Relevant to the thesis's distinction between instantaneous tangent directions and actual non-holonomic reachability.

**Boundary:** Does not establish GTCA friction, compatibility or agency.

### Bloch — Non-holonomic mechanics

Anthony M. Bloch. *Nonholonomic Mechanics and Control*. 2nd ed., Interdisciplinary Applied Mathematics 24. Springer, 2015.  
https://doi.org/10.1007/978-1-4939-3017-3  
Publisher: https://link.springer.com/book/10.1007/978-1-4939-3017-3

**GTCA relevance:** Geometric mechanics, constrained motion and nonlinear control.

**Boundary:** Mechanical non-holonomy is a specific mathematical structure, not a metaphorical synonym for behavioural constraint.

## Hybrid systems

### Goebel, Sanfelice and Teel — Hybrid dynamics

Rafal Goebel, Ricardo G. Sanfelice and Andrew R. Teel. *Hybrid Dynamical Systems: Modeling, Stability, and Robustness*. Princeton University Press, 2012.  
https://doi.org/10.23943/princeton/9780691153896.001.0001  
Publisher: https://press.princeton.edu/books/hardcover/9780691153896/hybrid-dynamical-systems

**GTCA relevance:** Rigorous flow/jump models for systems with continuous evolution and instantaneous transitions.

**Boundary:** Hybrid stability theory does not supply a GTCA agency measure. Cross-mode mapping of agency remains application-specific.

## Collective dynamics and consensus

### Olfati-Saber — Flocking

Reza Olfati-Saber. “Flocking for Multi-Agent Dynamic Systems: Algorithms and Theory.” *IEEE Transactions on Automatic Control* 51(3), 2006, 401–420.  
Institutional record: https://authors.library.caltech.edu/records/srjr9-h3r57

**GTCA relevance:** Distributed flocking algorithms, collective potentials, connectivity and emergent coordinated motion. Directly relevant to the 4.4 macro-agent boundary.

**Boundary:** Flocking is not a GTCA compatibility result. A GTCA application must separately establish the status of individual safety, heterogeneity and dissent.

### Olfati-Saber, Fax and Murray — Consensus

Reza Olfati-Saber, J. Alex Fax and Richard M. Murray. “Consensus and Cooperation in Networked Multi-Agent Systems.” *Proceedings of the IEEE* 95(1), 2007, 215–233.  
https://doi.org/10.1109/JPROC.2006.887293  
Author resource: https://murray.cds.caltech.edu/index.php/Consensus_and_Cooperation_in_Networked_Multi-Agent_Systems

**GTCA relevance:** Directed information flow, graph structure, robustness to topology changes and consensus dynamics.

**Boundary:** Consensus is convergence toward agreement in a specified variable. GTCA does not require consensus and must not equate consensus guarantees with compatibility guarantees.

### Cucker and Smale — Emergent flock behaviour

Felipe Cucker and Steve Smale. “Emergent Behavior in Flocks.” *IEEE Transactions on Automatic Control* 52(5), 2007, 852–862.  
Author-hosted paper: https://people.mpi-inf.mpg.de/~mehlhorn/SeminarEvolvability/CuckerSmale.pdf

**GTCA relevance:** Mathematical models of flock evolution and conditions for convergence to common velocity. Useful comparison class for collective-regime analysis.

**Boundary:** Convergence in this model does not prove preservation of individual agency in arbitrary collectives.

## Bargaining and strategic interaction

### Nash — Bargaining

John F. Nash. “The Bargaining Problem.” *Econometrica* 18(2), 1950, 155–162.  
Stable record: https://ide.resea.org/10.2307/1907266  
Reprint record: https://doi.org/10.1515/9781400829156-007

**GTCA relevance:** A foundational axiomatic treatment of two-person bargaining. Relevant after GTCA has separately identified a viable feasible region.

**Boundary:** The Nash bargaining solution depends on its axioms, feasible set and disagreement point. It is not entailed by GTCA geometry.

## Further source collection required

The 4.4 formulation also requires deeper source libraries on:

- Riemannian geometry, differential forms, dual norms and geometric measure theory;
- viability kernels, differential inclusions and set-valued analysis;
- nonlinear reachability, Hamilton–Jacobi methods and approximation guarantees;
- observability, robust estimation, active learning and information theory;
- mean-field limits, interacting particle systems and phase transitions;
- hypergraphs, dynamic networks and structural sparsification;
- passivity, dissipativity and thermodynamic admissibility;
- Goodhart effects, performative measurement and adversarial specification;
- mechanism design, repeated games and bargaining with incomplete information;
- human-AI interaction and longitudinal changes in human decision capacity.

## Citation protocol

For each new source record full metadata, DOI or stable URL, the GTCA concept it informs, what the source actually establishes, what it does not establish for GTCA, and any edition/preprint distinction. Prefer primary sources and author or institutional records. Verify all metadata before formal academic submission.
