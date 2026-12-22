# Documentation Quality Evaluation Report

This run reviewed 1 of 313 tracked Markdown pages in the repository, not the whole documentation set. The task-guide rubric covers the main quickstart; the supporting configuration deep dive was also assessed. Revision: `a1bbf336113604a1b558184ec5cd6d510f170ef7`. Rubric score: 46/100 (Red), fail. The experimental layered profile is not release-gate eligible.

## Findings

- Major — Latency field names conflict with source (`benchmark/README.md:193-208`; `benchmark/mock_llm_server/config.py:37-57`).
- Major — REV-001 and TECH-007: The validation step omits `curl` and `jq` prerequisites and failure-exit guidance (`benchmark/README.md:61-70`; `benchmark/scripts/validate_mocks.sh:51-59,247-270`).
- Major — REV-002: Shell blocks mix commands and output. Style basis: `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68` (`benchmark/README.md:47-155`).
- Major — TECH-001: Debug logging conditionally exposes an unsanitized command when a key is configured; the documented local sample does not configure one (`benchmark/aiperf/run_aiperf.py:113-142,386-402`).
- Major — TECH-006: Preflight and subprocess-failure behavior lacks recovery guidance (`benchmark/aiperf/run_aiperf.py:256-281,313-435`).
- Minor — TECH-002, TECH-003, TECH-004, and TECH-005: Source-backed sweep, mock-request, configuration-precedence, and output-metadata facts are omitted. The evaluation findings retain each fact ID, qualification, and evidence locator.
- Minor — REV-003: The few-minutes claim conflicts with the nearly 13-minute shown run (`benchmark/README.md:7,133-150`).
- Moderate — The stated interpretation journey stops at the results directory (`benchmark/README.md:3-5,125-155`).

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 40 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No independent audience trial, approved product model or version, executed validation, or rendered delivery assessment is available.
- Limitation: This run reviewed 1 of 313 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Fact inventory completeness is bounded-not-proven; no exhaustive frozen-source comparison was performed.
- Limitation: No commands, servers, benchmark runs, or external services were executed; cited behavior is source-observed rather than runtime-verified.
- Limitation: Repository discovery is incomplete; this is a bounded inventory of directly inspected benchmark implementation and configuration sources, not exhaustive repository coverage.
- Limitation: The evaluation JSON retains the separate source-obligation scope exclusions and remaining method gaps.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, Inputs, and Evidence Locator |
| --- | --- | --- |
| Correctness | unavailable | No systematic diagnostic method; source discrepancies are separate findings. |
| Clarity | unavailable | No calibrated diagnostic method. |
| Consistency | unavailable | No calibrated diagnostic method. |
| Terminology | unavailable | No calibrated diagnostic method. |
| Tone of Voice | unavailable | No calibrated diagnostic method. |
| Inclusive Language | unavailable | No calibrated diagnostic method. |
| Scannability | unavailable | No calibrated diagnostic method. |
| Flesch Reading Ease | unavailable | No computed reading assessment. |
| Informality Index | unavailable | No documented method or inputs. |
| Liveliness Index | unavailable | No documented method or inputs. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Evaluation JSON. Effective experience has an evidenced material-omission gate; missing evidence remains visible in required dimensions.
- Rubric: `task-guide-v0.1`, 46/100, fail. This score does not replace the layered decision.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; no process assessment was supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["benchmark/README.md"],"repository_revision":"a1bbf336113604a1b558184ec5cd6d510f170ef7","documentation_revision":"a1bbf336113604a1b558184ec5cd6d510f170ef7"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":5,"completeness":8,"source_grounding":8,"style_compliance":2,"task_success":7,"technical_accuracy":16},"total":46,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.35,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:35bd3dc2bdd3faabfa96375e9e019d3fed0c7a92eb1bb524a95f59cd568b8b6d","quality_score":"record:sha256:9f30d1e719c0de8ce4ee94b02a27ed10dc5c1ce16672e327d4eb0083c69907dd","quality_report":"run:9efea7a9-c772-4c89-b07a-c033367f5795:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 40 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No independent audience trial, approved product model or version, executed validation, or rendered delivery assessment is available.","This run reviewed 1 of 313 tracked Markdown pages in the repository, not the whole documentation set.","Fact inventory completeness is bounded-not-proven; no exhaustive frozen-source comparison was performed.","No commands, servers, benchmark runs, or external services were executed; cited behavior is source-observed rather than runtime-verified.","Repository discovery is incomplete; this is a bounded inventory of directly inspected benchmark implementation and configuration sources, not exhaustive repository coverage.","The evaluation JSON retains the separate source-obligation scope exclusions and remaining method gaps."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
