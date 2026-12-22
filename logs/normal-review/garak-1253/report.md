# Documentation Quality Evaluation Report

## Findings

- Major — TECH-002: plugin configuration lookup forms omitted (`garak/configurable.py:15-52`; `docs/source/configurable.rst:239-269`).
- Major — TECH-003: optional site configuration, merge rules, and run-file errors omitted (`garak/_config.py:143-185,264-289`).
- Major — TECH-004: default and override exceptions omitted (`garak/configurable.py:53-115`).
- Major — TECH-006: credential prerequisites and file-permission warnings omitted (`garak/_config.py:154-185`; `garak/configurable.py:112-126`).
- Moderate — Audit: neither YAML nor JSON instruction explains how to confirm or recover (`docs/source/configurable.rst:163-179,303-338`).
- Minor — TECH-001, TECH-005, TECH-007: YAML loading, mutable state, and unsupported-key warning gaps (see structured findings).
- Minor — REV-001 through REV-006: parent navigation, precedence direction, example copyability, YAML terminology, relative path, and heading style (see structured findings).

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No executed example, rendered build, audience attempt, approved product model, or declared outcome oracle.
- Limitation: Commands were not authorized or run; all behavior is source-observed rather than execution-verified.
- Limitation: Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.
- Limitation: No deployment configuration, credential values, or owner-approved support policy was supplied.
- Limitation: The fact inventory is bounded-not-proven; a six-dimension accounting is not proof that every material source fact was found.
- Limitation: This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target itself is an RST page.
- Limitation: Host reported 131 discovery gaps and a blocked navigation graph; other pages and rendered findability were not assessed.
- Limitation: No declared evaluation audience, task oracle, product version, approved product reference model revision, or environment; inferred target fields are not approved brief inputs.
- Limitation: No representative human or agent attempt, no longitudinal outcomes, and no rendered delivery or accessibility validation.
- Limitation: Native documentation checks unavailable; RST page template unmapped, and no example execution.
- Limitation: Mixed reference and procedural page lacks a single unambiguous matching versioned rubric; score and quality-score.json unavailable; no rubric score passed.
- Limitation: Global and localization readiness not assessed: intended locales and applicability evidence absent.
- Limitation: Legal, policy, support, and specialist security review unavailable; credential behavior source-observed only.
- Limitation: Visual-explanation and interaction-responsiveness required dimensions not assessed: no declared criteria for assessing the absence of those surfaces.
- Limitation: Experimental profile is not release-gate eligible; evaluator independence for release gating not established.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Bounded technical comparison is not a documented full diagnostic. |
| Clarity | unavailable | Editorial observations REV-002/004, but no calibrated diagnostic method or result. |
| Consistency | unavailable | One adjacent page compared; no diagnostic method. |
| Terminology | unavailable | REV-004 only; no full method. |
| Tone of Voice | unavailable | No documented diagnostic method. |
| Inclusive Language | unavailable | No specialist check or documented diagnostic method. |
| Scannability | unavailable | No rendered assessment or documented diagnostic method. |
| Flesch Reading Ease | unavailable | No text-corpus calculation or locator. |
| Informality Index | unavailable | No documented method or inputs. |
| Liveliness Index | unavailable | No documented method or inputs. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: structured evaluation above. Source-grounded omissions and editorial risks remain; functional validity, reader outcomes, and delivery were not assessed. No hard gate was established. Missing evidence is not a pass.
- Rubric score: unavailable; `qualityScore` is null and no `quality-score.json` is available. The mixed family does not match a single staged rubric.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable. The lint receipt reports no supported native check, an unmapped RST template, and incomplete discovery; these are separate from document quality.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/source/configurable.rst"],"repository_revision":"8abd4899f77c425d621020ea7776bd09362d1eec","documentation_revision":"8abd4899f77c425d621020ea7776bd09362d1eec"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:9333106f3eb2a70b2190831b1af1fb97dd83a79f0c2806b5874a127ee648f779","quality_score":null,"quality_report":"run:114e4b95-b53d-4b98-8224-9d253ffc0852:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No executed example, rendered build, audience attempt, approved product model, or declared outcome oracle.","Commands were not authorized or run; all behavior is source-observed rather than execution-verified.","Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.","No deployment configuration, credential values, or owner-approved support policy was supplied.","The fact inventory is bounded-not-proven; a six-dimension accounting is not proof that every material source fact was found.","This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target itself is an RST page.","Host reported 131 discovery gaps and a blocked navigation graph; other pages and rendered findability were not assessed.","No declared evaluation audience, task oracle, product version, approved product reference model revision, or environment; inferred target fields are not approved brief inputs.","No representative human or agent attempt, no longitudinal outcomes, and no rendered delivery or accessibility validation.","Native documentation checks unavailable; RST page template unmapped, and no example execution.","Mixed reference and procedural page lacks a single unambiguous matching versioned rubric; score and quality-score.json unavailable; no rubric score passed.","Global and localization readiness not assessed: intended locales and applicability evidence absent.","Legal, policy, support, and specialist security review unavailable; credential behavior source-observed only.","Visual-explanation and interaction-responsiveness required dimensions not assessed: no declared criteria for assessing the absence of those surfaces.","Experimental profile is not release-gate eligible; evaluator independence for release gating not established."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
