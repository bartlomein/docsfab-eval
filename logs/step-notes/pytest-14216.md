# pytest-14216: what each step wrote

## Step 1: audit-documentation

~~~~text
# Revision-bound documentation audit

**Scope:** documentation-set method, restricted to `doc/en/historical-notes.rst` at host-supplied revision `16f0764b5f4ff64b2516f805bc96307a1034a834`. This run reviewed **1 of 291 tracked Markdown pages in the repository, not the whole documentation set**; the approved target itself is an `.rst` file. No other page was evaluated for defects.

**Inventory and evidence locators:** The target is a historical-behavior page, with sections on marker migration, fixtures, parametrization, skip conditions, and debugging (`doc/en/historical-notes.rst`). Its named in-set dependencies include the marker-migration link from `doc/en/deprecations.rst:1449–1451`, the historical-funcargs link from `doc/en/funcarg_compare.rst:8–10`, and the target’s cross-references to cache, fixtures, skipping, and breakpoints. `doc/en/contents.rst:91–101` lists the target; `doc/en/conf.py:198–207` selects `contents` for LaTeX output. These are source locators, **not** a rendered-link check.

## Finding

**A1 — HTML navigation needs confirmation (moderate; medium confidence).** `doc/en/index.rst:11–30` does not list `historical-notes` in its root toctrees, whereas `doc/en/contents.rst:91–101` does list it and `doc/en/conf.py:198–207` identifies that contents page as the LaTeX entry point. Readers using the HTML root navigation may therefore have a less direct route to the historical notes. This is a **bounded findability concern**, not a claim that the page is orphaned: `doc/en/deprecations.rst:1449–1451` links into it. **Acceptance condition:** inspect the rendered HTML navigation for this revision and establish a discoverable route appropriate to the declared reader outcome, or retain the present placement with a documented rationale.

## Coverage and limitations

| Required quality coverage | Method and provider context | Result |
| --- | --- | --- |
| Trustworthy information: factual accuracy, functional validity, scoped sufficiency, currency/version fidelity, consistency, boundary clarity, grounding, delivery integrity | Repository source locators inspected by this audit agent; no independent technical verifier, product-model authority, deterministic conformance result, or rendered build | **Not-assessed** for technical correctness and conformance; delivery integrity **insufficient-evidence** |
| Transferable understanding: audience fit, conceptual fidelity, purpose, terminology, clarity, editorial style, examples, architecture, visual explanation, mental-model transfer | Target inventory and bounded navigation comparison only; no editor, model steward, or clean audience context | Architecture **partially assessed** by A1; remaining dimensions **not-assessed** or **insufficient-evidence** where audience or model authority is required |
| Effective experience: findability, orientation, task effectiveness, friction, recovery, continuity, contextualization, responsiveness, presentation, calibrated confidence | Source-level navigation proxy only; no rendered journey or human/agent attempt | Findability **partially assessed** by A1; other dimensions **not-assessed** |
| Accessibility/inclusion; safety/security/privacy; legal/policy/support; human–agent parity; conditional localization | No qualified constraint review or outcome evidence | **Not-assessed**; localization applicability **insufficient-evidence** |

The available quality profile is `docsfab-documentation-quality` v0.1 (`.docsfab-governed-assets/quality/profiles/docsfab-documentation-quality/profile.json`); it is experimental and not release-gate eligible. The host supplied no declared audience, reader outcomes, risk boundary, approved product-model revision, evaluation contexts, or evidence-retention location for this target. The audit agent had prior exposure to the host’s discovery summary; no clean audience review occurred. No human or agent outcomes were supplied, so neither is inferred.

**Checks attempted:** read-only target inventory, named-reference lookup, and source-level navigation comparison. **Checks not run:** build, lint, link validation, technical verification, editorial review, audience testing, and scored evaluation. No evidence artifact was written in this read-only step. The bound change manifest could not be inspected because source-reader tools were not granted; the supplied SHA could not be independently verified with the granted tools. The host also reports incomplete text/navigation discovery with 296 gaps. Those limits prevent an exhaustive coverage or delivery judgment. No release-readiness verdict is issued.
~~~~

