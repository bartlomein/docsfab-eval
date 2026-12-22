# datadesigner-780: what each step wrote

## Step 1: audit-documentation

~~~~text
## Revision-bound documentation audit

**Scope:** documentation-set audit limited to the approved page, [`architecture/engine.md`](architecture/engine.md), at repository revision `7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2`. This run reviewed **1 of 167 tracked Markdown pages**, not the whole documentation set. The product-model revision, declared reader audience and outcomes, delivery-surface locator, audit evidence location, and change manifest were not supplied. No source-reader or command tool was granted.

**Decision: insufficient-evidence.** The page and selected dependencies were readable, but the missing evaluation context and incomplete host discovery prevent a documentation-set quality judgment. This source-only audit does not establish release readiness.

### Inventory and observations

| Item | Revision-bound locator | Observation |
|---|---|---|
| Approved page | `architecture/engine.md:1–89` | Covers subsystems, compilation, registries, generator hierarchy, resources, data flow, and design decisions. |
| Orientation and dependencies | `architecture/engine.md:71,83–89`; `architecture/overview.md:58–69`; `architecture/dataset-builders.md:120–126` | The page links to neighboring architecture topics, and the overview and dataset-builder pages link back. These are evidence dependencies, **not additional pages under review**. |
| Source locators | `architecture/engine.md:5`; `packages/data-designer-engine/src/data_designer/engine/compiler.py:19–24`; `packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17–42` | Identifiable starting points for later technical verification; the audit did not verify all consequential claims. |

**Material coverage question — moderate priority, medium confidence, affected page:** The page’s compilation pipeline (`architecture/engine.md:29–35`) and data flow (`:66–72`) do not clearly distinguish what compilation returns from where dependency ordering and runtime scheduling occur. The neighboring dataset-builder description places execution-graph construction and scheduling in the builder (`architecture/dataset-builders.md:15–37`), while the inspected compiler returns a config (`compiler.py:19–24`). This is a *conceptual-boundary and reader-orientation risk*, not an adjudicated technical error. **Acceptance condition:** an independent technical review establishes the stage boundaries, followed by a reader-oriented check that the page makes them distinguishable.

**Verification referral, not an audit defect:** The cross-reference describes dataset builders as “sync/async execution” (`architecture/engine.md:85`), whereas the neighboring overview calls the execution path async-only (`architecture/overview.md:54–56`). A technical verifier should resolve the intended distinction before either wording is judged incorrect.

### Coverage and limitations

| Lens / profile dimensions | Method and evidence available | State |
|---|---|---|
| Information architecture, findability, orientation-navigation, workflow-continuity | Target links and selected reciprocal architecture links; direct source inspection | **Partially assessed** for this page only |
| Conceptual-fidelity, purpose-rationale, scoped-sufficiency, boundary-clarity, contextualization | Target-to-neighbor comparison; direct text and source-locator evidence | **Partially assessed**; question above remains open |
| Factual-accuracy, functional-validity, currency-version-fidelity, consistency, grounding-authority, delivery-integrity | Source locators identified; no independent technical verification or delivered-surface check | **Not assessed** |
| Audience-fit, terminology, clarity, editorial-style, examples, visual-explanation, information-architecture beyond inspected links, presentation-coherence | No separate editorial provider or complete set inventory | **Not assessed** except the bounded navigation observation |
| Mental-model-transfer, task-effectiveness, efficiency-friction, prevention-recovery, interaction-responsiveness, calibrated-confidence | No declared reader task or independent human or clean-agent exercise | **Insufficient evidence** |
| Accessibility-and-inclusion; safety-security-privacy; legal-policy-support; human-agent-representation-parity; conditional localization readiness | No specialist assessment or applicable delivery context | **Not assessed** |

The applicable quality profile is `profile:docsfab-documentation-quality` v0.1 (experimental); the packaged writing baseline is `profile:nvidia-technical-documentation`. The sole provider here was this source-exposed audit context, **not** an independent editor, technical reviewer, or clean audience participant. Human and agent outcomes are both unobserved.

**Checks attempted:** read-only inspection of the approved page, selected linked pages, source locators, and governed profile. **Checks not run:** deterministic lint, link, syntax, rendering, and delivery checks; technical verification; editorial review; audience testing; and scored evaluation. No artifacts were written. Host discovery reports 82 gaps, and no bound change manifest was accessible through granted tools; neither absence establishes that uninspected material passed.
~~~~

## Step 2: derive-source-obligations

