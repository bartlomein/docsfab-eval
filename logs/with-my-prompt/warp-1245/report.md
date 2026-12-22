# Documentation quality evaluation report

## Findings

- Major — The triplet example has scalar rather than 2×2 blocks and out-of-grid indices (TECH-001, ED-001, ED-002; `docs/domain_modules/sparse.rst:21-33`; `warp/_src/sparse.py:623-655`; `warp/native/sparse.cpp:70-77`).
- Major — Conversion from the reused 2×3-block matrix to 2×2 blocks violates shape checks (TECH-002, ED-003; `docs/domain_modules/sparse.rst:65-88`; `warp/_src/sparse.py:897-950`).
- Major — Addition passes an unsupported third matrix; `bsr_axpy` updates its second matrix (TECH-003, ED-004; `docs/domain_modules/sparse.rst:209-215`; `warp/_src/sparse.py:1556-1604,1626-1729`).
- Major — Solver example omits `x`, uses `max_iter` instead of `maxiter`, and treats a status tuple as the solution (ED-005; `docs/domain_modules/sparse.rst:251`; `warp/_src/optim/linear.py:342-390`).
- Minor — Bounded technical omissions cover representation, defaults, mutation, device placement, errors, and graph-capture prerequisites (TECH-004–TECH-010; fact IDs and admitted source locators retained in evaluation findings). These are coverage observations, not additional proven contradictions.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 120 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 53 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No executed examples or human or agent audience attempts; no rendered build, links, or accessibility result.
- Evidence gap: No authoritative versioned product model, declared product version, or independent representative audience.
- Limitation: No commands or examples were executed; native CPU and CUDA operations and runtime outcomes were not observed.
- Limitation: Repository discovery is incomplete; this is a bounded inventory of inspected sparse API source, not proof that every material source fact was found.
- Limitation: The documentation candidate was not inspected in inventory-only mode.
- Limitation: This run reviewed 1 of 72 tracked Markdown pages in the repository, not the whole documentation set; 120 discovery gaps and a blocked navigation probe remain.
- Limitation: No authoritative versioned product reference model, declared product version, or representative audience was supplied; source-revision model is a bounded substitute, not approved authority.
- Limitation: No rendered delivery, accessibility, global/localization, policy, privacy, or security validation was supplied.
- Limitation: No independent human or agent audience attempt ran; mental-model, task, confidence, and parity outcomes are unverified.
- Limitation: No unambiguous staged rubric covers this mixed domain-module explanation: API rubric requires HTTP endpoints/authentication, task rubric requires an end-to-end procedure, and concept rubric requires its own section contract. Score unavailable.
- Limitation: The technical inventory did not admit warp.optim.linear or native filtering; their ED-005 and ED-002 findings use separately read frozen source, not the admitted sparse inventory.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicting examples | Source comparison, page lines 21–33, 74–88, 209–215, 251; implementation locators in findings. |
| Clarity | Unavailable | No documented comprehensive clarity method or audience test. |
| Consistency | Unavailable | No comprehensive editorial consistency method. |
| Terminology | Unavailable | No systematic terminology assessment. |
| Tone of Voice | Unavailable | No systematic style review. |
| Inclusive Language | Unavailable | No systematic inclusion review. |
| Scannability | Unavailable | No rendered or measured scannability review. |
| Flesch Reading Ease | Unavailable | No calculated metric or inputs. |
| Informality Index | Unavailable | No documented index method. |
| Liveliness Index | Unavailable | No documented index method. |

## Separate evidence views

- Layered vector and cross-layer constraints: Technical accuracy and examples fail; required outcome, delivery, and constraints evidence is missing; rubric score unavailable. The experimental profile cannot grant release approval.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; lint check unavailable and template classification unmapped for RST.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/domain_modules/sparse.rst"],"repository_revision":"9be0dc4cf2d00edade57f78468271b24f4b08137","documentation_revision":"9be0dc4cf2d00edade57f78468271b24f4b08137"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:e893ccee25b9258227f5fd01ac9ad5a92c1982b0ec31616251fd27efe952acd4","quality_score":null,"quality_report":"run:96c73378-64a1-45e4-a6db-015953f82774:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 120 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 53 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No executed examples or human or agent audience attempts; no rendered build, links, or accessibility result.","No authoritative versioned product model, declared product version, or independent representative audience.","No commands or examples were executed; native CPU and CUDA operations and runtime outcomes were not observed.","Repository discovery is incomplete; this is a bounded inventory of inspected sparse API source, not proof that every material source fact was found.","The documentation candidate was not inspected in inventory-only mode.","This run reviewed 1 of 72 tracked Markdown pages in the repository, not the whole documentation set; 120 discovery gaps and a blocked navigation probe remain.","No authoritative versioned product reference model, declared product version, or representative audience was supplied; source-revision model is a bounded substitute, not approved authority.","No rendered delivery, accessibility, global/localization, policy, privacy, or security validation was supplied.","No independent human or agent audience attempt ran; mental-model, task, confidence, and parity outcomes are unverified.","No unambiguous staged rubric covers this mixed domain-module explanation: API rubric requires HTTP endpoints/authentication, task rubric requires an end-to-end procedure, and concept rubric requires its own section contract. Score unavailable.","The technical inventory did not admit warp.optim.linear or native filtering; their ED-005 and ED-002 findings use separately read frozen source, not the admitted sparse inventory."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
