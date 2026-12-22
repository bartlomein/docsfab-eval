# Documentation quality evaluation report

This run reviewed 1 of 85 tracked Markdown pages in the repository, not the whole documentation set. The target is `cmd/nvidia-cdi-hook/README.md` at revision `f18b57912a20e967c5f045475f512191d24ef821`. This source-level, experimental-profile assessment is not a release approval. The CLI-reference rubric is unavailable; `quality-score.json` and a numeric score are unavailable.

## Findings

- Major — TECH-001: Unconditional YAML-file assertion contradicts JSON and standard-output branches; see FACT-3, FACT-4, FACT-11, FACT-12, FACT-25, and FACT-26 (`cmd/nvidia-cdi-hook/README.md:13`; `cmd/nvidia-ctk/cdi/generate/generate.go:266-361`).
- Minor — TECH-002: OCI-state input, hidden noop, logging, hook configuration and stages, unsupported dispatch, and exit status omitted; FACT-1, FACT-6, FACT-13, FACT-14, FACT-27, FACT-31, FACT-32 (`cmd/nvidia-cdi-hook/README.md:27`; `cmd/nvidia-cdi-hook/commands/commands.go:38-120`).
- Major — TECH-003: Link syntax, conditional filesystem effects, and OCI-root resolution omitted; FACT-9, FACT-20, FACT-30 (`cmd/nvidia-cdi-hook/README.md:29`; `cmd/nvidia-cdi-hook/create-symlinks/create-symlinks.go:61-151`).
- Minor — TECH-004: Linker path, input, and OCI-root prerequisites omitted; FACT-18, FACT-38 (`cmd/nvidia-cdi-hook/README.md:30`; `cmd/nvidia-cdi-hook/update-ldcache/update-ldcache.go:77-130`).
- Major — TECH-005: Compatibility selection, conditional configuration, skip/error cases and prerequisite omitted; FACT-17, FACT-22, FACT-35, FACT-36, FACT-40 (`cmd/nvidia-cdi-hook/README.md:31`; `cmd/nvidia-cdi-hook/cudacompat/cudacompat.go:89-289`).
- Major — TECH-006: Host params handling, conditional mount, and platform requirements omitted; FACT-19, FACT-21, FACT-29, FACT-39 (`cmd/nvidia-cdi-hook/README.md:32`; `cmd/nvidia-cdi-hook/disable-device-node-modification/disable-device-node-modification.go:74-149`).
- Major — TECH-007: Device selection, conditional profile write, and write-error treatment omitted; FACT-23, FACT-28, FACT-37 (`cmd/nvidia-cdi-hook/README.md:33`; `cmd/nvidia-cdi-hook/update-application-profile/update-application-profile.go:109-190`).
- Major — TECH-008: Memory input units, defaults, GPU/cgroup/NVML prerequisites, effects and error/no-op cases omitted; FACT-7, FACT-8, FACT-15, FACT-16, FACT-24, FACT-33, FACT-34, FACT-41 (`cmd/nvidia-cdi-hook/README.md:34`; `cmd/nvidia-cdi-hook/apply-cuda-memory-limits/apply-cuda-memory-limits.go:74-218`).
- Minor — EDIT-001: Correct the confusing opening phrase, under the bound plain-English style rule (`cmd/nvidia-cdi-hook/README.md:3-6`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`).
- Minor — EDIT-002: Add the guide-prescribed overview route at the end of the opening paragraph (`cmd/nvidia-cdi-hook/README.md:3-6`; `.docsfab-governed-assets/skills/review-documentation/SKILL.md:84-88`).
- Minor — EDIT-003: Rename the generation heading to reflect its explanatory content (`cmd/nvidia-cdi-hook/README.md:8-23`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved model/version, audience, intended outcomes, operational context, and risk boundary are not bound.
- Evidence gap: Human and agent outcome attempts, rendered delivery, deterministic functional checks, and navigation checks are unavailable.
- Limitation: No deployment environment, owner-approved support policy, or external runtime configuration was supplied.
- Limitation: No repository commands, hooks, CDI generation, container runtime, filesystem effects, or NVML operations were executed.
- Limitation: Repository discovery is incomplete; this bounded inspection does not establish exhaustive implementation coverage.
- Limitation: The admitted six-dimension fact inventory is bounded-not-proven, not proof that every material source fact was found.
- Limitation: This run reviewed 1 of 85 tracked Markdown pages in the repository, not the whole documentation set; 25 repository-discovery gaps remain.
- Limitation: The approved product-reference model, product version, declared audience, intended outcomes, risk boundary, and delivery environment were not supplied.
- Limitation: No human or agent attempt ran; audience understanding and task outcomes remain unmeasured.
- Limitation: No native documentation checks, rendered-surface check, link check, or longitudinal observation was available.
- Limitation: A CLI-reference rubric covering commands, options, arguments, and exit statuses is unavailable; the staged API-reference rubric governs HTTP endpoints, authentication, and responses, so no score is claimed.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Unavailable | No documented diagnostic measurement; technical findings are separate. |
| Clarity | Unavailable | No measured diagnostic; EDIT-001 is a separate review finding. |
| Consistency | Unavailable | No cross-page measured diagnostic. |
| Terminology | Unavailable | No documented diagnostic measurement. |
| Tone of Voice | Unavailable | No documented diagnostic measurement. |
| Inclusive Language | Unavailable | No qualified review or measurement. |
| Scannability | Unavailable | No documented diagnostic measurement. |
| Flesch Reading Ease | Unavailable | No method or measured inputs. |
| Informality Index | Unavailable | No method or measured inputs. |
| Liveliness Index | Unavailable | No method or measured inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy information fails the material-omission gate; understanding and experience retain unassessed required dimensions. Required constraints are unassessed. The host derives the final decision and confidence.
- Human outcomes: No admitted attempt; empty host-bound list in `evaluation.json`.
- Agent outcomes: No admitted attempt; empty host-bound list in `evaluation.json`.
- Assurance-system measures: Unavailable; the native-check report records no supported documentation check, not a quality pass.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["cmd/nvidia-cdi-hook/README.md"],"repository_revision":"f18b57912a20e967c5f045475f512191d24ef821","documentation_revision":"f18b57912a20e967c5f045475f512191d24ef821"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:1f63b5c795864adbb2b502f331d5fff5ab653b36293810e2d6075c25a08d8f44","quality_score":null,"quality_report":"run:b0e5d07e-671e-45e9-961b-0f9dc8477b90:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved model/version, audience, intended outcomes, operational context, and risk boundary are not bound.","Human and agent outcome attempts, rendered delivery, deterministic functional checks, and navigation checks are unavailable.","No deployment environment, owner-approved support policy, or external runtime configuration was supplied.","No repository commands, hooks, CDI generation, container runtime, filesystem effects, or NVML operations were executed.","Repository discovery is incomplete; this bounded inspection does not establish exhaustive implementation coverage.","The admitted six-dimension fact inventory is bounded-not-proven, not proof that every material source fact was found.","This run reviewed 1 of 85 tracked Markdown pages in the repository, not the whole documentation set; 25 repository-discovery gaps remain.","The approved product-reference model, product version, declared audience, intended outcomes, risk boundary, and delivery environment were not supplied.","No human or agent attempt ran; audience understanding and task outcomes remain unmeasured.","No native documentation checks, rendered-surface check, link check, or longitudinal observation was available.","A CLI-reference rubric covering commands, options, arguments, and exit statuses is unavailable; the staged API-reference rubric governs HTTP endpoints, authentication, and responses, so no score is claimed."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