~~~~text
{
  "completeness": "bounded-not-proven",
  "digest": "1bd3c64146b4fa892b90e2d3380e35b5d298468d21cf583e712b2aabf2d06018",
  "dimensions": [
    {
      "dimension": "input-representations",
      "obligations": [
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-56"
          ],
          "statement": "Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.",
          "uncertainty": "Source inspected; compilation was not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-43"
          ],
          "statement": "Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.",
          "uncertainty": "Source inspected; compilation was not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142"
          ],
          "statement": "The base generator declares dict and DataFrame overloads for both generate and agenerate; its default async method passes a copy of supplied data to an overridden synchronous generate method in a thread.",
          "uncertainty": "These are base-class declarations and operations, not proof that every concrete generator accepts both representations; not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551"
          ],
          "statement": "build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.",
          "uncertainty": "Signatures and return path inspected; neither entry point was executed."
        }
      ],
      "reason": "The engine compiles column configs and accepts distinct build and preview inputs.",
      "sourceLocators": [],
      "status": "applicable"
    },
    {
      "dimension": "defaults-and-overrides",
      "obligations": [
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17-27"
          ],
          "statement": "DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.",
          "uncertainty": "Source inspected; effects of supplying a falsey custom registry were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/compiler.py:46-72"
          ],
          "statement": "If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.",
          "uncertainty": "Source inspected; insertion and resulting dataset were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316"
          ],
          "statement": "build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.",
          "uncertainty": "Source inspected; resume paths and stored configurations were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:318-328"
          ],
          "statement": "build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.",
          "uncertainty": "Source inspected; image generation and storage were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-163"
          ],
          "statement": "create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.",
          "uncertainty": "Source inspected; factory was not executed."
        }
      ],
      "reason": "Compilation, registry construction, and build paths select defaults and conditional overrides.",
      "sourceLocators": [],
      "status": "applicable"
    },
    {
      "dimension": "mutable-state",
      "obligations": [
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559"
          ],
          "statement": "DatasetBuilder compiles the supplied config during construction and resets its per-run shutdown, partial-group, record-count, error, and trace signals at the start of a run path.",
          "uncertainty": "Source inspected; builder reuse was not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:797-808",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:828-855"
          ],
          "statement": "During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.",
          "uncertainty": "Source inspected; durability or behavior after a crash was not observed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:54-127"
          ],
          "statement": "ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.",
          "uncertainty": "Source inspected; graph construction was not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:362-370",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:384-440"
          ],
          "statement": "When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.",
          "uncertainty": "Source inspected; interrupted processing and resume were not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-23",
            "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43"
          ],
          "statement": "compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.",
          "uncertainty": "Source inspected; repeated compilation of one config was not executed."
        }
      ],
      "reason": "Compilation mutates config, and builder, graph, and artifact state change across runs.",
      "sourceLocators": [],
      "status": "applicable"
    },
    {
      "dimension": "destination-and-trust",
      "obligations": [
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283",
            "packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106"
          ],
          "statement": "If column configs reference model aliases, build's readiness gate calls the model registry health-check path for those aliases before generation; this crosses the configured model-service boundary.",
          "uncertainty": "No model endpoint, transmitted payload, deployment authorization, or response was inspected; the model registry and its external service would need checking."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283",
            "packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125"
          ],
          "statement": "If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.",
          "uncertainty": "No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010",
            "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:94-108"
          ],
          "statement": "The builder writes builder_config.json under artifact_storage.base_dataset_path, while final dataset files are located under its final_dataset_path.",
          "uncertainty": "Write call and path properties inspected; filesystem writes were not executed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:561-592"
          ],
          "statement": "build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.",
          "uncertainty": "Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation."
        }
      ],
      "reason": "Builds write artifacts and configured workloads can contact external models and tools.",
      "sourceLocators": [],
      "status": "applicable"
    },
    {
      "dimension": "error-status-retry",
      "obligations": [
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:334-346"
          ],
          "statement": "ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.",
          "uncertainty": "Source inspected; these distinct resume conditions were not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:857-874"
          ],
          "statement": "After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.",
          "uncertainty": "Source inspected; no partial run was executed and this is the internal method's return, not build's returned path."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/compiler.py:75-88"
          ],
          "statement": "Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.",
          "uncertainty": "Source inspected; validator outcomes were not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:399-423",
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:96-125"
          ],
          "statement": "Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.",
          "uncertainty": "Source inspected; neither failure path was executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:475-513"
          ],
          "statement": "Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.",
          "uncertainty": "Source inspected; stored metadata and failure paths were not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-6",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/compiler.py:31-43"
          ],
          "statement": "Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.",
          "uncertainty": "Source inspected; collision path was not executed."
        }
      ],
      "reason": "Compilation, graph construction, readiness, and resume have explicit failure and completion branches.",
      "sourceLocators": [],
      "status": "applicable"
    },
    {
      "dimension": "environment-prerequisite",
      "obligations": [
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125"
          ],
          "statement": "For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.",
          "uncertainty": "No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106"
          ],
          "statement": "For referenced model aliases, proceeding past readiness depends on the configured model registry's health-check call completing; the async path waits up to 180 seconds and cancels its future on timeout.",
          "uncertainty": "No model deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43",
            "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-128"
          ],
          "statement": "If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.",
          "uncertainty": "No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010",
            "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:118-123"
          ],
          "statement": "To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.",
          "uncertainty": "Source inspected; path validation and filesystem permissions were not tested."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:130-141"
          ],
          "statement": "create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.",
          "uncertainty": "Source inspected; provider configuration, secret availability, and tool access were not verified."
        }
      ],
      "reason": "Artifact storage, seed inputs, and conditional external dependencies have source-triggered prerequisites.",
      "sourceLocators": [],
      "status": "applicable"
    }
  ],
  "identity": {
    "originalSourceAuthority": {
      "digest": "06389e3db8d86ca7b6d619be36474afac6a9110cf7a37151df3ff8c8c711fe1e",
      "kind": "docsfab-original-source-authority",
      "memberCount": 942,
      "membersSha256": "8636513401f54db91a4ee7f83f2fe9deafc74867ac2815f30af5a8ea58c66d0e",
      "repositoryRevision": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2",
      "schemaVersion": 1,
      "scope": "review-tracked-workspace",
      "scopeSha256": "722d7923db9c27aaf9bdbc06fbbbcd53c68a920735703bdd754918f5dd349b5f",
      "workspaceSnapshotSha256": "4044353b7fcbdcb9bc68dec7252dde6edd255ceb20e60b796d7d9f1e868c306f"
    },
    "repositoryRevision": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2",
    "scopeSha256": "722d7923db9c27aaf9bdbc06fbbbcd53c68a920735703bdd754918f5dd349b5f",
    "sourceEvidenceSha256": "67768a70a1d9c53b8b363f6e363ce38b20ec6fe9615a6995fdf4082d3b7af8e1",
    "sources": [
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py",
        "sha256": "0aa4508a4933ebcb11011973a62749b12fd0b35f58ceee2fd03f6856659cc9ee"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/compiler.py",
        "sha256": "e1001e0898c836d1f469f497ca076188a332ab62887da0ed84adc0a592e0ad0d"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py",
        "sha256": "6a4481eae21912b7a95e5c4e6ae221ade4da2300ca2530a0712e0699c80fd62c"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py",
        "sha256": "56785f9b8b51dca3b96a2ff8553292f8a1284bb5014621ef4c4ccc25986639ec"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py",
        "sha256": "49385f1da704f4e3287327ada92e2f97d7b56fdd459a8c25dc4da25fe377fc15"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/readiness.py",
        "sha256": "ca777fef091545c11db9ed19e7e0b71fc2bec6d1084f1a5766d3cc9c884cec42"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py",
        "sha256": "9b3f24b04e3da52d494550cdb9b612c53b348fef10eac774f05fdd6324c25921"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py",
        "sha256": "bcb4cc71e90561d370903329ccd2ad4a0e4bbe743ccd8dfb09b61fb927b1745e"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py",
        "sha256": "00cdee95ec1b404805d43e08a699c9d0f0f0561dcf19843788bb7ae67625b74a"
      }
    ],
    "workspaceSnapshotSha256": "4044353b7fcbdcb9bc68dec7252dde6edd255ceb20e60b796d7d9f1e868c306f"
  },
  "kind": "docsfab-source-obligation-ledger",
  "limitations": [
    "No command execution, artifact generation, external-service response, or deployed support policy was verified.",
    "Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage."
  ],
  "schemaVersion": 2
}
~~~~

## Step 3: lint-documentation

~~~~text
{"status":"unavailable","coverage":"Repository-required checks and selected repository-native documentation checks; commands may cover more than the requested pages. This is check execution evidence, not a quality approval.","snapshotSha256":"a5133716cb0c646310573b9ad9c657c604010f4b2d05fbe147ce76d7b1b1eba5","requiredChecks":[],"checks":[{"status":"unavailable","reason":"No supported native documentation checks were found. Supported entry points are documentation lint/check/link package scripts and documentation check Make targets."}],"templateConformance":{"schemaVersion":1,"kind":"docsfab-template-audit","mappingPolicy":{"id":"docsfab:template-audit-mapping","version":"2","digest":"9cf68be4a4edc6ef0db7ed86cb5a5ea0f838e9d874de344c3751ca77bc73557d"},"catalogDigest":"7b6b8c9bdaa1843294bb016da4a6e75a1d26fac3ca5a5b87861ab160cf7ac23b","scope":{"kind":"focused-set","enumeration":"complete","omittedEntries":0,"limitations":[]},"coverage":{"enumerated":1,"checked":0,"passed":0,"failed":0,"unmapped":1,"refused":0},"pages":[{"path":"architecture/engine.md","status":"unmapped","reason":"no-template-signal","candidates":[]}],"digest":"ad1c395d378452a21f44fe851d3e057039dd159d774695f68423923a722ea2f1"}}
~~~~

