# Documentation Quality Evaluation Report

This revision-bound run reviewed **1 of 184 tracked Markdown pages**, `architecture/models.md`, not the whole documentation set. The page is a conceptual architecture guide, so the separate rubric view uses `concept-guide-v0.1`: **40/100 (Red), fail**. The locked layered profile is experimental and is not release-gate eligible.

## Findings

The following are contradictions in the page, with the page line, its claim, and the implementing source. Other retained inventory items describe omissions or qualifications, not additional claims that the page gets wrong.

- **Major — ramp controller:** At `architecture/models.md:42`, the page names `ThrottleManager` and `rampup_seconds`. State creation and ramp calculation use `AdaptiveRequestAdmissionController` and `startup_ramp_seconds` (`packages/data-designer-engine/src/data_designer/engine/models/request_admission/controller.py:640-691`; MOD-001). The independent technical review did not admit that controller path, so its own verdict on this claim remained unverified.
- **Major — facade methods:** At `architecture/models.md:49-50`, the page lists `embeddings`/`aembeddings` and `image_generation`/`aimage_generation`. The inspected facade instead implements `generate_text_embeddings` and `generate_image`/`agenerate_image` (`packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-633,671-722,875-910`; TECH-001, FACT-3–FACT-5). An image response without images raises `ImageGenerationError`.
- **Major — generator call and parsed output:** At `architecture/models.md:65,73`, the page says the generator calls `completion()` with a prompt and receives parsed results. The inspected LLM completion generator calls `generate()`, which handles parsing; `completion()` accepts messages and returns `ChatCompletionResponse` (`packages/data-designer-engine/src/data_designer/engine/column_generators/generators/llm_completion.py:63-71`; `packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259,829-854`; MOD-003, TECH-002, FACT-2).
- **Major — unconditional usage tracking:** At `architecture/models.md:59`, the page says every successful or failed request is tracked. `completion()` skips that update when `skip_usage_tracking` is true (`packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265,912-930`; TECH-003, FACT-18).
- **Major — effective sync 429 retries:** At `architecture/models.md:33,75`, the sync transport setting is presented as allowing transparent 429 retries in the described flow. When request admission is supplied, the factory gives the adapter **zero transport retries**; the executor does not retry rate limits (`packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-118`; `packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:217-229`; MOD-002, TECH-004, FACT-7). A separately configured client without request admission is a different case.
- **Minor — tool-choice exception:** At `architecture/models.md:51`, “only until the first tool call” omits that `tool_choice` inside `extra_body` is sent unchanged on every round (`packages/data-designer-engine/src/data_designer/engine/models/facade.py:355-358`; MOD-004).

The structured evaluation separately retains TECH-005–TECH-010 and each linked, non-documented source fact. Those omissions require a conceptual-scope judgment before treating every implementation detail as mandatory page content. The source inventory also retains the 60-second factory timeout default, retry defaults, provider routes, state changes, errors, and environment-dependent prerequisites with their execution qualifications.

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 53 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No completed human or agent understanding attempt establishes mental-model transfer, task effectiveness, or representation parity.
- Evidence gap: No deterministic execution, rendered delivery check, or provider request establishes functional behavior or delivery integrity.
- Evidence gap: No approved deployed-product version, legal/support assessment, or localization and accessibility review was supplied.
- Limitation: Commands and external provider integrations were not executed; observations describe inspected source operations, not deployed behavior or provider support.
- Limitation: Repository discovery is incomplete; this source-derived inventory is bounded to the inspected model implementation and configuration paths and does not prove every relevant source fact was found.
- Limitation: The documentation candidate was not inspected in inventory-only mode.
- Limitation: This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Host-observed structure, text, navigation, and metadata discovery has 137 gaps; the focused review does not establish exhaustive repository navigation coverage.
- Limitation: The audience-understanding step ran no participant attempt and lacked a frozen scenario, representative participant, and run authority; human and agent outcomes remain unavailable.
- Limitation: No deterministic documentation check, rendered delivery check, or provider execution was supplied; functional validity and delivery integrity remain unassessed.
- Limitation: A deployed product version and deployment environment were not established; the comparison is revision-bound to inspected repository source.
- Limitation: The bounded six-dimension fact inventory is not proof that every material source fact was discovered; no independent exhaustive frozen-source comparison was performed.
- Limitation: Legal, support, localization, accessibility, and representation-parity evidence was not supplied.

## Editorial Goal and Voice Diagnostics

These diagnostics are not a second overall score.

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Contradictions found | Independent source comparisons; `architecture/models.md:42,49-50,59,65,73-75`; TECH-001–TECH-004 and MOD-001–MOD-003. |
| Clarity | Limited expert judgment | Section and flow reading at `architecture/models.md:7-84`; no reader comprehension measurement. |
| Consistency | Incorrect method boundary | Compare `architecture/models.md:65,73` with `llm_completion.py:63-71` and `facade.py:230-259`. |
| Terminology | Incorrect identifiers | Compare `architecture/models.md:42,49-50` with `controller.py:640-691` and `facade.py:671-722`. |
| Tone of Voice | unavailable | No documented systematic assessment against the bound style profile. |
| Inclusive Language | unavailable | No documented inclusive-language assessment. |
| Scannability | unavailable | No documented method and measured result. |
| Flesch Reading Ease | unavailable | No measured input or calculation. |
| Informality Index | unavailable | No documented method or measured input. |
| Liveliness Index | unavailable | No documented method or measured input. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: The structured evaluation records established trust and conceptual-model defects separately from unassessed delivery, audience, accessibility, policy, and parity dimensions. No unevidenced hard gate is asserted.
- Rubric score: `concept-guide-v0.1`, 40/100 (Red), fail; it neither replaces the layered vector nor supplies missing outcomes.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; no process-measure record was supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/models.md"],"repository_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992","documentation_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":8,"completeness":9,"source_grounding":9,"style_compliance":4,"task_success":2,"technical_accuracy":8},"total":40,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:e53ccaf225c0ebbcac438df4946af75d0f274bc4075ef68fb99bf82956be4a52","quality_score":"record:sha256:360526b451b5bafa7a72164f73354b362874f8e600088726366ab0147a37a28a","quality_report":"run:44195806-bc00-473b-b7df-16d570d8b6e1:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 53 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No completed human or agent understanding attempt establishes mental-model transfer, task effectiveness, or representation parity.","No deterministic execution, rendered delivery check, or provider request establishes functional behavior or delivery integrity.","No approved deployed-product version, legal/support assessment, or localization and accessibility review was supplied.","Commands and external provider integrations were not executed; observations describe inspected source operations, not deployed behavior or provider support.","Repository discovery is incomplete; this source-derived inventory is bounded to the inspected model implementation and configuration paths and does not prove every relevant source fact was found.","The documentation candidate was not inspected in inventory-only mode.","This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set.","Host-observed structure, text, navigation, and metadata discovery has 137 gaps; the focused review does not establish exhaustive repository navigation coverage.","The audience-understanding step ran no participant attempt and lacked a frozen scenario, representative participant, and run authority; human and agent outcomes remain unavailable.","No deterministic documentation check, rendered delivery check, or provider execution was supplied; functional validity and delivery integrity remain unassessed.","A deployed product version and deployment environment were not established; the comparison is revision-bound to inspected repository source.","The bounded six-dimension fact inventory is not proof that every material source fact was discovered; no independent exhaustive frozen-source comparison was performed.","Legal, support, localization, accessibility, and representation-parity evidence was not supplied."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