## Step 2: derive-source-obligations

~~~~text
{
  "completeness": "bounded-not-proven",
  "digest": "d642d02eb9ea9426f5db7d12fa3c1d0e72fddde4b4f1eff56a7ffc513f16f957",
  "dimensions": [
    {
      "dimension": "input-representations",
      "obligations": [],
      "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
      "sourceLocators": [],
      "status": "unverified"
    },
    {
      "dimension": "defaults-and-overrides",
      "obligations": [],
      "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
      "sourceLocators": [],
      "status": "unverified"
    },
    {
      "dimension": "mutable-state",
      "obligations": [],
      "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
      "sourceLocators": [],
      "status": "unverified"
    },
    {
      "dimension": "destination-and-trust",
      "obligations": [],
      "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
      "sourceLocators": [],
      "status": "unverified"
    },
    {
      "dimension": "error-status-retry",
      "obligations": [],
      "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
      "sourceLocators": [],
      "status": "unverified"
    },
    {
      "dimension": "environment-prerequisite",
      "obligations": [],
      "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
      "sourceLocators": [],
      "status": "unverified"
    }
  ],
  "identity": {
    "originalSourceAuthority": {
      "digest": "f8a919c8dcfd18703d3950e837bc7043dd60e0331f3a4d0b08a2ccce41806391",
      "kind": "docsfab-original-source-authority",
      "memberCount": 634,
      "membersSha256": "1eb5b84cd4b5da7cc95a98827041e3cdee6e3454f550415187612e57e271c7a2",
      "repositoryRevision": "16f0764b5f4ff64b2516f805bc96307a1034a834",
      "schemaVersion": 1,
      "scope": "review-tracked-workspace",
      "scopeSha256": "1b897de30605c4fd651dadd39b8ed429f5faf09d9588a6930f0baf22173e0086",
      "workspaceSnapshotSha256": "09fe1c8359c4d3bf429e59d585be86367254330f4a7934ab1b753ab753883f93"
    },
    "repositoryRevision": "16f0764b5f4ff64b2516f805bc96307a1034a834",
    "scopeSha256": "1b897de30605c4fd651dadd39b8ed429f5faf09d9588a6930f0baf22173e0086",
    "sourceEvidenceSha256": "83a258aec50d829d2f2bf582b2c0d75f59997042cfbbf625650e7846653bdb0d",
    "sources": [],
    "workspaceSnapshotSha256": "09fe1c8359c4d3bf429e59d585be86367254330f4a7934ab1b753ab753883f93"
  },
  "kind": "docsfab-source-obligation-ledger",
  "limitations": [
    "Repository discovery is incomplete; no exhaustive source coverage is established.",
    "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate."
  ],
  "schemaVersion": 2
}
~~~~

## Step 3: lint-documentation

~~~~text
{"status":"unavailable","coverage":"Repository-required checks and selected repository-native documentation checks; commands may cover more than the requested pages. This is check execution evidence, not a quality approval.","snapshotSha256":"059d24e6f3de16b29483094cc0ad6fad7eb57f76a81bee5d1ecab49ecbf5c13c","requiredChecks":[],"checks":[{"status":"unavailable","reason":"No supported native documentation checks were found. Supported entry points are documentation lint/check/link package scripts and documentation check Make targets."}],"templateConformance":{"schemaVersion":1,"kind":"docsfab-template-audit","mappingPolicy":{"id":"docsfab:template-audit-mapping","version":"2","digest":"9cf68be4a4edc6ef0db7ed86cb5a5ea0f838e9d874de344c3751ca77bc73557d"},"catalogDigest":"7b6b8c9bdaa1843294bb016da4a6e75a1d26fac3ca5a5b87861ab160cf7ac23b","scope":{"kind":"focused-set","enumeration":"complete","omittedEntries":0,"limitations":[]},"coverage":{"enumerated":1,"checked":0,"passed":0,"failed":0,"unmapped":1,"refused":0},"pages":[{"path":"doc/en/historical-notes.rst","status":"unmapped","reason":"unsupported-format","candidates":[]}],"digest":"d62f28f5b75ab78ada917462a1ce875be68a8ae39a3d8e882885acab88b76853"}}
~~~~