## Step 4: provisional-technical-verification

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142",
        "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-88",
        "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184"
      ],
      "path": "architecture/engine.md",
      "reason": "Reviewed 1 of 167 tracked Markdown pages, not the whole documentation set. Admitted sources support comparison of the compilation, builder, and base-generator claims, but none addresses the page's TaskRegistry singleton or plugin-entry-point claims; registry/base.py and the generator registry are needed. Discovery is incomplete.",
      "status": "unverified"
    }
  ],
  "factInventory": {
    "completeness": "bounded-not-proven",
    "dimensions": [
      {
        "dimension": "input-representations",
        "facts": [
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-1",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-56"
            ],
            "statement": "Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.",
            "uncertainty": "Source inspected; compilation was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-2",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-43"
            ],
            "statement": "Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.",
            "uncertainty": "Source inspected; compilation was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142"
            ],
            "statement": "The base ColumnGenerator declares dict and DataFrame overloads for both generate and agenerate; these declarations do not establish that every concrete generator accepts both representations.",
            "uncertainty": "base.py:111-134 was inspected; concrete generators were not verified or executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "conflicting",
            "id": "FACT-4",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142"
            ],
            "statement": "The base generate method runs an overridden agenerate synchronously; the default agenerate method instead passes a copy of its data to an overridden synchronous generate method in a thread. If neither method is overridden, the respective base method raises NotImplementedError.",
            "uncertainty": "base.py:117-142 was inspected; neither bridge was executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551"
            ],
            "statement": "build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.",
            "uncertainty": "Signatures and return path inspected; neither entry point was executed."
          }
        ],
        "reason": "The engine compiles column configs and accepts distinct build and preview inputs.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "defaults-and-overrides",
        "facts": [
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-10",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-163"
            ],
            "statement": "create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.",
            "uncertainty": "Source inspected; factory was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-6",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17-27"
            ],
            "statement": "DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.",
            "uncertainty": "Source inspected; effects of supplying a falsey custom registry were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-7",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:46-72"
            ],
            "statement": "If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.",
            "uncertainty": "Source inspected; insertion and resulting dataset were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-8",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316"
            ],
            "statement": "build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.",
            "uncertainty": "Source inspected; resume paths and stored configurations were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:318-328"
            ],
            "statement": "build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.",
            "uncertainty": "Source inspected; image generation and storage were not executed."
          }
        ],
        "reason": "Compilation, registry construction, and build paths select defaults and conditional overrides.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-11",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559"
            ],
            "statement": "DatasetBuilder compiles the supplied configuration during construction.",
            "uncertainty": "dataset_builder.py:152-184 was inspected; construction was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-12",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559"
            ],
            "statement": "At the start of build or build_preview, DatasetBuilder resets its per-run shutdown, partial-group, record-count, error, and trace signals.",
            "uncertainty": "dataset_builder.py:277-283,532-559 was inspected; builder reuse was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:797-808",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:828-855"
            ],
            "statement": "During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.",
            "uncertainty": "Source inspected; durability or behavior after a crash was not observed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-14",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:54-127"
            ],
            "statement": "ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.",
            "uncertainty": "Source inspected; graph construction was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:362-370",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:384-440"
            ],
            "statement": "When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.",
            "uncertainty": "Source inspected; interrupted processing and resume were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-16",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-23",
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43"
            ],
            "statement": "compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.",
            "uncertainty": "Source inspected; repeated compilation of one config was not executed."
          }
        ],
        "reason": "Compilation mutates config, and builder, graph, and artifact state change across runs.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-17",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283",
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106"
            ],
            "statement": "Before build generation, referenced model aliases trigger a model-registry health-check call; a model configured to skip its health check need not send a probe to its model service.",
            "uncertainty": "readiness.py:42-55,77-106 was inspected; endpoint, transmitted payload, authorization, and response require configured-registry and deployment evidence."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-18",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283",
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125"
            ],
            "statement": "If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.",
            "uncertainty": "No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010",
              "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:94-108"
            ],
            "statement": "The builder writes BuilderConfig JSON at artifact_storage.base_dataset_path / SDG_CONFIG_FILENAME; final dataset files reside under artifact_storage.final_dataset_path.",
            "uncertainty": "dataset_builder.py:1006-1010 and artifact_storage.py:94-108 were inspected; the constant's literal value and filesystem writes were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:561-592"
            ],
            "statement": "build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.",
            "uncertainty": "Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation."
          }
        ],
        "reason": "Builds write artifacts and configured workloads can contact external models and tools.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-21",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:334-346"
            ],
            "statement": "ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.",
            "uncertainty": "Source inspected; these distinct resume conditions were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-22",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:857-874"
            ],
            "statement": "After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.",
            "uncertainty": "Source inspected; no partial run was executed and this is the internal method's return, not build's returned path."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:75-88"
            ],
            "statement": "Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.",
            "uncertainty": "Source inspected; validator outcomes were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:399-423",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:96-125"
            ],
            "statement": "Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.",
            "uncertainty": "Source inspected; neither failure path was executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:475-513"
            ],
            "statement": "Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.",
            "uncertainty": "Source inspected; stored metadata and failure paths were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:31-43"
            ],
            "statement": "Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.",
            "uncertainty": "Source inspected; collision path was not executed."
          }
        ],
        "reason": "Compilation, graph construction, readiness, and resume have explicit failure and completion branches.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125"
            ],
            "statement": "For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.",
            "uncertainty": "No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-28",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106"
            ],
            "statement": "For referenced model aliases, readiness calls the configured model registry's health-check path, which may skip models configured with skip_health_check; for an async check that is run, the caller waits up to 180 seconds and cancels its future on timeout.",
            "uncertainty": "readiness.py:42-55,77-106 was inspected; deployment connectivity, authorization, and responses require configured-registry and service evidence."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43",
              "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-128"
            ],
            "statement": "If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.",
            "uncertainty": "No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-30",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010",
              "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:118-123"
            ],
            "statement": "To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.",
            "uncertainty": "Source inspected; path validation and filesystem permissions were not tested."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-31",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:130-141"
            ],
            "statement": "create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.",
            "uncertainty": "Source inspected; provider configuration, secret availability, and tool access were not verified."
          }
        ],
        "reason": "Artifact storage, seed inputs, and conditional external dependencies have source-triggered prerequisites.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "No command execution, artifact generation, external-service response, or deployed support policy was verified.",
      "Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:46-72",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-7 (conflicting): If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.\nQualification: Source inspected; insertion and resulting dataset were not executed.",
        "id": "TECH-001",
        "location": "architecture/engine.md:33",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-7 (conflicting): If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.\nQualification: Source inspected; insertion and resulting dataset were not executed.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-3 (omitted): The base ColumnGenerator declares dict and DataFrame overloads for both generate and agenerate; these declarations do not establish that every concrete generator accepts both representations.\nQualification: base.py:111-134 was inspected; concrete generators were not verified or executed.\n\nFact FACT-4 (conflicting): The base generate method runs an overridden agenerate synchronously; the default agenerate method instead passes a copy of its data to an overridden synchronous generate method in a thread. If neither method is overridden, the respective base method raises NotImplementedError.\nQualification: base.py:117-142 was inspected; neither bridge was executed.",
        "id": "TECH-002",
        "location": "architecture/engine.md:79",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): The base ColumnGenerator declares dict and DataFrame overloads for both generate and agenerate; these declarations do not establish that every concrete generator accepts both representations.\nQualification: base.py:111-134 was inspected; concrete generators were not verified or executed.\n\nCorrect the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-4 (conflicting): The base generate method runs an overridden agenerate synchronously; the default agenerate method instead passes a copy of its data to an overridden synchronous generate method in a thread. If neither method is overridden, the respective base method raises NotImplementedError.\nQualification: base.py:117-142 was inspected; neither bridge was executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-23; packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-43; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-56",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-1 (omitted): Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.\nQualification: Source inspected; compilation was not executed.\n\nFact FACT-2 (omitted): Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.\nQualification: Source inspected; compilation was not executed.\n\nFact FACT-16 (omitted): compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.\nQualification: Source inspected; repeated compilation of one config was not executed.",
        "id": "TECH-003",
        "location": "architecture/engine.md:69",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.\nQualification: Source inspected; compilation was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-2 (omitted): Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.\nQualification: Source inspected; compilation was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-16 (omitted): compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.\nQualification: Source inspected; repeated compilation of one config was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:318-328; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551; packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17-27; packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-163",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-5 (omitted): build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.\nQualification: Signatures and return path inspected; neither entry point was executed.\n\nFact FACT-10 (omitted): create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.\nQualification: Source inspected; factory was not executed.\n\nFact FACT-6 (omitted): DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.\nQualification: Source inspected; effects of supplying a falsey custom registry were not executed.\n\nFact FACT-8 (omitted): build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.\nQualification: Source inspected; resume paths and stored configurations were not executed.\n\nFact FACT-9 (omitted): build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.\nQualification: Source inspected; image generation and storage were not executed.",
        "id": "TECH-004",
        "location": "architecture/engine.md:68",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.\nQualification: Signatures and return path inspected; neither entry point was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.\nQualification: Source inspected; factory was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-6 (omitted): DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.\nQualification: Source inspected; effects of supplying a falsey custom registry were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-8 (omitted): build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.\nQualification: Source inspected; resume paths and stored configurations were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.\nQualification: Source inspected; image generation and storage were not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:362-370; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:384-440; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:797-808; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:828-855; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:54-127",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-12 (omitted): At the start of build or build_preview, DatasetBuilder resets its per-run shutdown, partial-group, record-count, error, and trace signals.\nQualification: dataset_builder.py:277-283,532-559 was inspected; builder reuse was not executed.\n\nFact FACT-13 (omitted): During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.\nQualification: Source inspected; durability or behavior after a crash was not observed.\n\nFact FACT-14 (omitted): ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.\nQualification: Source inspected; graph construction was not executed.\n\nFact FACT-15 (omitted): When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.\nQualification: Source inspected; interrupted processing and resume were not executed.",
        "id": "TECH-005",
        "location": "architecture/engine.md:71",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-12 (omitted): At the start of build or build_preview, DatasetBuilder resets its per-run shutdown, partial-group, record-count, error, and trace signals.\nQualification: dataset_builder.py:277-283,532-559 was inspected; builder reuse was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.\nQualification: Source inspected; durability or behavior after a crash was not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-14 (omitted): ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.\nQualification: Source inspected; graph construction was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.\nQualification: Source inspected; interrupted processing and resume were not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:561-592; packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125; packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106; packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:94-108",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-17 (omitted): Before build generation, referenced model aliases trigger a model-registry health-check call; a model configured to skip its health check need not send a probe to its model service.\nQualification: readiness.py:42-55,77-106 was inspected; endpoint, transmitted payload, authorization, and response require configured-registry and deployment evidence.\n\nFact FACT-18 (omitted): If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.\nQualification: No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking.\n\nFact FACT-19 (omitted): The builder writes BuilderConfig JSON at artifact_storage.base_dataset_path / SDG_CONFIG_FILENAME; final dataset files reside under artifact_storage.final_dataset_path.\nQualification: dataset_builder.py:1006-1010 and artifact_storage.py:94-108 were inspected; the constant's literal value and filesystem writes were not verified.\n\nFact FACT-20 (omitted): build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.\nQualification: Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation.",
        "id": "TECH-006",
        "location": "architecture/engine.md:64",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-17 (omitted): Before build generation, referenced model aliases trigger a model-registry health-check call; a model configured to skip its health check need not send a probe to its model service.\nQualification: readiness.py:42-55,77-106 was inspected; endpoint, transmitted payload, authorization, and response require configured-registry and deployment evidence.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-18 (omitted): If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.\nQualification: No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): The builder writes BuilderConfig JSON at artifact_storage.base_dataset_path / SDG_CONFIG_FILENAME; final dataset files reside under artifact_storage.final_dataset_path.\nQualification: dataset_builder.py:1006-1010 and artifact_storage.py:94-108 were inspected; the constant's literal value and filesystem writes were not verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.\nQualification: Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:31-43; packages/data-designer-engine/src/data_designer/engine/compiler.py:75-88; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:334-346; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:475-513; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:857-874; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:399-423; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:96-125",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-21 (omitted): ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.\nQualification: Source inspected; these distinct resume conditions were not executed.\n\nFact FACT-22 (omitted): After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.\nQualification: Source inspected; no partial run was executed and this is the internal method's return, not build's returned path.\n\nFact FACT-23 (omitted): Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.\nQualification: Source inspected; validator outcomes were not executed.\n\nFact FACT-24 (omitted): Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.\nQualification: Source inspected; neither failure path was executed.\n\nFact FACT-25 (omitted): Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.\nQualification: Source inspected; stored metadata and failure paths were not executed.\n\nFact FACT-26 (omitted): Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.\nQualification: Source inspected; collision path was not executed.",
        "id": "TECH-007",
        "location": "architecture/engine.md:34",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.\nQualification: Source inspected; these distinct resume conditions were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.\nQualification: Source inspected; no partial run was executed and this is the internal method's return, not build's returned path.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.\nQualification: Source inspected; validator outcomes were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.\nQualification: Source inspected; neither failure path was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.\nQualification: Source inspected; stored metadata and failure paths were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.\nQualification: Source inspected; collision path was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010; packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125; packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106; packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-128; packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:130-141; packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:118-123",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-27 (omitted): For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.\nQualification: No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence.\n\nFact FACT-28 (omitted): For referenced model aliases, readiness calls the configured model registry's health-check path, which may skip models configured with skip_health_check; for an async check that is run, the caller waits up to 180 seconds and cancels its future on timeout.\nQualification: readiness.py:42-55,77-106 was inspected; deployment connectivity, authorization, and responses require configured-registry and service evidence.\n\nFact FACT-29 (omitted): If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.\nQualification: No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source.\n\nFact FACT-30 (omitted): To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.\nQualification: Source inspected; path validation and filesystem permissions were not tested.\n\nFact FACT-31 (omitted): create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.\nQualification: Source inspected; provider configuration, secret availability, and tool access were not verified.",
        "id": "TECH-008",
        "location": "architecture/engine.md:64",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.\nQualification: No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): For referenced model aliases, readiness calls the configured model registry's health-check path, which may skip models configured with skip_health_check; for an async check that is run, the caller waits up to 180 seconds and cancels its future on timeout.\nQualification: readiness.py:42-55,77-106 was inspected; deployment connectivity, authorization, and responses require configured-registry and service evidence.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.\nQualification: No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-30 (omitted): To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.\nQualification: Source inspected; path validation and filesystem permissions were not tested.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-31 (omitted): create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.\nQualification: Source inspected; provider configuration, secret availability, and tool access were not verified.",
        "severity": "major"
      }
    ],
    "verdict": "human-review"
  }
}
~~~~

