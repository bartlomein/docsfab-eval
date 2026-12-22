# Documentation Quality Evaluation Report

## Findings

- Major — TECH-003, TECH-004, TECH-006: secret forwarding, enable-all scope, and repository-tag claims conflict with build.py (docs/customization_guide/build.md:150-204; build.py:846-849,902-918,2310-2368,2846-2855).
- Major — TECH-010 and TECH-012: omitted Docker socket/config mounts and RHEL base-image requirement (docs/customization_guide/build.md:221-263,429-436; build.py:1790-1810,1665-1679).
- Major — DOC-001: non-Docker dry-run example omits --dryrun (docs/customization_guide/build.md:358-364).
- Moderate — preset example/schema paths unresolved in inspected tree (docs/customization_guide/build.md:330-332; tools/).
- Minor — TECH-001, TECH-002, TECH-005, TECH-007, TECH-008, TECH-009, TECH-011, TECH-013: additional option, default, state, destination, error, and prerequisite gaps; fact-level trace retained in evaluation findings (build.py; CMakeLists.txt).
- Minor — DOC-002 and DOC-003: prescribed parent link missing and command blocks include shell prompts (docs/customization_guide/build.md:29-37,154-155,194-195).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 59 host-owned metadata fields and derived 11 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Product reference model, declared product version, release environment, approved audience and outcome baselines, and validated delivery surface were not supplied.
- Evidence gap: Human and agent attempts, rendered navigation/accessibility, legal/support review, and interaction/localization assessment are unavailable.
- Limitation: No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.
- Limitation: No documentation candidate was inspected in this inventory-only phase.
- Limitation: The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.
- Limitation: This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps.
- Limitation: This run reviewed 1 of 125 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Inventory-only candidate limitation pertains to the earlier technical inventory; subsequent reviews and this evaluation directly inspected the page.
- Limitation: No supported native documentation checks or rendered-link checks ran; 69 discovery gaps remain and template mapping was unmapped.
- Limitation: No rubric threshold, score, or experimental profile can grant release approval; no build or external security behavior was verified.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicting claims | Source comparison, build.py:846-849,902-918,2310-2368,2846-2855 and docs/customization_guide/build.md:150-204; unexecuted. |
| Clarity | Dry-run ambiguity | Static prose/example comparison, docs/customization_guide/build.md:358-364. |
| Consistency | Dry-run contradiction | Static comparison, docs/customization_guide/build.md:358-364. |
| Terminology | unavailable | No systematic method or checked product vocabulary. |
| Tone of Voice | unavailable | No systematic method and result. |
| Inclusive Language | unavailable | No systematic method and result. |
| Scannability | unavailable | No measured or systematic method. |
| Flesch Reading Ease | unavailable | No measured inputs or method. |
| Informality Index | unavailable | No measured inputs or method. |
| Liveliness Index | unavailable | No measured inputs or method. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Trustworthy information fails on material omission; transferable understanding has unassessed audience-transfer requirements; effective experience fails on the broken required example. Accessibility, legal/support, and human-agent parity lack evidence; security boundary is incomplete. See evaluation.json. Experimental profile is not release-gate eligible.
- Rubric score: task-guide-v0.1, 50/100 (Red), below 90; broken required example gate, fail. See quality-score.json. This score does not substitute for the layered decision.
- Human outcomes: unavailable; zero attempts recorded.
- Agent outcomes: unavailable; zero attempts recorded.
- Assurance-system measures: native checks unavailable and template unmapped (lint-documentation); no longitudinal measures supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/customization_guide/build.md"],"repository_revision":"45ac51335c8a510d809c45b546af4055d064af57","documentation_revision":"45ac51335c8a510d809c45b546af4055d064af57"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":6,"completeness":9,"source_grounding":8,"style_compliance":3,"task_success":6,"technical_accuracy":18},"total":50,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.5,"hard_gates":{"broken_required_examples":1,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:fd5b3c8d04da12b3a28b8e41086dba4a8551eced9e3b0caeeaba70e5a99bfd1f","quality_score":"record:sha256:46f490798b92865022eaf5040d558b6b0476c4a72c80c3bb4d5221dd08fe5183","quality_report":"run:564e1cbb-5e02-4a33-98be-8644e39cc404:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 59 host-owned metadata fields and derived 11 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Product reference model, declared product version, release environment, approved audience and outcome baselines, and validated delivery surface were not supplied.","Human and agent attempts, rendered navigation/accessibility, legal/support review, and interaction/localization assessment are unavailable.","No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.","No documentation candidate was inspected in this inventory-only phase.","The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.","This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps.","This run reviewed 1 of 125 tracked Markdown pages in the repository, not the whole documentation set.","Inventory-only candidate limitation pertains to the earlier technical inventory; subsequent reviews and this evaluation directly inspected the page.","No supported native documentation checks or rendered-link checks ran; 69 discovery gaps remain and template mapping was unmapped.","No rubric threshold, score, or experimental profile can grant release approval; no build or external security behavior was verified."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