## Step 4: provisional-technical-verification

~~~~text
{
  "coverage": [
    {
      "evidence": [],
      "path": "doc/en/historical-notes.rst",
      "reason": "Host-authored: the sealed source-obligation ledger admitted no source, so no claim this page makes can be compared with an admitted source and the host recorded the page unverified without asking the model to verify nothing.",
      "status": "unverified"
    }
  ],
  "factInventory": {
    "completeness": "bounded-not-proven",
    "dimensions": [
      {
        "dimension": "input-representations",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "defaults-and-overrides",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "mutable-state",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "error-status-retry",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      }
    ],
    "limitations": [
      "Host coverage degradation: the sealed source-obligation ledger admitted no source, so the host recorded every approved target page unverified and spent no model turn on this step. Pages: doc/en/historical-notes.rst.",
      "Repository discovery is incomplete; no exhaustive source coverage is established.",
      "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate."
    ]
  },
  "review": {
    "issues": [],
    "verdict": "human-review"
  }
}
~~~~

## Step 5: verify-technical-accuracy

~~~~text
{
  "coverage": [
    {
      "evidence": [],
      "path": "doc/en/historical-notes.rst",
      "reason": "Host-authored: the sealed source-obligation ledger admitted no source, so no claim this page makes can be compared with an admitted source and the host recorded the page unverified without asking the model to verify nothing.",
      "status": "unverified"
    }
  ],
  "factInventory": {
    "completeness": "bounded-not-proven",
    "dimensions": [
      {
        "dimension": "input-representations",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "defaults-and-overrides",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "mutable-state",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "error-status-retry",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [],
        "reason": "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.",
        "sourceLocators": [],
        "status": "unverified"
      }
    ],
    "limitations": [
      "Host coverage degradation: the sealed source-obligation ledger admitted no source, so the host recorded every approved target page unverified and spent no model turn on this step. Pages: doc/en/historical-notes.rst.",
      "Repository discovery is incomplete; no exhaustive source coverage is established.",
      "The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate."
    ]
  },
  "review": {
    "issues": [],
    "verdict": "human-review"
  }
}
~~~~

## Step 6: review-documentation

