# Documentation Quality Evaluation Report

This revision-bound review covers **1 of 313 tracked Markdown pages**, not the whole documentation set: `docs/run-rails/using-fastapi-server/list-guardrail-configs.mdx`. The source comparison is bound to `a1bbf336113604a1b558184ec5cd6d510f170ef7`. Repository discovery remains incomplete.

The layered vector records a **trustworthy-information failure** from a material discovery and configuration-use omission. Transferable understanding and effective experience retain unassessed required dimensions, especially audience outcomes and rendered delivery. The `api-reference-v0.1` score is **50/100 (Red), fail**; its missing-mandatory-content gate is separate from the layered gate. Neither result is a release approval. The selected profile is experimental and not release-gate eligible.

## Findings

- **Major** — TECH-001: the unconditional discovery description conflicts with the hidden/underscore child-name filter and omits eligible child `config/` subdirectories. (`list-guardrail-configs.mdx:83-84`; `nemoguardrails/server/api.py:263-273,332-339`)
- **Major** — TECH-002: the single-config description omits supported root and `config/` file layouts; multi-config child layouts are incomplete. (`list-guardrail-configs.mdx:96-97`; `nemoguardrails/server/api.py:141-151,258-273,332-339`)
- **Major** — TECH-004: using an ID omits distinct input, default, validation, and HTTP error boundaries. The structured findings retain each originating fact and its execution qualification. (`list-guardrail-configs.mdx:56-76`; `nemoguardrails/server/schemas/openai.py:307-363`; `nemoguardrails/server/api.py:641-662`)
- **Major** — REV-002: the Python example does not state its `requests` prerequisite. (`list-guardrail-configs.mdx:32-39`)
- **Minor** — TECH-003, TECH-005, TECH-006, and TECH-007 retain path selection and per-call listing, failed-listing recovery, prefix routing, and optional server-installation gaps, respectively. (`nemoguardrails/cli/__init__.py:160-207`; `nemoguardrails/server/api.py:263-273`; `nemoguardrails/server/exception_handlers.py:161-164`)
- **Minor** — REV-001 and REV-003 retain direct-entry context and example-introduction findings. The introduction finding uses `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`. (`list-guardrail-configs.mdx:4-17,32-35,83-94`)
- **Moderate** — The audit found no guidance for recognizing or investigating an unsuccessful listing response; this is a recovery gap, not proof that the endpoint fails. (`list-guardrail-configs.mdx:32-45,60-76`)

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 40 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 47 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No executed HTTP request, Python example, test, Fern build, rendered inspection, or link check establishes functional or delivery behavior.
- Evidence gap: No representative human or agent attempt establishes task success, understanding transfer, friction, or calibrated confidence.
- Evidence gap: No independently checked deployed version, concrete example-directory contents, or comprehensive cross-page comparison establishes those claims.
- Evidence gap: Accessibility, localization applicability, security/privacy, legal/support, and human–agent parity lack independent assessment.
- Limitation: No commands, HTTP examples, tests, builds, installed-package checks, or deployed-environment checks were executed. The inspected tests call the public FastAPI app through TestClient but their assertions are source-observed, not test results.
- Limitation: No external browser standard or deployed CORS configuration was inspected.
- Limitation: Rejected source obligation OBL-ENVIRONMENT-PREREQUISITE-2: nemoguardrails/server/api.py:212-233 configures optional CORS middleware, but the scoped candidate uses curl and Python requests and makes no browser cross-origin claim; that conditional integration is not triggered by this page. Source locators: nemoguardrails/server/api.py:212-233
- Limitation: Repository discovery was reported incomplete; this is a bounded inventory of the inspected implementation paths, not exhaustive source coverage.
- Limitation: The admitted six-dimension source fact inventory is bounded-not-proven, not proof of factual completeness.
- Limitation: This run reviewed 1 of 313 tracked Markdown pages, not the whole documentation set; discovery has 40 recorded gaps.
- Limitation: No separately approved versioned product reference model, product version, representative audience, or outcome specification was supplied; source comparison is revision-bound.
- Limitation: The concrete examples/configs/content_safety path and three illustrated directory contents were not established by the admitted sources.
- Limitation: Deterministic checks were unavailable or not run; no rendered-page, link, example-execution, or endpoint-call result was supplied.
- Limitation: No representative human or agent audience attempt ran; no scenario corpus or usable oracle was supplied.
- Limitation: No independent accessibility, localization, security/privacy, legal/support, or human–agent parity assessment was supplied.
- Limitation: The experimental profile is not release-gate eligible.

