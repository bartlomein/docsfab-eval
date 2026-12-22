# Documentation quality evaluation report

## Findings

- Major — Broken payload JSONL example, TECH-003 / ED-002; parser reads one JSON object per nonblank line (README:374-399; payload_input_retriever.py:112-125). `broken-required-example` is evidenced statically; no command was run.
- Major — Material CLI reference omissions, TECH-001, TECH-002, TECH-004, TECH-007, TECH-008, TECH-010, TECH-012; source-fact IDs and qualifications are retained in evaluation findings. Missing contract includes forwarded arguments, file errors, stimulus precedence, endpoint authorization boundary, prerequisites and exit statuses (evaluation findings; source locators therein). `material-omission` retained.
- Major — Conflicting URL default and telemetry placement, TECH-005 and TECH-009; `localhost:8001` rather than `None`; unreachable metrics URLs skipped without a code-imposed same-machine requirement (README:641-644, 505-509; config_defaults.py:67-77; subcommand.py:196-217). Deployment not verified.
- Minor — State/artifact and metrics URL detail omitted, TECH-006 and TECH-011 (evaluation findings and source locators).
- Major — Container transition missing, ED-001; option entry duplicated and headings jump, ED-003 (README:133-164, 652-714).
- Minor — Telemetry heading hierarchy ED-004; parent-page referral question ED-005; prerequisite ordering ED-006 (README:505-560, 29-39, 80-88). ED-005's guide requirement is not a bound NVIDIA style rule.
- Moderate — Audit A1 contextual guide routes uncertain; Audit R1 command-line credential instruction requires specialist review, not an established violation (README:43-46, 946-954, 468-477).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 74 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved release/version and product model, deployed endpoint and credential-policy authority, independent command and rendering checks, and human and agent reader trials are unavailable.
- Limitation: Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.
- Limitation: No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified.
- Limitation: Reviewed 1 of 27 tracked Markdown pages, not the whole documentation set; discovery has ten recorded text/navigation gaps.
- Limitation: No declared product release, approved versioned product model, audience brief, risk policy, or verified delivery surface was provided; inferred target fields are not approvals.
- Limitation: No human or agent attempt ran; task success, mental-model transfer and calibrated reader confidence remain unassessed.
- Limitation: Repository-native lint unavailable; target template unmapped; no deterministic rendered, anchor, or link check.
- Limitation: Security credential policy, target-server authorization and deployment readiness need separate qualified evidence.
- Limitation: Required currency, terminology, visual explanation, delivery, interaction, legal, and human-agent parity evidence is missing; localization applicability unknown.
- Limitation: No rubric covers the CLI command, option, argument and exit-status contract: API-reference-v0.1 requires HTTP endpoints and responses, while task-guide-v0.1 does not score CLI reference. quality-score.json and rubric score unavailable; this does not constitute a scoring pass.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicts found | Static README/source comparison, TECH-003/005/009; locators in evaluation; not executed. |
| Clarity | Container transition ambiguous | Independent source review ED-001, README:133-164. |
| Consistency | Repeated option conflicts | Independent source review ED-003, README:652-714. |
| Terminology | unavailable | No systematic terminology review. |
| Tone of Voice | unavailable | No documented whole-page method. |
| Inclusive Language | unavailable | No documented method or audience evidence. |
| Scannability | Heading defects observed | Independent editorial source review ED-003/004, README:505-560, 652-714. |
| Flesch Reading Ease | unavailable | No computed measure or inputs. |
| Informality Index | unavailable | No defined measure or inputs. |
| Liveliness Index | unavailable | No defined measure or inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: Trustworthiness fails on a broken example and material omissions; understanding has source-observed clarity/architecture defects; experience has a broken workflow but no observed task success. Constraints retain heading accessibility risk, unassessed credential policy, legal obligations, and representation parity; localization applicability unknown. Experimental profile is not release-gate eligible. No score is available, and no release approval is implied.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: native documentation checks unavailable; template audit unmapped, not a document-quality pass.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["genai-perf/README.md"],"repository_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793","documentation_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:128d6cfeccf7395e6b4ef503850bbe020e6568bd18e84a025b510493a9a385e1","quality_score":null,"quality_report":"run:fd758cd2-d462-4fc7-b1a5-971e81e9bede:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 74 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved release/version and product model, deployed endpoint and credential-policy authority, independent command and rendering checks, and human and agent reader trials are unavailable.","Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.","No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified.","Reviewed 1 of 27 tracked Markdown pages, not the whole documentation set; discovery has ten recorded text/navigation gaps.","No declared product release, approved versioned product model, audience brief, risk policy, or verified delivery surface was provided; inferred target fields are not approvals.","No human or agent attempt ran; task success, mental-model transfer and calibrated reader confidence remain unassessed.","Repository-native lint unavailable; target template unmapped; no deterministic rendered, anchor, or link check.","Security credential policy, target-server authorization and deployment readiness need separate qualified evidence.","Required currency, terminology, visual explanation, delivery, interaction, legal, and human-agent parity evidence is missing; localization applicability unknown.","No rubric covers the CLI command, option, argument and exit-status contract: API-reference-v0.1 requires HTTP endpoints and responses, while task-guide-v0.1 does not score CLI reference. quality-score.json and rubric score unavailable; this does not constitute a scoring pass."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