~~~~text
{
  "issues": [
    {
      "category": "completeness",
      "evidence": {
        "locator": "doc/en/historical-notes.rst:1-5",
        "source_id": "doc/en/historical-notes.rst"
      },
      "finding": "The title omits pytest, the first sentence does not name it, and the opening paragraph lacks the required link to the parent page. A reader arriving directly has less context and no route back. This focused run reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set.",
      "id": "EDIT-001",
      "location": "doc/en/historical-notes.rst:1",
      "required_change": "Apply the review guide's page-entry requirements: name pytest in the title and first sentence, and end the opening paragraph with the prescribed parent-page link. The page appears in the toctree at doc/en/contents.rst:98-99.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": "quality/profiles/nvidia-technical-documentation/style-guide.md:Use title case for headings",
        "source_id": "profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68"
      },
      "finding": "Section headings such as “Marker revamp and iteration” and “Updating code” use sentence case, making the page inconsistent with the bound heading rule.",
      "id": "EDIT-002",
      "location": "doc/en/historical-notes.rst:10",
      "required_change": "Use title case for the page's prose headings while preserving literal identifiers and references.",
      "severity": "minor"
    },
    {
      "category": "example_validity",
      "evidence": {
        "locator": "doc/en/historical-notes.rst:229-234",
        "source_id": "doc/en/historical-notes.rst"
      },
      "finding": "The skip-condition example tests Python version (3,3), but the explanation says pytest evaluates a condition containing (3,0). A reader cannot tell which expression the explanation is intended to describe. This is a static inconsistency, not an execution finding.",
      "id": "EDIT-003",
      "location": "doc/en/historical-notes.rst:229",
      "required_change": "Make the quoted expression in the explanation match the example, or explicitly explain why it differs.",
      "severity": "major"
    },
    {
      "category": "information_architecture",
      "evidence": {
        "locator": "doc/en/historical-notes.rst:112-115",
        "source_id": "doc/en/historical-notes.rst"
      },
      "finding": "An undated “future major release” prediction, alongside the statement at line 189 that removal is “planned” for pytest 4.0, gives readers no way to distinguish historical plans from current guidance on a historical-notes page.",
      "id": "EDIT-004",
      "location": "doc/en/historical-notes.rst:114",
      "required_change": "Anchor these forward-looking statements to the version or period in which they were written, and distinguish historical plans from current behavior using verified release evidence. Do not present the plans as current without that check.",
      "severity": "major"
    }
  ],
  "verdict": "needs-revision"
}
~~~~

## Step 7: test-audience-understanding

~~~~text
**Result: insufficient-evidence.** The prerequisite check did not establish the inputs needed for an audience-understanding test, so no new participant attempt ran and no audience quality pass is claimed.

The approved page, `doc/en/historical-notes.rst`, was inspected directly. The supplied repository revision is `16f0764b5f4ff64b2516f805bc96307a1034a834`, but the run does not supply an immutable documentation target with a documentation revision, delivery surface, product version, and realistic entry point. It also lacks an authoritative versioned product reference model and approved evidence revision; a versioned scenario corpus with prompts, oracles, acceptance criteria, and misconception probes; a declared audience and representative participant; an evaluator identity with independence evidence; a retention boundary and run authority; and an applicable quality profile and evidence location. Expected answers cannot be inferred from the page under test.

**Separate limitation:** Host-observed repository discovery remains incomplete, including blocked navigation coverage. That limitation is not audience evidence and was not treated as a pass.

This run reviewed **1 of 291 tracked Markdown pages in the repository**, not the whole documentation set. The approved review scope was limited to `doc/en/historical-notes.rst`; no other page was evaluated.
~~~~

## Step 8: evaluate-document-quality

~~~~text
# Documentation quality evaluation report

Historical pytest notes at the bound revision: focused, read-only assessment of `doc/en/historical-notes.rst`. Required evidence remains absent across the layered vector; no profile hard gate is established. No score or `quality-score.json` is available: task, concept, and endpoint API rubrics do not unambiguously cover this historical reference/migration page. The experimental profile is not release-gate eligible. Missing score is not a pass.

## Findings

