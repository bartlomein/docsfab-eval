# Documentation Quality Evaluation Report

## Findings

- Major — `doc/en/historical-notes.rst:36,48-49,65-66` treats `Node.get_marker` as deprecated and uses it in old examples; current `Node` instead implements `iter_markers` and `get_closest_marker` (`src/_pytest/nodes.py:352-386`; HIST-001).
- Major — `doc/en/historical-notes.rst:135-138` promises continued `pytest_funcarg__NAME` support; current fixture registration requires a decorated fixture, and the removal note says removed in 4.0 (`src/_pytest/fixtures.py:1871-1900`; `doc/en/deprecations.rst:1192-1210`; HIST-002).
- Major — `doc/en/historical-notes.rst:179-189` shows the `pytest.mark.xfail(("6*9",42))` parameter syntax as only planned for future removal; current parsing does not unpack that decorator into two marked argument values (`src/_pytest/mark/structures.py:137-163,183-233`; HIST-003).
- Minor — `doc/en/historical-notes.rst:233` says the `(3,3)` condition is evaluated as `(3,0)`; current evaluator compiles and evaluates the supplied condition unchanged (`src/_pytest/skipping.py:98-119`; HIST-004).
- Major — `doc/en/historical-notes.rst:270,276-279` suggests `pytest.config.getvalue("db")` works after parsing; current `pytest` module has no `config` attribute (`src/pytest/__init__.py:1-185`; HIST-005).
- Minor — `doc/en/historical-notes.rst:307-310` says every listed object, including `Instance`, can be obtained through `pytest`; current public module does not import or export `Instance` (`src/pytest/__init__.py:43-61,98-160`; HIST-006).

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (text, navigation; 296 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 83 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No historical-release source matched to the 2.x/3.x claims; current source only supports current-facing contradictions.
- Evidence gap: No rendered checks or participant attempts; human and agent outcomes are both empty.
- Limitation: No repository commands, tests, packaged artifact, installed plugins, or external environment were executed or inspected.
- Limitation: The documentation candidate was not inspected in this inventory phase; no page claim or omission has been assessed.
- Limitation: The inventory is bounded to the inspected current-revision entry-point, configuration, and package-metadata spans. Repository discovery is incomplete, and historical release behavior and other implementation paths remain unverified.
- Limitation: The six-dimension technical fact inventory is bounded-not-proven; current-source inventory does not establish complete coverage of material historical-page facts.
- Limitation: Reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an RST page.
- Limitation: Repository text and navigation discovery incomplete with 296 recorded gaps; only the approved page and selected evidence were directly inspected.
- Limitation: Historical 2.x and 3.x claims lack version-matched source; a current-source contradiction does not independently disprove every historical assertion.
- Limitation: No rendered delivery or deterministic RST validation; native checks unavailable and template audit marked unsupported-format.
- Limitation: No independent human or agent audience attempt ran; no representative scenario oracle or verified task outcomes.
- Limitation: No approved exhaustive product reference model, systematic constraint review, or longitudinal evidence was supplied.
- Limitation: The selected rubric set has no historical-note/reference rubric matching this page: API-reference requires HTTP endpoints, authentication, and responses; task and concept rubrics also do not match.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, Inputs, and Evidence Locator |
| --- | --- | --- |
| Correctness | Unavailable | No documented complete correctness diagnostic; selected source contradictions above are bounded. |
| Clarity | Unavailable | No complete diagnostic method and inputs. |
| Consistency | Unavailable | No complete diagnostic method and inputs. |
| Terminology | Unavailable | No complete diagnostic method and inputs. |
| Tone of Voice | Unavailable | No complete diagnostic method and inputs. |
| Inclusive Language | Unavailable | No complete diagnostic method and inputs. |
| Scannability | Unavailable | No complete diagnostic method and inputs. |
| Flesch Reading Ease | Unavailable | No method or measured input. |
| Informality Index | Unavailable | No method or measured input. |
| Liveliness Index | Unavailable | No method or measured input. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: `evaluation` above; trustworthy information has evidenced wrong-version instruction, while understanding, experience, and constraints have unresolved required evidence. This experimental profile is not release-gate eligible.
- Rubric score: unavailable (`qualityScore: null`); no applicable historical-note rubric. No score passed.
- Human outcomes: No attempt ran; empty host-bound list, not a pass.
- Agent outcomes: No attempt ran; empty host-bound list, not a pass.
- Assurance-system measures: Unavailable; native checks not supported for this RST page and repository discovery incomplete.
- Technical inventory: TECH-001 FACT-1 through FACT-16 are retained as separately qualified scope observations in the structured evaluation. Their absence from this historical page is not treated as a proven documentation defect.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["doc/en/historical-notes.rst"],"repository_revision":"16f0764b5f4ff64b2516f805bc96307a1034a834","documentation_revision":"16f0764b5f4ff64b2516f805bc96307a1034a834"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["wrong-version-instruction"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:f2b09ab81f008076fb8c54b80e6fe0f0e2d852988dfebd0a77fad5f61dc7ee26","quality_score":null,"quality_report":"run:b98a856e-60fc-478f-b2a8-d4dcee846426:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 296 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 83 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No historical-release source matched to the 2.x/3.x claims; current source only supports current-facing contradictions.","No rendered checks or participant attempts; human and agent outcomes are both empty.","No repository commands, tests, packaged artifact, installed plugins, or external environment were executed or inspected.","The documentation candidate was not inspected in this inventory phase; no page claim or omission has been assessed.","The inventory is bounded to the inspected current-revision entry-point, configuration, and package-metadata spans. Repository discovery is incomplete, and historical release behavior and other implementation paths remain unverified.","The six-dimension technical fact inventory is bounded-not-proven; current-source inventory does not establish complete coverage of material historical-page facts.","Reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set; the approved target is an RST page.","Repository text and navigation discovery incomplete with 296 recorded gaps; only the approved page and selected evidence were directly inspected.","Historical 2.x and 3.x claims lack version-matched source; a current-source contradiction does not independently disprove every historical assertion.","No rendered delivery or deterministic RST validation; native checks unavailable and template audit marked unsupported-format.","No independent human or agent audience attempt ran; no representative scenario oracle or verified task outcomes.","No approved exhaustive product reference model, systematic constraint review, or longitudinal evidence was supplied.","The selected rubric set has no historical-note/reference rubric matching this page: API-reference requires HTTP endpoints, authentication, and responses; task and concept rubrics also do not match."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
