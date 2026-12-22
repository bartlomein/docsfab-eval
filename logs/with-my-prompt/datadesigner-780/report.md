# Documentation quality evaluation report

## Findings

- Major — Line 33 implies an unconditional internal UUID; source inserts `_internal_row_id` only without sampler or seed columns (TECH-001, REV-001; `architecture/engine.md:33`; `compiler.py:19-72`).
- Major — Line 69 presents sorted individual configs as the result; source groups seed and sampler configs (TECH-002; `architecture/engine.md:69`; `config_compiler.py:18-56`).
- Major — Line 64 lists a resolver as provider-held; only the factory takes one (REV-004; `architecture/engine.md:64`; `resource_provider.py:39-45,123-163`).
- Major — Line 72 places all processors and profilers after generation; batch processors run during generation and interface profiling is separate (REV-006; `architecture/engine.md:72`; `processor_runner.py:23-119`; `interface/data_designer.py:338-345`).
- Minor — Line 34 wrongly claims constraint-consistency static validation (REV-002; `architecture/engine.md:34`; `validation.py:62-77`).
- Minor — Line 60 uses `LLMTextColumnGenerator` instead of registered `LLMTextCellGenerator` (REV-003; `architecture/engine.md:60`; `column_generators/registry.py:45-57`).
- Minor — Line 68 omits required `resource_provider` and calls optional registry an input without qualification (REV-005; `architecture/engine.md:68`; `dataset_builder.py:152-161`).
- Minor — TECH-003 through TECH-008 retain bounded omitted-fact inventory in evaluation findings by source-behavior dimension; these omissions are coverage observations, not additional proven contradictions (`verify-technical-accuracy` factInventory).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No verified human or agent task or mental-model outcomes; no rendered delivery check.
- Evidence gap: No independently verified released product version, external integration policy, or full source completeness.
- Limitation: External model and MCP deployments, authorization, and support policy were not independently verified.
- Limitation: No commands or examples were authorized or executed; obligations describe inspected source, not observed runtime results.
- Limitation: Repository discovery is incomplete; this is a bounded inventory, not proof that every relevant implementation source or behavior was found.
- Limitation: The documentation candidate was not inspected in this inventory-only phase.
- Limitation: This evaluation reads the target but does not make the upstream inventory a full candidate inspection.
- Limitation: Reviewed 1 of 167 tracked Markdown pages, not the whole documentation set; 82 discovery gaps remain.
- Limitation: No product release version, approved versioned reference model beyond repository source, or rendered delivery evidence was supplied.
- Limitation: No independent human or agent audience outcome attempt; test-audience-understanding stopped at prerequisites.
- Limitation: Native documentation checks unavailable; template mapping unmapped; no rendered accessibility, navigation, or localization assessment.
- Limitation: Not-assessed required dimensions remain required and constrain confidence even where source contradictions are established.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Contradictions identified | Source-to-page comparison; `architecture/engine.md:33-72`, `compiler.py:19-72`, `config_compiler.py:18-56`, `resource_provider.py:39-45,123-163`. |
| Clarity | unavailable | No documented audience clarity method or observation. |
| Consistency | unavailable | No complete cross-page comparison. |
| Terminology | Wrong registered name | Identifier comparison; `architecture/engine.md:60`, `column_generators/registry.py:45-57`. |
| Tone of Voice | unavailable | No method-bound editorial voice audit. |
| Inclusive Language | unavailable | No method-bound inclusivity audit. |
| Scannability | unavailable | No rendered or measured scanning method. |
| Flesch Reading Ease | unavailable | No documented calculation inputs or result. |
| Informality Index | unavailable | No documented calculation inputs or result. |
| Liveliness Index | unavailable | No documented calculation inputs or result. |

## Separate evidence views

- Layered vector and cross-layer constraints: Source-grounded accuracy, boundary, and conceptual failures coexist with unassessed task, delivery, inclusion, security, policy, and parity dimensions; refer to the evaluation object. Experimental profile is not release-gate eligible.
- Rubric: `concept-guide-v0.1`, 51/100 (Red), below 90; score is separate from the layered decision and does not establish a hard-gate pass.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; native checks unavailable, repository discovery incomplete.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/engine.md"],"repository_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2","documentation_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":9,"completeness":8,"source_grounding":10,"style_compliance":3,"task_success":3,"technical_accuracy":18},"total":51,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:48e283c7452d2d30b8666b00b000492e722935da96953149501551c17af80d90","quality_score":"record:sha256:48d86c1ee91f8d5793bde47d6d5e21feac472589a26050b22d994f3810a5ac34","quality_report":"run:aa81c66b-749f-45bf-8ea1-48f7fcda5003:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No verified human or agent task or mental-model outcomes; no rendered delivery check.","No independently verified released product version, external integration policy, or full source completeness.","External model and MCP deployments, authorization, and support policy were not independently verified.","No commands or examples were authorized or executed; obligations describe inspected source, not observed runtime results.","Repository discovery is incomplete; this is a bounded inventory, not proof that every relevant implementation source or behavior was found.","The documentation candidate was not inspected in this inventory-only phase.","This evaluation reads the target but does not make the upstream inventory a full candidate inspection.","Reviewed 1 of 167 tracked Markdown pages, not the whole documentation set; 82 discovery gaps remain.","No product release version, approved versioned reference model beyond repository source, or rendered delivery evidence was supplied.","No independent human or agent audience outcome attempt; test-audience-understanding stopped at prerequisites.","Native documentation checks unavailable; template mapping unmapped; no rendered accessibility, navigation, or localization assessment.","Not-assessed required dimensions remain required and constrain confidence even where source contradictions are established."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
