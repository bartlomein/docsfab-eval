# Documentation Quality Evaluation Report

This run reviewed **1 of 85 tracked Markdown pages**, `cmd/nvidia-ctk/README.md` at `f18b57912a20e967c5f045475f512191d24ef821`, not the whole documentation set. The CLI-reference rubric is unavailable; `evaluation.json` is the layered artifact, `quality-score.json` and its score are unavailable, and this report is `quality-report.md`. Source inspection, not command execution, supports the contradictions below. The experimental profile cannot grant release approval.

## Findings

- **Major, line 59:** The page says full GPUs use `nvidia.com/gpu=gpu{INDEX}`; default generation yields index names such as `nvidia.com/gpu=0` plus UUID names. `gpu` prefixes require `type-index`. TECH-001; FACT-6, FACT-16. (`cmd/nvidia-ctk/cdi/generate/generate.go:148-153`; `pkg/nvcdi/namer.go:59-73`.)
- **Major, line 60:** The page says MIG devices use `nvidia.com/gpu=mig{GPU_INDEX}:{MIG_INDEX}`; the default index strategy instead produces `nvidia.com/gpu={GPU_INDEX}:{MIG_INDEX}`. The `mig` prefix requires `type-index`. TECH-002; FACT-6, FACT-16. (Same source, `pkg/nvcdi/namer.go:59-78`.)
- **Major, line 72:** The Podman example requests `nvidia.com/gpu=gpu0`; the preceding default generation command generates index name `nvidia.com/gpu=0`, not `gpu0`. TECH-003; FACT-6, FACT-16. (`cmd/nvidia-ctk/README.md:53-72`; `cmd/nvidia-ctk/cdi/generate/generate.go:148-153`; `pkg/nvcdi/namer.go:59-78`.)
- **Major, line 42:** The page says all commands default to stdout; `runtime configure` without `--dry-run` saves to a nonempty drop-in or main config path. `--dry-run` directs config-file output to stdout. TECH-004; FACT-30, FACT-31 (also linked to TECH-005). (`cmd/nvidia-ctk/runtime/configure/configure.go:337-350,378-386`.)
- **Omissions, not additional wrong claims:** TECH-005 (runtime configure), TECH-006 (config), TECH-007 (CDI generation), and TECH-008 (exit status) remain in the structured evaluation as bounded CLI contract gaps, with each linked FACT ID and uncertainty. CLI-001's alleged critical flaw at line 14 is dismissed: `--set-as-default` is a supported alias (`cmd/nvidia-ctk/runtime/configure/configure.go:175-179`).

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 38 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No independent product-version model, external CDI consumer configuration, installed GPU/Podman run, deterministic render, or representative human/agent outcome is available.
- Limitation: No commands or tests were executed, so runtime outputs, filesystem changes, and installed-environment behavior remain unobserved.
- Limitation: No documentation candidate was inspected or compared in this inventory-only phase.
- Limitation: This is a bounded inventory of inspected repository source, not proof that every material source fact was found; host-reported repository discovery is incomplete.
- Limitation: This run reviewed 1 of 85 tracked Markdown pages, not the whole documentation set; repository discovery has 25 recorded gaps.
- Limitation: No authoritative product release or external Podman/containerd/cri-o configuration reference was supplied; external CDI consumption and currency remain unverified.
- Limitation: No approved independent audience attempt, representative scenario oracle, or human and agent outcome record exists; audience fit, transfer, task effectiveness, and parity are not assessed.
- Limitation: No deterministic documentation lint, render, link, accessibility, or delivery check was available; navigation discovery is incomplete.
- Limitation: Required experience dimensions findability, orientation-navigation, efficiency-friction, prevention-recovery, workflow-continuity, contextualization, interaction-responsiveness, presentation-coherence, and calibrated-confidence lack observed journeys or rendered evidence.
- Limitation: Required understanding dimensions purpose-rationale, terminology, editorial-style, and visual-explanation have no independent method or suitability assessment.
- Limitation: Safety, security, privacy, legal policy, support, and localization applicability have no independent review or applicable policy evidence.
- Limitation: No CLI-reference rubric covering commands, options, arguments, and exit status is staged. API-reference-v0.1 requires HTTP endpoint, authentication, and response sections and cannot be substituted; quality-score.json is unavailable.
- Limitation: The selected docsfab-documentation-quality profile is experimental, release_gate_eligible=false; this is not release approval.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Contradictions confirmed in bounded source review | Compare page lines 42, 59, 60, 72 to Go defaults and output selection: `cmd/nvidia-ctk/cdi/generate/generate.go:148-153`, `pkg/nvcdi/namer.go:59-78`, `cmd/nvidia-ctk/runtime/configure/configure.go:378-386`; not executed. |
| Clarity | unavailable | No documented independent method or audience input. |
| Consistency | unavailable | No documented whole-set comparison method. |
| Terminology | unavailable | No measured terminology check. |
| Tone of Voice | unavailable | No measured style diagnostic. |
| Inclusive Language | unavailable | No measured inclusion diagnostic. |
| Scannability | unavailable | No rendered or reader scan test. |
| Flesch Reading Ease | unavailable | No calculation or inputs. |
| Informality Index | unavailable | No defined method or inputs. |
| Liveliness Index | unavailable | No defined method or inputs. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy information has a broken-required-example hard gate; understanding has a contradicted example and missing audience evidence; experience and required cross-layer constraints lack outcome and independent checks.
- Rubric score: unavailable; `quality-score.json` unavailable; no color band or rubric pass claimed.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; deterministic native checks were unavailable and repository discovery incomplete.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["cmd/nvidia-ctk/README.md"],"repository_revision":"f18b57912a20e967c5f045475f512191d24ef821","documentation_revision":"f18b57912a20e967c5f045475f512191d24ef821"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:5f753928032f7440a7b85d8c970819c76916019cc1fd4cf05dc0fb1f26c22141","quality_score":null,"quality_report":"run:20ef0e7e-6746-4a14-a9fc-c0b985947a94:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 38 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No independent product-version model, external CDI consumer configuration, installed GPU/Podman run, deterministic render, or representative human/agent outcome is available.","No commands or tests were executed, so runtime outputs, filesystem changes, and installed-environment behavior remain unobserved.","No documentation candidate was inspected or compared in this inventory-only phase.","This is a bounded inventory of inspected repository source, not proof that every material source fact was found; host-reported repository discovery is incomplete.","This run reviewed 1 of 85 tracked Markdown pages, not the whole documentation set; repository discovery has 25 recorded gaps.","No authoritative product release or external Podman/containerd/cri-o configuration reference was supplied; external CDI consumption and currency remain unverified.","No approved independent audience attempt, representative scenario oracle, or human and agent outcome record exists; audience fit, transfer, task effectiveness, and parity are not assessed.","No deterministic documentation lint, render, link, accessibility, or delivery check was available; navigation discovery is incomplete.","Required experience dimensions findability, orientation-navigation, efficiency-friction, prevention-recovery, workflow-continuity, contextualization, interaction-responsiveness, presentation-coherence, and calibrated-confidence lack observed journeys or rendered evidence.","Required understanding dimensions purpose-rationale, terminology, editorial-style, and visual-explanation have no independent method or suitability assessment.","Safety, security, privacy, legal policy, support, and localization applicability have no independent review or applicable policy evidence.","No CLI-reference rubric covering commands, options, arguments, and exit status is staged. API-reference-v0.1 requires HTTP endpoint, authentication, and response sections and cannot be substituted; quality-score.json is unavailable.","The selected docsfab-documentation-quality profile is experimental, release_gate_eligible=false; this is not release approval."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
