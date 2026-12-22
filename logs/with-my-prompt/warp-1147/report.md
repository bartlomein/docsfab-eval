# Documentation Quality Evaluation Report

## Findings

- Major — At `docs/user_guide/debugging.rst:173-175`, the page says `wp.config.cache_kernels = True` disables caching. `warp/config.py:109-110` defines True as enabling caching, and `warp/_src/context.py:2843-2856` compiles instead of using a cached binary when False. This is FACT-8/TECH-001/DBG-001; source-path behavior, not a runtime observation.
- Minor — At `docs/user_guide/debugging.rst:170-171`, the page says each `wp_` folder ends with a content hash; `warp/_src/context.py:2509-2521` omits the suffix when `strip_hash` is enabled (DBG-002).
- Minor — At `docs/user_guide/debugging.rst:188`, the page says CUDA verification checks the context after every `wp.launch`. `warp/_src/context.py:5133-5141` returns without checking when the resolved device is not CUDA (FACT-19/TECH-002); the branch was not executed.
- Major — The CPU step-through discussion at `docs/user_guide/debugging.rst:115-125` omits the linked example's debug-core build prerequisite (FACT-3/FACT-26/TECH-003; `build_lib.py:263-275`; `warp/tests/walkthrough_debug.py:67-72`). This omission is not an additional contradicted command.
- Minor — Other bounded omitted source facts: printf argument limit FACT-23/TECH-004; defaults FACT-5, FACT-9, FACT-10/TECH-005; cache effects FACT-11 and FACT-12/TECH-006; generated source and cache paths FACT-14 and FACT-17/TECH-006; CUDA failure diagnostics FACT-18/TECH-007; native expect_eq diagnostics FACT-21/TECH-008. These are not additional established contradictions; their source locators and uncertainties remain in the structured findings.

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (text, navigation; 126 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved versioned product reference model or independently verified installed version and delivery surface.
- Evidence gap: No executed examples, deterministic RST checks, audience scenarios, human or agent outcome attempts, or rendered site.
- Limitation: No commands, builds, kernels, debugger sessions, or CUDA operations were executed; installed-package behavior and debugger configuration remain unverified.
- Limitation: The documentation candidate was not inspected in this inventory-only phase, and no documentation claim was compared.
- Limitation: The inventory is bounded to inspected repository implementation, build, and example source at revision 3b471a9a2136447a4d1dd19fd4c4b6aafddba445; repository discovery is incomplete, so further relevant behavior may remain unidentified.
- Limitation: The six applicable inventory dimensions are bounded-not-proven, not an exhaustive source-fact discovery.
- Limitation: Reviewed 1 of 70 tracked Markdown pages in the repository, not the whole documentation set; the reviewed target is an RST page.
- Limitation: Host-supplied revision was not independently verified with available read-only tools; product model and approved evidence revision were not supplied as authoritative independent artifacts.
- Limitation: Host-observed text and navigation discovery incomplete with 126 recorded gaps; no whole-repository coverage claim.
- Limitation: No declared installed product version, delivery build, approved audience and environment, or bound reader-impact baseline; inferred target descriptors do not replace approval.
- Limitation: No human or agent audience attempt ran; no placeholder outcomes.
- Limitation: No native documentation checks were available and the selected RST page was unmapped by the template audit; no rendered or deterministic delivery assessment.
- Limitation: No approved localization applicability decision, accessibility, security/privacy, legal/policy/support assessment, or representation-parity review.
- Limitation: No single rubric covers this mixed debugging/troubleshooting RST page: the task-guide rubric requires a different mandatory task-guide structure, the concept-guide rubric a conceptual mental model, and the API-reference rubric HTTP endpoints; score and quality-score.json are unavailable, not passed.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Partial: three source contradictions | Manual page-to-source comparison; `docs/user_guide/debugging.rst:168-188`, `warp/_src/context.py:2509-2521,2843-2856,5133-5141`; bounded, not exhaustive. |
| Clarity | unavailable | No independently documented reader-clarity method and result. |
| Consistency | unavailable | No independently checked cross-page method. |
| Terminology | unavailable | No completed terminology method with result. |
| Tone of Voice | unavailable | No completed voice method with result. |
| Inclusive Language | unavailable | No completed inclusion method with result. |
| Scannability | unavailable | No documented scannability method and result. |
| Flesch Reading Ease | unavailable | No documented inputs or calculation. |
| Informality Index | unavailable | No documented inputs or calculation. |
| Liveliness Index | unavailable | No documented inputs or calculation. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Trustworthy information has the evidenced `material-omission` gate for the CPU prerequisite, plus contradicted cache behavior; understanding and experience have missing outcome evidence. All five cross-layer constraints retain separate assessments, including optional localization with unknown applicability. Experimental profile `release_gate_eligible: false`; neither a score nor a release approval is implied.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: insufficient evidence for reproducible denominators, observation windows, and independent-review coverage; unavailable checks and RST template mapping are process observations, not document-quality approval.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/user_guide/debugging.rst"],"repository_revision":"3b471a9a2136447a4d1dd19fd4c4b6aafddba445","documentation_revision":"3b471a9a2136447a4d1dd19fd4c4b6aafddba445"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:30e0ec2a436acd9974aa937390a2f83619c5aa0c9365bdde55c35ac2d82b3007","quality_score":null,"quality_report":"run:a9360a3f-0db1-4392-b6a2-16a96ed10071:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 126 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No approved versioned product reference model or independently verified installed version and delivery surface.","No executed examples, deterministic RST checks, audience scenarios, human or agent outcome attempts, or rendered site.","No commands, builds, kernels, debugger sessions, or CUDA operations were executed; installed-package behavior and debugger configuration remain unverified.","The documentation candidate was not inspected in this inventory-only phase, and no documentation claim was compared.","The inventory is bounded to inspected repository implementation, build, and example source at revision 3b471a9a2136447a4d1dd19fd4c4b6aafddba445; repository discovery is incomplete, so further relevant behavior may remain unidentified.","The six applicable inventory dimensions are bounded-not-proven, not an exhaustive source-fact discovery.","Reviewed 1 of 70 tracked Markdown pages in the repository, not the whole documentation set; the reviewed target is an RST page.","Host-supplied revision was not independently verified with available read-only tools; product model and approved evidence revision were not supplied as authoritative independent artifacts.","Host-observed text and navigation discovery incomplete with 126 recorded gaps; no whole-repository coverage claim.","No declared installed product version, delivery build, approved audience and environment, or bound reader-impact baseline; inferred target descriptors do not replace approval.","No human or agent audience attempt ran; no placeholder outcomes.","No native documentation checks were available and the selected RST page was unmapped by the template audit; no rendered or deterministic delivery assessment.","No approved localization applicability decision, accessibility, security/privacy, legal/policy/support assessment, or representation-parity review.","No single rubric covers this mixed debugging/troubleshooting RST page: the task-guide rubric requires a different mandatory task-guide structure, the concept-guide rubric a conceptual mental model, and the API-reference rubric HTTP endpoints; score and quality-score.json are unavailable, not passed."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