## Step 5: verify-technical-accuracy

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142",
        "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-88",
        "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184",
        "packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17-27"
      ],
      "path": "architecture/engine.md",
      "reason": "Reviewed 1 of 167 tracked Markdown pages, not the whole documentation set. The admitted sources permit comparison of compilation, builder, and generator claims, but none establishes the page's TaskRegistry singleton or generator plugin-entry-point claims; registry/base.py and the column-generator registry are needed. Repository discovery is incomplete.",
      "status": "unverified"
    }
  ],
  "factInventory": {
    "completeness": "bounded-not-proven",
    "dimensions": [
      {
        "dimension": "input-representations",
        "facts": [
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-1",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-56"
            ],
            "statement": "Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.",
            "uncertainty": "Source inspected; compilation was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-2",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-43"
            ],
            "statement": "Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.",
            "uncertainty": "Source inspected; compilation was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142"
            ],
            "statement": "The base ColumnGenerator declares dict and DataFrame overloads for generate and agenerate; these declarations do not establish that every concrete generator accepts both representations.",
            "uncertainty": "base.py:111-134 was inspected; concrete generators were not verified or executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-4",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142"
            ],
            "statement": "The base generate method runs an overridden agenerate synchronously and raises NotImplementedError when agenerate is not overridden.",
            "uncertainty": "base.py:117-126 was inspected; the bridge was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142"
            ],
            "statement": "The default agenerate method passes a copy of its data to an overridden synchronous generate method in a thread; it raises NotImplementedError when generate is not overridden.",
            "uncertainty": "base.py:128-142 was inspected; the bridge was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-6",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551"
            ],
            "statement": "build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.",
            "uncertainty": "Signatures and return path inspected; neither entry point was executed."
          }
        ],
        "reason": "The engine compiles column configs and accepts distinct build and preview inputs.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "defaults-and-overrides",
        "facts": [
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-10",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:318-328"
            ],
            "statement": "build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.",
            "uncertainty": "Source inspected; image generation and storage were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-11",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-163"
            ],
            "statement": "create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.",
            "uncertainty": "Source inspected; factory was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-7",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17-27"
            ],
            "statement": "DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.",
            "uncertainty": "Source inspected; effects of supplying a falsey custom registry were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-8",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:46-72"
            ],
            "statement": "If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.",
            "uncertainty": "Source inspected; insertion and resulting dataset were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316"
            ],
            "statement": "build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.",
            "uncertainty": "Source inspected; resume paths and stored configurations were not executed."
          }
        ],
        "reason": "Compilation, registry construction, and build paths select defaults and conditional overrides.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-12",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559"
            ],
            "statement": "DatasetBuilder compiles the supplied configuration during construction.",
            "uncertainty": "dataset_builder.py:152-184 was inspected; construction was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559"
            ],
            "statement": "At the start of build or build_preview, DatasetBuilder resets its per-run shutdown, partial-group, record-count, error, and trace signals.",
            "uncertainty": "dataset_builder.py:277-283,532-559 was inspected; builder reuse was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-14",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:797-808",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:828-855"
            ],
            "statement": "During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.",
            "uncertainty": "Source inspected; durability or behavior after a crash was not observed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:54-127"
            ],
            "statement": "ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.",
            "uncertainty": "Source inspected; graph construction was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-16",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:362-370",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:384-440"
            ],
            "statement": "When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.",
            "uncertainty": "Source inspected; interrupted processing and resume were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-17",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-23",
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43"
            ],
            "statement": "compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.",
            "uncertainty": "Source inspected; repeated compilation of one config was not executed."
          }
        ],
        "reason": "Compilation mutates config, and builder, graph, and artifact state change across runs.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-18",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283",
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106"
            ],
            "statement": "Before build generation, referenced model aliases trigger a model-registry health-check call; a model configured to skip its health check need not send a probe to its model service.",
            "uncertainty": "readiness.py:42-55,77-106 was inspected; endpoint, transmitted payload, authorization, and response require configured-registry and deployment evidence."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283",
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125"
            ],
            "statement": "If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.",
            "uncertainty": "No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010",
              "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:94-108"
            ],
            "statement": "The builder writes BuilderConfig JSON at artifact_storage.base_dataset_path / SDG_CONFIG_FILENAME; final dataset files reside under artifact_storage.final_dataset_path.",
            "uncertainty": "dataset_builder.py:1006-1010 and artifact_storage.py:94-108 were inspected; the constant's literal value and filesystem writes were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-21",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:561-592"
            ],
            "statement": "build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.",
            "uncertainty": "Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation."
          }
        ],
        "reason": "Builds write artifacts and configured workloads can contact external models and tools.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-22",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:334-346"
            ],
            "statement": "ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.",
            "uncertainty": "Source inspected; these distinct resume conditions were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:857-874"
            ],
            "statement": "After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.",
            "uncertainty": "Source inspected; no partial run was executed and this is the internal method's return, not build's returned path."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:75-88"
            ],
            "statement": "Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.",
            "uncertainty": "Source inspected; validator outcomes were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:399-423",
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:96-125"
            ],
            "statement": "Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.",
            "uncertainty": "Source inspected; neither failure path was executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:475-513"
            ],
            "statement": "Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.",
            "uncertainty": "Source inspected; stored metadata and failure paths were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:31-43"
            ],
            "statement": "Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.",
            "uncertainty": "Source inspected; collision path was not executed."
          }
        ],
        "reason": "Compilation, graph construction, readiness, and resume have explicit failure and completion branches.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-28",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125"
            ],
            "statement": "For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.",
            "uncertainty": "No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106"
            ],
            "statement": "For referenced model aliases, readiness calls the configured model registry's health-check path, which may skip models configured with skip_health_check; for an async check that is run, the caller waits up to 180 seconds and cancels its future on timeout.",
            "uncertainty": "readiness.py:42-55,77-106 was inspected; deployment connectivity, authorization, and responses require configured-registry and service evidence."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-30",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43",
              "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-128"
            ],
            "statement": "If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.",
            "uncertainty": "No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-31",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010",
              "packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:118-123"
            ],
            "statement": "To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.",
            "uncertainty": "Source inspected; path validation and filesystem permissions were not tested."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-32",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:130-141"
            ],
            "statement": "create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.",
            "uncertainty": "Source inspected; provider configuration, secret availability, and tool access were not verified."
          }
        ],
        "reason": "Artifact storage, seed inputs, and conditional external dependencies have source-triggered prerequisites.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "No command execution, artifact generation, external-service response, or deployed support policy was verified.",
      "Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:46-72",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-8 (conflicting): If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.\nQualification: Source inspected; insertion and resulting dataset were not executed.",
        "id": "TECH-001",
        "location": "architecture/engine.md:33",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-8 (conflicting): If compiled config has neither a sampler column nor a seed-dataset column, compilation inserts a UUID sampler named _internal_row_id at position zero with drop=True.\nQualification: Source inspected; insertion and resulting dataset were not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/column_generators/generators/base.py:111-142",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-3 (omitted): The base ColumnGenerator declares dict and DataFrame overloads for generate and agenerate; these declarations do not establish that every concrete generator accepts both representations.\nQualification: base.py:111-134 was inspected; concrete generators were not verified or executed.\n\nFact FACT-5 (omitted): The default agenerate method passes a copy of its data to an overridden synchronous generate method in a thread; it raises NotImplementedError when generate is not overridden.\nQualification: base.py:128-142 was inspected; the bridge was not executed.",
        "id": "TECH-002",
        "location": "architecture/engine.md:79",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): The base ColumnGenerator declares dict and DataFrame overloads for generate and agenerate; these declarations do not establish that every concrete generator accepts both representations.\nQualification: base.py:111-134 was inspected; concrete generators were not verified or executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): The default agenerate method passes a copy of its data to an overridden synchronous generate method in a thread; it raises NotImplementedError when generate is not overridden.\nQualification: base.py:128-142 was inspected; the bridge was not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:19-23; packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-43; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/config_compiler.py:18-56",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-1 (omitted): Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.\nQualification: Source inspected; compilation was not executed.\n\nFact FACT-2 (omitted): Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.\nQualification: Source inspected; compilation was not executed.\n\nFact FACT-17 (omitted): compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.\nQualification: Source inspected; repeated compilation of one config was not executed.",
        "id": "TECH-003",
        "location": "architecture/engine.md:69",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Compilation groups sampler columns into one SamplerMultiColumnConfig and appends other generated column configs after the grouped seed and sampler configs.\nQualification: Source inspected; compilation was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-2 (omitted): Compilation groups seed column configs into one SeedDatasetMultiColumnConfig using the seed source, sampling strategy, and selection strategy; seed columns without a seed configuration raise ConfigCompilationError.\nQualification: Source inspected; compilation was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-17 (omitted): compile_data_designer_config adds seed column configs to the supplied config.columns and returns that config, unless there is no seed reader or a collision raises first.\nQualification: Source inspected; repeated compilation of one config was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:243-250; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:318-328; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551; packages/data-designer-engine/src/data_designer/engine/registry/data_designer_registry.py:17-27; packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-163",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-6 (omitted): build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.\nQualification: Signatures and return path inspected; neither entry point was executed.\n\nFact FACT-10 (omitted): build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.\nQualification: Source inspected; image generation and storage were not executed.\n\nFact FACT-11 (omitted): create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.\nQualification: Source inspected; factory was not executed.\n\nFact FACT-7 (omitted): DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.\nQualification: Source inspected; effects of supplying a falsey custom registry were not executed.\n\nFact FACT-9 (omitted): build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.\nQualification: Source inspected; resume paths and stored configurations were not executed.",
        "id": "TECH-004",
        "location": "architecture/engine.md:68",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-6 (omitted): build accepts a requested record count, optional batch-completion callback, multimedia-storage choice, and resume mode, whereas build_preview accepts a requested record count and returns a DataFrame.\nQualification: Signatures and return path inspected; neither entry point was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): build defaults to saving multimedia to disk; with image columns, passing save_multimedia_to_disk=False instead selects DATAFRAME media-storage mode.\nQualification: Source inspected; image generation and storage were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-11 (omitted): create_resource_provider defaults an absent client concurrency mode to ASYNC and an absent or falsey run_config to a new RunConfig.\nQualification: Source inspected; factory was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-7 (omitted): DataDesignerRegistry uses supplied generator, profiler, and processor registries when truthy and otherwise creates their respective default registries.\nQualification: Source inspected; effects of supplying a falsey custom registry were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): build defaults to ResumeMode.NEVER; IF_POSSIBLE changes to ALWAYS for a compatible stored config and to NEVER otherwise.\nQualification: Source inspected; resume paths and stored configurations were not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:152-184; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:362-370; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:384-440; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:553-559; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:797-808; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:828-855; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:54-127",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-13 (omitted): At the start of build or build_preview, DatasetBuilder resets its per-run shutdown, partial-group, record-count, error, and trace signals.\nQualification: dataset_builder.py:277-283,532-559 was inspected; builder reuse was not executed.\n\nFact FACT-14 (omitted): During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.\nQualification: Source inspected; durability or behavior after a crash was not observed.\n\nFact FACT-15 (omitted): ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.\nQualification: Source inspected; graph construction was not executed.\n\nFact FACT-16 (omitted): When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.\nQualification: Source inspected; interrupted processing and resume were not executed.",
        "id": "TECH-005",
        "location": "architecture/engine.md:71",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): At the start of build or build_preview, DatasetBuilder resets its per-run shutdown, partial-group, record-count, error, and trace signals.\nQualification: dataset_builder.py:277-283,532-559 was inspected; builder reuse was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-14 (omitted): During an async build, row-group finalization checkpoints the group and writes incremental metadata; after scheduler completion the builder writes final metadata.\nQualification: Source inspected; durability or behavior after a crash was not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): ExecutionGraph.create records columns and side-effect producers before adding required-column and skip-condition dependency edges, then checks topological order.\nQualification: Source inspected; graph construction was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-16 (omitted): When after-generation processors exist, build records post_generation_state as started before running them and complete afterward; a subsequent ALWAYS resume rejects stored started state.\nQualification: Source inspected; interrupted processing and resume were not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:277-283; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:532-551; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:561-592; packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125; packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106; packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:94-108",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-18 (omitted): Before build generation, referenced model aliases trigger a model-registry health-check call; a model configured to skip its health check need not send a probe to its model service.\nQualification: readiness.py:42-55,77-106 was inspected; endpoint, transmitted payload, authorization, and response require configured-registry and deployment evidence.\n\nFact FACT-19 (omitted): If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.\nQualification: No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking.\n\nFact FACT-20 (omitted): The builder writes BuilderConfig JSON at artifact_storage.base_dataset_path / SDG_CONFIG_FILENAME; final dataset files reside under artifact_storage.final_dataset_path.\nQualification: dataset_builder.py:1006-1010 and artifact_storage.py:94-108 were inspected; the constant's literal value and filesystem writes were not verified.\n\nFact FACT-21 (omitted): build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.\nQualification: Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation.",
        "id": "TECH-006",
        "location": "architecture/engine.md:64",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-18 (omitted): Before build generation, referenced model aliases trigger a model-registry health-check call; a model configured to skip its health check need not send a probe to its model service.\nQualification: readiness.py:42-55,77-106 was inspected; endpoint, transmitted payload, authorization, and response require configured-registry and deployment evidence.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): If model-generated columns reference tool aliases, build's readiness gate calls MCPRegistry.run_health_check for those aliases before generation; this crosses the configured tool-service boundary.\nQualification: No MCP server, authorization, transmitted payload, or response was inspected; the configured registry and external service would need checking.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): The builder writes BuilderConfig JSON at artifact_storage.base_dataset_path / SDG_CONFIG_FILENAME; final dataset files reside under artifact_storage.final_dataset_path.\nQualification: dataset_builder.py:1006-1010 and artifact_storage.py:94-108 were inspected; the constant's literal value and filesystem writes were not verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): build_preview returns a DataFrame assembled from its in-memory row-group buffer rather than taking the build path that checkpoints row groups.\nQualification: Source inspected; preview was not executed and external model or tool calls remain possible during readiness and generation.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:31-43; packages/data-designer-engine/src/data_designer/engine/compiler.py:75-88; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:294-316; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:334-346; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:475-513; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:857-874; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:399-423; packages/data-designer-engine/src/data_designer/engine/dataset_builders/utils/execution_graph.py:96-125",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-22 (omitted): ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.\nQualification: Source inspected; these distinct resume conditions were not executed.\n\nFact FACT-23 (omitted): After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.\nQualification: Source inspected; no partial run was executed and this is the internal method's return, not build's returned path.\n\nFact FACT-24 (omitted): Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.\nQualification: Source inspected; validator outcomes were not executed.\n\nFact FACT-25 (omitted): Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.\nQualification: Source inspected; neither failure path was executed.\n\nFact FACT-26 (omitted): Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.\nQualification: Source inspected; stored metadata and failure paths were not executed.\n\nFact FACT-27 (omitted): Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.\nQualification: Source inspected; collision path was not executed.",
        "id": "TECH-007",
        "location": "architecture/engine.md:34",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): ALWAYS raises on an incompatible stored config, whereas IF_POSSIBLE starts fresh on incompatibility; if ALWAYS has no metadata checkpoint after setup, build discards partial results and starts fresh.\nQualification: Source inspected; these distinct resume conditions were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): After async generation, the builder warns when actual records are fewer than requested but returns True from _build_async, distinguishing early shutdown from other possible dropped-row incompleteness in its warning.\nQualification: Source inspected; no partial run was executed and this is the internal method's return, not build's returned path.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): Compilation raises InvalidConfigError when configuration validation returns at least one ERROR-level violation.\nQualification: Source inspected; validator outcomes were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): Graph construction rejects references to unknown required or skip-condition producers and rejects cyclic dependencies during topological sorting.\nQualification: Source inspected; neither failure path was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): Resume rejects a requested record count below records already on disk, a requested count below the stored target, or a buffer size differing from the stored one.\nQualification: Source inspected; stored metadata and failure paths were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): Seed column names colliding with existing configured column names raise InvalidConfigError before seed columns are appended.\nQualification: Source inspected; collision path was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/compiler.py:26-43; packages/data-designer-engine/src/data_designer/engine/dataset_builders/dataset_builder.py:1006-1010; packages/data-designer-engine/src/data_designer/engine/readiness.py:109-125; packages/data-designer-engine/src/data_designer/engine/readiness.py:77-106; packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:123-128; packages/data-designer-engine/src/data_designer/engine/resources/resource_provider.py:130-141; packages/data-designer-engine/src/data_designer/engine/storage/artifact_storage.py:118-123",
          "source_id": "7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"
        },
        "finding": "Fact FACT-28 (omitted): For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.\nQualification: No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence.\n\nFact FACT-29 (omitted): For referenced model aliases, readiness calls the configured model registry's health-check path, which may skip models configured with skip_health_check; for an async check that is run, the caller waits up to 180 seconds and cancels its future on timeout.\nQualification: readiness.py:42-55,77-106 was inspected; deployment connectivity, authorization, and responses require configured-registry and service evidence.\n\nFact FACT-30 (omitted): If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.\nQualification: No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source.\n\nFact FACT-31 (omitted): To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.\nQualification: Source inspected; path validation and filesystem permissions were not tested.\n\nFact FACT-32 (omitted): create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.\nQualification: Source inspected; provider configuration, secret availability, and tool access were not verified.",
        "id": "TECH-008",
        "location": "architecture/engine.md:64",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): For referenced MCP tool aliases, readiness requires a configured MCPRegistry and calls its tool health check; absent registry raises DatasetGenerationError.\nQualification: No MCP deployment, credentials, successful response, or supported configuration was established; external connectivity and authorization require deployment evidence.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): For referenced model aliases, readiness calls the configured model registry's health-check path, which may skip models configured with skip_health_check; for an async check that is run, the caller waits up to 180 seconds and cancels its future on timeout.\nQualification: readiness.py:42-55,77-106 was inspected; deployment connectivity, authorization, and responses require configured-registry and service evidence.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-30 (omitted): If a seed dataset source is supplied, resource-provider creation obtains a reader through the seed-reader registry, and compilation uses that reader to obtain seed column names.\nQualification: No seed source, reader implementation, credentials, or dataset was inspected; availability and access require evidence for the configured source.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-31 (omitted): To write build artifacts, the configured artifact_path must already exist as a directory; ArtifactStorage validation rejects other paths.\nQualification: Source inspected; path validation and filesystem permissions were not tested.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-32 (omitted): create_resource_provider constructs an MCP registry only when tool_configs is truthy, using the supplied tool configs, secret resolver, and resolved provider registry.\nQualification: Source inspected; provider configuration, secret availability, and tool access were not verified.",
        "severity": "major"
      }
    ],
    "verdict": "human-review"
  }
}
~~~~

