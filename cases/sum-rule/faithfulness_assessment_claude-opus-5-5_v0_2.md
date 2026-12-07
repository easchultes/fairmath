<!--
AUTHOR: Erik Schultes (ORCID: 0000-0001-8888-635X)
SESSION: Making MAC FAIR/Dec 9 webinar preparations (3)
DATE: 2026-12-07
URL: https://claude.ai/chat/bce3a59b-e641-4fd8-8224-9a9b1574ab62
CREATED_AT: P26/R26 (v0.1 P12/R12, 6 December)
DESCRIPTION: Faithfulness assessment of the Lean statement `sum_rule` against the informal claim X121, by Claude Opus 5.5, corrected after comparison with a blind assessment by GPT-6.2 Astra Max. Materialisation of the assessment record (FAIR_Math_type_skeleton_v0_3.md §4, record R5a).
AI INVOLVEMENT: Assessment performed and written by Claude Opus 5.5 (claude-opus-5-5), with contributions relayed by the author from a second Claude Opus 5.5 chat (the Constraint Geometry chat). Not checked by a person. Licence: CC BY 4.0.
STATUS: v0.2. Assessment, not attestation. Supersedes v0.1 (6 December), whose verdict "weaker by entailment" and statement "`sum_rule` does not entail X121" are withdrawn (§6).
-->

# Faithfulness assessment: `sum_rule` against X121 (Claude Opus 5.5, v0.2)

## 1. Objects

| Object | Identity |
|---|---|
| Informal claim X121 | `X121_line550.txt` in this folder: line 550 of `emergence_in_the_classical_limit.md` (SHA-256 of the source document `8601138ec3f8be0daf15ad8077a752cc1a0c32b9f037cba162e2a3a58c9be907`) |
| Formal statement `sum_rule` | `SumRule.lean` in this folder, SHA-256 `438f67f287dbc371906f1c94f3fea39a95177755faf6136e67bc6c830b2fff96`; definitions ll. 14 to 28, statement ll. 61 to 62 |
| Proof validity | checked by Lean 4.15.0 (commit `11651562caae`) four times, CR-1 to CR-4; not part of this assessment |

X121, theorem sentence (verbatim): *for any finite state space, any u with Σu = 0 and u non-constant, and any strictly monotone f, Σ_s u_s f(u_s) > 0.*

`sum_rule` (verbatim): `theorem sum_rule (hf : ∀ x y : Int, x ≤ y → f x ≤ f y) (L : List Int) (hu : S L = 0) : 0 ≤ W f L`

## 2. Verdict

| Basis | Verdict |
|---|---|
| Component by component | **incomparable**: narrower domain, weaker hypotheses, weaker conclusion |
| Certified scope (does the checked statement assert the claim directly, by translation of types and instantiation, with no further proof?) | **no** |

Both statements are true theorems, so implication between them holds in both directions trivially and is not used as a basis (§6).

## 3. Items

| # | Kind | X121 | `sum_rule` | Relation |
|---|---|---|---|---|
| 0 | clarification | "strictly monotone" in the theorem sentence | the increasing direction (`hf`) | the formalisation fixes the reading that the entry's own proof uses ("strictly increasing"); on the decreasing reading X121 is false (u = (1, −1), f(x) = −x gives −2) |
| 1 | domain | u and f real-valued (an ordered field on the entry's own stated formal target) | `Int` | restricted |
| 2 | hypothesis on f | strictly increasing | non-decreasing | weakened |
| 3 | hypothesis on u | non-constant | absent | dropped |
| 4 | conclusion | `> 0` | `0 ≤` | weakened |
| A | representation | a finite state space | a list, one entry per state, order immaterial, repeated values kept | equivalent |

Items 2 to 4 are dependent: a constant f, or an all-zero list, gives the sum 0, so the strict conclusion fails as soon as either hypothesis is relaxed.

## 4. Additional mathematics outside the checked artefact (informal, not machine-checked)

- **X121 yields `sum_rule`**: for a non-constant integer list, apply X121 to a strictly increasing real extension of g(a) = M·f(a) + a with M = Σa² + 1; integrality of W gives W ≥ 0 (argument of the GPT-6.2 Astra Max assessment). An earlier limiting argument (f + εx, ε → 0) gives the same.
- **`sum_rule` yields X121** over an ordered field: Chebyshev's inequality for integer step lists, then a decomposition into step lists with positive diagonal coefficients k(n − k) (argument of the GPT-6.2 Astra Max assessment, checked here).
- Neither reduction is part of what Lean checked.

## 5. Remarks on the artefact and the source

- **Doc comment (ll. 59 to 60).** "The Gibbs case is f = fun e => exp (beta * e)" overstates the scope: `exp (β·e)` is not `Int → Int`, and its strict increase needs β > 0.
- **Hypothesis stronger than the proof uses.** `term_nonneg` (ll. 36 to 40) uses only comparisons with 0; f(0)·S(L) ≥ 0 would suffice in place of S(L) = 0 for the weak conclusion (GPT-6.2 Astra Max).
- **Source entry, not the theorem sentence.** X121's normalisation step divides by Σ_s f(u_s) and assumes it positive, which X121 does not state; with u = (−1, 1) and f(x) = x it is 0 (found by GPT-6.2 Astra Max).
- **Prior art.** X121's inequality is Chebyshev's sum inequality (Chebyshev 1882), as the entry itself says.

## 6. Restriction on use, and correction

This assessment and the checks CR-1 to CR-4 warrant none of: X117's strict inequality; the Boltzmann or Gibbs case; any statement over ℝ; X122's description of the checked statement as "the general monotone-weight theorem over the integers".

**Correction of v0.1.** v0.1 stated that `sum_rule` does not entail X121 and gave the verdict "weaker by entailment". The blind assessment by GPT-6.2 Astra Max gave a valid reduction from `sum_rule` to X121; the v0.1 statement confused "does not follow by instantiation" with "does not follow". The entailment basis is withdrawn for statements that are both proved.
