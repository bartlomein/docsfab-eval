# Documentation Quality Evaluation Report

## Findings

- Major — TECH-003 (FACT-15, FACT-16, FACT-23, FACT-25): undocumented parent-workspace changes and error behavior establish a material omission (`docs/concepts/projects/init.md:20-26; crates/uv/src/commands/project/init.rs:312-355,398-448`).
- Major — TECH-004 (FACT-10): unconditional bare author-metadata claim conflicts with conditional inference (`docs/concepts/projects/init.md:331-342; crates/uv/src/commands/project/init.rs:757-764,861-885`).
- Major — TECH-002 (FACT-7, FACT-9, FACT-19, FACT-20, FACT-31): interpreter selection, pin writes and resolution dependencies omitted (`docs/concepts/projects/init.md:38-49; crates/uv/src/commands/project/init.rs:361-395,449-483,545-705`).
- Major — TECH-006 (FACT-21, FACT-26, FACT-28): VCS defaults and implicit/explicit Git error distinction missing (`docs/concepts/projects/init.md:322-347; crates/uv/src/commands/project/init.rs:1234-1265`).
- Major — DOC-003: commands and outputs mixed in four run examples (`docs/concepts/projects/init.md:94-100,167-173,245-251,306-312`).
- Minor — TECH-001 (FACT-3), TECH-005 (FACT-5, FACT-14, FACT-17, FACT-24), TECH-007 (FACT-30), TECH-008 (FACT-27): naming, conditional writes, native build prerequisites and completion caveats omitted (source locators in evaluation findings).
- Minor — DOC-001, DOC-002, DOC-004: title/parent link, heading case and plain-language style issues (`docs/concepts/projects/init.md:1-3,20-25,175,314`; bound NVIDIA style profile for DOC-002 and DOC-004).

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 130 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 53 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved versioned product reference model or product version, declared audiences and outcomes, executable check, rendered delivery check, or participant attempt; no human or agent success evidence.
- Limitation: Inventory is bounded by the inspected initialization implementation, CLI arguments, and settings resolution; incomplete repository discovery does not establish exhaustive behavior coverage.
- Limitation: No repository commands, generated projects, Git operations, Python discovery, downloads, or builds were executed.
- Limitation: Rejected source obligation OBL-ERROR-STATUS-RETRY-3: init.rs:225-248 establishes errors for the separate script initializer; the approved target documents project creation rather than script initialization. Source locators: crates/uv/src/commands/project/init.rs:225-248
- Limitation: Rejected source obligation OBL-INPUT-REPRESENTATIONS-2: init.rs:67-89 establishes the separate script initializer, but this target page is expressly about creating projects; script initialization is outside its subject, not a required omission on this page. Source locators: crates/uv/src/commands/project/init.rs:197-213; crates/uv/src/commands/project/init.rs:67-89
- Limitation: Reviewed 1 of 197 tracked Markdown pages, not the whole documentation set; discovery has 130 recorded gaps.
- Limitation: No authoritative versioned product model, approved evidence revision, product version, environment, declared audiences, outcome acceptance criteria or risk boundary supplied; target classifications are explicitly inferred.
- Limitation: No rendered delivery, deterministic native documentation checks, or representative human or agent outcome attempt; template audit unmapped (no-template-signal).
- Limitation: No method-specific readability, tone, inclusion, or longitudinal measurements; experimental profile cannot authorize release.
- Limitation: Parent workspace modifications and error paths are omitted; FACT-15, FACT-16, FACT-23, FACT-25 / TECH-003 support material-omission.
- Limitation: No executed initialization or rendered delivery check.
- Limitation: No human or agent audience exercise or declared audience criteria.
- Limitation: Visual adequacy and mental-model transfer cannot be inferred from text alone.
- Limitation: No observed human or agent task, navigation, interaction or confidence outcomes.
- Limitation: Source navigation does not establish rendered usability.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, Inputs, and Evidence Locator |
| --- | --- | --- |
| Correctness | Conflicting bare metadata; incomplete boundary | Source comparison, `init.md:331-342`, `init.rs:757-764,861-885`; bounded |
| Clarity | Mixed commands and expected output | Editorial review, `init.md:94-100,167-173,245-251,306-312` |
| Consistency | Conditional bare case conflicts with unconditional prose | Source comparison, `init.md:331-342`, `init.rs:757-764,861-885` |
| Terminology | unavailable | No complete terminology method or result |
| Tone of Voice | unavailable | No documented tone measure |
| Inclusive Language | unavailable | No documented inclusion assessment |
| Scannability | unavailable | No documented scan method and result |
| Flesch Reading Ease | unavailable | No inputs or computed result |
| Informality Index | unavailable | No defined method, inputs or result |
| Liveliness Index | unavailable | No defined method, inputs or result |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Trustworthy information fails material-omission; transferable understanding and effective experience have unassessed required outcomes. Accessibility, policy and parity remain unassessed; safety/privacy is only partially assessed. The experimental profile is not a release gate.
- Rubric: concept-guide-v0.1, 48/100 (Red), below threshold 90; missing mandatory boundaries gate. Score does not replace layered decision.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable; no longitudinal process record supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/concepts/projects/init.md"],"repository_revision":"8afd62105cf46e7251f56645253e15cfcd1da678","documentation_revision":"8afd62105cf46e7251f56645253e15cfcd1da678"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":10,"completeness":8,"source_grounding":9,"style_compliance":2,"task_success":4,"technical_accuracy":15},"total":48,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:3071f7793d8521584f99893cdbe8084e4ee9dd5d2916ccd8bc73472b75fde09a","quality_score":"record:sha256:09d9b5def237c0542135911a634e226ae8066d8a3b6ff245828d7d24214643ae","quality_report":"run:2e92b7d4-2c35-409e-b1a3-267ccfc4c420:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 130 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 53 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No approved versioned product reference model or product version, declared audiences and outcomes, executable check, rendered delivery check, or participant attempt; no human or agent success evidence.","Inventory is bounded by the inspected initialization implementation, CLI arguments, and settings resolution; incomplete repository discovery does not establish exhaustive behavior coverage.","No repository commands, generated projects, Git operations, Python discovery, downloads, or builds were executed.","Rejected source obligation OBL-ERROR-STATUS-RETRY-3: init.rs:225-248 establishes errors for the separate script initializer; the approved target documents project creation rather than script initialization. Source locators: crates/uv/src/commands/project/init.rs:225-248","Rejected source obligation OBL-INPUT-REPRESENTATIONS-2: init.rs:67-89 establishes the separate script initializer, but this target page is expressly about creating projects; script initialization is outside its subject, not a required omission on this page. Source locators: crates/uv/src/commands/project/init.rs:197-213; crates/uv/src/commands/project/init.rs:67-89","Reviewed 1 of 197 tracked Markdown pages, not the whole documentation set; discovery has 130 recorded gaps.","No authoritative versioned product model, approved evidence revision, product version, environment, declared audiences, outcome acceptance criteria or risk boundary supplied; target classifications are explicitly inferred.","No rendered delivery, deterministic native documentation checks, or representative human or agent outcome attempt; template audit unmapped (no-template-signal).","No method-specific readability, tone, inclusion, or longitudinal measurements; experimental profile cannot authorize release.","Parent workspace modifications and error paths are omitted; FACT-15, FACT-16, FACT-23, FACT-25 / TECH-003 support material-omission.","No executed initialization or rendered delivery check.","No human or agent audience exercise or declared audience criteria.","Visual adequacy and mental-model transfer cannot be inferred from text alone.","No observed human or agent task, navigation, interaction or confidence outcomes.","Source navigation does not establish rendered usability."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
