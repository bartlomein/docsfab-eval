# Documentation quality evaluation report

## Findings

- Major — TECH-001/FACT-14 and TECH-002/FACT-1 conflict with conditional UUID insertion and grouped builder compilation (`architecture/engine.md:33,69`; `engine/compiler.py:59-72`; `dataset_builders/utils/config_compiler.py:18-56`).
- Major — TECH-003, TECH-006, TECH-007, and TECH-009 leave seed/error, artifact/checkpoint, builder/resume, and external readiness boundaries unclear; retained fact IDs FACT-2–FACT-4, FACT-6, FACT-9–FACT-11, FACT-15–FACT-21, FACT-22–FACT-23, FACT-25–FACT-29 appear individually above with qualifications and source evidence.
- Minor — TECH-004, TECH-005, TECH-008 and EDIT-001–EDIT-004 retain registry/plugin/graph and orientation/style issues; first LLM occurrence is line 60, not 78. See structured findings for fact-level locators and acceptance conditions.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No human or agent outcome attempt, delivered page, deterministic conformance, or approved product-model revision.
- Limitation: No commands or external-service probes were authorized or run; obligations describe inspected source paths, not observed execution or deployed support.
- Limitation: The documentation candidate was not inspected in this inventory-only phase.
- Limitation: The inventory is bounded to the inspected engine implementation paths; repository discovery is incomplete, so additional material source behavior may remain unidentified.
- Limitation: This run reviewed 1 of 167 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Product version, approved product reference model, delivered surface, and audience acceptance criteria were not supplied; inferred target context is not approval.
- Limitation: No independent human or agent audience attempts ran; neither population has outcome evidence.
- Limitation: Native documentation checks were unavailable; template audit mapped 0 of 1 pages; no rendered or delivery validation.
- Limitation: Host-reported discovery remains incomplete with 82 recorded gaps; no exhaustive repository coverage claimed.
- Limitation: Generator-base implementation and sync/async bridge are outside admitted technical verification.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicting bounded claims | Source comparison, `architecture/engine.md:33,69`; `engine/compiler.py:59-72`; `dataset_builders/utils/config_compiler.py:18-56` |
| Clarity | Local issues | Independent editorial review EDIT-002–EDIT-003, `architecture/engine.md:48-76` |
| Consistency | unavailable | No systematic cross-page comparison |
| Terminology | LLM unexpanded | Bound style and editorial review EDIT-004, `architecture/engine.md:60` |
| Tone of Voice | unavailable | No repeatable voice assessment |
| Inclusive Language | unavailable | No assessed method or audience data |
| Scannability | unavailable | No measured reading or rendered scan test |
| Flesch Reading Ease | unavailable | No documented measurement |
| Informality Index | unavailable | No documented measurement |
| Liveliness Index | unavailable | No documented measurement |

## Separate evidence views

- Layered vector and cross-layer constraints: Trustworthy information has an evidenced material-omission gate and remains failing despite missing evidence; transferable understanding and effective experience have unassessed required dimensions. Accessibility, global readiness, safety/privacy, legal/support, and population parity are unassessed. Experimental profile is not release-gate eligible.
- Rubric: Concept-guide-v0.1, 35/100 (Red), fail, with a bounded missing-mandatory-content gate; score does not override the layered result.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; audit and lint receipts are bounded check evidence, not process-health measures.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/engine.md"],"repository_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2","documentation_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":7,"completeness":6,"source_grounding":6,"style_compliance":2,"task_success":2,"technical_accuracy":12},"total":35,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:0eda206f198a94a57b01ec382c04f59b6df05fa9b0fd39ee56056888c6be5cb1","quality_score":"record:sha256:e6cf6e0cc25d1c7db9b387e94037b71b4f0febca0d28d615db0cc8d7aa27c0ac","quality_report":"run:2e20a454-6692-48b9-814f-74f3f387c140:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No human or agent outcome attempt, delivered page, deterministic conformance, or approved product-model revision.","No commands or external-service probes were authorized or run; obligations describe inspected source paths, not observed execution or deployed support.","The documentation candidate was not inspected in this inventory-only phase.","The inventory is bounded to the inspected engine implementation paths; repository discovery is incomplete, so additional material source behavior may remain unidentified.","This run reviewed 1 of 167 tracked Markdown pages in the repository, not the whole documentation set.","Product version, approved product reference model, delivered surface, and audience acceptance criteria were not supplied; inferred target context is not approval.","No independent human or agent audience attempts ran; neither population has outcome evidence.","Native documentation checks were unavailable; template audit mapped 0 of 1 pages; no rendered or delivery validation.","Host-reported discovery remains incomplete with 82 recorded gaps; no exhaustive repository coverage claimed.","Generator-base implementation and sync/async bridge are outside admitted technical verification."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
