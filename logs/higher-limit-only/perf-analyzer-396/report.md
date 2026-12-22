# Documentation quality evaluation report

## Findings

- Major — Material input and workflow omissions and conflicts remain: TECH-001, TECH-002, TECH-004, TECH-006, TECH-008, TECH-009, TECH-011, TECH-012, TECH-013, TECH-015; qualified source evidence and original fact IDs are retained in evaluation.json (`genai-perf/README.md:319-505,601,641,770-856`).
- Major — TASK-001 interrupts the container workflow; EXAMPLE-003 is invalid JSONL and is a broken required example (`genai-perf/README.md:133-163,378-399`).
- Minor — TECH-003, TECH-005, TECH-007, TECH-010, TECH-014, TECH-016, TASK-002 and IA-004 remain separately traceable in evaluation.json (`genai-perf/README.md:82-88,192,576-959`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 77 host-owned metadata fields and derived 8 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved versioned product model, delivery environment and version, declared audience and outcomes, independent human and agent attempts, rendered accessibility and navigation, compliance owners, and executable validation are unavailable.
- Limitation: External Perf Analyzer, model service, DCGM endpoint, tokenizer source, deployment authorization, and owner-approved support policy were not inspected.
- Limitation: No command execution authority or observed test results were supplied; statements describe source declarations and operations, not successful runs.
- Limitation: Repository text and navigation discovery was reported incomplete; this is a bounded inventory of directly inspected implementation paths, not proof that every README-relevant behavior was found.
- Limitation: Tokenizer-name inference was identified at its call site but not traced through its implementation; the effective default name remains to be verified.
- Limitation: The technical fact inventory is bounded-not-proven; six applicable dimensions are structurally accounted for, not exhaustive proof of material source coverage.
- Limitation: This run reviewed 1 of 27 tracked Markdown pages, not the whole documentation set; profile schema scope does not expand reviewed pages.
- Limitation: No approved versioned product reference model, product version, authoritative audience or outcomes, immutable delivery revision, or representative environment was supplied.
- Limitation: No human or agent audience attempt ran; no task or comprehension outcome or longitudinal evidence exists.
- Limitation: Rendered navigation, link destinations, accessibility, legal/support policy, privacy compliance and global-readiness applicability remain unverified.
- Limitation: Lint check execution unavailable; no supported native documentation checks found; README template mapping was unmapped (section-index).
- Limitation: No exact matching CLI-reference rubric is staged: api-reference-v0.1 requires HTTP endpoints, authentication and responses, and cannot score CLI command, option, argument and exit-status contracts; task-guide weights are not a substitute.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete approved product model or end-to-end checks; bounded source comparisons in evaluation.json. |
| Clarity | unavailable | Local editorial findings only; no documented page-wide diagnostic method. |
| Consistency | unavailable | Local IA-004 observation only, not a systematic diagnostic. |
| Terminology | unavailable | No systematic term inventory. |
| Tone of Voice | unavailable | No systematic voice analysis. |
| Inclusive Language | unavailable | No inclusion review. |
| Scannability | unavailable | No documented scannability measurement. |
| Flesch Reading Ease | unavailable | No documented text extraction or calculation. |
| Informality Index | unavailable | No documented method or result. |
| Liveliness Index | unavailable | No documented method or result. |

## Separate evidence views

- Layered vector and cross-layer constraints: trustworthy information and transferable understanding have evidenced hard failures; effective experience has an established workflow defect and unavailable audience outcomes. Cross-layer compliance and parity remain unassessed. See evaluation.json; the host derives decisions and confidence.
- Rubric score: unavailable; quality-score.json is unavailable because no matching CLI-reference rubric is staged. No score passed.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; lint was unavailable and no longitudinal process records were supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["genai-perf/README.md"],"repository_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793","documentation_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:8a2e939d4b6ebea7beceea92e7594029909d7ae4410da0c7ea4b85faa4b71087","quality_score":null,"quality_report":"run:6046632d-8008-417f-8db4-7abe23c4be48:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 77 host-owned metadata fields and derived 8 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved versioned product model, delivery environment and version, declared audience and outcomes, independent human and agent attempts, rendered accessibility and navigation, compliance owners, and executable validation are unavailable.","External Perf Analyzer, model service, DCGM endpoint, tokenizer source, deployment authorization, and owner-approved support policy were not inspected.","No command execution authority or observed test results were supplied; statements describe source declarations and operations, not successful runs.","Repository text and navigation discovery was reported incomplete; this is a bounded inventory of directly inspected implementation paths, not proof that every README-relevant behavior was found.","Tokenizer-name inference was identified at its call site but not traced through its implementation; the effective default name remains to be verified.","The technical fact inventory is bounded-not-proven; six applicable dimensions are structurally accounted for, not exhaustive proof of material source coverage.","This run reviewed 1 of 27 tracked Markdown pages, not the whole documentation set; profile schema scope does not expand reviewed pages.","No approved versioned product reference model, product version, authoritative audience or outcomes, immutable delivery revision, or representative environment was supplied.","No human or agent audience attempt ran; no task or comprehension outcome or longitudinal evidence exists.","Rendered navigation, link destinations, accessibility, legal/support policy, privacy compliance and global-readiness applicability remain unverified.","Lint check execution unavailable; no supported native documentation checks found; README template mapping was unmapped (section-index).","No exact matching CLI-reference rubric is staged: api-reference-v0.1 requires HTTP endpoints, authentication and responses, and cannot score CLI command, option, argument and exit-status contracts; task-guide weights are not a substitute."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
