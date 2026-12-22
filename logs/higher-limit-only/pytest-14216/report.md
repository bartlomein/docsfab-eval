# Documentation Quality Evaluation Report

## Findings

- Major — HIST-002: unbounded historical support and planned-removal statements conflict with versionremoved 4.0 entries (`doc/en/historical-notes.rst:135-139,189`; `doc/en/deprecations.rst:1142-1197`). This establishes a wrong-version-instruction gate for current reading, not historical runtime verification.
- Moderate — Historical/current boundary and navigation remain unclear (`doc/en/historical-notes.rst:4-5,245-246`; `doc/en/contents.rst:85-100`).
- Minor — EXAMPLE-003 changes threshold from `(3,3)` to `(3,0)`; EXAMPLE-004 omits the `pytest` import or excerpt context (`doc/en/historical-notes.rst:224-270`).
- Scoped technical inventory — TECH-001 links FACT-1 through FACT-15 across input representations, defaults and overrides, mutable state, destination and trust, error/status/retry, and environment prerequisites. Each is retained with its specific source range and uncertainty in the structured findings; current CLI facts do not establish required coverage of historical notes. The inventory is bounded-not-proven. STYLE-001 remains an unverified rule question, not a confirmed defect.

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (text, navigation; 296 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 47 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved versioned historical reference model, evidence revision, historical implementations, support policy, reader acceptance criteria, rendered delivery, and human and agent task attempts unavailable.
- Limitation: Repository discovery is incomplete, and no commands, tests, installed artifacts, or historical releases were examined.
- Limitation: This bounded inventory describes inspected current-revision sources; the historical dates, earlier implementations, and version-specific claims relevant to the target are not established by them.
- Limitation: The technical fact inventory is bounded-not-proven; complete six-dimension accounting does not prove factual completeness.
- Limitation: This run reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an RST page.
- Limitation: Host recorded 296 discovery gaps, including blocked navigation; observed toctree entry is not exhaustive discovery.
- Limitation: No approved historical product model, evidence revision, declared product version, or historical release test is supplied.
- Limitation: No rendered delivery, usable native RST check, link validation, or source delivery receipt; lint reports unsupported-format template mapping.
- Limitation: No declared representative audience, frozen scenario oracle, or human or agent attempt ran.
- Limitation: STYLE-001's claimed overview-link/title rule could not be verified from the review skill in this evaluation; keep as unverified question, not a confirmed style defect.
- Limitation: No outcome, longitudinal evidence, specialist accessibility, global, safety, policy, or representation-parity review.
- Limitation: No single staged rubric covers a historical-notes/release-notes page; concept, task, and HTTP API rubric weights cannot substitute.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Historical implementation and approved model absent; `doc/en/historical-notes.rst:135-139`. |
| Clarity | unavailable | Local mismatch observed, but no documented full diagnostic method; `doc/en/historical-notes.rst:224-234`. |
| Consistency | unavailable | Local conflict observed, but no complete diagnostic method; `doc/en/deprecations.rst:1142-1197`. |
| Terminology | unavailable | No documented method or checked historical terminology input. |
| Tone of Voice | unavailable | No measured editorial diagnostic. |
| Inclusive Language | unavailable | No documented review method or result. |
| Scannability | unavailable | No delivered surface or documented measure. |
| Flesch Reading Ease | unavailable | No input corpus or computed result. |
| Informality Index | unavailable | No method or computed result. |
| Liveliness Index | unavailable | No method or computed result. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Trustworthy information has an evidenced wrong-version-instruction hard gate; understanding has local example defects and substantial missing evidence; experience has limited source navigation evidence and no delivered or audience outcomes. Required accessibility, safety, legal, and parity constraints remain not assessed; conditional global readiness remains unassessed. No valid rubric score is available; this experimental profile is not release-gate eligible.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; no process-record assessment supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["doc/en/historical-notes.rst"],"repository_revision":"16f0764b5f4ff64b2516f805bc96307a1034a834","documentation_revision":"16f0764b5f4ff64b2516f805bc96307a1034a834"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["wrong-version-instruction"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:624c49e32fb9b35f76df44d9e312507494ab7a648014ba6454e757e4cd48652d","quality_score":null,"quality_report":"run:2d9935cf-c2f8-48b9-a01f-3530c4e36658:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 296 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 47 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved versioned historical reference model, evidence revision, historical implementations, support policy, reader acceptance criteria, rendered delivery, and human and agent task attempts unavailable.","Repository discovery is incomplete, and no commands, tests, installed artifacts, or historical releases were examined.","This bounded inventory describes inspected current-revision sources; the historical dates, earlier implementations, and version-specific claims relevant to the target are not established by them.","The technical fact inventory is bounded-not-proven; complete six-dimension accounting does not prove factual completeness.","This run reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an RST page.","Host recorded 296 discovery gaps, including blocked navigation; observed toctree entry is not exhaustive discovery.","No approved historical product model, evidence revision, declared product version, or historical release test is supplied.","No rendered delivery, usable native RST check, link validation, or source delivery receipt; lint reports unsupported-format template mapping.","No declared representative audience, frozen scenario oracle, or human or agent attempt ran.","STYLE-001's claimed overview-link/title rule could not be verified from the review skill in this evaluation; keep as unverified question, not a confirmed style defect.","No outcome, longitudinal evidence, specialist accessibility, global, safety, policy, or representation-parity review.","No single staged rubric covers a historical-notes/release-notes page; concept, task, and HTTP API rubric weights cannot substitute."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
