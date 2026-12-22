# Documentation quality evaluation report

This run reviewed 1 of 302 tracked Markdown pages in the repository, not the whole documentation set. Target: `README.md`, repository revision `5c15cbe3cb3d184e6651e768e41a481e59f345f5`, source GFM. The experimental profile is not release-gate eligible. The trustworthy-information layer has a material-omission hard gate; editorial and navigation failures remain open. No score is available because no single staged rubric covers this mixed README; this is not a passing score.

## Findings

- Major — TECH-001: README latest-release language disagrees with repository chart/build declarations; published release unverified (`README.md:650-667`; `Chart.yaml:5-15`; `versions.mk:15-20`).
- Major — TECH-002: consequential configuration forms, validation, and override omissions (`README.md:229-247`; `api/config/v1/config.go:33-136`).
- Minor — TECH-003: auto-discovery default and fallback omissions (`README.md:217-227`; `cmd/nvidia-device-plugin/plugin-manager.go:91-109`).
- Major — TECH-004, TECH-005: unknown selection error, fallbacks, defaults, and config-state omissions (`README.md:813-844`; `cmd/config-manager/main.go:257-443`).
- Major — TECH-006, TECH-007: MPS precedence contradiction and sharing prerequisites (`README.md:358-365,515-544`; `api/config/v1/sharing.go:35-44`).
- Minor — TECH-008: health and retry omissions (`README.md:50-70`; `cmd/nvidia-device-plugin/main.go:263-400`).
- Major — TECH-009: CDI, host mount, and kubelet boundary omissions (`README.md:308-330`; `internal/plugin/server.go:228-539`).
- Minor — TECH-010: validation and allocation errors omitted (`README.md:249-356`; `internal/rm/rm.go:78-107`).
- Minor — TECH-011: target-node NVML library prerequisite omitted (`README.md:283-295`; `internal/plugin/factory.go:93-114`).
- Major — TASK-002: runtime restarts and RuntimeClass usage are unclear (`README.md:96-113`).
- Minor — NAV-001: CDI contents link has no target (`README.md:36-38`).
- Minor — EXAMPLE-003: prompts and sample output mixed with commands (`README.md:195-203,652-656`).
- Minor — STYLE-004: IMEX table lacks introduction and explanation of `*` (`README.md:609`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation; 20 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 56 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No representative human or agent understanding/task attempts, deployment execution, or rendered delivery checks.
- Evidence gap: No approved product model or external published-release oracle; security, legal, accessibility, and representation-parity checks absent.
- Limitation: Inventory is bounded to the inspected repository implementation and chart declarations; incomplete repository discovery prevents a completeness claim.
- Limitation: No command execution, Kubernetes deployment, GPU node, container runtime, or published artifact was inspected.
- Limitation: No documentation candidate was inspected in this inventory-only phase.
- Limitation: This run reviewed 1 of 302 tracked Markdown pages in the repository, not the whole documentation set; this limitation of the upstream fact-inventory phase is distinct from the later README reviews.
- Limitation: Repository discovery is incomplete (20 recorded gaps); rendered navigation and native checks are unavailable.
- Limitation: No approved versioned product model, audience profile, or representative human or agent attempts supplied.
- Limitation: No rendered accessibility, localization, legal/policy/support, security/privacy, or representation-parity evidence supplied.
- Limitation: No single rubric fits a mixed project README: task-guide sections do not describe its whole content, concept-guide misses reference and steps, and API-reference requires HTTP endpoints, authentication, and responses rather than the CLI contract; quality-score.json unavailable.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete diagnostic method or approved oracle; targeted source findings in evaluation. |
| Clarity | unavailable | No systematic method; targeted TASK-002 at `README.md:96-113`. |
| Consistency | unavailable | No systematic diagnostic; targeted TECH-006 at `README.md:358-365`. |
| Terminology | unavailable | No diagnostic method or complete inputs. |
| Tone of Voice | unavailable | No documented method or complete inputs. |
| Inclusive Language | unavailable | No documented method or complete inputs. |
| Scannability | unavailable | No documented method or complete inputs. |
| Flesch Reading Ease | unavailable | No documented method, inputs, or result. |
| Informality Index | unavailable | No documented method, inputs, or result. |
| Liveliness Index | unavailable | No documented method, inputs, or result. |

## Separate evidence views

- Layered vector and cross-layer constraints: structured evaluation above; hard gate `material-omission` in trustworthy information; missing required dimensions and constraints remain visible, not passes.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; native documentation checks unavailable, README template unmapped; not a document-quality pass.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["README.md"],"repository_revision":"5c15cbe3cb3d184e6651e768e41a481e59f345f5","documentation_revision":"5c15cbe3cb3d184e6651e768e41a481e59f345f5"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:0cf25ae0ee36be1181cfe940664390276db8db6572cd794666a166b981f9799f","quality_score":null,"quality_report":"run:1a32f379-b8da-4749-b7ca-825be809b235:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation; 20 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 56 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No representative human or agent understanding/task attempts, deployment execution, or rendered delivery checks.","No approved product model or external published-release oracle; security, legal, accessibility, and representation-parity checks absent.","Inventory is bounded to the inspected repository implementation and chart declarations; incomplete repository discovery prevents a completeness claim.","No command execution, Kubernetes deployment, GPU node, container runtime, or published artifact was inspected.","No documentation candidate was inspected in this inventory-only phase.","This run reviewed 1 of 302 tracked Markdown pages in the repository, not the whole documentation set; this limitation of the upstream fact-inventory phase is distinct from the later README reviews.","Repository discovery is incomplete (20 recorded gaps); rendered navigation and native checks are unavailable.","No approved versioned product model, audience profile, or representative human or agent attempts supplied.","No rendered accessibility, localization, legal/policy/support, security/privacy, or representation-parity evidence supplied.","No single rubric fits a mixed project README: task-guide sections do not describe its whole content, concept-guide misses reference and steps, and API-reference requires HTTP endpoints, authentication, and responses rather than the CLI contract; quality-score.json unavailable."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
