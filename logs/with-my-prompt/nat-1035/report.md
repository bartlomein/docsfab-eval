# Documentation quality evaluation report

This run reviewed **1 of 161 tracked Markdown pages**, `docs/source/extend/memory.md` at revision `191af04f5a881e6d508619773c0b5f0932493354`, not the whole documentation set. Candidate artifacts: `evaluation.json` (the first object's `evaluation`), `quality-score.json` (its `qualityScore`), and `quality-report.md` (this Markdown). The task-guide rubric applies to the page's numbered custom-provider procedure. Its **37/100 (Red), fail** score is separate from the layered negative assessment and confers no release approval. The experimental quality profile is not release-gate eligible.

## Findings

The following are the **source contradictions** responsive to the requester, rather than omissions or untested predictions:

- Major — Page line 36 declares `conversation` a required list; `src/nat/memory/models.py:77-80` permits `None` and defaults to `None` (TECH-001, FACT-2).
- Major — Page line 38 declares `metadata` without a default; `src/nat/memory/models.py:81-84` supplies an empty-dictionary default (TECH-001, FACT-3).
- Major — Page line 240 says naming the config alone registers the memory; `src/nat/cli/register_workflow.py:361-381` registers the config **and its decorated build function** (TECH-002, FACT-8). Registration was not executed.
- Major — Page lines 150 and 167 call `builder.get_memory_client` without awaiting; `src/nat/builder/workflow_builder.py:810-818` defines an async method that returns the stored client when awaited (TECH-003, FACT-16). Examples were not executed.

Other retained issues, **not additional demonstrated wrong page statements**: EDIT-003 leaves registration/build path incomplete (`docs/source/extend/memory.md:83-85,139-141`); EDIT-004 switches example field names (`:55-58,114-124`); EDIT-005 introduces an unexplained workflow name (`:200-213`). TECH-004 to TECH-008 are bounded source-backed omissions concerning tool inputs, conversion, errors, defaults/retries, data transfer and mutation, and prerequisites; each fact and uncertainty remains in `evaluation.json`. TECH-009/FACT-27 is a **product-contract mismatch** between delete tool and Zep editor (`src/nat/tool/memory_tools/delete_memory_tool.py:51-64; packages/nvidia_nat_zep_cloud/src/nat/plugins/zep_cloud/zep_editor.py:98-105`), not a completed fix or proven page-parameter error. EDIT-001/EDIT-002 are localized editorial issues, subject to the cited style-policy limits. No repeated-`1.` marker defect is claimed.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 119 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 62 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No verified human or agent task attempt, independent scenario oracle, reader-context baseline, or longitudinal outcome.
- Evidence gap: No rendered delivery, deterministic documentation validation, or accessibility and legal/policy assessment.
- Evidence gap: No confirmed product version or authoritative approved versioned product model; the repository revision is not a substitute.
- Limitation: Commands, examples, and tests were not executed; external service configuration, authorization, and responses were not independently verified.
- Limitation: Repository discovery is incomplete, so other relevant source facts may remain undiscovered.
- Limitation: This is a bounded source inventory, not a comparison with the documentation candidate; no documentation candidate was inspected.
- Limitation: The six applicable technical dimensions form a bounded-not-proven inventory, not proof of factual completeness; this evaluator inspected the approved page and selected implementation spans, not every frozen source path.
- Limitation: This run reviewed 1 of 161 tracked Markdown pages, not the whole documentation set; 119 discovery gaps include blocked navigation.
- Limitation: No independent audience task attempt or longitudinal observation; human and agent outcome lists are empty.
- Limitation: No repository-native documentation check, rendered delivery/accessibility review, or approved legal/policy review was available.
- Limitation: No authoritative versioned product reference model or confirmed product version was supplied; repository-source-bounded target model is a locator, not an approval.
- Limitation: Required currency-version-fidelity, delivery-integrity, audience-fit, visual-explanation, mental-model-transfer, task-effectiveness, efficiency-friction, contextualization, interaction-responsiveness, accessibility-and-inclusion, legal-policy-support, and human-agent-representation-parity remain unassessed for their respective missing evidence.

## Editorial goal and voice diagnostics

Diagnostics are unavailable as numerical indices without documented measurement methods and inputs; localized observations are retained in findings, not a second score.

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Source contradictions observed | Direct source comparison; `docs/source/extend/memory.md:36-40,150-169,240`; `src/nat/memory/models.py:77-84`; `src/nat/builder/workflow_builder.py:810-818`; `src/nat/cli/register_workflow.py:361-381`. |
| Clarity | Local issues | Grounded editorial review, `docs/source/extend/memory.md:20,209-213`; no audience test. |
| Consistency | Local issues | Cross-section comparison, `docs/source/extend/memory.md:55-58,114-124,200-213`. |
| Terminology | unavailable | No separately documented terminology assessment with complete inputs. |
| Tone of Voice | unavailable | No documented voice measurement across target. |
| Inclusive Language | unavailable | No documented specialist review. |
| Scannability | unavailable | No rendered or documented scan assessment. |
| Flesch Reading Ease | unavailable | No measured inputs or result. |
| Informality Index | unavailable | No defined method or measured inputs. |
| Liveliness Index | unavailable | No defined method or measured inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy-information fails on broken required example and material omission; effective-experience fails on material omission; editorial coherence defects remain alongside unassessed audience, delivery, and policy constraints. No layer-confidence average is inferred.
- Rubric view: `quality-score.json`, task-guide-v0.1, 37/100, Red, fail; separate from the layered judgment.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; native checks unavailable and process longevity not assessed.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/source/extend/memory.md"],"repository_revision":"191af04f5a881e6d508619773c0b5f0932493354","documentation_revision":"191af04f5a881e6d508619773c0b5f0932493354"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":5,"completeness":7,"source_grounding":8,"style_compliance":2,"task_success":3,"technical_accuracy":12},"total":37,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":1,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:f1efe54b49797237e46f9b31ee5fd363348b53ceca2a56926c6d41230b285325","quality_score":"record:sha256:e17947296b099833295442ebc8b0c9628605a36e3c1c55327c1f887892880570","quality_report":"run:a85de241-67c8-4bc2-9c91-30cb3d204779:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 119 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 62 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No verified human or agent task attempt, independent scenario oracle, reader-context baseline, or longitudinal outcome.","No rendered delivery, deterministic documentation validation, or accessibility and legal/policy assessment.","No confirmed product version or authoritative approved versioned product model; the repository revision is not a substitute.","Commands, examples, and tests were not executed; external service configuration, authorization, and responses were not independently verified.","Repository discovery is incomplete, so other relevant source facts may remain undiscovered.","This is a bounded source inventory, not a comparison with the documentation candidate; no documentation candidate was inspected.","The six applicable technical dimensions form a bounded-not-proven inventory, not proof of factual completeness; this evaluator inspected the approved page and selected implementation spans, not every frozen source path.","This run reviewed 1 of 161 tracked Markdown pages, not the whole documentation set; 119 discovery gaps include blocked navigation.","No independent audience task attempt or longitudinal observation; human and agent outcome lists are empty.","No repository-native documentation check, rendered delivery/accessibility review, or approved legal/policy review was available.","No authoritative versioned product reference model or confirmed product version was supplied; repository-source-bounded target model is a locator, not an approval.","Required currency-version-fidelity, delivery-integrity, audience-fit, visual-explanation, mental-model-transfer, task-effectiveness, efficiency-friction, contextualization, interaction-responsiveness, accessibility-and-inclusion, legal-policy-support, and human-agent-representation-parity remain unassessed for their respective missing evidence."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
