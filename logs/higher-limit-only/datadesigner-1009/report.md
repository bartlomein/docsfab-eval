# Documentation quality evaluation report

## Findings

- Major — TECH-001–TECH-003: completion response, usage tracking, and transport-retry flow conflict with implementation (`architecture/models.md:57-75`; respective source locators in evaluation findings).
- Major — TECH-004–TECH-009 and TECH-011: distinct modality, override, mutable-state, destination/trust, retry/status, validation recovery, and environment prerequisites are omitted; each fact and uncertainty is retained in the evaluation findings (`architecture/models.md:23-59`; `verify-technical-accuracy:factInventory`).
- Minor — TECH-010: unsupported provider type failure absent (`architecture/models.md:25-34`).
- Minor — ED-001–ED-004: direct-entry context, abbreviation expansion, text fence and list introduction need attention (`architecture/models.md:1-11,61-69`; bound NVIDIA style profile for ED-002/004).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 62 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved versioned product model, declared product version and outcomes, rendered delivery, audience test oracles, and security/support owner evidence unavailable.
- Evidence gap: No human or agent attempts, functional executions, deterministic delivery checks, or longitudinal observations.
- Limitation: Inventory is bounded by the inspected implementation sources and frozen review subject; incomplete repository discovery does not establish exhaustive source-fact coverage.
- Limitation: No commands or external model services were executed, and no deployment configuration or owner-approved support policy was supplied.
- Limitation: This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set; discovery reports 137 gaps.
- Limitation: No approved versioned product reference model, declared product version, verified delivery surface, reader context, audience or outcome oracle was supplied.
- Limitation: No native documentation checks, rendered delivery audit, or independent audience attempt; human and agent outcome lists will be empty.
- Limitation: Experimental profile is not release-gate eligible; evaluator independence from authors was not established.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete approved product model; bounded technical conflicts in evaluation findings. |
| Clarity | unavailable | No separate reproducible clarity diagnostic; editorial issues ED-004 only. |
| Consistency | unavailable | No complete cross-page consistency method. |
| Terminology | unavailable | ED-002 is a localized observation, not a measured diagnostic. |
| Tone of Voice | unavailable | No documented diagnostic method. |
| Inclusive Language | unavailable | No documented diagnostic method. |
| Scannability | unavailable | No documented diagnostic method. |
| Flesch Reading Ease | unavailable | No documented method and input calculation. |
| Informality Index | unavailable | No documented method and input calculation. |
| Liveliness Index | unavailable | No documented method and input calculation. |

## Separate evidence views

- Layered vector and cross-layer constraints: Trustworthy information has an evidenced material-omission hard gate and factual conflicts; transferable understanding has a misleading conceptual retry path and missing audience evidence; effective experience is not established by a user journey. All five constraints remain unassessed; see evaluation JSON.
- Rubric view: `concept-guide-v0.1`, 43/100 (Red), fail with missing-mandatory-content gate; not a substitute for the layered vector.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; no process-measure record bound.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/models.md"],"repository_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992","documentation_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":9,"completeness":7,"source_grounding":9,"style_compliance":3,"task_success":3,"technical_accuracy":12},"total":43,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:142c58fea02ecf551c4a63e12441d6fb3b0d8775816f575ad3dfd21763922275","quality_score":"record:sha256:7798c13cbf348fd97cc6d6721f2bf6e0e1e0f4f4eaf164253c86dfa265b96d05","quality_report":"run:e046d1b2-dd4d-4d7c-9f96-162762575832:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 62 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved versioned product model, declared product version and outcomes, rendered delivery, audience test oracles, and security/support owner evidence unavailable.","No human or agent attempts, functional executions, deterministic delivery checks, or longitudinal observations.","Inventory is bounded by the inspected implementation sources and frozen review subject; incomplete repository discovery does not establish exhaustive source-fact coverage.","No commands or external model services were executed, and no deployment configuration or owner-approved support policy was supplied.","This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set; discovery reports 137 gaps.","No approved versioned product reference model, declared product version, verified delivery surface, reader context, audience or outcome oracle was supplied.","No native documentation checks, rendered delivery audit, or independent audience attempt; human and agent outcome lists will be empty.","Experimental profile is not release-gate eligible; evaluator independence from authors was not established."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
