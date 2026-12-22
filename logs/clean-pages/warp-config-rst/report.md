# Documentation quality evaluation report

This read-only run reviewed **1 of 70 tracked Markdown pages in the repository, not the whole documentation set**; the approved target `docs/api_reference/warp_config.rst` is RST. Revision: `3b471a9a2136447a4d1dd19fd4c4b6aafddba445`. The experimental profile is not release-gate eligible. Source-page material omissions support a trustworthy-information hard gate; understanding and experience remain incompletely assessed. The score and `quality-score.json` locator are unavailable: the staged API rubric describes HTTP endpoints, authentication, requests, and responses rather than Python configuration attributes. Candidate evaluation and report locators: `evaluation.json`, `quality-report.md`; these are response artifacts pending host validation, not files written here.

## Findings

- Major — TECH-001 (FACT-1–FACT-5): input values, assignment timing, and module-option input contracts absent from source page (`docs/api_reference/warp_config.rst:12-41`; admitted `warp/config.py:64-85`, `warp/_src/context.py:7404-7425`).
- Major — TECH-002 (FACT-6–FACT-31): defaults, override precedence, and conditional compilation/loading behavior absent from source page (`docs/api_reference/warp_config.rst:12-41`; admitted `warp/_src/context.py:2624-2635`, `warp/_src/build.py:141-168`).
- Major — TECH-003 (FACT-32–FACT-34): copied defaults, cache initialization, and module mutation boundaries absent (`warp/_src/context.py:2304-2315`, `warp/_src/context.py:7419-7425`).
- Major — TECH-004 (FACT-35–FACT-37): launch output, trace, and cache destinations absent; no privacy violation verified (`warp/_src/context.py:6690-6696`, `warp/_src/build.py:150-168`).
- Major — TECH-005 (FACT-38–FACT-42): warning, exception, and cache-selection conditions absent; a failed-build retry policy is not established (`warp/_src/context.py:7501-7509`, `warp/_src/build.py:79-103`).
- Major — TECH-006 (FACT-43–FACT-47): device, driver, path, toolkit, and CPU architecture conditions absent (`warp/_src/context.py:3370-3383`, `warp/_src/build.py:121-135`).
- Minor — STYLE-001/002: review-guide title/opening concerns require applicability confirmation (`docs/api_reference/warp_config.rst:1-9`; `.docsfab-governed-assets/skills/review-documentation/SKILL.md:84`). STYLE-003: introduce the setting list with a complete sentence under `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68` (`docs/api_reference/warp_config.rst:9-16`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 126 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 41 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: approved product model, declared audience/outcomes/risk/environment and locked reader-impact baseline not supplied.
- Evidence gap: rendered Sphinx reference, generated stubs, link/navigation checks, deterministic execution, accessibility and policy assessment not supplied; native checks unavailable and RST template unmapped.
- Evidence gap: independent human and agent audience attempts did not run; no task-effectiveness, mental-model, friction, or parity result.
- Limitation: No commands, builds, tests, CUDA operations, or filesystem writes were executed. Installed-package behavior, device capabilities, destinations, and deployment support remain unverified.
- Limitation: Repository text and navigation discovery was reported incomplete; the documentation candidate was not inspected in inventory-only mode.
- Limitation: This is a bounded inspection of configuration declarations and selected consuming paths, not proof that every configuration behavior or source file was discovered.
- Limitation: The six-dimension fact inventory is bounded-not-proven, not an exhaustive source comparison.
- Limitation: Reviewed 1 of 70 tracked Markdown pages in the repository, not the whole documentation set; approved target is RST; other pages are out of scope.
- Limitation: No approved product reference model, declared audience, environment, outcomes, outcome/risk classifications, or rendered delivery surface were supplied; target metadata labels inferred context rather than approved declarations.
- Limitation: No independent audience attempts ran, so separate human and agent outcomes are empty.
- Limitation: Rendered Sphinx build, autosummary stubs, navigation, accessibility, and delivery integrity remain unverified; native checks unavailable; RST template unmapped.
- Limitation: Repository discovery incomplete (text and navigation, 126 recorded gaps); source-level toctree does not prove delivered navigation.
- Limitation: No applicable localization, privacy/security, legal/support policy review or representative human-agent parity assessment.
- Limitation: Experimental docsfab-documentation-quality v0.1 is not release-gate eligible.
- Limitation: No single content-type rubric covers a Python configuration-module reference: staged api-reference-v0.1 requires HTTP endpoints, authentication, requests, and responses; score unavailable.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No rendered claim-by-claim comparison. |
| Clarity | unavailable | No representative reader method or rendered page. |
| Consistency | unavailable | No complete comparison. |
| Terminology | unavailable | No declared audience or rendered terminology inventory. |
| Tone of Voice | unavailable | No defined method and complete inputs. |
| Inclusive Language | unavailable | No defined method and complete inputs. |
| Scannability | unavailable | No rendered page or method. |
| Flesch Reading Ease | unavailable | No suitable prose sample or calculated result. |
| Informality Index | unavailable | No defined method and inputs. |
| Liveliness Index | unavailable | No defined method and inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; source-level omission hard gate for trustworthy information, all unassessed dimensions and cross-layer constraints retained, with no claim of rendered failure.
- Rubric score: unavailable; `quality-score.json` locator unavailable.
- Human outcomes: none ran; empty list retained separately by host.
- Agent outcomes: none ran; empty list retained separately by host.
- Assurance-system measures: unavailable; lint result reports no supported native check and unmapped RST template, not a document pass.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/api_reference/warp_config.rst"],"repository_revision":"3b471a9a2136447a4d1dd19fd4c4b6aafddba445","documentation_revision":"3b471a9a2136447a4d1dd19fd4c4b6aafddba445"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:dce1c1f82c39d5ef62dfbbbbc36add0eb9eb30ec6f29fe25bee3764be6fdc23a","quality_score":null,"quality_report":"run:dfc39d4b-4b95-4183-897b-45428d1b8d7b:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 126 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 41 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","approved product model, declared audience/outcomes/risk/environment and locked reader-impact baseline not supplied.","rendered Sphinx reference, generated stubs, link/navigation checks, deterministic execution, accessibility and policy assessment not supplied; native checks unavailable and RST template unmapped.","independent human and agent audience attempts did not run; no task-effectiveness, mental-model, friction, or parity result.","No commands, builds, tests, CUDA operations, or filesystem writes were executed. Installed-package behavior, device capabilities, destinations, and deployment support remain unverified.","Repository text and navigation discovery was reported incomplete; the documentation candidate was not inspected in inventory-only mode.","This is a bounded inspection of configuration declarations and selected consuming paths, not proof that every configuration behavior or source file was discovered.","The six-dimension fact inventory is bounded-not-proven, not an exhaustive source comparison.","Reviewed 1 of 70 tracked Markdown pages in the repository, not the whole documentation set; approved target is RST; other pages are out of scope.","No approved product reference model, declared audience, environment, outcomes, outcome/risk classifications, or rendered delivery surface were supplied; target metadata labels inferred context rather than approved declarations.","No independent audience attempts ran, so separate human and agent outcomes are empty.","Rendered Sphinx build, autosummary stubs, navigation, accessibility, and delivery integrity remain unverified; native checks unavailable; RST template unmapped.","Repository discovery incomplete (text and navigation, 126 recorded gaps); source-level toctree does not prove delivered navigation.","No applicable localization, privacy/security, legal/support policy review or representative human-agent parity assessment.","Experimental docsfab-documentation-quality v0.1 is not release-gate eligible.","No single content-type rubric covers a Python configuration-module reference: staged api-reference-v0.1 requires HTTP endpoints, authentication, requests, and responses; score unavailable."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
