# Documentation quality evaluation report

This read-only evaluation covers `python/openai/README.md` at revision `da445ac77dc98b5523acbb786760496586a57fae`: **1 of 125 tracked Markdown pages**, not the whole documentation set. Source-grounded failures remain failures despite missing outcome evidence. The selected profile is experimental and is not release-gate eligible. A rubric score and `quality-score.json` are unavailable: no CLI-reference rubric covers the command, option, argument, and exit-status contract, and this mixed README cannot safely receive another content type’s weights. The proposed layered artifact is `evaluation.json`; this narrative is `quality-report.md`.

## Findings

The confirmed **contradictions** are distinct from the additional source-derived omissions:

- **Major — DOC-002 / TECH-001:** At `python/openai/README.md:921-926`, the page calls `embedding` a restriction group and excludes embeddings from `inference`. `python/openai/openai_frontend/frontend/fastapi/middleware/api_restriction.py:32-45` recognizes no `embedding` group and includes `POST /v1/embeddings` under `inference`.
- **Major — DOC-001 / TECH-002:** At `python/openai/README.md:944,957-958,961`, each example quotes the API list, header name, and value as **one** shell argument. `python/openai/openai_frontend/main.py:202-209` requires **three** values per option (`nargs=3`). The examples were not executed.
- **Major — TECH-003:** At `python/openai/README.md:519-520`, the page says the vLLM examples carry over to TensorRT-LLM by changing `MODEL`. That does not hold for embeddings: `python/openai/openai_frontend/engine/utils/triton.py:272-278` raises `ClientError` for TRT-LLM embedding requests.
- **Major — TECH-004:** At `python/openai/README.md:691-692`, the page says the streaming tool-parser limit is enforced in bytes. `python/openai/openai_frontend/engine/triton_engine.py:749-753` compares Python text lengths—character counts—with the limit.
- **Minor — DOC-003 / TECH-005:** At `python/openai/README.md:982`, the example begins “Request content size exceeds.” `python/openai/openai_frontend/frontend/fastapi/middleware/request_size.py:137-142` constructs “Request size of {actual_bytes} bytes exceeds…” instead. This is a source comparison, not an observed HTTP response.

Structured findings for `TECH-006` through `TECH-014` retain separate input, default, state, trust, error, prerequisite, and CORS omissions with their fact-level uncertainties. They are **not** additional confirmed statements contradicted by the page.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No independent human or agent outcome trial, executed example, rendered-page assessment, or comprehensive approved product-version model was supplied.
- Limitation: Inventory is bounded to inspected python/openai implementation and dependency declarations; repository discovery is incomplete, and not all potential source facts are proven discovered.
- Limitation: No commands, HTTP requests, browser integrations, backend inference, or external configuration were executed or verified.
- Limitation: The documentation candidate was not inspected or compared in this inventory-only phase.
- Limitation: This evaluation reviewed 1 of 125 tracked Markdown pages, not the whole documentation set; the inventory-only phase was separate from the supplied technical and editorial reviews.
- Limitation: Repository discovery has 69 recorded gaps and a blocked navigation probe; the documentation-set schema label does not expand actual review coverage.
- Limitation: No approved audience profile, frozen scenarios, independent participants, or verified human or agent outcome attempts were supplied.
- Limitation: No authoritative declared product version or approved versioned product reference model beyond the bounded repository source was supplied.
- Limitation: No supported native documentation checks, rendered links, accessibility checks, or deterministic runtime check results were supplied.
- Limitation: No applicable CLI-reference rubric covers the command, option, argument, and exit-status contract; this mixed README cannot safely receive a single rubric score. quality-score.json and the rubric score are unavailable, not passed.
- Limitation: No localization requirements, legal or support-policy determination, human-agent representation comparison, or longitudinal evidence were supplied.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Contradictions identified; comprehensive result unavailable | Bounded page-to-source comparison at the five page locations in Findings. |
| Clarity | unavailable | No documented full-page diagnostic method. |
| Consistency | unavailable | No documented cross-page diagnostic method. |
| Terminology | unavailable | No documented full-page diagnostic method. |
| Tone of Voice | unavailable | No documented full-page diagnostic method. |
| Inclusive Language | unavailable | No documented full-page diagnostic method. |
| Scannability | unavailable | No rendered or reader-based diagnostic method. |
| Flesch Reading Ease | unavailable | No defined sample or calculation. |
| Informality Index | unavailable | No defined scale, inputs, or calculation. |
| Liveliness Index | unavailable | No defined scale, inputs, or calculation. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json` records the broken example, source conflicts, and required dimensions without assessment. Its decisions and aggregate confidence are reserved for host derivation.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; no process records were assessed.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["python/openai/README.md"],"repository_revision":"da445ac77dc98b5523acbb786760496586a57fae","documentation_revision":"da445ac77dc98b5523acbb786760496586a57fae"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:bdbdd252b30d88daaf0cd9d16846b0744e697a1d8ceba161e0d9566dab945274","quality_score":null,"quality_report":"run:3555b3c5-f0f9-4b42-9c7e-b8e3ad6dd251:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No independent human or agent outcome trial, executed example, rendered-page assessment, or comprehensive approved product-version model was supplied.","Inventory is bounded to inspected python/openai implementation and dependency declarations; repository discovery is incomplete, and not all potential source facts are proven discovered.","No commands, HTTP requests, browser integrations, backend inference, or external configuration were executed or verified.","The documentation candidate was not inspected or compared in this inventory-only phase.","This evaluation reviewed 1 of 125 tracked Markdown pages, not the whole documentation set; the inventory-only phase was separate from the supplied technical and editorial reviews.","Repository discovery has 69 recorded gaps and a blocked navigation probe; the documentation-set schema label does not expand actual review coverage.","No approved audience profile, frozen scenarios, independent participants, or verified human or agent outcome attempts were supplied.","No authoritative declared product version or approved versioned product reference model beyond the bounded repository source was supplied.","No supported native documentation checks, rendered links, accessibility checks, or deterministic runtime check results were supplied.","No applicable CLI-reference rubric covers the command, option, argument, and exit-status contract; this mixed README cannot safely receive a single rubric score. quality-score.json and the rubric score are unavailable, not passed.","No localization requirements, legal or support-policy determination, human-agent representation comparison, or longitudinal evidence were supplied."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
