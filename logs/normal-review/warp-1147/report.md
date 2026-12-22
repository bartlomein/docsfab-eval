# Documentation quality evaluation report

## Findings

- Major — REV-001 caching disable instruction uses the enabling value (`docs/user_guide/debugging.rst:173-175`; `warp/config.py:109-110`; `warp/_src/context.py:2843-2849`).
- Major — REV-002 kernel-print introduction is followed by a Python-side print example (`docs/user_guide/debugging.rst:9-16`).
- Minor — REV-003 page-opening convention and REV-004 shell block language (`review-documentation:REV-003,REV-004`; `docs/user_guide/debugging.rst:1,211-213`).
- Minor — TECH-001 through TECH-007: dimension-specific omissions retained individually in evaluation findings; FACT-1 through FACT-29 remain bounded source inventory, with documented facts not alleged omitted (`verify-technical-accuracy:factInventory`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 126 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved installed product reference model, audience tasks, delivery surface, runnable checks, or human/agent attempts; no rubric safely selected and score unavailable.
- Limitation: Execution was not authorized or performed; source observations do not establish runtime output, installed optional packages, CUDA availability, or deployment support.
- Limitation: Repository discovery was reported incomplete; this inventory is bounded to the inspected debugging-related implementation, not a proof that every relevant source behavior was found.
- Limitation: The documentation candidate was not inspected in inventory-only mode.
- Limitation: This run reviewed 1 of 70 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an RST page and coverage beyond it is unverified.
- Limitation: Approved product model, audience and outcome declarations, delivery surface, and installed environment were not supplied; target fields contain explicitly labeled source-based inferences.
- Limitation: Native documentation checks unavailable; RST template unmapped and rendered links, accessibility, and delivery unverified.
- Limitation: No audience attempt ran for human or agent; no mental-model transfer, task outcome, longitudinal, or human-agent parity result.
- Limitation: The complete six-dimension inventory is bounded-not-proven, and independent frozen-source comparison beyond targeted caching check has not established factual completeness.
- Limitation: Rubric unavailable: this multi-topic debugging guide is not unambiguously an eligible task guide, concept guide, or endpoint API reference; task-guide weights were not substituted.
- Limitation: No established policy, support, localization or production security boundary; these required/conditional constraints remain unassessed.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No documented diagnostic protocol; targeted source conflict at `warp/config.py:109-110` is a finding, not an overall diagnostic. |
| Clarity | unavailable | No standalone measurement; editorial REV-002 at `docs/user_guide/debugging.rst:9-16`. |
| Consistency | unavailable | No overall diagnostic method; one conflict at `docs/user_guide/debugging.rst:173-175`. |
| Terminology | unavailable | No independent terminology method. |
| Tone of Voice | unavailable | No diagnostic method and inputs. |
| Inclusive Language | unavailable | No diagnostic method and inputs. |
| Scannability | unavailable | No rendered-reader method. |
| Flesch Reading Ease | unavailable | No text computation. |
| Informality Index | unavailable | No documented method. |
| Liveliness Index | unavailable | No documented method. |

## Separate evidence views

- Layered vector and cross-layer constraints: failing caching instruction affects trustworthy information and task effectiveness; promised example mismatch affects transferable understanding. Unassessed required dimensions and constraints remain explicit in evaluation; no established profile hard gate is asserted. Experimental profile is not release-gate eligible.
- Human outcomes: unavailable; no attempts ran.
- Agent outcomes: unavailable; no attempts ran.
- Assurance-system measures: unavailable; native checks unavailable and no process longitudinal record.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/user_guide/debugging.rst"],"repository_revision":"3b471a9a2136447a4d1dd19fd4c4b6aafddba445","documentation_revision":"3b471a9a2136447a4d1dd19fd4c4b6aafddba445"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:1f45f63c80f11a615a94c2015e51a882bd2ce4a1448d794e26030b6a7168e475","quality_score":null,"quality_report":"run:60abf6a6-45f9-489c-84bc-1f2ae7014da0:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 126 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No approved installed product reference model, audience tasks, delivery surface, runnable checks, or human/agent attempts; no rubric safely selected and score unavailable.","Execution was not authorized or performed; source observations do not establish runtime output, installed optional packages, CUDA availability, or deployment support.","Repository discovery was reported incomplete; this inventory is bounded to the inspected debugging-related implementation, not a proof that every relevant source behavior was found.","The documentation candidate was not inspected in inventory-only mode.","This run reviewed 1 of 70 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an RST page and coverage beyond it is unverified.","Approved product model, audience and outcome declarations, delivery surface, and installed environment were not supplied; target fields contain explicitly labeled source-based inferences.","Native documentation checks unavailable; RST template unmapped and rendered links, accessibility, and delivery unverified.","No audience attempt ran for human or agent; no mental-model transfer, task outcome, longitudinal, or human-agent parity result.","The complete six-dimension inventory is bounded-not-proven, and independent frozen-source comparison beyond targeted caching check has not established factual completeness.","Rubric unavailable: this multi-topic debugging guide is not unambiguously an eligible task guide, concept guide, or endpoint API reference; task-guide weights were not substituted.","No established policy, support, localization or production security boundary; these required/conditional constraints remain unassessed."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
