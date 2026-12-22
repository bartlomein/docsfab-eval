# Documentation quality evaluation report

Revision `45ac51335c8a510d809c45b546af4055d064af57`. This run reviewed **1 of 125 tracked Markdown pages**, not the whole documentation set. The target was `docs/customization_guide/build.md`. The experimental quality profile is not release-gate eligible. The trustworthy-information layer has a material-omission gate; the effective-experience layer has a broken-required-example gate. Transferable understanding lacks audience outcomes. The separate task-guide procedure score is **29/100 (Red; fail)**. It does not score a complete CLI reference.

## Findings

The following are the page-to-code contradictions responsive to the requester. An unexecuted build or uninspected external Dockerfile is not treated as proof of its runtime outcome.

- **Major — `build.md:190–204` (FACT-2, TECH-001).** The page says `--docker-build-secret` forwards every Docker-accepted specification unchanged. `build.py:846–849,902–918` retains only `id`, `src`, `source`, `env`, and `type` when generating arguments. Docker's acceptance of a resulting specification was not tested.
- **Major — `build.md:174–180` (FACT-10, TECH-002).** The page says an untagged backend defaults according to the checked-out release or development branch. `build.py:2850–2854,2871–2878` instead derives the tag from the Triton container version: `main` for a version ending in `dev`, otherwise `r` followed by that version. Remote branch availability was not checked.
- **Major — `build.md:242–246` (FACT-23, TECH-003).** The page says `build.py` mounts `gitconfig` at image-build clone steps and guarantees it stays out of image layers. `build.py:846–918,1753–1774,1900–1913` generates matching `apt_sources` mounts, not those `gitconfig` clone-step mounts. External Dockerfiles and actual image-layer contents were not inspected.
- **Major — `build.md:206–219` (FACT-34, TECH-004).** The page guarantees mirror-based package resolution and a particular TLS-failure, exit-status, and fallback outcome. `build.py:851–854,921–959` establishes conditional `apt_sources` mounts, not those outcomes. They depend on the secret and the build environment.
- **Major — `build.md:358–364` (TASK-001; FACT-25, TECH-005).** The page says to run `--dryrun` for dependency inspection, but its displayed command omits the flag. It then directs a non-Docker reader to `Dockerfile.buildbase`. `build.py:2390–2395,3062–3065,3222–3241` skips script execution on `--dryrun` and generates Dockerfiles only in container mode. Generated files and exit status were not observed.

**Separate omissions, not additional claims that the page contradicts code:** FACT-20 / TECH-010 identifies an undisclosed host Docker-socket mount (`build.py:1790–1803,1866–1871`). FACT-30 and FACT-31 / TECH-013 identify conditional base-image and Docker-daemon prerequisites (`build.py:1665–1679,1753–1803`). The evaluation findings retain the other bounded omissions and their uncertainties individually: FACT-3–5, FACT-11–14, FACT-16–17, FACT-19, FACT-24, FACT-27–29, and FACT-32, linked to TECH-006–009, TECH-011–012, and TECH-014.

