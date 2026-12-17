# GTCA — Malayalam Symbol Registry

**Status:** Provisional notation namespace; assignments are candidates, not yet canonical mathematical definitions.  
**Scope:** GTCA-specific identifiers only.  
**Authority:** This register controls the assignment and uniqueness of Malayalam symbols used in GTCA.

## 1. Design rule

Malayalam characters are used here as **opaque identifiers**. Their linguistic meanings, etymologies and ordinary-language associations have no bearing on their mathematical definitions. This is not a Malayalam glossary or a translation layer.

The purpose is to give GTCA constructs a visually distinct namespace that does not compete with established Latin and Greek mathematical notation.

A Malayalam symbol acquires a GTCA meaning only through an explicit definition in the theory. Its glyph alone does not imply a type, operation, unit, domain, codomain or mathematical property.

## 2. Mandatory conventions

1. One assigned symbol denotes exactly one GTCA construct or construct-family within a declared version.
2. Each symbol is one Malayalam Unicode code point, not a multi-character word or syllabic sequence.
3. Symbols are identifiers, not operators. They do not replace established mathematical operators, relation symbols, variables, indices or standard function notation.
4. Existing mathematical notation remains unchanged unless a separate, explicit revision resolves a documented collision.
5. A symbol must not be reused for a second meaning in another document, equation or application domain.
6. Every assignment must have a stable identifier, formal name, type, domain/codomain, units where applicable, dependencies, temporal scope, epistemic status and first defining reference.
7. An assignment remains **provisional** until its construct has a sufficiently precise definition and the assignment is accepted in this register.
8. Deprecated symbols remain recorded and are never silently reassigned.
9. Source files must be UTF-8. Mathematical rendering must be checked in the repository's intended Markdown/LaTeX toolchain; glyph appearance in a source editor is not sufficient evidence of portable rendering.
10. The canonical glyph is the Unicode character recorded below. Visually similar characters, compatibility forms and composed sequences are not aliases.

## 3. Provisional foundational assignments

The following is a working allocation for the core conceptual families. The symbol column contains the complete identifier; no Malayalam word or lexical explanation is attached.

| Symbol | Unicode code point | GTCA construct family | Ontological role | Formal status |
|---|---|---|---|---|
| `അ` | U+0D05 | Model boundary and referential domain | Primitive modelling declaration | Provisional |
| `ഇ` | U+0D07 | State representation | Primitive modelling object | Provisional |
| `ഉ` | U+0D09 | Agency-bearing agent | Primitive model entity; agency measure remains open | Provisional |
| `എ` | U+0D0E | Objective specification | Primitive modelling input | Provisional |
| `ക` | U+0D15 | Admissible action/control | Primitive modelling input | Provisional |
| `ഒ` | U+0D12 | Interaction/friction | Primitive relation/field family; friction semantics remain open | Provisional |
| `ച` | U+0D1A | State dynamics/evolution | Primitive modelling map | Provisional |

The assignments identify broad construct families only. They do not settle the internal mathematical type of each construct. In particular, `ഉ` does not define an agency functional, and `ഒ` does not define the friction one-form's sign, units, regularity or estimator.

## 4. Unallocated reserve

These characters are recorded as available candidates, not as defined GTCA constructs:

| Symbol | Unicode code point | Status |
|---|---|---|
| `ന` | U+0D28 | Unallocated |
| `യ` | U+0D2F | Unallocated |
| `ള` | U+0D33 | Unallocated |

Derived constructs—including reachability, viability, agency preservation and compatibility—do not receive symbols merely to complete a visually pleasing alphabet. They must first have explicit dependency and type definitions. A derived construct may retain conventional mathematical notation where that notation is already precise and unambiguous.

## 5. Dependency discipline

The present ontology suggests the following distinction:

- **Primitive modelling declarations:** boundary/referents, state, agents, objectives, admissible actions, interaction structure and dynamics.
- **Derived mathematical objects:** reachable sets, viable sets/kernels, future-option structures, agency profiles and compatibility judgements.
- **Governance declarations:** horizons, tolerances, metrics, thresholds, approximation budgets and acceptance authority.
- **Epistemic outputs:** estimates, bounds, certificates and evidence classifications.

This classification is a dependency guide, not a claim that every application must instantiate every primitive. A derived object must identify the primitives and assumptions from which it is constructed.

Compatibility is not assigned a primitive symbol at this stage. The current GTCA definition treats compatibility as navigability under persistent difference with sufficient preservation of viable future agency; its exact criterion remains an open formalisation question.

## 6. Required record before a symbol becomes canonical

For each proposed assignment, the register must eventually contain:

- stable construct ID and canonical name;
- exact Unicode code point;
- mathematical type and, where applicable, domain and codomain;
- units/dimensions and temporal scope;
- defining expression or formal prose definition;
- dependency graph and assumptions;
- whether it is primitive, derived, governance-related or epistemic;
- epistemic status: definition, assumption, proposition, theorem, hypothesis or conjecture;
- known collisions, aliases and deprecated forms;
- rendering and copy/paste verification;
- version introduced and change history.

## 7. Explicit non-goals

This namespace does not:

- translate GTCA terminology into Malayalam;
- assign meanings based on Malayalam vocabulary;
- replace the conventional mathematical alphabet;
- resolve the existing 4.4 notation collisions by cosmetic renaming;
- certify that a construct is mathematically sound merely because it has a unique glyph.

## 8. Change control

A symbol assignment may be changed only with an explicit notation revision. Such a revision must update this register and every affected equation, glossary entry, ontology reference and derivation. Historical thesis versions retain their original notation and meanings.

