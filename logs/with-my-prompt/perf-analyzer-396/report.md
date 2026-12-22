# Documentation quality evaluation report

## Findings

- Major — Code contradictions: TECH-001 / FACT-19, `--H` versus `-H` (`genai-perf/README.md:724`; `genai-perf/genai_perf/parser.py:439-445`); TECH-005 / FACT-11, fixed request-count default versus concurrency-dependent effective count (`genai-perf/README.md:775-779`; `genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414`).
- Minor — Code contradiction: TECH-002 / FACT-14, URL default `None` versus `localhost:8001` (`genai-perf/README.md:644`; `genai-perf/genai_perf/config/input/config_defaults.py:67-95`).
- Major — TECH-003 / TECH-004 / FACT-22 / FACT-23 / FACT-31: `8002` metrics sample differs from `9400` reference/fallback; automatic collection requires reachable exporter (`genai-perf/README.md:214,507-509`; `genai-perf/genai_perf/subcommand/subcommand.py:196-217`). A sample mismatch alone does not prove the generated template is incorrect.
- Major — ED-001 invalid JSONL (`genai-perf/README.md:378-399`); ED-002 missing container handoff (`genai-perf/README.md:133-163`); TECH-011 payload override omitted (`genai-perf/genai_perf/config/input/create_config.py:80-90`); TECH-018 executable prerequisite omitted (`genai-perf/genai_perf/subcommand/subcommand.py:81-97`).
- Minor — Other omissions, not code contradictions: TECH-006–010 and TECH-012–017 (source and qualification in evaluation findings); ED-003 repeated malformed option heading (`genai-perf/README.md:684-707`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 80 host-owned metadata fields and derived 8 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Human/agent reader outcomes, delivery checks, product version, security/legal/accessibility review and a matching CLI rubric unavailable.
- Limitation: No commands, external services, package installations, or generated artifacts were executed or observed.
- Limitation: Repository discovery was reported incomplete; uninspected implementations, examples, and integrations remain unverified.
- Limitation: This is a bounded inspection of selected implementation paths, not an exhaustive inventory of every claim on the target page.
- Limitation: Six applicable fact dimensions remain bounded-not-proven, not exhaustive coverage.
- Limitation: This run reviewed 1 of 27 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: No native documentation checks available; template classified unmapped.
- Limitation: No human or agent outcome attempts ran.
- Limitation: Representative audience, scenarios, product release version and delivered rendering unavailable.
- Limitation: CLI-reference rubric covering command, option, argument and exit-status contracts unavailable; API-reference-v0.1 requires HTTP endpoints/authentication/responses.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No whole-page measured method; bounded technical review at `genai-perf/README.md:724`. |
| Clarity | unavailable | Focused editorial finding at `genai-perf/README.md:684-707`; no calibrated method. |
| Consistency | unavailable | Example mismatch at `genai-perf/README.md:211-246`; no whole-page method. |
| Terminology | unavailable | No complete terminology method. |
| Tone of Voice | unavailable | No measured method. |
| Inclusive Language | unavailable | No measured method. |
| Scannability | unavailable | No rendered measurement. |
| Flesch Reading Ease | unavailable | No computation or input corpus. |
| Informality Index | unavailable | No defined method or computation. |
| Liveliness Index | unavailable | No defined method or computation. |

## Separate evidence views

- Layered vector and constraints: trustworthy information fails; transferable understanding fails with `broken-required-example`; effective experience fails on quick-start continuity. Required accessibility, safety/privacy, legal/support and human-agent parity remain unassessed. See evaluation object (`evaluation.json` candidate); host derives decisions and confidence.
- Rubric score: unavailable (`qualityScore: null`); mixed README includes CLI reference without matching rubric. No `quality-score.json` locator.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: native checks unavailable and discovery incomplete; separate from quality.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["genai-perf/README.md"],"repository_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793","documentation_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:abb6a52237d3cfa582baafe10b41a7585814d0e3ff2b1f17f1e42c9f77a95a2c","quality_score":null,"quality_report":"run:bb878714-b284-485d-976a-9883be5cfd9e:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 80 host-owned metadata fields and derived 8 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Human/agent reader outcomes, delivery checks, product version, security/legal/accessibility review and a matching CLI rubric unavailable.","No commands, external services, package installations, or generated artifacts were executed or observed.","Repository discovery was reported incomplete; uninspected implementations, examples, and integrations remain unverified.","This is a bounded inspection of selected implementation paths, not an exhaustive inventory of every claim on the target page.","Six applicable fact dimensions remain bounded-not-proven, not exhaustive coverage.","This run reviewed 1 of 27 tracked Markdown pages in the repository, not the whole documentation set.","No native documentation checks available; template classified unmapped.","No human or agent outcome attempts ran.","Representative audience, scenarios, product release version and delivered rendering unavailable.","CLI-reference rubric covering command, option, argument and exit-status contracts unavailable; API-reference-v0.1 requires HTTP endpoints/authentication/responses."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
