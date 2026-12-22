# Documentation quality evaluation report

## Findings

- Major — Core defaults: page line 66 says `extended_detectors: false`, source says `true` (`docs/source/configurable.rst:66`; `garak/resources/garak.core.yaml:26`; TECH-001/ED-001/FACT-15). Page line 84 says `minimum`, source says `lower_quartile` (`docs/source/configurable.rst:84`; `garak/resources/garak.core.yaml:41`; ED-002).
- Major — Wrong plugin example and parameter contract: page line 346 says `generator.test.Lipsum`, source imports `garak.generators.test`; page lines 344–347 omit second positional `break_on_fail` in `load_plugin(path, break_on_fail=True, config_root=_config)` (`garak/_plugins.py:363-429`; ED-003/ED-004).
- Major — Purported core excerpt includes `probes.encoding.payloads` absent from checked-in core YAML (`docs/source/configurable.rst:74-77`; `garak/resources/garak.core.yaml:21-41`). REST YAML line 291 supplies `headers` as a scalar though code iterates `.items()` and line 300 claims JSON-field extraction although `response_json` defaults false (`garak/generators/rest.py:29-40,150-157,198-202,256-259`). Source inspection, not execution.
- Minor — Page line 30 labels the site directory `XDG_CONFIG_DIR`; code builds `xdg_config_home()/garak` (`garak/_config.py:64-74,257-268`; TECH-002/FACT-26). Page line 150 names `.yml`, while bare bundled config names resolve by appending `.yaml` (`garak/_config.py:273-286`); lack of a suffix is otherwise supported.
- Minor — TECH-003, TECH-004 and TECH-005 contain bounded source omissions across input representations, overrides, mutable state, trust, errors and environment; their exact fact IDs and qualifications remain in the structured findings. They are not additional confirmed page contradictions.
- Minor — ED-005: literal-code-styled page title conflicts with bound heading rule (`docs/source/configurable.rst:1`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`). ED-006 parent-link claim is an unverified question, not an established defect (`docs/source/configurable.rst:4-6`; `docs/source/index.rst:44-52`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 56 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved reference model, target product version, declared audience and outcomes, independent human and agent trials, rendered link/accessibility checks and security/policy review unavailable.
- Limitation: Commands and tests were not authorized or run; statements describe inspected source paths, not observed runtime outcomes.
- Limitation: Repository discovery is incomplete, so this source-derived inventory is bounded rather than exhaustive.
- Limitation: The documentation candidate was not inspected in inventory-only mode; no page claim or contradiction was assessed.
- Limitation: The admitted inventory completeness is bounded-not-proven; a six-dimension inventory cannot prove all material source facts were found.
- Limitation: This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved page is RST.
- Limitation: No approved product reference model, declared product version, audience profile, outcome brief, or verified delivery environment supplied; inferred target fields are provisional.
- Limitation: Native documentation checks unavailable; RST template unmapped as unsupported-format; no rendered delivery or deterministic syntax/link evidence.
- Limitation: No human or agent outcome attempts were run; no longitudinal evidence.
- Limitation: Host discovery reports 131 gaps and blocked navigation graph; other repository scope remains unverified.
- Limitation: No single versioned content-type rubric covers this mixed configuration-concept, task, and field/plugin reference page unambiguously; quality score and quality-score.json unavailable.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No complete diagnostic method; specific contradictions in findings. |
| Clarity | unavailable | No calibrated method or reader results. |
| Consistency | unavailable | No comprehensive cross-page check. |
| Terminology | unavailable | No systematic diagnostic method. |
| Tone of Voice | unavailable | No documented diagnostic method. |
| Inclusive Language | unavailable | No documented diagnostic method. |
| Scannability | unavailable | No rendered or measured diagnostic. |
| Flesch Reading Ease | unavailable | No text sample or computation. |
| Informality Index | unavailable | No defined method or computation. |
| Liveliness Index | unavailable | No defined method or computation. |

## Separate evidence views

- Layered vector and cross-layer constraints: Structured evaluation contains required dimension assessments; broken-required-example is an evidenced hard gate in three layers; other required dimensions and constraints remain unassessed where evidence is absent. Profile experimental, not release-gate eligible; score unavailable (qualityScore null; quality-score.json unavailable), not a passing score.
- Human outcomes: unavailable; no attempts.
- Agent outcomes: unavailable; no attempts.
- Assurance-system measures: insufficient evidence for versioned numerator/denominator and observation window; unavailable separately from document quality.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/source/configurable.rst"],"repository_revision":"8abd4899f77c425d621020ea7776bd09362d1eec","documentation_revision":"8abd4899f77c425d621020ea7776bd09362d1eec"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:8b6f5e12f74f6baa8eb1dcc3b40743272c2c3a5a48d90f8d425beebf1e90696b","quality_score":null,"quality_report":"run:297475ab-f452-421f-af44-4e30940eca11:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 56 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved reference model, target product version, declared audience and outcomes, independent human and agent trials, rendered link/accessibility checks and security/policy review unavailable.","Commands and tests were not authorized or run; statements describe inspected source paths, not observed runtime outcomes.","Repository discovery is incomplete, so this source-derived inventory is bounded rather than exhaustive.","The documentation candidate was not inspected in inventory-only mode; no page claim or contradiction was assessed.","The admitted inventory completeness is bounded-not-proven; a six-dimension inventory cannot prove all material source facts were found.","This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved page is RST.","No approved product reference model, declared product version, audience profile, outcome brief, or verified delivery environment supplied; inferred target fields are provisional.","Native documentation checks unavailable; RST template unmapped as unsupported-format; no rendered delivery or deterministic syntax/link evidence.","No human or agent outcome attempts were run; no longitudinal evidence.","Host discovery reports 131 gaps and blocked navigation graph; other repository scope remains unverified.","No single versioned content-type rubric covers this mixed configuration-concept, task, and field/plugin reference page unambiguously; quality score and quality-score.json unavailable."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
