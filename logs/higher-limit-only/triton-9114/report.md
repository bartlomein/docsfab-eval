# Documentation quality evaluation report

Revision `45ac51335c8a510d809c45b546af4055d064af57`; approved target `docs/customization_guide/build.md`. This run reviewed **1 of 125 tracked Markdown pages**, not the whole documentation set. Its source-build procedure supports `task-guide-v0.1`; score **38/100 (Red), fail**, with a broken required dry-run example. The locked experimental profile is not release-gate eligible. The layered vector records trustworthy information and effective experience hard failures, while transferable understanding has substantial unassessed audience evidence; neither score nor existing defects prove the untested dimensions pass.

## Findings

- Major — TECH-001/FACT-4/FACT-24: secret forwarding and apt mirror claims exceed source-supported behavior (`build.md:187-219`; `build.py:849-959`). Safety/policy approval is unavailable.
- Major — TECH-002/FACT-9: branch-based default tag description conflicts with container-version-based selection (`build.md:174-185`; `build.py:2846-2861`).
- Major — TECH-003/FACT-16 and EDIT-002: `--dryrun` prose is followed by a command that omits it; the command can launch a build (`build.md:358-364`; `build.py:3227-3241`).
- Major — TECH-007/FACT-32/FACT-33/FACT-40: Windows failure and RHEL explicit base-image prerequisite absent (`build.md:411-436`; `build.py:1665-1679`).
- Major — TECH-008/FACT-34: fatal CMake configuration combinations not explained (`CMakeLists.txt:86-107`).
- Major — TECH-011/FACT-43/FACT-44: mirror secret availability and content prerequisites omitted; fallback remains unverified (`build.md:206-219`; `build.py:921-959`).
- Minor — TECH-004/FACT-1/FACT-2/FACT-3/FACT-5/FACT-7/FACT-8/FACT-10/FACT-11/FACT-12/FACT-14/FACT-17/FACT-19: distinct option representations, defaults, overrides, and mutable selections omitted (structured evaluation findings and admitted source inventory).
- Minor — TECH-005/FACT-15: default and `--enable-all` semantics conflict (`build.md:150-152`; `build.py:2310-2368`).
- Minor — TECH-006/FACT-21/FACT-22/FACT-26/FACT-27/FACT-29/FACT-31: repository/credential/socket and artifact destination boundaries omitted (structured findings and admitted source inventory).
- Minor — TECH-009/FACT-18/FACT-36: build-mode paths and invalid option error paths omitted (`build.py:2793-2812`).
- Minor — TECH-010/FACT-35/FACT-37/FACT-38: missing wheels, clone-directory replacement, and nonzero build exit omitted (`build.py:1249-1258;317-344;3235-3241`).
- Minor — TECH-012/FACT-45/FACT-46: Python dependencies and CMake/C++ requirements omitted (`build.py:28-42`; `CMakeLists.txt:27-34`).
- Minor — EDIT-001: parent overview route absent (`build.md:31-37`; editorial review guide).
- Minor — EDIT-003: shell prompts and untagged blocks impair reuse (`build.md:154-156;500-512`).
- Minor — EDIT-004: prose contractions conflict with bound NVIDIA style profile (`build.md:39-44`; `quality/profiles/nvidia-technical-documentation/style-guide.md`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 62 host-owned metadata fields and derived 11 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No verified human or agent attempt, declared audience/scenario corpus, product reference model, or test environment; mental-model transfer, task success, and calibrated confidence lack outcome evidence.
- Evidence gap: No executed build, rendered source/navigation/link checks, accessibility inspection, qualified security/legal review, or localization requirement.
- Limitation: Host degradation: the defaults-and-overrides dimension cited 1 source locator(s) the host could not admit (1 were not repository locators), so they were removed and the rest of the dimension stands. Removed: ["<unreadable-locator:16>"].
- Limitation: No command execution was authorized or performed; generated scripts, builds, external repositories, container images, and deployment configuration remain unverified.
- Limitation: The documentation target was not inspected or compared in this inventory-only phase.
- Limitation: This is a bounded source inventory, not proof that every material build behavior was discovered; repository discovery was reported incomplete.
- Limitation: This run reviewed 1 of 125 tracked Markdown pages in the repository, not the whole documentation set; 69 discovery gaps remain.
- Limitation: No separately declared audience, product version/reference model, outcome or environment acceptance criteria; target fields describe page-inferred intent only.
- Limitation: No authorized human or agent test attempt; the audience prerequisite check stopped before evaluation.
- Limitation: Native documentation checks unavailable and template audit unmapped; rendered navigation, links and delivery unverified.
- Limitation: No legal/security approval, localization requirements, accessibility assessment or qualified policy assessment; credential and TLS-fallback claims require authorized review.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete diagnostic method or approved model; bounded source comparison retained in findings. |
| Clarity | unavailable | No standardized diagnostic method; EDIT-002 is a specific grounded finding (`build.md:358-364`). |
| Consistency | unavailable | No whole-page diagnostic method; dry-run conflict documented (`build.md:358-364`). |
| Terminology | unavailable | No terminology audit with method and inputs. |
| Tone of Voice | unavailable | No documented tone assessment method. |
| Inclusive Language | unavailable | No inclusive-language audit method. |
| Scannability | unavailable | No rendered or systematic scannability method. |
| Flesch Reading Ease | unavailable | No reading-ease computation or normalized text inputs. |
| Informality Index | unavailable | No defined scale or computed inputs. |
| Liveliness Index | unavailable | No defined scale or computed inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: structured evaluation above; trustworthy information and effective experience retain hard gates; audience understanding and most constraints remain unassessed.
- Rubric score: `task-guide-v0.1`, 38/100 Red, fail; independent of the layered vector.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; lint and native checks unavailable, template audit unmapped, and discovery incomplete; these are process observations, not document-quality passes.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/customization_guide/build.md"],"repository_revision":"45ac51335c8a510d809c45b546af4055d064af57","documentation_revision":"45ac51335c8a510d809c45b546af4055d064af57"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":5,"completeness":7,"source_grounding":7,"style_compliance":2,"task_success":5,"technical_accuracy":12},"total":38,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":1,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:9f7c33beaf6e0f66b476b8ab6b1ae4cf7269454eededc7e48fba8c5d907412bf","quality_score":"record:sha256:de6f388bf2416d3b6b926b3b8dec862cf2138cf908bdcc7b1a015ff71a283d22","quality_report":"run:123bfdfc-664b-47a5-b456-97382ba14f13:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 62 host-owned metadata fields and derived 11 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No verified human or agent attempt, declared audience/scenario corpus, product reference model, or test environment; mental-model transfer, task success, and calibrated confidence lack outcome evidence.","No executed build, rendered source/navigation/link checks, accessibility inspection, qualified security/legal review, or localization requirement.","Host degradation: the defaults-and-overrides dimension cited 1 source locator(s) the host could not admit (1 were not repository locators), so they were removed and the rest of the dimension stands. Removed: [\"<unreadable-locator:16>\"].","No command execution was authorized or performed; generated scripts, builds, external repositories, container images, and deployment configuration remain unverified.","The documentation target was not inspected or compared in this inventory-only phase.","This is a bounded source inventory, not proof that every material build behavior was discovered; repository discovery was reported incomplete.","This run reviewed 1 of 125 tracked Markdown pages in the repository, not the whole documentation set; 69 discovery gaps remain.","No separately declared audience, product version/reference model, outcome or environment acceptance criteria; target fields describe page-inferred intent only.","No authorized human or agent test attempt; the audience prerequisite check stopped before evaluation.","Native documentation checks unavailable and template audit unmapped; rendered navigation, links and delivery unverified.","No legal/security approval, localization requirements, accessibility assessment or qualified policy assessment; credential and TLS-fallback claims require authorized review."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
