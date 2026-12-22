# Documentation quality evaluation report

## Findings

- Major — TECH-001: README stdout statement conflicts with runtime configure file destination; FACT-32 and FACT-33 retain source qualification (`cmd/nvidia-ctk/README.md:42`; `cmd/nvidia-ctk/runtime/configure/configure.go:355-386`).
- Major — TECH-002 and TECH-004: runtime and CDI command contracts have source-backed material omissions; facts and qualifications are retained individually in `evaluation.findings` (`cmd/nvidia-ctk/README.md:7-72`; `cmd/nvidia-ctk/runtime/configure/configure.go:193-395`; `cmd/nvidia-ctk/cdi/generate/generate.go:266-477`).
- Minor — TECH-003, TECH-005, TECH-006: configuration input/output, CLI error/status, and CDI enablement omissions are retained separately (`cmd/nvidia-ctk/README.md:5-44`; `cmd/nvidia-ctk/config/config.go:122-221`; `cmd/nvidia-ctk/main.go:100-116`; `cmd/nvidia-ctk/runtime/configure/configure.go:333-339`).
- Major — IA-001: CDI heading is nested under configuration rather than alongside the runtime and config tasks (`cmd/nvidia-ctk/README.md:5-44`).
- Minor — CL-002 unfinished transition, CL-003 ungrammatical list introduction, and CL-004 misspelling (`cmd/nvidia-ctk/README.md:30-39,58-72`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`).
- Moderate — Runtime and CDI journeys omit verification and recovery directions; task impact is untested (`cmd/nvidia-ctk/README.md:7-17,44-72`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved product model, product version, declared audience, environment, independent frozen documentation revision, or downstream integration proof.
- Evidence gap: No executed command, render, link, delivery, human or agent audience attempt, or longitudinal evidence.
- Limitation: No commands, examples, daemon integrations, device discovery, or filesystem effects were executed; observations describe inspected source paths only.
- Limitation: The documentation target was not read or compared in this inventory-only phase.
- Limitation: This is a bounded source inventory at repository revision f18b57912a20e967c5f045475f512191d24ef821, not proof that all relevant behaviors were discovered; host-reported repository discovery gaps remain.
- Limitation: This evaluation did read cmd/nvidia-ctk/README.md directly; technical inventory phase did not. Reviewed 1 of 85 tracked Markdown pages, not the whole documentation set.
- Limitation: No independent verification of a frozen documentation revision, product version, approved reference model, declared audience or deployment environment was supplied.
- Limitation: No human or agent attempt ran; comprehension, task effectiveness, and representation parity remain unassessed.
- Limitation: No deterministic Markdown render, links, repository-native doc checks, runtime command execution, or external delivery check was available; template audit marked the page unmapped.
- Limitation: Host discovery is incomplete with 25 recorded gaps, including blocked navigation; this does not expand the reviewed scope.
- Limitation: No version-matched integration proof supports the claim that Podman and other named tools load the generated CDI file or that the Podman invocation works.
- Limitation: No matching versioned CLI-reference rubric covers command, option, argument, and exit-status contracts; API-reference rubric requires HTTP endpoints, authentication, and responses. quality-score.json unavailable; this missing score has not passed.
- Limitation: The experimental profile is not release-gate eligible. No assurance-system measures or longitudinal observations were supplied.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No versioned execution or approved product reference model; source-level conflict tracked as TECH-001. |
| Clarity | unavailable | Focused CL-002–004 observations, no documented full diagnostic method. |
| Consistency | unavailable | No complete comparison method or delivery inspection. |
| Terminology | unavailable | No complete approved vocabulary comparison. |
| Tone of Voice | unavailable | No documented diagnostic method. |
| Inclusive Language | unavailable | No documented diagnostic method. |
| Scannability | unavailable | No rendered scan study or documented diagnostic method. |
| Flesch Reading Ease | unavailable | No calculation or reproducible text input. |
| Informality Index | unavailable | No method, input or scale. |
| Liveliness Index | unavailable | No method, input or scale. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation` in the first JSON object; trustworthy information has a source-backed material-omission hard gate, while audience, delivery, policy, and cross-layer gaps remain explicit. This is not a release approval.
- Rubric score: unavailable; `qualityScore` is null and no `quality-score.json` is available because no CLI-reference rubric is staged.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; no process record supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["cmd/nvidia-ctk/README.md"],"repository_revision":"f18b57912a20e967c5f045475f512191d24ef821","documentation_revision":"f18b57912a20e967c5f045475f512191d24ef821"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:3a920b798880fd6e1dd27b792653fdd091074a2b5d84129ab76c79b3d8b8581d","quality_score":null,"quality_report":"run:5072259a-84c8-4d3b-b8e0-135b04d3211f:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 25 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No approved product model, product version, declared audience, environment, independent frozen documentation revision, or downstream integration proof.","No executed command, render, link, delivery, human or agent audience attempt, or longitudinal evidence.","No commands, examples, daemon integrations, device discovery, or filesystem effects were executed; observations describe inspected source paths only.","The documentation target was not read or compared in this inventory-only phase.","This is a bounded source inventory at repository revision f18b57912a20e967c5f045475f512191d24ef821, not proof that all relevant behaviors were discovered; host-reported repository discovery gaps remain.","This evaluation did read cmd/nvidia-ctk/README.md directly; technical inventory phase did not. Reviewed 1 of 85 tracked Markdown pages, not the whole documentation set.","No independent verification of a frozen documentation revision, product version, approved reference model, declared audience or deployment environment was supplied.","No human or agent attempt ran; comprehension, task effectiveness, and representation parity remain unassessed.","No deterministic Markdown render, links, repository-native doc checks, runtime command execution, or external delivery check was available; template audit marked the page unmapped.","Host discovery is incomplete with 25 recorded gaps, including blocked navigation; this does not expand the reviewed scope.","No version-matched integration proof supports the claim that Podman and other named tools load the generated CDI file or that the Podman invocation works.","No matching versioned CLI-reference rubric covers command, option, argument, and exit-status contracts; API-reference rubric requires HTTP endpoints, authentication, and responses. quality-score.json unavailable; this missing score has not passed.","The experimental profile is not release-gate eligible. No assurance-system measures or longitudinal observations were supplied."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
