# Documentation quality evaluation report

## Findings

- Major — `benchmark/README.md:195–197,205–208` names `LATENCY_MEAN_SECONDS`, `LATENCY_STD_SECONDS`, `LATENCY_MIN_SECONDS`, and `LATENCY_MAX_SECONDS`; implementation uses `E2E_LATENCY_*` for non-streaming and `TTFT_*` plus `CHUNK_LATENCY_*` for streaming. Both provided `.env` files use these actual fields (TECH-001, ACC-001, FACT-3, FACT-4; `benchmark/mock_llm_server/config.py:37-59`, `benchmark/mock_llm_server/response_data.py:43-63,99-144`, both model `.env` files `:5-19`). Effective timing was not measured.
- Minor — `benchmark/README.md:7` promises a run in “a few minutes”; nine configured 60-second runs require at least nine minutes of benchmark time, excluding overhead (ACC-002; `benchmark/aiperf/configs/sweep_concurrency_benchmark.yaml:20-23,35-37`). Actual duration was not measured.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 40 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 23 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No runtime command or service execution, deterministic rendered/link checks, or representative human or agent audience task attempts.
- Limitation: This run reviewed 1 of 313 tracked Markdown pages, not the whole documentation set; discovery has 40 gaps, including blocked navigation evidence.
- Limitation: Missing `curl` and `jq` prerequisites at `benchmark/README.md:62-70` (`benchmark/scripts/validate_mocks.sh:51-59`) are an omission, not a source contradiction; excluded from the requested wrong-statement list.
- Limitation: The technical fact inventory is bounded, not proof of exhaustive source coverage; implementation and timing were not executed.
- Limitation: Product version, approved reference model, representative audience, and delivered entry point have not been established beyond the frozen source comparison.
- Limitation: Remaining explicit technical inventory limitations are preserved separately in evaluation.limitations, including rejected obligations that are not page contradictions.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Misnamed latency fields; inaccurate time expectation | Bounded page/source comparison; `benchmark/README.md:7,193-208`, `benchmark/mock_llm_server/response_data.py:43-63,99-144`, sweep YAML `:20-23,35-37` |
| Clarity | unavailable | No reproducible comprehension method or outcome |
| Consistency | unavailable | No comprehensive editorial method |
| Terminology | unavailable | No comprehensive terminology check |
| Tone of Voice | unavailable | No method and full-page inputs |
| Inclusive Language | unavailable | No method and full-page inputs |
| Scannability | unavailable | No validated rendered inspection |
| Flesch Reading Ease | unavailable | No measured method/input |
| Informality Index | unavailable | No measured method/input |
| Liveliness Index | unavailable | No measured method/input |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; known technical failure retained, required outcome and delivery evidence missing; no evidenced hard gate. Experimental profile is not release-gate eligible.
- Rubric score: `quality-score.json`, task-guide-v0.1, 61/100 (Yellow), fail; not a substitute for layered decision.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; deterministic checks could not run.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["benchmark/README.md"],"repository_revision":"a1bbf336113604a1b558184ec5cd6d510f170ef7","documentation_revision":"a1bbf336113604a1b558184ec5cd6d510f170ef7"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":7,"completeness":12,"source_grounding":12,"style_compliance":3,"task_success":10,"technical_accuracy":17},"total":61,"threshold":90,"interpretation_band":"Yellow","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:9b5a86c89aadb1f085cb93626da0c77c7e879f8f541d4b55725fa9d84bd2d195","quality_score":"record:sha256:3ff1fe162008c0951479d21d821208b8a6102fdc192b47bbe6c3a354ad7301f9","quality_report":"run:f395fb3a-ae44-4ddf-b65c-7f9e3756e08b:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 40 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 23 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No runtime command or service execution, deterministic rendered/link checks, or representative human or agent audience task attempts.","This run reviewed 1 of 313 tracked Markdown pages, not the whole documentation set; discovery has 40 gaps, including blocked navigation evidence.","Missing `curl` and `jq` prerequisites at `benchmark/README.md:62-70` (`benchmark/scripts/validate_mocks.sh:51-59`) are an omission, not a source contradiction; excluded from the requested wrong-statement list.","The technical fact inventory is bounded, not proof of exhaustive source coverage; implementation and timing were not executed.","Product version, approved reference model, representative audience, and delivered entry point have not been established beyond the frozen source comparison.","Remaining explicit technical inventory limitations are preserved separately in evaluation.limitations, including rejected obligations that are not page contradictions."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
