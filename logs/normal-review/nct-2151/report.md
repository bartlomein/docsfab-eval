# Documentation quality evaluation report

## Findings

- Major — Material CLI contract omissions, including runtime/config/CDI inputs, defaults, mutable state, destinations, errors, and prerequisites (TECH-001, TECH-002, TECH-003; `cmd/nvidia-ctk/README.md:7-68`; fact-level trace in evaluation findings). Material-omission gate fails trustworthy information.
- Major — Conditional `all` device and runtime output destinations conflict with unqualified claims (TECH-004/FACT-7, TECH-005/FACT-29; `cmd/nvidia-ctk/README.md:42,58-61`). Exact generated names and real command output remain unverified.
- Minor — Exit status and file permissions omitted (TECH-006/FACT-35/42/43; `cmd/nvidia-ctk/README.md:12-68`).
- Major — Heading hierarchy misplaces CDI generation (IA-001; `cmd/nvidia-ctk/README.md:5-44`); incomplete default/effective configuration comparison (CL-002; `cmd/nvidia-ctk/README.md:24-39`).
- Minor — Missing intro navigation route (NAV-003; `cmd/nvidia-ctk/README.md:3`), ungrammatical device-list introduction (CL-004; `cmd/nvidia-ctk/README.md:58`), and title-case violations (ST-005; `cmd/nvidia-ctk/README.md:7,44`; bound NVIDIA style profile).
- Moderate — Runtime and CDI tasks lack verification/recovery (audit findings 1–2; `cmd/nvidia-ctk/README.md:7-17,60-73`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No executable, rendered-delivery, direct reader-task, representative human/agent, support-policy, or longitudinal evidence. The source inventory is bounded-not-proven.
- Limitation: Deployment support, external runtime configuration, and host executable availability were not independently established.
- Limitation: Inventory is bounded to the inspected repository implementation; discovery gaps prevent a claim of exhaustive source coverage.
- Limitation: No command, test, daemon, device-discovery, or filesystem behavior was executed or observed.
- Limitation: Reviewed 1 of 85 tracked Markdown pages in the repository, not the whole documentation set; 25 host discovery gaps and blocked navigation probe.
- Limitation: No declared product version, audience, approved full product model, delivery check, or independently verified human/agent scenario and outcome evidence.
- Limitation: No applicable CLI-reference rubric covering command, option, argument, and exit-status contracts is staged; api-reference-v0.1 addresses HTTP endpoints/authentication/responses and task-guide-v0.1 is not interchangeable.
- Limitation: Required but not-assessed dimensions: functional-validity, currency-version-fidelity, delivery-integrity, audience-fit, terminology, visual-explanation, mental-model-transfer, findability, task-effectiveness, efficiency-friction, interaction-responsiveness, calibrated-confidence; missing checks, audience baselines or delivery evidence as detailed in dimension rationales.
- Limitation: Required constraints accessibility-and-inclusion, global-and-localization-readiness, safety-security-privacy, legal-policy-support and human-agent-representation-parity lack direct assessment; conditional localization applicability unresolved.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete verified command or product-model comparison; `verify-technical-accuracy:coverage`. |
| Clarity | unavailable | Bounded editorial findings CL-002/CL-004, but no documented diagnostic method and result. |
| Consistency | unavailable | No documented diagnostic method and inputs. |
| Terminology | unavailable | No terminology diagnostic method and inputs. |
| Tone of Voice | unavailable | No voice diagnostic method and inputs. |
| Inclusive Language | unavailable | No inclusion diagnostic method and inputs. |
| Scannability | unavailable | No rendered-scanning method or result. |
| Flesch Reading Ease | unavailable | No computed inputs or result. |
| Informality Index | unavailable | No documented method or result. |
| Liveliness Index | unavailable | No documented method or result. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy information has an evidenced material-omission hard failure, while unassessed required dimensions and constraints remain gaps. The experimental profile is not release-gate eligible.
- Rubric score: unavailable (`quality-score.json` unavailable); no CLI-reference rubric staged, and no missing score is counted as passed.
- Human outcomes: unavailable; no attempt ran (`evaluation.json`, host-managed empty human list).
- Agent outcomes: unavailable; no attempt ran (`evaluation.json`, host-managed empty agent list).
- Assurance-system measures: unavailable; no process records assessed.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["cmd/nvidia-ctk/README.md"],"repository_revision":"f18b57912a20e967c5f045475f512191d24ef821","documentation_revision":"f18b57912a20e967c5f045475f512191d24ef821"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:ccb8f897040b6b4bbe2e7dd35e2655fba13ce35f902317f254c76be1bc31d23f","quality_score":null,"quality_report":"run:e1b6092b-3eb3-4782-ac13-975746157359:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No executable, rendered-delivery, direct reader-task, representative human/agent, support-policy, or longitudinal evidence. The source inventory is bounded-not-proven.","Deployment support, external runtime configuration, and host executable availability were not independently established.","Inventory is bounded to the inspected repository implementation; discovery gaps prevent a claim of exhaustive source coverage.","No command, test, daemon, device-discovery, or filesystem behavior was executed or observed.","Reviewed 1 of 85 tracked Markdown pages in the repository, not the whole documentation set; 25 host discovery gaps and blocked navigation probe.","No declared product version, audience, approved full product model, delivery check, or independently verified human/agent scenario and outcome evidence.","No applicable CLI-reference rubric covering command, option, argument, and exit-status contracts is staged; api-reference-v0.1 addresses HTTP endpoints/authentication/responses and task-guide-v0.1 is not interchangeable.","Required but not-assessed dimensions: functional-validity, currency-version-fidelity, delivery-integrity, audience-fit, terminology, visual-explanation, mental-model-transfer, findability, task-effectiveness, efficiency-friction, interaction-responsiveness, calibrated-confidence; missing checks, audience baselines or delivery evidence as detailed in dimension rationales.","Required constraints accessibility-and-inclusion, global-and-localization-readiness, safety-security-privacy, legal-policy-support and human-agent-representation-parity lack direct assessment; conditional localization applicability unresolved."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