- Major — EDIT-003: example `(3,3)` contradicts explanation `(3,0)`; not a runtime claim (`doc/en/historical-notes.rst:224-234`).
- Major — EDIT-004: historical future plans lack an as-of version (`doc/en/historical-notes.rst:112-115,186-189`).
- Moderate — A1: HTML root route uncertain, though contents and deprecations link target (`doc/en/index.rst:11-30`; `doc/en/contents.rst:91-101`; `doc/en/deprecations.rst:1449-1451`).
- Minor — EDIT-001: title omits pytest and opening lacks parent link; first sentence DOES name pytest, contrary to earlier review (`doc/en/historical-notes.rst:1-5`).
- Minor — EDIT-002: sentence-case headings conflict with bound title-case policy (`doc/en/historical-notes.rst:10-11,33-34`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 296 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 32 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved model, historical version/outcome criteria, admitted implementation source, rendered HTML/accessibility checks, human/agent attempts, and policy review unavailable.
- Limitation: Host coverage degradation: the sealed source-obligation ledger admitted no source, so the host recorded every approved target page unverified and spent no model turn on this step. Pages: doc/en/historical-notes.rst.
- Limitation: Repository discovery is incomplete; no exhaustive source coverage is established.
- Limitation: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: input-representations: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: defaults-and-overrides: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: mutable-state: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: destination-and-trust: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: error-status-retry: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: environment-prerequisite: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.
- Limitation: Fact inventory completeness is bounded-not-proven, not proof of full source-fact coverage.
- Limitation: This run reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set; the approved page is RST.
- Limitation: No approved product model, historical product version, outcome brief, or rendered delivery verification was provided.
- Limitation: No audience attempt ran; human and agent outcomes remain empty.
- Limitation: RST template conformance unmapped; no supported native documentation checks available.
- Limitation: Experimental profile is not release-gate eligible; no content-type rubric unambiguously covers this historical reference/migration page.
- Limitation: Earlier EDIT-001 first-sentence allegation conflicts with doc/en/historical-notes.rst:4-5; only title and parent-link portions remain.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Technical source comparison unverified. |
| Clarity | unavailable | Local mismatch at `doc/en/historical-notes.rst:229-234`; no documented whole-page diagnostic. |
| Consistency | unavailable | Local mismatch; no whole-page method. |
| Terminology | unavailable | No assessed target terminology corpus. |
| Tone of Voice | unavailable | No systematic method and inputs. |
| Inclusive Language | unavailable | No systematic method and inputs. |
| Scannability | unavailable | No rendered result or documented method. |
| Flesch Reading Ease | unavailable | No documented calculation and inputs. |
| Informality Index | unavailable | No documented calculation and inputs. |
| Liveliness Index | unavailable | No documented calculation and inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json` records 28 required dimensions and five constraints; no evidenced hard gates. Decision and confidence are host-derived.
- Rubric score: unavailable; `quality-score.json` unavailable.
- Human outcomes: no attempt ran; host-staged list empty.
- Agent outcomes: no attempt ran; host-staged list empty.
- Assurance-system measures: unavailable; no versioned population, window, numerator, and denominator for process ratios.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["doc/en/historical-notes.rst"],"repository_revision":"16f0764b5f4ff64b2516f805bc96307a1034a834","documentation_revision":"16f0764b5f4ff64b2516f805bc96307a1034a834"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:83e6268d19952585175d44431d631b92b19ee23a9848f664089862c9b13ea541","quality_score":null,"quality_report":"run:bd47ab96-1835-442a-95fa-1d9fa099af7a:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 296 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 32 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","Approved model, historical version/outcome criteria, admitted implementation source, rendered HTML/accessibility checks, human/agent attempts, and policy review unavailable.","Host coverage degradation: the sealed source-obligation ledger admitted no source, so the host recorded every approved target page unverified and spent no model turn on this step. Pages: doc/en/historical-notes.rst.","Repository discovery is incomplete; no exhaustive source coverage is established.","The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","input-representations: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","defaults-and-overrides: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","mutable-state: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","destination-and-trust: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","error-status-retry: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","environment-prerequisite: The frozen scope names a historical-notes page but does not identify its technical claims, historical version, or required reader outcomes; inspected current implementation cannot establish which behaviors are required without reading the prohibited candidate.","Fact inventory completeness is bounded-not-proven, not proof of full source-fact coverage.","This run reviewed 1 of 291 tracked Markdown pages in the repository, not the whole documentation set; the approved page is RST.","No approved product model, historical product version, outcome brief, or rendered delivery verification was provided.","No audience attempt ran; human and agent outcomes remain empty.","RST template conformance unmapped; no supported native documentation checks available.","Experimental profile is not release-gate eligible; no content-type rubric unambiguously covers this historical reference/migration page.","Earlier EDIT-001 first-sentence allegation conflicts with doc/en/historical-notes.rst:4-5; only title and parent-link portions remain."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```

~~~~
