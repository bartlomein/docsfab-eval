# Documentation quality evaluation report

## Findings

- Major — Broken creation and addition examples contradict sparse source (TECH-001, TECH-002, REV-001, REV-003; FACT-6, FACT-13, FACT-14). `docs/domain_modules/sparse.rst:21-33,209-215`; `warp/_src/sparse.py:645-655,1556-1589`.
- Major — Inconsistent conversion inputs and invalid solver call (REV-002, REV-004). `docs/domain_modules/sparse.rst:59-88,248-251`; `warp/_src/optim/linear.py:342-380`.
- Major — Bounded omissions in six distinct source dimensions: input representations TECH-003, defaults TECH-004, mutable state TECH-005, device/trust TECH-006, errors TECH-007, prerequisites TECH-008. Every non-documented FACT and uncertainty is retained in the evaluation findings; the inventory does not prove exhaustive coverage. `warp/_src/sparse.py`; `docs/domain_modules/sparse.rst:14-215`.
- Minor — Source guide lacks direct reference and overview navigation (audit and REV-005); both destinations are separately listed in index. `docs/domain_modules/sparse.rst:1-15`; `docs/index.rst:383-404`.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 120 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Versioned approved reference model, declared reader outcomes, environment, and rendered delivery surface are missing.
- Evidence gap: No human or agent participant task or mental-model evidence; no runtime, deterministic render, or accessibility check.
- Limitation: No commands, examples, builds, or tests were executed; source-observed paths do not establish runtime or packaged behavior.
- Limitation: Repository discovery is incomplete; this inventory is bounded to the directly inspected sparse implementation, public re-export, and cited native host source, not exhaustive repository coverage.
- Limitation: The documentation candidate was not inspected in this inventory-only phase.
- Limitation: Fact inventory completeness is bounded-not-proven; stronger completeness confidence requires independent frozen-source comparison.
- Limitation: This run reviewed 1 of 72 tracked Markdown pages in the repository, not the whole documentation set; target is an RST page and count is host-supplied.
- Limitation: Text and navigation discovery incomplete, with 120 host-recorded gaps; exhaustive navigation and repository scope unverified.
- Limitation: No declared audience, intended outcome, product version, environment, approved reference-model revision, or delivered surface was available; target context fields are explicit unknowns or inferences.
- Limitation: No verified human or agent attempt; test-audience-understanding reported insufficient-evidence, not a participant outcome.
- Limitation: Native documentation checks unavailable and RST template check unmapped; no deterministic render, links, accessibility, or example execution result.
- Limitation: Sparse solver implementation was read for REV-004, separately from the technical inventory, which did not admit solver source.
- Limitation: Rubric unavailable: conceptual overview, task examples, and API-like details do not establish one unambiguous content type; concept-guide requires mental-model/boundaries/related-tasks and task-guide requires full prerequisite/procedure/recovery sections.
- Limitation: Required dimensions not assessed: currency-version-fidelity, delivery-integrity, audience-fit, visual-explanation, mental-model-transfer, interaction-responsiveness, calibrated-confidence; required constraints without specialist evidence also remain unassessed.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete versioned reference or executed examples; source conflicts in `docs/domain_modules/sparse.rst:21-33,209-215`. |
| Clarity | unavailable | Editorial issue observations exist but no defined diagnostic measurement. |
| Consistency | unavailable | REV-002 is an observed issue, not a calibrated diagnostic. |
| Terminology | unavailable | No systematic method or inputs. |
| Tone of Voice | unavailable | No systematic method or inputs. |
| Inclusive Language | unavailable | No systematic method or inputs. |
| Scannability | unavailable | Rendered surface unavailable. |
| Flesch Reading Ease | unavailable | No computation or input corpus. |
| Informality Index | unavailable | No method or computation. |
| Liveliness Index | unavailable | No method or computation. |

## Separate evidence views

- Layered vector and cross-layer constraints: Three layers retain broken-required-example as an evidenced hard failure; remaining required and conditional constraints lack specialist evidence. The experimental profile cannot grant release approval. `evaluation.json`.
- Rubric score: unavailable; `quality-score.json` unavailable. Neither a missing score nor a color band passes.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; lint and template checks provided only availability evidence.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/domain_modules/sparse.rst"],"repository_revision":"9be0dc4cf2d00edade57f78468271b24f4b08137","documentation_revision":"9be0dc4cf2d00edade57f78468271b24f4b08137"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:7657e3338b4790e11f0fc65ed3cf5d222acab6a10b7069026f24a575528dcc2e","quality_score":null,"quality_report":"run:967d4e12-daf8-458d-a5ae-1d16439959fc:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 120 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Versioned approved reference model, declared reader outcomes, environment, and rendered delivery surface are missing.","No human or agent participant task or mental-model evidence; no runtime, deterministic render, or accessibility check.","No commands, examples, builds, or tests were executed; source-observed paths do not establish runtime or packaged behavior.","Repository discovery is incomplete; this inventory is bounded to the directly inspected sparse implementation, public re-export, and cited native host source, not exhaustive repository coverage.","The documentation candidate was not inspected in this inventory-only phase.","Fact inventory completeness is bounded-not-proven; stronger completeness confidence requires independent frozen-source comparison.","This run reviewed 1 of 72 tracked Markdown pages in the repository, not the whole documentation set; target is an RST page and count is host-supplied.","Text and navigation discovery incomplete, with 120 host-recorded gaps; exhaustive navigation and repository scope unverified.","No declared audience, intended outcome, product version, environment, approved reference-model revision, or delivered surface was available; target context fields are explicit unknowns or inferences.","No verified human or agent attempt; test-audience-understanding reported insufficient-evidence, not a participant outcome.","Native documentation checks unavailable and RST template check unmapped; no deterministic render, links, accessibility, or example execution result.","Sparse solver implementation was read for REV-004, separately from the technical inventory, which did not admit solver source.","Rubric unavailable: conceptual overview, task examples, and API-like details do not establish one unambiguous content type; concept-guide requires mental-model/boundaries/related-tasks and task-guide requires full prerequisite/procedure/recovery sections.","Required dimensions not assessed: currency-version-fidelity, delivery-integrity, audience-fit, visual-explanation, mental-model-transfer, interaction-responsiveness, calibrated-confidence; required constraints without specialist evidence also remain unassessed."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
