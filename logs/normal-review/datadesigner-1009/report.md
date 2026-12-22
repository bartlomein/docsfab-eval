# Documentation quality evaluation report

## Findings

- Major — TECH-004 / FACT-17: unconditional usage tracking ignores the skip switch (`architecture/models.md:57-59`; `facade.py:230-265,912-930`).
- Major — TECH-007 / FACT-26: admission-enabled requests disable transport retries and use executor retry policy (`architecture/models.md:71-75`; `factory.py:71-76,110-120`).
- Major — TECH-005 / FACT-19–21: provider destination, payload, response parsing, and conditional authorization are omitted; deployed endpoint behavior is unverified (`architecture/models.md:23-28`; `http_model_client.py:183-200`).
- Minor — TECH-001 / FACT-1,3–6: distinct request inputs and generation-type behavior omitted (`verify-technical-accuracy:factInventory.input-representations`).
- Minor — TECH-002 / FACT-7,9–12: precedence and defaults omitted (`verify-technical-accuracy:factInventory.defaults-and-overrides`).
- Minor — TECH-003 / FACT-14–16: registry and restart state omitted (`verify-technical-accuracy:factInventory.mutable-state`).
- Minor — TECH-006 / FACT-22–24 and TECH-008 / FACT-25,27: validation, HTTP error, and retry exclusions omitted (`verify-technical-accuracy:factInventory.error-status-retry`).
- Minor — TECH-009 / FACT-28–30,32–33: mode, tool, provider, and admission prerequisites omitted (`verify-technical-accuracy:factInventory.environment-prerequisite`).
- Minor — EDIT-001–004: direct-entry context, acronym expansion, conditional diagram, and completion-only flow need clarification (`architecture/models.md:1-3,11-17,61-69`; `review-documentation:issues`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved product-model version, declared audience or outcomes, rendered delivery test, or representative human or agent attempt.
- Evidence gap: No deployed-provider configuration, authorization policy, live responses, or source execution evidence.
- Limitation: Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.
- Limitation: Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified.
- Limitation: This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set; 137 host discovery gaps preclude exhaustive repository coverage.
- Limitation: The approved product-reference-model revision, product version, audience and outcomes, and rendered delivery-surface identity were not supplied; target metadata above are explicitly inferred or unverified.
- Limitation: Native documentation checks unavailable and no independent deterministic delivery check supplied.
- Limitation: No representative human or agent audience attempt ran; outcome baselines and longitudinal evidence unavailable.
- Limitation: Functional-validity, currency-version-fidelity, delivery-integrity, audience-fit, examples, mental-model-transfer, findability, task-effectiveness, efficiency-friction, workflow-continuity, interaction-responsiveness, and presentation-coherence remain not-assessed for the stated missing evidence.
- Limitation: Accessibility, legal-policy-support, and human-agent parity are unassessed; localization applicability is unresolved without declared locales.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicts found | Bounded source comparison, `verify-technical-accuracy:TECH-004,TECH-007`; not a comprehensive correctness score. |
| Clarity | Flow scope ambiguous | Independent editorial judgment, `review-documentation:EDIT-004`, `architecture/models.md:61-69`. |
| Consistency | Retry path inconsistent | Source/page comparison, `review-documentation:EDIT-003`, `architecture/models.md:11-17,30-34`. |
| Terminology | First-use expansions missing | Bound style first-use rule and page text, `review-documentation:EDIT-002`, `architecture/models.md:3`. |
| Tone of Voice | unavailable | No systematic method or inputs. |
| Inclusive Language | unavailable | No systematic method or inputs. |
| Scannability | unavailable | No measured or systematic method. |
| Flesch Reading Ease | unavailable | No calculated reading sample. |
| Informality Index | unavailable | No documented index method. |
| Liveliness Index | unavailable | No documented index method. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy information fails on evidenced contradictions; understanding and experience retain missing audience and delivered-task evidence; security destination explanation gap is not proof of deployment violation.
- Rubric score: `quality-score.json`, concept-guide-v0.1, 51/100 (Red); separate from layer decisions and not release eligible.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; no process measure supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/models.md"],"repository_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992","documentation_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":8,"completeness":9,"source_grounding":12,"style_compliance":2,"task_success":1,"technical_accuracy":19},"total":51,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:bf96126713e3f16510e60639d28b5f203b784629013d34781ddfd24909639f8a","quality_score":"record:sha256:e036baa2d9d44fdb3b8748fc0dc397c504a190b5e7625c024d8a0593e4de9f69","quality_report":"run:310ccfb3-48f0-4f9b-aa7e-9d02256142f3:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No approved product-model version, declared audience or outcomes, rendered delivery test, or representative human or agent attempt.","No deployed-provider configuration, authorization policy, live responses, or source execution evidence.","Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.","Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified.","This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set; 137 host discovery gaps preclude exhaustive repository coverage.","The approved product-reference-model revision, product version, audience and outcomes, and rendered delivery-surface identity were not supplied; target metadata above are explicitly inferred or unverified.","Native documentation checks unavailable and no independent deterministic delivery check supplied.","No representative human or agent audience attempt ran; outcome baselines and longitudinal evidence unavailable.","Functional-validity, currency-version-fidelity, delivery-integrity, audience-fit, examples, mental-model-transfer, findability, task-effectiveness, efficiency-friction, workflow-continuity, interaction-responsiveness, and presentation-coherence remain not-assessed for the stated missing evidence.","Accessibility, legal-policy-support, and human-agent parity are unassessed; localization applicability is unresolved without declared locales."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