## Editorial Goal and Voice Diagnostics

These diagnostics are not a second score.

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Source comparison supports specific findings, not a separately specified diagnostic method or complete result. |
| Clarity | unavailable | Editorial observations exist, but no separate diagnostic method and result were supplied. |
| Consistency | unavailable | No systematic cross-page method or result was supplied. |
| Terminology | unavailable | No documented terminology diagnostic was supplied. |
| Tone of Voice | unavailable | No documented tone method and result were supplied. |
| Inclusive Language | unavailable | No documented inclusion method and result were supplied. |
| Scannability | unavailable | No documented scannability method and result were supplied. |
| Flesch Reading Ease | unavailable | No calculation, inputs, or result were supplied. |
| Informality Index | unavailable | No calculation, inputs, or result were supplied. |
| Liveliness Index | unavailable | No calculation, inputs, or result were supplied. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Recorded in the `evaluation` artifact above; unassessed dimensions and constraints remain visible despite the established failure.
- Rubric score: Recorded separately in `qualityScore` above; missing mandatory API-reference content is not treated as a passing score.
- Human outcomes: Unavailable; no identified attempt ran.
- Agent outcomes: Unavailable; no identified attempt ran.
- Assurance-system measures: Unavailable; no process-measure record was supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/run-rails/using-fastapi-server/list-guardrail-configs.mdx"],"repository_revision":"a1bbf336113604a1b558184ec5cd6d510f170ef7","documentation_revision":"a1bbf336113604a1b558184ec5cd6d510f170ef7"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"api-reference-v0.1","dimension_scores":{"clarity":3,"completeness":11,"source_grounding":10,"style_compliance":2,"task_success":4,"technical_accuracy":20},"total":50,"threshold":92,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:03c61eab8a74814faab78fbd1ec81471e33ed59342e6acc5478e732c53d74e59","quality_score":"record:sha256:84dc61154cc883e04af849876c9b1e92656e0d8241edf037b913ed98823d2f4b","quality_report":"run:6d165f85-1332-4359-b313-d42ed287cddc:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 40 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 47 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No executed HTTP request, Python example, test, Fern build, rendered inspection, or link check establishes functional or delivery behavior.","No representative human or agent attempt establishes task success, understanding transfer, friction, or calibrated confidence.","No independently checked deployed version, concrete example-directory contents, or comprehensive cross-page comparison establishes those claims.","Accessibility, localization applicability, security/privacy, legal/support, and human–agent parity lack independent assessment.","No commands, HTTP examples, tests, builds, installed-package checks, or deployed-environment checks were executed. The inspected tests call the public FastAPI app through TestClient but their assertions are source-observed, not test results.","No external browser standard or deployed CORS configuration was inspected.","Rejected source obligation OBL-ENVIRONMENT-PREREQUISITE-2: nemoguardrails/server/api.py:212-233 configures optional CORS middleware, but the scoped candidate uses curl and Python requests and makes no browser cross-origin claim; that conditional integration is not triggered by this page. Source locators: nemoguardrails/server/api.py:212-233","Repository discovery was reported incomplete; this is a bounded inventory of the inspected implementation paths, not exhaustive source coverage.","The admitted six-dimension source fact inventory is bounded-not-proven, not proof of factual completeness.","This run reviewed 1 of 313 tracked Markdown pages, not the whole documentation set; discovery has 40 recorded gaps.","No separately approved versioned product reference model, product version, representative audience, or outcome specification was supplied; source comparison is revision-bound.","The concrete examples/configs/content_safety path and three illustrated directory contents were not established by the admitted sources.","Deterministic checks were unavailable or not run; no rendered-page, link, example-execution, or endpoint-call result was supplied.","No representative human or agent audience attempt ran; no scenario corpus or usable oracle was supplied.","No independent accessibility, localization, security/privacy, legal/support, or human–agent parity assessment was supplied.","The experimental profile is not release-gate eligible."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