**Minor presentation observation — STYLE-002:** the command at `build.md:154–156` contains a shell prompt, so copying the displayed line literally does not copy the command alone. This is not asserted as a violation of an explicit prompt-marker rule.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 92 host-owned metadata fields and derived 11 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved product model, declared product version, approved audience or outcome brief, scenario oracle, observed build, or delivered-page inspection.
- Evidence gap: No human or agent audience attempt, task timing, recovery trial, or measured reader confidence.
- Evidence gap: No staged rubric covers a *complete CLI-reference* command, option, argument, and exit-status contract. The task-guide score above applies only to the build procedure.
- Limitation: Host degradation: the defaults-and-overrides dimension cited 1 source locator(s) the host could not admit (1 were not repository locators), so they were removed and the rest of the dimension stands. Removed: ["<unreadable-locator:16>"].
- Limitation: No commands, builds, Docker operations, or remote-service interactions were executed.
- Limitation: Repository discovery was reported incomplete; this source-derived inventory is bounded, not an exhaustive account of every implementation path.
- Limitation: The documentation candidate was not inspected in this inventory-only phase.
- Limitation: The referenced build-preset implementation could not be read with the available repository tool; preset-specific behavior beyond the inspected build.py calls remains unverified.
- Limitation: This review covers 1 of 125 tracked Markdown pages, not the whole documentation set; discovery has 69 recorded gaps and a blocked navigation probe.
- Limitation: No approved product reference model, declared product version, approved audience or outcome brief, exact delivered-surface evidence, or observed build environment was supplied; inferred target descriptions are not approvals.
- Limitation: No human or agent audience attempt ran; no outcome or longitudinal evidence was supplied.
- Limitation: No applicable native documentation check, rendered delivery inspection, or qualified accessibility, localization, legal, or support assessment was supplied.
- Limitation: The task-guide rubric applies to this page's build procedure, not to a complete CLI-reference command, option, argument, and exit-status contract; no matching CLI-reference rubric was staged.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete documented diagnostic method; bounded technical findings are reported separately. |
| Clarity | unavailable | No full-page diagnostic method and result. |
| Consistency | unavailable | No diagnostic method beyond the localized TASK-001 observation. |
| Terminology | unavailable | No target terminology audit. |
| Tone of Voice | unavailable | No documented diagnostic method and result. |
| Inclusive Language | unavailable | No documented diagnostic method and result. |
| Scannability | unavailable | No rendered test or documented diagnostic method. |
| Flesch Reading Ease | unavailable | No method, input sample, and result. |
| Informality Index | unavailable | No method, input sample, and result. |
| Liveliness Index | unavailable | No method, input sample, and result. |

## Separate evidence views

- Layered vector and cross-layer constraints: evaluation JSON above. Security/privacy is not met; accessibility, legal/policy/support, human–agent parity, and conditional localization readiness are not assessed.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; no process records were supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/customization_guide/build.md"],"repository_revision":"45ac51335c8a510d809c45b546af4055d064af57","documentation_revision":"45ac51335c8a510d809c45b546af4055d064af57"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":5,"completeness":6,"source_grounding":5,"style_compliance":2,"task_success":3,"technical_accuracy":8},"total":29,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":1,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:148db798ceab5c20f41b46bd98426b343642b9ae574fb81097a85dfcd9d61ef4","quality_score":"record:sha256:02446a6fe69530bd4e26960c69be85134e306c7d3c2ebd6c35c05e1d9f6bd2ba","quality_report":"run:0f1b144c-291a-4afe-8bff-1c185610146c:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 92 host-owned metadata fields and derived 11 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No approved product model, declared product version, approved audience or outcome brief, scenario oracle, observed build, or delivered-page inspection.","No human or agent audience attempt, task timing, recovery trial, or measured reader confidence.","No staged rubric covers a *complete CLI-reference* command, option, argument, and exit-status contract. The task-guide score above applies only to the build procedure.","Host degradation: the defaults-and-overrides dimension cited 1 source locator(s) the host could not admit (1 were not repository locators), so they were removed and the rest of the dimension stands. Removed: [\"<unreadable-locator:16>\"].","No commands, builds, Docker operations, or remote-service interactions were executed.","Repository discovery was reported incomplete; this source-derived inventory is bounded, not an exhaustive account of every implementation path.","The documentation candidate was not inspected in this inventory-only phase.","The referenced build-preset implementation could not be read with the available repository tool; preset-specific behavior beyond the inspected build.py calls remains unverified.","This review covers 1 of 125 tracked Markdown pages, not the whole documentation set; discovery has 69 recorded gaps and a blocked navigation probe.","No approved product reference model, declared product version, approved audience or outcome brief, exact delivered-surface evidence, or observed build environment was supplied; inferred target descriptions are not approvals.","No human or agent audience attempt ran; no outcome or longitudinal evidence was supplied.","No applicable native documentation check, rendered delivery inspection, or qualified accessibility, localization, legal, or support assessment was supplied.","The task-guide rubric applies to this page's build procedure, not to a complete CLI-reference command, option, argument, and exit-status contract; no matching CLI-reference rubric was staged."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