## Step 6: review-documentation

~~~~text
{
  "issues": [
    {
      "category": "style_compliance",
      "evidence": {
        "locator": ".docsfab-governed-assets/skills/review-documentation/SKILL.md:84",
        "source_id": "review-documentation/SKILL.md"
      },
      "finding": "The title and opening sentence do not name DataDesigner, and the opening paragraph does not end with the required link to the parent architecture page. A reader arriving directly at this page lacks that immediate product and navigation context. This focused review covered 1 of 167 tracked Markdown pages, not the whole documentation set.",
      "id": "ED-001",
      "location": "architecture/engine.md:1",
      "required_change": "Include DataDesigner in the title and first sentence, and end the first paragraph with the prescribed 'For more information, refer to' link to architecture/overview.md.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": ".docsfab-governed-assets/quality/profiles/nvidia-technical-documentation/style-guide.md:19",
        "source_id": "profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68"
      },
      "finding": "The page uses MCP before defining it and later uses LLM without spelling it out. Readers who do not know those abbreviations must leave the page to understand parts of the subsystem and design-decision descriptions. The bound product style profile explicitly requires LLM and uncommon abbreviations to be spelled out on first use.",
      "id": "ED-002",
      "location": "architecture/engine.md:3",
      "required_change": "Spell out Model Context Protocol and large language model at their first prose uses; check other uncommon prose abbreviations on the page for the same first-use requirement.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": ".docsfab-governed-assets/quality/profiles/nvidia-technical-documentation/style-guide.md:37",
        "source_id": "profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68"
      },
      "finding": "The generator hierarchy appears in an untagged code block without an introductory sentence explaining what the tree represents. Readers must infer how to interpret the relationships before reaching the explanation below it.",
      "id": "ED-003",
      "location": "architecture/engine.md:50",
      "required_change": "Introduce the hierarchy with a complete sentence and tag its text diagram as `text`.",
      "severity": "minor"
    }
  ],
  "verdict": "needs-revision"
}
~~~~

