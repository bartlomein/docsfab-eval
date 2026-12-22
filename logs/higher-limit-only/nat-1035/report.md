# Documentation quality evaluation report

Evaluated `docs/source/extend/memory.md` at revision `191af04f5a881e6d508619773c0b5f0932493354`. This run reviewed **1 of 161 tracked Markdown pages, not the whole documentation set**. The source page is a procedural provider-extension guide; the task-guide-v0.1 rubric yields **43/100 (Red; fail)**. The experimental profile is not release-gate eligible. No runtime, rendered-page or audience validation was performed.

## Findings

- Critical — Redis prefix-wide deletion is not disclosed (TECH-006, FACT-16; `packages/nvidia_nat_redis/src/nat/plugins/redis/redis_editor.py:214-228`).
- Major — Source-backed input shapes, defaults, mutable state, data destinations, retries and provider prerequisites are absent or inaccurate (TECH-001–TECH-008, plus minor TECH-009; see structured findings and source locators in evaluation.json). Zep delete mismatch is a product limitation, not a completed fix.
- Major — Custom registration and loading route is not connected (ED-002; audit high; `docs/source/extend/memory.md:84-85,108-141,218-247`).
- Major — YAML excerpt differs from cited example and omits referenced LLM definition (ED-003; `docs/source/extend/memory.md:175-213`; `examples/RAG/simple_rag/configs/milvus_memory_rag_config.yml:58`).
- Moderate — No observable registration success check or lookup recovery (audit medium; `docs/source/extend/memory.md:218-232`).
- Minor — Opening orientation (ED-001), mismatched workflow name (ED-004), and undefined builder context (ED-005; `docs/source/extend/memory.md:18-20,160-173,201-213`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 119 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 53 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Independent product-owner model, approved environment and data authorization; representative human and agent outcomes; deterministic functional and delivery validation; rendered accessibility and navigation; longitudinal results.
- Limitation: Inventory is bounded to the inspected repository sources at the supplied revision; recorded discovery gaps prevent a claim of exhaustive repository coverage.
- Limitation: No repository command, provider integration, or external service operation was executed. Deployed configuration, credential validity, data permissions, and support policy remain unverified.
- Limitation: The documentation candidate was not inspected in this inventory-only phase.
- Limitation: This evaluation directly inspected the candidate after the inventory phase; it reviewed 1 of 161 tracked Markdown pages, not the whole documentation set.
- Limitation: No authoritative versioned product reference model, declared product version, audience profile, runtime environment or owner approval was provided; repository sources are a bounded proxy.
- Limitation: No human or agent audience attempt ran, and no longitudinal evidence was supplied.
- Limitation: No rendered build, link check, deterministic quality signals or executable example result was available; native checks unavailable and template mapping unmapped.
- Limitation: Repository discovery has 119 recorded gaps; target inspection does not resolve exhaustive navigation or other-page coverage.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete diagnostic method; bounded technical findings in evaluation.json. |
| Clarity | unavailable | No documented diagnostic method; ED-002 and ED-005 are isolated review findings. |
| Consistency | unavailable | No complete diagnostic method; ED-003 and ED-004 are bounded comparisons. |
| Terminology | unavailable | No measured terminology inventory. |
| Tone of Voice | unavailable | No documented diagnostic method. |
| Inclusive Language | unavailable | No documented diagnostic method. |
| Scannability | unavailable | No rendered or repeatable diagnostic method. |
| Flesch Reading Ease | unavailable | No defined text extraction or measurement. |
| Informality Index | unavailable | No defined method or inputs. |
| Liveliness Index | unavailable | No defined method or inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; material omission hard gate in trustworthy information and transferable understanding. Missing evidence remains visible in every required dimension.
- Rubric score: `quality-score.json`; separate task-guide score, not release approval.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; native checks unavailable, template mapping unmapped and discovery incomplete.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/source/extend/memory.md"],"repository_revision":"191af04f5a881e6d508619773c0b5f0932493354","documentation_revision":"191af04f5a881e6d508619773c0b5f0932493354"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":6,"completeness":8,"source_grounding":7,"style_compliance":3,"task_success":3,"technical_accuracy":16},"total":43,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.5,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":2,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:b8aef70d5d8bac897213ed72dace3eae5dab09d2de5378b7b1de7cbc0f7415da","quality_score":"record:sha256:98f1faa065f5d32429240303d524e191ba5e7c328d0f42855759a53ac083a14a","quality_report":"run:085d1443-0e69-4a6b-bcd2-e6fc52c096cf:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 119 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 53 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Independent product-owner model, approved environment and data authorization; representative human and agent outcomes; deterministic functional and delivery validation; rendered accessibility and navigation; longitudinal results.","Inventory is bounded to the inspected repository sources at the supplied revision; recorded discovery gaps prevent a claim of exhaustive repository coverage.","No repository command, provider integration, or external service operation was executed. Deployed configuration, credential validity, data permissions, and support policy remain unverified.","The documentation candidate was not inspected in this inventory-only phase.","This evaluation directly inspected the candidate after the inventory phase; it reviewed 1 of 161 tracked Markdown pages, not the whole documentation set.","No authoritative versioned product reference model, declared product version, audience profile, runtime environment or owner approval was provided; repository sources are a bounded proxy.","No human or agent audience attempt ran, and no longitudinal evidence was supplied.","No rendered build, link check, deterministic quality signals or executable example result was available; native checks unavailable and template mapping unmapped.","Repository discovery has 119 recorded gaps; target inspection does not resolve exhaustive navigation or other-page coverage."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
