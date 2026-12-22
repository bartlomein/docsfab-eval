# Documentation quality evaluation report

The focused review covers 1 of 167 tracked Markdown pages in the repository, not the whole documentation set. The source-only conceptual guide receives a provisional 46/100 (Red) under `concept-guide-v0.1`; missing boundaries and the compiler/builder conflation support failure. The experimental profile is not release-gate eligible. The score does not resolve missing reader or delivery evidence.

## Findings

- Major — TECH-001 / FACT-8: UUID insertion is conditional, contrary to the unqualified page statement (`architecture/engine.md:33`; `compiler.py:46-72`).
- Major — TECH-003 / FACT-1, FACT-2, FACT-17: distinguish returned config, grouped columns, graph construction, and scheduling (`architecture/engine.md:29-35,68-71`; `compiler.py:19-43`; `config_compiler.py:18-56`).
- Major — TECH-006 / FACT-18–FACT-21: qualify external readiness calls, saved artifacts, and in-memory preview (`architecture/engine.md:62-72`; `readiness.py:77-125`; `dataset_builder.py:532-592,1006-1010`).
- Major — TECH-007 / FACT-22–FACT-27: missing distinctions for validation, graph, incomplete output, and resume (`architecture/engine.md:33-35,66-72`; `compiler.py:31-88`; `dataset_builder.py:294-346,475-513,857-874`).
- Major — TECH-008 / FACT-28–FACT-32: conditional MCP, model, seed, and storage prerequisites are omitted (`architecture/engine.md:62-72`; `readiness.py:77-125`; `artifact_storage.py:118-123`).
- Minor — TECH-002 / FACT-3, FACT-5; TECH-004 / FACT-6, FACT-7, FACT-9–FACT-11; TECH-005 / FACT-13–FACT-16: bridge representations, entry points/defaults, and mutable builder state need qualification (`base.py:111-142`; `dataset_builder.py:152-855`).
- Minor — ED-001 opening context, ED-002 first-use abbreviations, ED-003 generator-tree introduction (`architecture/engine.md:1-5,16,48-60,78`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Authoritative product reference model, approved evidence revision, declared reader/environment/outcomes, and delivered surface are unavailable.
- Evidence gap: No deterministic rendered-delivery or native documentation check; template audit is unmapped.
- Evidence gap: No human or agent participant attempt or audience task oracle; no cross-layer specialist review.
- Limitation: No command execution, artifact generation, external-service response, or deployed support policy was verified.
- Limitation: Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage.
- Limitation: The six-dimension technical fact inventory is bounded-not-proven; no independent exhaustive source comparison was conducted.
- Limitation: This run reviewed 1 of 167 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Product reference model, approved evidence revision, product version, declared audience/outcomes/environment and rendered delivery surface were not supplied; target metadata marked unavailable or inferred, not authoritative.
- Limitation: No native documentation checks were available; template audit marked architecture/engine.md unmapped, not passed.
- Limitation: No human or agent audience attempt ran; prerequisite check stopped before participation.
- Limitation: No accessibility, localization, security/privacy, legal/support or human-agent representation assessment was supplied.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No documented whole-page diagnostic method; bounded technical findings in evaluation. |
| Clarity | unavailable | No calibrated diagnostic method; ED-003 is a local finding. |
| Consistency | unavailable | No complete cross-page method; sync/async comparison unresolved. |
| Terminology | unavailable | No whole-page diagnostic method; ED-002 is a local finding. |
| Tone of Voice | unavailable | No documented method and input set. |
| Inclusive Language | unavailable | No documented method and input set. |
| Scannability | unavailable | No documented method and input set. |
| Flesch Reading Ease | unavailable | No documented calculation or input set. |
| Informality Index | unavailable | No documented calculation or input set. |
| Liveliness Index | unavailable | No documented calculation or input set. |

## Separate evidence views

- Layered vector and cross-layer constraints: Evaluation object above; trustworthy information has an evidenced material-omission gate, and remaining unassessed dimensions and constraints remain visible separately.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; no process-measures record supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/engine.md"],"repository_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2","documentation_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":8,"completeness":8,"source_grounding":8,"style_compliance":2,"task_success":2,"technical_accuracy":18},"total":46,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:7dd18dbf5be859ea663a7558c0eef9a86798b8a225e73f1c858b6bb6599b93e2","quality_score":"record:sha256:bafab687597cf953510a273d985855da1117b745a99a6034ec394912b6e11652","quality_report":"run:d7b9ee78-941f-4f1c-a402-e8fe6e113cdd:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Authoritative product reference model, approved evidence revision, declared reader/environment/outcomes, and delivered surface are unavailable.","No deterministic rendered-delivery or native documentation check; template audit is unmapped.","No human or agent participant attempt or audience task oracle; no cross-layer specialist review.","No command execution, artifact generation, external-service response, or deployed support policy was verified.","Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage.","The six-dimension technical fact inventory is bounded-not-proven; no independent exhaustive source comparison was conducted.","This run reviewed 1 of 167 tracked Markdown pages in the repository, not the whole documentation set.","Product reference model, approved evidence revision, product version, declared audience/outcomes/environment and rendered delivery surface were not supplied; target metadata marked unavailable or inferred, not authoritative.","No native documentation checks were available; template audit marked architecture/engine.md unmapped, not passed.","No human or agent audience attempt ran; prerequisite check stopped before participation.","No accessibility, localization, security/privacy, legal/support or human-agent representation assessment was supplied."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