## Step 7: test-audience-understanding

~~~~text
**Result: insufficient-evidence.** This run reviewed 1 of 167 tracked Markdown pages in the repository—`architecture/engine.md`—not the whole documentation set. The audience-understanding prerequisite check stopped before any participant attempt; it is not audience evidence or a quality pass.

The supplied context identifies a candidate path and repository revision, but does not establish an immutable documentation target and delivery surface. It also lacks an authoritative versioned reference model and approved evidence revision; a frozen, versioned scenario corpus with usable oracles; a declared audience profile and representative independent participant; evaluator independence; and consent or clean-agent configuration, retention boundary, and run authority. No candidate-revision mismatch or invalid supplied evidence was established.

No new participant attempt ran. Repository discovery remains incomplete, so scope beyond the approved page is unverified.
~~~~

## Step 8: evaluate-document-quality

~~~~text
# Documentation quality evaluation report

The focused review covers 1 of 167 tracked Markdown pages in the repository, not the whole documentation set. The source-only conceptual guide receives a provisional 46/100 (Red) under `concept-guide-v0.1`; missing boundaries and the compiler/builder conflation support failure. The experimental profile is not release-gate eligible. The score does not resolve missing reader or delivery evidence.

## Findings

- Major — TECH-001 / FACT-8: UUID insertion is conditional, contrary to the unqualified page statement (`architecture/engine.md:33`; `compiler.py:46-72`).
- Major — TECH-003 / FACT-1, FACT-2, FACT-17: distinguish returned config, grouped columns, graph construction, and scheduling (`architecture/engine.md:29-35,68-71`; `compiler.py:19-43`; `config_compiler.py:18-56`).
- Major — TECH-006 / FACT-18–FACT-21: qualify external readiness calls, saved artifacts, and in-memory preview (`architecture/engine.md:62-72`; `readiness.py:77-125`; `dataset_builder.py:532-592,1006-1010`).
- Major — TECH-007 / FACT-22–FACT-27: missing distinctions for validation, graph, incomplete output, and resume (`architecture/engine.md:33-35,66-72`; `compiler.py:31-88`; `dataset_builder.py:294-346,475-513,857-874`).
- Major — TECH-008 / FACT-28–FACT-32: conditional MCP, model, seed, and storage prerequisites are omitted (`architecture/engine.md:62-72`; `readiness.py:77-125`; `artifact_storage.py:118-123`).
- Minor — TECH-002 / FACT-3, FACT-5; TECH-004 / FACT-6, FACT-7, FACT-9–FACT-11; TECH-005 / FACT-13–FACT-16: bridge representations, entry points/defaults, and mutable builder state need qualification (`base.py:111-142`; `dataset_builder.py:152-855`).
- Minor — ED-001 opening context, ED-002 first-use abbreviations, ED-003 generator-tree introduction (`architecture/engine.md:1-5,16,48-60,78`; `profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 50 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Authoritative product reference model, approved evidence revision, declared reader/environment/outcomes, and delivered surface are unavailable.
- Evidence gap: No deterministic rendered-delivery or native documentation check; template audit is unmapped.
- Evidence gap: No human or agent participant attempt or audience task oracle; no cross-layer specialist review.
- Limitation: No command execution, artifact generation, external-service response, or deployed support policy was verified.
- Limitation: Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage.
- Limitation: The six-dimension technical fact inventory is bounded-not-proven; no independent exhaustive source comparison was conducted.
- Limitation: This run reviewed 1 of 167 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Product reference model, approved evidence revision, product version, declared audience/outcomes/environment and rendered delivery surface were not supplied; target metadata marked unavailable or inferred, not authoritative.
- Limitation: No native documentation checks were available; template audit marked architecture/engine.md unmapped, not passed.
- Limitation: No human or agent audience attempt ran; prerequisite check stopped before participation.
- Limitation: No accessibility, localization, security/privacy, legal/support or human-agent representation assessment was supplied.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | No documented whole-page diagnostic method; bounded technical findings in evaluation. |
| Clarity | unavailable | No calibrated diagnostic method; ED-003 is a local finding. |
| Consistency | unavailable | No complete cross-page method; sync/async comparison unresolved. |
| Terminology | unavailable | No whole-page diagnostic method; ED-002 is a local finding. |
| Tone of Voice | unavailable | No documented method and input set. |
| Inclusive Language | unavailable | No documented method and input set. |
| Scannability | unavailable | No documented method and input set. |
| Flesch Reading Ease | unavailable | No documented calculation or input set. |
| Informality Index | unavailable | No documented calculation or input set. |
| Liveliness Index | unavailable | No documented calculation or input set. |

## Separate evidence views

- Layered vector and cross-layer constraints: Evaluation object above; trustworthy information has an evidenced material-omission gate, and remaining unassessed dimensions and constraints remain visible separately.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; no process-measures record supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/engine.md"],"repository_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2","documentation_revision":"7e3cc1829fc04e6b0b2a6d82d0f28109f9c2eea2"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["material-omission"]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":8,"completeness":8,"source_grounding":8,"style_compliance":2,"task_success":2,"technical_accuracy":18},"total":46,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":1,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:7dd18dbf5be859ea663a7558c0eef9a86798b8a225e73f1c858b6bb6599b93e2","quality_score":"record:sha256:bafab687597cf953510a273d985855da1117b745a99a6034ec394912b6e11652","quality_report":"run:d7b9ee78-941f-4f1c-a402-e8fe6e113cdd:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 82 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 50 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Authoritative product reference model, approved evidence revision, declared reader/environment/outcomes, and delivered surface are unavailable.","No deterministic rendered-delivery or native documentation check; template audit is unmapped.","No human or agent participant attempt or audience task oracle; no cross-layer specialist review.","No command execution, artifact generation, external-service response, or deployed support policy was verified.","Repository discovery was reported incomplete; this bounded inventory does not establish exhaustive source coverage.","The six-dimension technical fact inventory is bounded-not-proven; no independent exhaustive source comparison was conducted.","This run reviewed 1 of 167 tracked Markdown pages in the repository, not the whole documentation set.","Product reference model, approved evidence revision, product version, declared audience/outcomes/environment and rendered delivery surface were not supplied; target metadata marked unavailable or inferred, not authoritative.","No native documentation checks were available; template audit marked architecture/engine.md unmapped, not passed.","No human or agent audience attempt ran; prerequisite check stopped before participation.","No accessibility, localization, security/privacy, legal/support or human-agent representation assessment was supplied."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```

~~~~
