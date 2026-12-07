# The sum rule: a FAIR Math case

A result from AI-assisted research in constraint geometry, kept with its checks and their limits. Proposed by the author; not adopted by any community.

## Files

| File | What it is | Licence |
|---|---|---|
| `X121_line550.txt` | The informal claim X121, verbatim: line 550 of the research register `emergence_in_the_classical_limit.md` (SHA-256 of the register `8601138ec3f8be0daf15ad8077a752cc1a0c32b9f037cba162e2a3a58c9be907`) | CC BY 4.0 |
| `SumRule.lean` | The formal statement `sum_rule` and its proof, plain Lean 4 (4.15.0), no Mathlib. Unchanged since 20 November 2026; its SHA-256 is pinned in four check records, so the file carries no licence header | Apache 2.0 |
| `CR-4_sumrule_recheck_2026-12-06.md` | Run report of the fourth kernel check (6 December 2026) | CC BY 4.0 |
| `faithfulness_assessment_claude-opus-5-5_v0_2.md` | Faithfulness assessment by Claude Opus 5.5, corrected after comparison | CC BY 4.0 |
| `faithfulness_assessment_gpt-6.2-astra-max_2026-12-06.md` | Blind faithfulness assessment by GPT-6.2 Astra Max (model's self-report: "OpenAI Codex, based on GPT-6"), verbatim as relayed by the author | CC BY 4.0 |
| `SHA256SUMS` | Checksums of the files above | CC BY 4.0 |

## Status, in short

- **Proof validity:** checked four times by Lean 4.15.0 (commit `11651562caae`), identical output `[propext, Quot.sound]`; the latest check (CR-4) ran toolchain bytes identical to those of the second (CR-2). Not an independent rerun.
- **Faithfulness:** assessed by two AI models from different providers, the second without sight of the first. Both: component by component, incomparable (narrower domain, weaker hypotheses, weaker conclusion); the checked statement does not by itself assert X121. **Not attested by a person.**
- **Significance:** not assessed. The inequality is Chebyshev's sum inequality (1882); the research contribution lies in its application.
- **AI involvement:** the claim, the Lean text and both assessments were produced by AI systems under the author's direction. The author verified sources and hashes and did not check the mathematics.

The np-FDO records describing these files are listed in the FAIR Math type skeleton (v0.3, §4) once published.
