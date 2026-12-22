# Documentation quality evaluation report

Reviewed `README.md` at `5c15cbe3cb3d184e6651e768e41a481e59f345f5`: **1 of 302 tracked Markdown pages**, not the whole documentation set. The layered assessment fails on a broken local-build example; navigation and source-fidelity defects remain. `quality-score.json` and its numeric score are unavailable: the mixed README is not unambiguously a single task, concept, or HTTP API reference rubric target. This is an experimental, non-release-gating profile.

## Findings

- Major — `README.md:1076-1079` local clone uses nonexistent `deployments/container/Dockerfile.ubuntu`; checked-out file is `deployments/container/Dockerfile` (`deployments/container/Makefile`). No build was executed.
- Major — `README.md:322-323` claims volume mounts instead of an environment variable; the implementation also sets `NVIDIA_VISIBLE_DEVICES` to `/var/run/nvidia-container-devices` and appends `/dev/null`-backed device/IMEX mounts (`TECH-001`, `FACT-25`; `internal/plugin/server.go:496-514`). External runtime handling untested.
- Major — current chart `gfd.enabled` defaults false: `README.md:1003-1023` standalone GFD examples disable the device plugin without enabling GFD (`TECH-002`, `TECH-003`, `FACT-11`; `deployments/helm/nvidia-device-plugin/values.yaml:103-111`). README pins 0.17.1, whose chart was not rendered or checked, so this is a current-chart comparison, not proof about that historical chart.
- Major — CDI TOC fragment does not reach `docs/cdi.md` (`NAV-001`; `README.md:37`); GFD links are site-root-relative (`NAV-002`; `README.md:625,981`); `–-overwrite` is malformed (`EXAMPLE-003`; `README.md:826`), not execution-tested.
- Minor — the admitted fact inventory also records missing input representations/defaults (`FACT-1`, `FACT-2`, `FACT-3`, `FACT-6`, `FACT-13`, `FACT-14`, `FACT-15`), mutable state (`FACT-16`, `FACT-17`, `FACT-18`), destination and trust (`FACT-19`, `FACT-20`, `FACT-21`, `FACT-23`), error and retry behavior (`FACT-27`, `FACT-29`, `FACT-31`, `FACT-33`), and deployment prerequisites (`FACT-34` through `FACT-37`); each is individually traced in `evaluation.json` with linked TECH IDs and source locators. These omissions are not extra proven code contradictions.
- Minor — mixed command/output presentation (`STYLE-004`; `README.md:195`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`) and misleading Debian example heading (`STRUCTURE-005`; `README.md:90-115`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation; 20 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 107 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Direct task completion and mental-model transfer results for representative human and agent audiences.
- Evidence gap: Rendered navigation, accessibility, security, localization, policy/support, and delivery-surface observations.
- Limitation: No repository commands, chart rendering, tests, plugin execution, or external deployment checks were authorized or performed.
- Limitation: Repository discovery is incomplete, so uninspected source paths and claims remain outside this inventory.
- Limitation: This is a bounded source inventory, not a comparison with README.md; the documentation candidate was not inspected.
- Limitation: The six applicable factInventory dimensions are bounded-not-proven, not an exhaustive source-fact discovery claim; the wrapper's third limitation applies to its inventory, while independent README review did inspect the candidate.
- Limitation: This run reviewed 1 of 302 tracked Markdown pages, not the whole documentation set.
- Limitation: No authoritative external latest-release evidence or pinned historical chart rendering; repository version discrepancy alone does not prove external release status.
- Limitation: No native documentation checks were available; template mapping was unmapped for README.md.
- Limitation: No rendered link/delivery checks, accessible rendering, localization, legal/policy or security evaluation.
- Limitation: No audience scenario corpus, representative human or agent attempt, or longitudinal observation.
- Limitation: No unambiguous single content-type rubric covers this mixed README; quality-score.json is unavailable.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete claim-level diagnostic; bounded source contrasts appear in evaluation findings. |
| Clarity | unavailable | No calibrated full-page clarity method; expert observations at `README.md:90-115,195`. |
| Consistency | unavailable | No full-page method; isolated option contrast at `README.md:825-835`. |
| Terminology | unavailable | No bounded terminology diagnostic. |
| Tone of Voice | unavailable | No bounded tone diagnostic. |
| Inclusive Language | unavailable | No bounded inclusion diagnostic. |
| Scannability | unavailable | No full-page scan/journey diagnostic. |
| Flesch Reading Ease | unavailable | No measured corpus or algorithm result. |
| Informality Index | unavailable | No measured corpus or index method. |
| Liveliness Index | unavailable | No measured corpus or index method. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy information fails on broken-required-example, transferable understanding needs human review, and effective experience fails on navigation and workflow friction; required constraints lack direct assessment.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: native checks unavailable and README template unmapped; these process observations are not quality outcomes.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["README.md"],"repository_revision":"5c15cbe3cb3d184e6651e768e41a481e59f345f5","documentation_revision":"5c15cbe3cb3d184e6651e768e41a481e59f345f5"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:28aac1bc4e82598af6e6e0829fa87cec5a5306d0c44909a70fce0cca6485867a","quality_score":null,"quality_report":"run:a67c95e6-bfc2-4cad-a04b-f81c66f0047d:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation; 20 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 107 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Direct task completion and mental-model transfer results for representative human and agent audiences.","Rendered navigation, accessibility, security, localization, policy/support, and delivery-surface observations.","No repository commands, chart rendering, tests, plugin execution, or external deployment checks were authorized or performed.","Repository discovery is incomplete, so uninspected source paths and claims remain outside this inventory.","This is a bounded source inventory, not a comparison with README.md; the documentation candidate was not inspected.","The six applicable factInventory dimensions are bounded-not-proven, not an exhaustive source-fact discovery claim; the wrapper's third limitation applies to its inventory, while independent README review did inspect the candidate.","This run reviewed 1 of 302 tracked Markdown pages, not the whole documentation set.","No authoritative external latest-release evidence or pinned historical chart rendering; repository version discrepancy alone does not prove external release status.","No native documentation checks were available; template mapping was unmapped for README.md.","No rendered link/delivery checks, accessible rendering, localization, legal/policy or security evaluation.","No audience scenario corpus, representative human or agent attempt, or longitudinal observation.","No unambiguous single content-type rubric covers this mixed README; quality-score.json is unavailable."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
