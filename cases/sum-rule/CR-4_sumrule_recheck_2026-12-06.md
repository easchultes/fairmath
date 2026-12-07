<!--
AUTHOR: Erik Schultes (ORCID: 0000-0001-8888-635X)
SESSION: Making MAC FAIR/Dec 9 webinar preparations (3)
DATE: 2026-12-06
URL: https://claude.ai/chat/bce3a59b-e641-4fd8-8224-9a9b1574ab62
CREATED_AT: P07/R07
DESCRIPTION: Run report of CR-4, the artefact-depth re-check of `sum_rule` against CR-2 (6 December 2026), with the author's independent tarball hash on his Mac. Evidence for the kernel check record (FAIR_Math_type_skeleton_v0_3.md §4, record R4). Every value below is copied from command output.
AI INVOLVEMENT: Commands run and report drafted by Claude Opus 5.5 (claude-opus-5-5) in the Claude workspace, on the author's instruction. Not attested by a person. Licence: CC BY 4.0.
-->

# CR-4: re-check of `sum_rule` at artefact depth against CR-2

## 1. Result

| Field | Value |
|---|---|
| Check id | CR-4 |
| Compared with | CR-2 (2026-11-24T14:18:21Z), which holds the tarball SHA-256 |
| Toolchain source | `https://github.com/leanprover/lean4/releases/download/v4.15.0/lean-4.15.0-linux.tar.zst` |
| Download | 2026-12-06T20:10:37Z, HTTP 200, 264 855 734 bytes |
| Tarball SHA-256 | `af71a2569a9f68337de2434829b3008cd8e32c436e9cb6bd8c84a2c2ba3585c9`, identical to CR-2 |
| Toolchain identity | `Lean (version 4.15.0, x86_64-unknown-linux-gnu, commit 11651562caae, Release)` |
| Executed files | `bin/lean` `eacf754d25ae86ea076882a34b9444f2485659d9df4266b821443b28ca95a215`; `lib/lean/libleanshared.so` `a291f9f84a2d68fa7e2631613a64b75270c256243cedffb194d4440324239b56` (both from the extracted tree) |
| Artefact | `SumRule.lean`, SHA-256 `438f67f287dbc371906f1c94f3fea39a95177755faf6136e67bc6c830b2fff96`, before and after |
| Command | `lean SumRule.lean` (absolute path to the extracted `bin/lean`) |
| Start, end | 2026-12-06T20:11:22.483Z, 2026-12-06T20:11:22.821Z |
| Exit status | 0 |
| Output | `'sum_rule' depends on axioms: [propext, Quot.sound]` |
| Elapsed | 335 ms (shell timestamps, includes process start) |
| Depth against CR-2 | **artefact**: the bytes run were extracted from a tarball identical to CR-2's |
| Depth against CR-1 | commit at most (CR-1 holds no tarball hash) |

## 2. Environment

Claude workspace (Anthropic cloud container): Linux 6.18.44-fc-v1252 x86_64; Ubuntu 24.04.5 LTS; 2 cores; 7 GB RAM. Extraction with GNU tar 1.35 and zstd 1.5.5 (installed from the Ubuntu archive for this run). This is the same class of environment as CR-2 and CR-3, so CR-4 is **not an independent rerun**.

## 3. Supporting results

| Check | Result |
|---|---|
| Tarball hash on the author's Mac, 2026-12-06 about 21:00 CET | 264 855 734 bytes; `af71a2569a9f68337de2434829b3008cd8e32c436e9cb6bd8c84a2c2ba3585c9`. A second download on a different host gives the same bytes: an identity check (verification), not a re-run |
| Tree of the extracted tarball against `lean_4.15.0_tree_2026-12-04.sha256` | 3 850 regular files; byte-identical manifests (`cmp`), both SHA-256 `b0653132562c40bad11fca70527a9c103f378aec3f868eef5d9a6a5f4d186ed3` |
| Coverage of the manifest | regular files only; the 12 symbolic links in the tree are not covered |
| Licence, from `LICENSE` in the tarball | first line: `Apache License 2.0 (Apache)` |

**Consequence.** The toolchain directory hashed on 4 December holds exactly the regular files of the CR-2 tarball. That links the 4 December state to CR-2's artefact. It does not establish the state on 1 December, when CR-3 ran: the CR-3 launcher hash is unchanged, which corroborates, but the launcher is not the checker.

## 4. Incidents during the run

- `tar --zstd` first failed because `zstd` was not installed; it was installed from the Ubuntu archive and extraction succeeded.
- The first invocation used `/usr/bin/time`, which is absent: exit status 127 from the shell, and Lean did not run. This was a failed invocation, not a failed check. The recorded run used shell timestamps instead.

## 5. What this permits

- May be said: on 6 December, `sum_rule` was re-checked with toolchain bytes identical to those of CR-2 (artefact depth against CR-2), with the same output, `[propext, Quot.sound]`, exit status 0, and the artefact unchanged.
- May not be said: that this is an independent rerun; that any check is at artefact depth against CR-1; that CR-3 pinned the checker; that X117 or the Boltzmann case is machine-checked.
