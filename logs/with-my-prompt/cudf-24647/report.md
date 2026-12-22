# Documentation quality evaluation report

This revision-bound review covered **`CONTRIBUTING.md` only: 1 of 347 tracked Markdown pages**, not the whole documentation set. Source inspection establishes three contradictory statements below. The other technical findings are **omissions or boundaries**, not additional claims that the page gets wrong. The experimental quality profile is not release-gate eligible.

## Findings

- **Major — wrong CMake minimum (TECH-001, FACT-33).** `CONTRIBUTING.md:96` says `cmake` 3.29.6+; `cpp/CMakeLists.txt:8` requires **4.0**. The project was not configured.
- **Major — wrong installation-prefix default (TECH-002, FACT-12).** `CONTRIBUTING.md:148-149` says C++ libraries install to `$CONDA_PREFIX` by default and names `$INSTALL_PREFIX` as the override. `build.sh:94-98` instead checks `INSTALL_PREFIX`, then `PREFIX`, then `CONDA_PREFIX`. Environment-dependent installation was not observed.
- **Major — incomplete alternative presented for `nvcc` (TECH-002, FACT-35).** `CONTRIBUTING.md:150-151` says the script depends on `nvcc` on the path “or” defined in `$CUDACXX`. Before build-target processing, `build.sh:68-72` obtains `CUDA_VERSION` from `RAPIDS_CUDA_VERSION` or `nvcc --version`; setting `CUDACXX` alone does not satisfy that detection. The path and failure behavior were not executed.
- **Minor — scoped source-behavior omissions (TECH-003 through TECH-007).** The structured findings retain each affected FACT ID, linked TECH ID, uncertainty, and source evidence. An omitted behavior is not, by itself, a contradictory statement.
- **Minor — editorial issues (EDITORIAL-001 and EDITORIAL-002).** The debugging heading names `cuda-memcheck` while its example uses `compute-sanitizer` (`CONTRIBUTING.md:235-247`). The documentation-only path refers readers to code-oriented review steps without distinguishing their applicability (`CONTRIBUTING.md:34-36,53-61`). Neither observation proves a command or policy contradiction.

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 388 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 44 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No representative human or agent understanding or task attempt ran; no outcome or longitudinal result is available.
- Evidence gap: Builds, examples, rendered delivery, external links, and security, accessibility, and policy conditions were not independently validated.
- Limitation: Host degradation: the destination-and-trust dimension cited 1 source locator(s) the host could not admit (1 were not repository locators), so they were removed and the rest of the dimension stands. Removed: ["<unreadable-locator:15>"].
- Limitation: No commands, builds, tests, package installs, network requests, or external service interactions were executed.
- Limitation: Repository discovery was reported incomplete; this bounded inspection does not establish that every relevant source fact was found.
- Limitation: The documentation candidate was not inspected in this inventory-only phase; no claim about its correctness or coverage is made.
- Limitation: This evaluation reviewed CONTRIBUTING.md, 1 of 347 tracked Markdown pages, not the whole documentation set; the earlier inventory-phase limitation describes that phase, while subsequent technical and editorial reviews did inspect the page.
- Limitation: The fact inventory is bounded-not-proven; its six applicable dimensions do not establish exhaustive discovery of source behavior.
- Limitation: No single versioned content-type rubric safely covers the mixed contribution, build, debugging, and resource page; a score is unavailable, not passed.
- Limitation: No representative human or agent attempt ran; the audience protocol lacked a versioned scenario and oracle, participant and independence evidence, and run authority.
- Limitation: No rendered delivery, external-link verification, qualified documentation check, or complete accessibility, security, legal, and localization assessment was supplied.
- Limitation: No separately approved product release version or authoritative product reference-model revision was supplied beyond the frozen repository source.

## Editorial goal and voice diagnostics

These diagnostics are not a second score.

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Source contradictions are reported as findings; no complete diagnostic method or claim inventory was supplied. |
| Clarity | unavailable | Editorial observations at `CONTRIBUTING.md:34-61,235-247` do not constitute a complete clarity measurement. |
| Consistency | unavailable | Specific source conflicts are retained, but no complete diagnostic method was supplied. |
| Terminology | unavailable | The debugging-tool naming observation is not a page-wide terminology diagnostic. |
| Tone of Voice | unavailable | No documented measurement and inputs were supplied. |
| Inclusive Language | unavailable | No documented measurement and inputs were supplied. |
| Scannability | unavailable | No rendered or documented scannability measurement was supplied. |
| Flesch Reading Ease | unavailable | No documented calculation and inputs were supplied. |
| Informality Index | unavailable | No documented calculation and inputs were supplied. |
| Liveliness Index | unavailable | No documented calculation and inputs were supplied. |

## Separate evidence views

- Layered vector and cross-layer constraints: The structured evaluation retains the **wrong-version-instruction** hard failure, source-supported defects, partially assessed dimensions, and required dimensions and constraints lacking evidence. The missing rubric score does not erase the layered failure.
- Rubric score: **Unavailable**. The mixed page has no safely selected single content-type rubric; no threshold or color band is claimed.
- Human outcomes: **Unavailable**; no attempt ran.
- Agent outcomes: **Unavailable**; no attempt ran.
- Assurance-system measures: **Unavailable**; no separate process-health record was supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["CONTRIBUTING.md"],"repository_revision":"a75ec05099604ce960163301f17a9681bad57d67","documentation_revision":"a75ec05099604ce960163301f17a9681bad57d67"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["wrong-version-instruction"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:efda8c960e9b5c415e63d2c2c5a471257533f545b9f64b374494af956ddf005b","quality_score":null,"quality_report":"run:4380f1ee-fce3-4747-9286-3ec640499096:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 388 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 44 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","No representative human or agent understanding or task attempt ran; no outcome or longitudinal result is available.","Builds, examples, rendered delivery, external links, and security, accessibility, and policy conditions were not independently validated.","Host degradation: the destination-and-trust dimension cited 1 source locator(s) the host could not admit (1 were not repository locators), so they were removed and the rest of the dimension stands. Removed: [\"<unreadable-locator:15>\"].","No commands, builds, tests, package installs, network requests, or external service interactions were executed.","Repository discovery was reported incomplete; this bounded inspection does not establish that every relevant source fact was found.","The documentation candidate was not inspected in this inventory-only phase; no claim about its correctness or coverage is made.","This evaluation reviewed CONTRIBUTING.md, 1 of 347 tracked Markdown pages, not the whole documentation set; the earlier inventory-phase limitation describes that phase, while subsequent technical and editorial reviews did inspect the page.","The fact inventory is bounded-not-proven; its six applicable dimensions do not establish exhaustive discovery of source behavior.","No single versioned content-type rubric safely covers the mixed contribution, build, debugging, and resource page; a score is unavailable, not passed.","No representative human or agent attempt ran; the audience protocol lacked a versioned scenario and oracle, participant and independence evidence, and run authority.","No rendered delivery, external-link verification, qualified documentation check, or complete accessibility, security, legal, and localization assessment was supplied.","No separately approved product release version or authoritative product reference-model revision was supplied beyond the frozen repository source."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```
