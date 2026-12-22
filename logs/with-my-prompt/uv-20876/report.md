# Documentation Quality Evaluation Report

This revision-bound review covers `docs/concepts/projects/init.md`: **1 of 197 tracked Markdown pages**, not the whole documentation set. The page explains project kinds and initialization through examples. The experimental quality profile is not release-gate eligible. The concept-guide rubric yields **63/100 (Yellow)**, below its 90-point threshold; that score does not replace the layered assessment.

## Findings

- **Minor, source-code contradiction:** At `init.md:331`, the page says bare initialization will not add authors. For `--bare` combined with `--lib` or a build backend, the code selects `BareWithBuildSystem` and attempts Git author inference; authors can be added if information is available. This retains **FACT-31, TECH-012, and TECH-014**. Evidence: `crates/uv/src/settings.rs:522-529`; `crates/uv/src/commands/project/init.rs:757-764,1268-1328`. Git configuration and generated output were not observed.
- **Minor, bounded omissions rather than demonstrated contradictions:** The technical inventory identifies missing qualifications for backend and script inputs (**FACT-3, FACT-4; TECH-001–002**); Python selection (**FACT-8, FACT-10, FACT-33; TECH-003**); generated files (**FACT-13–16; TECH-004–006**); script behavior (**FACT-18, FACT-22, FACT-28; TECH-007**); parent workspaces (**FACT-20, FACT-23, FACT-25; TECH-008**); Git (**FACT-24, FACT-27, FACT-32; TECH-009**); outputs, native files, and pins (**FACT-19, FACT-26, FACT-29; TECH-010–011, TECH-013**); and conditional author inference (**FACT-30; TECH-012, TECH-014**). The structured findings retain each fact's qualification and source locators. Do not present these omissions as additional answers to the request for statements contradicted by code.
- **Minor, independent editorial concerns:** **DOC-001** concerns title and parent navigation (`init.md:1-3`); **DOC-002** concerns mixed commands and output (`init.md:94-100`). Neither establishes an incorrect command or a failed reader task.

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 130 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 47 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No human or agent attempt, representative audience profile, executed initialization example, rendered delivery check, or installed product-version comparison was supplied.
- Limitation: No commands or examples were executed, so filesystem, interpreter, Git, workspace, and build outcomes remain unobserved.
- Limitation: The documentation candidate was not inspected or compared in this phase.
- Limitation: This is a bounded inventory of the inspected initialization implementation at the frozen revision, not proof that every relevant source fact was found; repository discovery was reported incomplete.
- Limitation: This evaluation directly inspected the page and implementation for the identified bare-project contradiction, not every frozen-source behavior.
- Limitation: This run reviewed 1 of 197 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Repository discovery has 130 recorded gaps; navigation-graph coverage was blocked.
- Limitation: No immutable rendered delivery, installed product version, approved product-model revision, representative audience profile, human attempt, or agent attempt was supplied.
- Limitation: Native documentation checks were unavailable; template conformance was unmapped, not passed.
- Limitation: The experimental profile is not eligible for release gating.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Bounded technical comparison is retained as findings, not a complete diagnostic. |
| Clarity | unavailable | Editorial observations exist, but no complete diagnostic method and inputs were supplied. |
| Consistency | unavailable | A local exception is identified; no complete diagnostic method was supplied. |
| Terminology | unavailable | No documented method and complete inputs were supplied. |
| Tone of Voice | unavailable | No documented method and complete inputs were supplied. |
| Inclusive Language | unavailable | No documented method and complete inputs were supplied. |
| Scannability | unavailable | No documented method and complete inputs were supplied. |
| Flesch Reading Ease | unavailable | No measured inputs or method were supplied. |
| Informality Index | unavailable | No measured inputs or method were supplied. |
| Liveliness Index | unavailable | No measured inputs or method were supplied. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: See the evaluation object. No hard-gate failure is established; required dimensions without evidence remain not assessed.
- Rubric score: See the separate qualityScore object; its below-threshold decision does not establish a layered hard gate.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; check availability and discovery gaps are limitations, not document-quality outcomes.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/concepts/projects/init.md"],"repository_revision":"8afd62105cf46e7251f56645253e15cfcd1da678","documentation_revision":"8afd62105cf46e7251f56645253e15cfcd1da678"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":10,"completeness":11,"source_grounding":13,"style_compliance":3,"task_success":4,"technical_accuracy":22},"total":63,"threshold":90,"interpretation_band":"Yellow","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:1a871a59fbe9d7d07ad847862604f05d42d6fc59e9e865a6b220663146483762","quality_score":"record:sha256:31c9553b02dc9e1e2f89524144afa80abcd5199e98a6ab3317df6140e6ad5861","quality_report":"run:7cc8f815-1391-490e-b38e-34a5eec366d7:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 130 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 47 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No human or agent attempt, representative audience profile, executed initialization example, rendered delivery check, or installed product-version comparison was supplied.","No commands or examples were executed, so filesystem, interpreter, Git, workspace, and build outcomes remain unobserved.","The documentation candidate was not inspected or compared in this phase.","This is a bounded inventory of the inspected initialization implementation at the frozen revision, not proof that every relevant source fact was found; repository discovery was reported incomplete.","This evaluation directly inspected the page and implementation for the identified bare-project contradiction, not every frozen-source behavior.","This run reviewed 1 of 197 tracked Markdown pages in the repository, not the whole documentation set.","Repository discovery has 130 recorded gaps; navigation-graph coverage was blocked.","No immutable rendered delivery, installed product version, approved product-model revision, representative audience profile, human attempt, or agent attempt was supplied.","Native documentation checks were unavailable; template conformance was unmapped, not passed.","The experimental profile is not eligible for release gating."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
