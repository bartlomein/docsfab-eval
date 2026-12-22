# Documentation quality evaluation report

## Findings

- Major — Material configuration omissions TECH-002, TECH-003, sensitive-file warnings TECH-005 and missing-key behavior TECH-007; technical uncertainties and implementation locators are retained separately in evaluation.
- Major — Unclear language settings (ED-002; `docs/source/configurable.rst:113-114`).
- Minor — Other source branches TECH-001, TECH-004, TECH-006 and editorial issues ED-001, ED-003, ED-004, ED-005 remain open in evaluation.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 44 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved versioned product model, rendered navigation/build, executable examples, REST implementation or human/agent journeys with independent oracles.
- Limitation: No command execution was authorized or performed; source paths and branches are observations, not observed runtime outcomes.
- Limitation: No documentation candidate was inspected, and no deployment configuration, external service, or owner-approved support policy was verified.
- Limitation: This is a bounded inventory of the inspected configuration implementation, not proof that every material source fact was discovered; repository discovery was reported incomplete.
- Limitation: The technical inventory's no-documentation-candidate limitation describes its upstream review, not this evaluator's direct reading of docs/source/configurable.rst.
- Limitation: This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an .rst page and coverage beyond it is unverified.
- Limitation: Repository discovery had 131 recorded gaps including blocked navigation; no build, rendered route or native lint check available; RST template mapping unsupported.
- Limitation: No approved versioned product model, explicit product version, reader contexts, audience profiles, independent oracles or retention boundary; audiences and outcomes are inferred from the target.
- Limitation: No human or agent attempt ran; no longitudinal observation.
- Limitation: No single staged rubric safely covers this mixed hierarchy, configuration reference and usage page: API rubric demands endpoints/authentication/HTTP responses; task and concept rubrics do not unambiguously fit. Score unavailable, not a pass.
- Limitation: Required dimensions without evidence are not-assessed with confidence 0; source toctree does not prove rendered navigation.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No full approved-model comparison or execution. |
| Clarity | localized defect | Direct review of `docs/source/configurable.rst:113-114`; ED-002. |
| Consistency | unavailable | No cross-page/rendered comparison. |
| Terminology | localized defect | Direct review of `docs/source/configurable.rst:113-114`; ED-002, ED-003. |
| Tone of Voice | unavailable | No comprehensive method. |
| Inclusive Language | unavailable | No comprehensive method. |
| Scannability | localized issue | Editorial inspection of `docs/source/configurable.rst:9-21,208`; ED-004, ED-005. |
| Flesch Reading Ease | unavailable | No computed method or inputs. |
| Informality Index | unavailable | No computed method or inputs. |
| Liveliness Index | unavailable | No computed method or inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: trustworthy information has a material-omission hard-gate failure; understanding, experience and cross-layer constraints retain unassessed evidence; see evaluation. Experimental profile cannot authorize release.
- Rubric score: unavailable (`qualityScore`: null), not a passing score.
- Human outcomes: unavailable; no admitted attempt.
- Agent outcomes: unavailable; no admitted attempt.
- Assurance-system measures: unavailable; audit and lint show check limitations, not longitudinal process measures.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/source/configurable.rst"],"repository_revision":"8abd4899f77c425d621020ea7776bd09362d1eec","documentation_revision":"8abd4899f77c425d621020ea7776bd09362d1eec"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:f2e5b04e4eb8a15cb1c0f62a7379ae56a2bc0e7a56798ce36c3c15c22033d1cc","quality_score":null,"quality_report":"run:64081324-006f-4948-85c9-b7f9bc25b0c1:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 44 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No approved versioned product model, rendered navigation/build, executable examples, REST implementation or human/agent journeys with independent oracles.","No command execution was authorized or performed; source paths and branches are observations, not observed runtime outcomes.","No documentation candidate was inspected, and no deployment configuration, external service, or owner-approved support policy was verified.","This is a bounded inventory of the inspected configuration implementation, not proof that every material source fact was discovered; repository discovery was reported incomplete.","The technical inventory's no-documentation-candidate limitation describes its upstream review, not this evaluator's direct reading of docs/source/configurable.rst.","This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an .rst page and coverage beyond it is unverified.","Repository discovery had 131 recorded gaps including blocked navigation; no build, rendered route or native lint check available; RST template mapping unsupported.","No approved versioned product model, explicit product version, reader contexts, audience profiles, independent oracles or retention boundary; audiences and outcomes are inferred from the target.","No human or agent attempt ran; no longitudinal observation.","No single staged rubric safely covers this mixed hierarchy, configuration reference and usage page: API rubric demands endpoints/authentication/HTTP responses; task and concept rubrics do not unambiguously fit. Score unavailable, not a pass.","Required dimensions without evidence are not-assessed with confidence 0; source toctree does not prove rendered navigation."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
