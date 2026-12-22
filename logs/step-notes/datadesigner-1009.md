# datadesigner-1009: what each step wrote

## Step 1: audit-documentation

~~~~text
## Revision-Bound Documentation Audit

**Scope:** Documentation-set audit of the single approved page, `architecture/models.md`, at repository revision `fb18489fcab47259b055b83a29e8ac8081fbb992`. This run reviewed **1 of 184 tracked Markdown pages**, not the whole documentation set. The inspected dependencies were the page’s architecture cross-references and the model-client factory code needed to identify a material evidence risk; no other page is a review target.

**Assessment: insufficient-evidence.** The page and its local architecture links provide a useful inventory, but the required audience, reader outcomes, approved product-model revision, and delivery-surface evaluation context were not supplied. The experimental quality profile is not release-gate eligible. This source-only audit makes no release-readiness judgment.

### Inventory and evidence

- `architecture/models.md:1–85` covers subsystem layers, clients, request admission, facade, registry, usage, data flow, design decisions, and four outgoing architecture references.
- Inbound references to the page were observed in `architecture/overview.md:62`, `architecture/engine.md:86`, `architecture/mcp.md:66`, `architecture/dataset-builders.md:126`, and `architecture/cli.md:149`. This establishes local orientation, **not** site-wide findability or rendered-link integrity.
- The page identifies `packages/data-designer-engine/src/data_designer/engine/models/` as its source location. The relevant factory and executor files were inspected selectively, not subjected to a full technical verification.

### Material risk for independent verification

**Retry-layer explanation — high priority, grounded source signal; technical conclusion pending.** `architecture/models.md:16,33,68,74–75` presents transport retries as part of the ordinary request path and distinguishes sync from async transport handling of 429s. In `packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:76,111–117`, supplying request admission disables transport retry configuration and passes the retry configuration to `ModelRequestExecutor`; the executor has its own retry logic at `model_request_executor.py:218–228`. This may give readers the wrong model of where retries occur in the admission-enabled path. **Acceptance condition:** an independent technical reviewer establishes the applicable runtime paths and confirms that the page distinguishes transport and executor retries accurately. This is a verification need, not a completed technical-review verdict.

### Coverage and limitations

| Quality coverage | Method and evidence in this run | State |
|---|---|---|
| Trustworthy information: accuracy, validity, sufficiency, currency, consistency, boundaries, grounding, delivery | Target inventory and selective source inspection; no full claim check, execution, or rendered delivery check | **Not-assessed** as a complete dimension set; retry risk identified |
| Transferable understanding: audience fit, conceptual fidelity, rationale, terminology, clarity, style, examples, architecture, visuals, mental-model transfer | Page structure and adjacent architecture references inspected; no declared audience, product-model oracle, independent editor, or reader exercise | **Insufficient-evidence** for audience/model outcomes; remaining dimensions **not-assessed** |
| Effective experience: findability, navigation, task support, recovery, continuity, presentation, confidence | Local inbound/outbound references inspected; no delivery surface or human/agent task attempts | **Not-assessed** beyond local orientation |
| Constraints: accessibility and inclusion; safety, security, and privacy; legal, policy, and support; human/agent parity; conditional localization | No qualified constraint review or outcome evidence supplied | **Not-assessed**; localization applicability unknown |

Provider context was this source-exposed audit only; authorship and prior exposure of any later independent reviewers are unknown. No human or agent outcome was observed. No deterministic lint, link, syntax, rendering, or formatting check was run, and no host check receipt was supplied. Source-reader tools for a bound change manifest were not granted, so PR comparison scope is unverified. Host discovery reports 137 gaps; neither the local inventory nor the search projection establishes exhaustive coverage. No files or evidence artifacts were changed.

**Next verification priorities:** resolve the retry-path risk independently, then assess the approved page against a declared audience and outcomes, approved product model, and delivered surface.
~~~~

## Step 2: derive-source-obligations

~~~~text
{
  "completeness": "bounded-not-proven",
  "digest": "ceb317ffec09fb52a288ef32b40cf80f6f6da7bdd73f5ec11c4999c20e4d3475",
  "dimensions": [
    {
      "dimension": "input-representations",
      "obligations": [
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-1",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259",
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854"
          ],
          "statement": "A completion call converts each ChatMessage to a dictionary and builds a chat request from the resulting messages and recognized request fields; other kwargs are dropped with a warning on their first observed name-set.",
          "uncertainty": "No completion request or logging path was executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:875-910"
          ],
          "statement": "Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.",
          "uncertainty": "Model-name classification and either request path were not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-3",
          "sourceLocators": [
            "packages/data-designer-config/src/data_designer/config/models.py:633-678"
          ],
          "statement": "ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.",
          "uncertainty": "Conversion was inspected in source, not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-627",
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:856-873"
          ],
          "statement": "Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.",
          "uncertainty": "No provider response was observed."
        }
      ],
      "reason": "Model configuration and facade operations accept distinct generation types and request inputs.",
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
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209"
          ],
          "statement": "Call kwargs override model inference kwargs, while extra_body merges by key in model-config, call, then provider order, with later values replacing earlier values.",
          "uncertainty": "The merge was inspected, not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-2",
          "sourceLocators": [
            "packages/data-designer-config/src/data_designer/config/models.py:424-451",
            "packages/data-designer-config/src/data_designer/config/models.py:639-656"
          ],
          "statement": "ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.",
          "uncertainty": "Configuration validation was not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-86"
          ],
          "statement": "The client factory uses a 60-second timeout when inference timeout is unset.",
          "uncertainty": "No client was constructed or timed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/types.py:160-183"
          ],
          "statement": "TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.",
          "uncertainty": "The transport preparation path was not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:210-226"
          ],
          "statement": "When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.",
          "uncertainty": "Telemetry configuration and resulting outbound headers were not observed."
        }
      ],
      "reason": "Inference configuration, request consolidation, transport preparation, and the factory define defaults and precedence.",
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
            "packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379",
            "packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114"
          ],
          "statement": "A registered model facade is created on its first get_model call and cached under its alias; registration updates the configuration mapping.",
          "uncertainty": "Registry transitions were not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-428"
          ],
          "statement": "After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.",
          "uncertainty": "No tool interaction or restart was executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472"
          ],
          "statement": "After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.",
          "uncertainty": "Parser-failure and restart paths were not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265",
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930"
          ],
          "statement": "Unless skip_usage_tracking is true, completion updates request-usage state in a finally block, counting a request without a response as failed.",
          "uncertainty": "No successful or failed completion was executed."
        }
      ],
      "reason": "The registry, facade, and request executor maintain state across calls.",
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
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:188-200",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:64-106"
          ],
          "statement": "For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.",
          "uncertainty": "Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:144-150",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:128-132",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-83"
          ],
          "statement": "For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.",
          "uncertainty": "No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-3",
          "sourceLocators": [
            "packages/data-designer-config/src/data_designer/config/models.py:681-698",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-96"
          ],
          "statement": "When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.",
          "uncertainty": "The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination."
        }
      ],
      "reason": "Configured provider endpoints receive model requests across an HTTP boundary.",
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
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472"
          ],
          "statement": "On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.",
          "uncertainty": "Parser and retry paths were not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:625-633"
          ],
          "statement": "Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.",
          "uncertainty": "A mismatched provider response was not observed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:710-728"
          ],
          "statement": "Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.",
          "uncertainty": "No image-provider response was observed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200"
          ],
          "statement": "The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.",
          "uncertainty": "No HTTP response was observed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:110-120",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-76"
          ],
          "statement": "When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.",
          "uncertainty": "No wrapped client or retry was executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-6",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-119",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:217-245"
          ],
          "statement": "With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.",
          "uncertainty": "No retry sequence, admission outcome, or external provider status was observed."
        }
      ],
      "reason": "The facade and HTTP request executor define validation failures, error mapping, and retry conditions.",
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
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:102-137",
            "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:27-44"
          ],
          "statement": "A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.",
          "uncertainty": "Neither concurrency mode was exercised."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-2",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/facade.py:818-827"
          ],
          "statement": "If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.",
          "uncertainty": "No MCP registry or external tool configuration was verified."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-3",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/model_provider.py:22-53",
            "packages/data-designer-engine/src/data_designer/engine/model_provider.py:56-59"
          ],
          "statement": "Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.",
          "uncertainty": "No provider registry was validated or queried."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-4",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108"
          ],
          "statement": "The client factory routes provider_type openai and anthropic to their respective adapters and raises DataDesignerError for another provider type.",
          "uncertainty": "No configured provider or endpoint compatibility was verified; adapter routing does not establish an external service's support."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-5",
          "sourceLocators": [
            "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:46-56",
            "packages/data-designer-engine/src/data_designer/engine/models/registry.py:363-379"
          ],
          "statement": "When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.",
          "uncertainty": "No direct-factory or registered request path was executed."
        }
      ],
      "reason": "Client construction and optional tool use depend on configured providers, secrets, concurrency mode, and registries.",
      "sourceLocators": [],
      "status": "applicable"
    }
  ],
  "identity": {
    "originalSourceAuthority": {
      "digest": "fc9392680b3031c86973307a7c33ce2499f47821babfc920940251835fc8b1b8",
      "kind": "docsfab-original-source-authority",
      "memberCount": 1061,
      "membersSha256": "fbdedb6f032053563d2be85da9d5563488d4657ee1fa6bbbdacc9bfc2a0149f7",
      "repositoryRevision": "fb18489fcab47259b055b83a29e8ac8081fbb992",
      "schemaVersion": 1,
      "scope": "review-tracked-workspace",
      "scopeSha256": "bc333ad740ac3f7415c11d925960c540e2e5d30a8306e6645658cf969465f55d",
      "workspaceSnapshotSha256": "ddf1c00070bf790071b64501ddd48a05771a7583d23cdf4fb88f959348ce9794"
    },
    "repositoryRevision": "fb18489fcab47259b055b83a29e8ac8081fbb992",
    "scopeSha256": "bc333ad740ac3f7415c11d925960c540e2e5d30a8306e6645658cf969465f55d",
    "sourceEvidenceSha256": "0327de0a64c01a875cca461b2aeb79336acb700ad080538a36da676328f3e2a7",
    "sources": [
      {
        "path": "packages/data-designer-config/src/data_designer/config/models.py",
        "sha256": "ab39e0a21e638280751492b3cef40cd9906838e2864cc576ed798075a008ece4"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/model_provider.py",
        "sha256": "e14aa11f69aa71e90912416e8675353548a9f0b9eb4f477f19b9ca776fd2e723"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py",
        "sha256": "1610bee94e8c358cf519efcd2f4ccb7f65a6f98f6900382c2b9099ce5a704731"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py",
        "sha256": "83c8e271191c7af9c26ef407e075eff4b1bbb59c19df341bc8a382086898e589"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py",
        "sha256": "8bea5a150821ddc71662866f022933ba04d947acebd2e930d5be82422de20730"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py",
        "sha256": "c13a840726681e5fef9c5057085b14e047c3605cce387beeb88f7b2d28bd6f19"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/clients/types.py",
        "sha256": "d3118bfb5ccb74a8b7a18018a0c73d746cbad69bbe5a73c74e3777d5fcb35936"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/facade.py",
        "sha256": "3041debe5cd8022d174c4d82b54afdde3f392f560b3fca601f1f400fcabb9476"
      },
      {
        "path": "packages/data-designer-engine/src/data_designer/engine/models/registry.py",
        "sha256": "4106917b9885948f54a0a81bc451562716d1e06335732deafe1f0832bf6b3843"
      }
    ],
    "workspaceSnapshotSha256": "ddf1c00070bf790071b64501ddd48a05771a7583d23cdf4fb88f959348ce9794"
  },
  "kind": "docsfab-source-obligation-ledger",
  "limitations": [
    "Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.",
    "Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified."
  ],
  "schemaVersion": 2
}
~~~~

## Step 3: lint-documentation

~~~~text
{"status":"unavailable","coverage":"Repository-required checks and selected repository-native documentation checks; commands may cover more than the requested pages. This is check execution evidence, not a quality approval.","snapshotSha256":"08cd4fea668a6768102794e23d4dfb2e8a07f212de2d9d26f6267572884e90cf","requiredChecks":[],"checks":[{"status":"unavailable","reason":"No supported native documentation checks were found. Supported entry points are documentation lint/check/link package scripts and documentation check Make targets."}],"templateConformance":{"schemaVersion":1,"kind":"docsfab-template-audit","mappingPolicy":{"id":"docsfab:template-audit-mapping","version":"2","digest":"9cf68be4a4edc6ef0db7ed86cb5a5ea0f838e9d874de344c3751ca77bc73557d"},"catalogDigest":"7b6b8c9bdaa1843294bb016da4a6e75a1d26fac3ca5a5b87861ab160cf7ac23b","scope":{"kind":"focused-set","enumeration":"complete","omittedEntries":0,"limitations":[]},"coverage":{"enumerated":1,"checked":0,"passed":0,"failed":0,"unmapped":1,"refused":0},"pages":[{"path":"architecture/models.md","status":"unmapped","reason":"no-template-signal","candidates":[]}],"digest":"6deead16b24499cf1c9aee8c818620d151a16ff73ca2c0b16a7e2c7be63909f8"}}
~~~~

## Step 4: provisional-technical-verification

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "architecture/models.md:1-84",
        "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200",
        "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-120",
        "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-119",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-265",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-472",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-728",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:818-930"
      ],
      "path": "architecture/models.md",
      "reason": "Compared the page with admitted implementation source. This run reviewed 1 of 184 tracked Markdown pages, not the whole documentation set. Execution was not authorized, and incomplete repository discovery limits claims beyond this page and the inspected source.",
      "status": "verified"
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
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854"
            ],
            "statement": "Completion converts each ChatMessage to a dictionary and builds its chat request from those messages and recognized request fields.",
            "uncertainty": "No completion request was executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-2",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854"
            ],
            "statement": "Unknown completion kwargs are dropped, with a warning on the first observed set of dropped names and debug logging for repeats.",
            "uncertainty": "The logging path was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:875-910"
            ],
            "statement": "Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.",
            "uncertainty": "Model-name classification and either request path were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-4",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-config/src/data_designer/config/models.py:633-678"
            ],
            "statement": "ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.",
            "uncertainty": "Conversion was inspected in source, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-627",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:856-873"
            ],
            "statement": "Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.",
            "uncertainty": "No provider response was observed."
          }
        ],
        "reason": "Model configuration and facade operations accept distinct generation types and request inputs.",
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
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/types.py:160-183"
            ],
            "statement": "TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.",
            "uncertainty": "The transport preparation path was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-11",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:210-226"
            ],
            "statement": "When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.",
            "uncertainty": "Telemetry configuration and resulting outbound headers were not observed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-6",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209"
            ],
            "statement": "Call kwargs override model inference kwargs during consolidation.",
            "uncertainty": "The consolidation path was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-7",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209"
            ],
            "statement": "extra_body merges by key in model-config, call, then provider order, with later values replacing earlier values.",
            "uncertainty": "The merge was inspected, not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-8",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-config/src/data_designer/config/models.py:424-451",
              "packages/data-designer-config/src/data_designer/config/models.py:639-656"
            ],
            "statement": "ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.",
            "uncertainty": "Configuration validation was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-86"
            ],
            "statement": "The client factory uses a 60-second timeout when inference timeout is unset.",
            "uncertainty": "No client was constructed or timed."
          }
        ],
        "reason": "Inference configuration, request consolidation, transport preparation, and the factory define defaults and precedence.",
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
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379",
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114"
            ],
            "statement": "A registered model facade is created on its first get_model call and cached under its alias.",
            "uncertainty": "Registry transitions were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379",
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114"
            ],
            "statement": "Registering model configs updates the registry's configuration mapping.",
            "uncertainty": "Registration was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-14",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-428"
            ],
            "statement": "After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.",
            "uncertainty": "No tool interaction or restart was executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472"
            ],
            "statement": "After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.",
            "uncertainty": "Parser-failure and restart paths were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "conflicting",
            "id": "FACT-16",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930"
            ],
            "statement": "Completion updates request-usage state in a finally block unless skip_usage_tracking is true.",
            "uncertainty": "No completion or skip-usage path was executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-17",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930"
            ],
            "statement": "When tracking is enabled, a completion request without a response is counted as failed.",
            "uncertainty": "No failed completion was executed."
          }
        ],
        "reason": "The registry, facade, and request executor maintain state across calls.",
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
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:188-200",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:64-106"
            ],
            "statement": "For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.",
            "uncertainty": "Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:144-150",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:128-132",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-83"
            ],
            "statement": "For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.",
            "uncertainty": "No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-config/src/data_designer/config/models.py:681-698",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-96"
            ],
            "statement": "When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.",
            "uncertainty": "The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination."
          }
        ],
        "reason": "Configured provider endpoints receive model requests across an HTTP boundary.",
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
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472"
            ],
            "statement": "On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.",
            "uncertainty": "Parser and retry paths were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-22",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:625-633"
            ],
            "statement": "Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.",
            "uncertainty": "A mismatched provider response was not observed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:710-728"
            ],
            "statement": "Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.",
            "uncertainty": "No image-provider response was observed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200"
            ],
            "statement": "The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.",
            "uncertainty": "No HTTP response was observed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "conflicting",
            "id": "FACT-25",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:110-120",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-76"
            ],
            "statement": "When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.",
            "uncertainty": "No wrapped client or retry was executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-119",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:217-245"
            ],
            "statement": "With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.",
            "uncertainty": "No retry sequence, admission outcome, or external provider status was observed."
          }
        ],
        "reason": "The facade and HTTP request executor define validation failures, error mapping, and retry conditions.",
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
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:102-137",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:27-44"
            ],
            "statement": "A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.",
            "uncertainty": "Neither concurrency mode was exercised."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-28",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:818-827"
            ],
            "statement": "If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.",
            "uncertainty": "No MCP registry or external tool configuration was verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/model_provider.py:22-53",
              "packages/data-designer-engine/src/data_designer/engine/model_provider.py:56-59"
            ],
            "statement": "Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.",
            "uncertainty": "No provider registry was validated or queried."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-30",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108"
            ],
            "statement": "The client factory routes provider_type openai and anthropic to their respective adapters.",
            "uncertainty": "No configured provider or external endpoint compatibility was verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-31",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108"
            ],
            "statement": "The client factory raises DataDesignerError for another provider type.",
            "uncertainty": "No unsupported-provider path was executed."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-32",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:46-56",
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:363-379"
            ],
            "statement": "When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.",
            "uncertainty": "No direct-factory or registered request path was executed."
          }
        ],
        "reason": "Client construction and optional tool use depend on configured providers, secrets, concurrency mode, and registries.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.",
      "Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-config/src/data_designer/config/models.py:633-678; packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259; packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-627; packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854; packages/data-designer-engine/src/data_designer/engine/models/facade.py:856-873; packages/data-designer-engine/src/data_designer/engine/models/facade.py:875-910",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-1 (omitted): Completion converts each ChatMessage to a dictionary and builds its chat request from those messages and recognized request fields.\nQualification: No completion request was executed.\n\nFact FACT-2 (omitted): Unknown completion kwargs are dropped, with a warning on the first observed set of dropped names and debug logging for repeats.\nQualification: The logging path was not executed.\n\nFact FACT-3 (omitted): Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.\nQualification: Model-name classification and either request path were not executed.\n\nFact FACT-4 (omitted): ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.\nQualification: Conversion was inspected in source, not executed.\n\nFact FACT-5 (omitted): Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.\nQualification: No provider response was observed.",
        "id": "TECH-001",
        "location": "architecture/models.md:44-50",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Completion converts each ChatMessage to a dictionary and builds its chat request from those messages and recognized request fields.\nQualification: No completion request was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-2 (omitted): Unknown completion kwargs are dropped, with a warning on the first observed set of dropped names and debug logging for repeats.\nQualification: The logging path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.\nQualification: Model-name classification and either request path were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-4 (omitted): ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.\nQualification: Conversion was inspected in source, not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.\nQualification: No provider response was observed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-config/src/data_designer/config/models.py:424-451; packages/data-designer-config/src/data_designer/config/models.py:639-656; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-86; packages/data-designer-engine/src/data_designer/engine/models/clients/types.py:160-183; packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209; packages/data-designer-engine/src/data_designer/engine/models/facade.py:210-226",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-10 (omitted): TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.\nQualification: The transport preparation path was not executed.\n\nFact FACT-11 (omitted): When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.\nQualification: Telemetry configuration and resulting outbound headers were not observed.\n\nFact FACT-6 (omitted): Call kwargs override model inference kwargs during consolidation.\nQualification: The consolidation path was not executed.\n\nFact FACT-8 (omitted): ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.\nQualification: Configuration validation was not executed.\n\nFact FACT-9 (omitted): The client factory uses a 60-second timeout when inference timeout is unset.\nQualification: No client was constructed or timed.",
        "id": "TECH-002",
        "location": "architecture/models.md:30-50",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.\nQualification: The transport preparation path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-11 (omitted): When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.\nQualification: Telemetry configuration and resulting outbound headers were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-6 (omitted): Call kwargs override model inference kwargs during consolidation.\nQualification: The consolidation path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-8 (omitted): ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.\nQualification: Configuration validation was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): The client factory uses a 60-second timeout when inference timeout is unset.\nQualification: No client was constructed or timed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-428; packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472; packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379; packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-13 (omitted): Registering model configs updates the registry's configuration mapping.\nQualification: Registration was not executed.\n\nFact FACT-14 (omitted): After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.\nQualification: No tool interaction or restart was executed.\n\nFact FACT-15 (omitted): After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.\nQualification: Parser-failure and restart paths were not executed.",
        "id": "TECH-003",
        "location": "architecture/models.md:44-59",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): Registering model configs updates the registry's configuration mapping.\nQualification: Registration was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-14 (omitted): After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.\nQualification: No tool interaction or restart was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.\nQualification: Parser-failure and restart paths were not executed.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265; packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-16 (conflicting): Completion updates request-usage state in a finally block unless skip_usage_tracking is true.\nQualification: No completion or skip-usage path was executed.",
        "id": "TECH-004",
        "location": "architecture/models.md:57-59",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-16 (conflicting): Completion updates request-usage state in a finally block unless skip_usage_tracking is true.\nQualification: No completion or skip-usage path was executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-config/src/data_designer/config/models.py:681-698; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:188-200; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:144-150; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:64-106; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:128-132; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-83; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-96",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-18 (omitted): For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.\nQualification: Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed.\n\nFact FACT-19 (omitted): For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.\nQualification: No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed.\n\nFact FACT-20 (omitted): When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.\nQualification: The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination.",
        "id": "TECH-005",
        "location": "architecture/models.md:23-28",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-18 (omitted): For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.\nQualification: Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.\nQualification: No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.\nQualification: The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472; packages/data-designer-engine/src/data_designer/engine/models/facade.py:625-633; packages/data-designer-engine/src/data_designer/engine/models/facade.py:710-728",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-21 (omitted): On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.\nQualification: Parser and retry paths were not executed.\n\nFact FACT-22 (omitted): Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.\nQualification: A mismatched provider response was not observed.\n\nFact FACT-23 (omitted): Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.\nQualification: No image-provider response was observed.",
        "id": "TECH-006",
        "location": "architecture/models.md:44-50",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.\nQualification: Parser and retry paths were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.\nQualification: A mismatched provider response was not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.\nQualification: No image-provider response was observed.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:110-120; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-76",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-25 (conflicting): When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.\nQualification: No wrapped client or retry was executed.",
        "id": "TECH-007",
        "location": "architecture/models.md:71-75",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-25 (conflicting): When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.\nQualification: No wrapped client or retry was executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200; packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-119; packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:217-245",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-24 (omitted): The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.\nQualification: No HTTP response was observed.\n\nFact FACT-26 (omitted): With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.\nQualification: No retry sequence, admission outcome, or external provider status was observed.",
        "id": "TECH-008",
        "location": "architecture/models.md:30-42",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.\nQualification: No HTTP response was observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.\nQualification: No retry sequence, admission outcome, or external provider status was observed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/model_provider.py:22-53; packages/data-designer-engine/src/data_designer/engine/model_provider.py:56-59; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:102-137; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:27-44; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:46-56; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108; packages/data-designer-engine/src/data_designer/engine/models/facade.py:818-827; packages/data-designer-engine/src/data_designer/engine/models/registry.py:363-379",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-27 (omitted): A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.\nQualification: Neither concurrency mode was exercised.\n\nFact FACT-28 (omitted): If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.\nQualification: No MCP registry or external tool configuration was verified.\n\nFact FACT-29 (omitted): Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.\nQualification: No provider registry was validated or queried.\n\nFact FACT-31 (omitted): The client factory raises DataDesignerError for another provider type.\nQualification: No unsupported-provider path was executed.\n\nFact FACT-32 (omitted): When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.\nQualification: No direct-factory or registered request path was executed.",
        "id": "TECH-009",
        "location": "architecture/models.md:23-55",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.\nQualification: Neither concurrency mode was exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.\nQualification: No MCP registry or external tool configuration was verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.\nQualification: No provider registry was validated or queried.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-31 (omitted): The client factory raises DataDesignerError for another provider type.\nQualification: No unsupported-provider path was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-32 (omitted): When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.\nQualification: No direct-factory or registered request path was executed.",
        "severity": "minor"
      }
    ],
    "verdict": "needs-revision"
  }
}
~~~~

## Step 5: verify-technical-accuracy

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "architecture/models.md:1-84",
        "packages/data-designer-config/src/data_designer/config/models.py:424-698",
        "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:102-200",
        "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-120",
        "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-245",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-265",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-472",
        "packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-930"
      ],
      "path": "architecture/models.md",
      "reason": "Compared the target with admitted source. This run reviewed 1 of 184 tracked Markdown pages, not the whole documentation set. Execution was not authorized; incomplete discovery limits conclusions beyond the target and inspected source.",
      "status": "verified"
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
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854"
            ],
            "statement": "Completion converts each ChatMessage to a dictionary and builds its chat request from those messages and recognized request fields.",
            "uncertainty": "No completion request was executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-2",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854"
            ],
            "statement": "Unrecognized completion kwargs are dropped rather than forwarded.",
            "uncertainty": "No completion request was executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854"
            ],
            "statement": "Dropped completion kwarg names produce a warning for their first observed name-set and debug logging for repeats.",
            "uncertainty": "The logging path was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-4",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:875-910"
            ],
            "statement": "Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.",
            "uncertainty": "Model-name classification and either request path were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-config/src/data_designer/config/models.py:633-678"
            ],
            "statement": "ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.",
            "uncertainty": "Conversion was inspected in source, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-6",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-627",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:856-873"
            ],
            "statement": "Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.",
            "uncertainty": "No provider response was observed."
          }
        ],
        "reason": "Model configuration and facade operations accept distinct generation types and request inputs.",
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
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-86"
            ],
            "statement": "The client factory uses a 60-second timeout when inference timeout is unset.",
            "uncertainty": "No client was constructed or timed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-11",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/types.py:160-183"
            ],
            "statement": "TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.",
            "uncertainty": "The transport preparation path was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-12",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:210-226"
            ],
            "statement": "When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.",
            "uncertainty": "Telemetry configuration and resulting outbound headers were not observed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-7",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209"
            ],
            "statement": "Call kwargs override model inference kwargs during consolidation.",
            "uncertainty": "The consolidation path was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-8",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209"
            ],
            "statement": "extra_body merges by key in model-config, call, then provider order, with later values replacing earlier values.",
            "uncertainty": "The merge was inspected, not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "packages/data-designer-config/src/data_designer/config/models.py:424-451",
              "packages/data-designer-config/src/data_designer/config/models.py:639-656"
            ],
            "statement": "ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.",
            "uncertainty": "Configuration validation was not executed."
          }
        ],
        "reason": "Inference configuration, request consolidation, transport preparation, and the factory define defaults and precedence.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-13",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379",
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114"
            ],
            "statement": "A registered model facade is created on its first get_model call and cached under its alias.",
            "uncertainty": "Registry transitions were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-14",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379",
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114"
            ],
            "statement": "Registering model configs updates the registry's configuration mapping.",
            "uncertainty": "Registration was not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-428"
            ],
            "statement": "After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.",
            "uncertainty": "No tool interaction or restart was executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-16",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472"
            ],
            "statement": "After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.",
            "uncertainty": "Parser-failure and restart paths were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "conflicting",
            "id": "FACT-17",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930"
            ],
            "statement": "Completion updates request-usage state in a finally block unless skip_usage_tracking is true.",
            "uncertainty": "No completion or skip-usage path was executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-18",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265",
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930"
            ],
            "statement": "When tracking is enabled, a completion request without a response is counted as failed.",
            "uncertainty": "No failed completion was executed."
          }
        ],
        "reason": "The registry, facade, and request executor maintain state across calls.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:188-200",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:64-106"
            ],
            "statement": "For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.",
            "uncertainty": "Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:144-150",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:128-132",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-83"
            ],
            "statement": "For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.",
            "uncertainty": "No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-21",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "packages/data-designer-config/src/data_designer/config/models.py:681-698",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-96"
            ],
            "statement": "When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.",
            "uncertainty": "The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination."
          }
        ],
        "reason": "Configured provider endpoints receive model requests across an HTTP boundary.",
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
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472"
            ],
            "statement": "On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.",
            "uncertainty": "Parser and retry paths were not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:625-633"
            ],
            "statement": "Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.",
            "uncertainty": "A mismatched provider response was not observed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:710-728"
            ],
            "statement": "Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.",
            "uncertainty": "No image-provider response was observed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200"
            ],
            "statement": "The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.",
            "uncertainty": "No HTTP response was observed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "conflicting",
            "id": "FACT-26",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:110-120",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-76"
            ],
            "statement": "When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.",
            "uncertainty": "No wrapped client or retry was executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-119",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:217-245"
            ],
            "statement": "With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.",
            "uncertainty": "No retry sequence, admission outcome, or external provider status was observed."
          }
        ],
        "reason": "The facade and HTTP request executor define validation failures, error mapping, and retry conditions.",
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
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:102-137",
              "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:27-44"
            ],
            "statement": "A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.",
            "uncertainty": "Neither concurrency mode was exercised."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/facade.py:818-827"
            ],
            "statement": "If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.",
            "uncertainty": "No MCP registry or external tool configuration was verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-30",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/model_provider.py:22-53",
              "packages/data-designer-engine/src/data_designer/engine/model_provider.py:56-59"
            ],
            "statement": "Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.",
            "uncertainty": "No provider registry was validated or queried."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-31",
            "issueIds": [],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108"
            ],
            "statement": "The client factory routes provider_type openai and anthropic to their respective adapters.",
            "uncertainty": "No configured provider or external endpoint compatibility was verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-32",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108"
            ],
            "statement": "The client factory raises DataDesignerError for another provider type.",
            "uncertainty": "No unsupported-provider path was executed."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-33",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:46-56",
              "packages/data-designer-engine/src/data_designer/engine/models/registry.py:363-379"
            ],
            "statement": "When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.",
            "uncertainty": "No direct-factory or registered request path was executed."
          }
        ],
        "reason": "Client construction and optional tool use depend on configured providers, secrets, concurrency mode, and registries.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.",
      "Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-config/src/data_designer/config/models.py:633-678; packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-259; packages/data-designer-engine/src/data_designer/engine/models/facade.py:601-627; packages/data-designer-engine/src/data_designer/engine/models/facade.py:829-854; packages/data-designer-engine/src/data_designer/engine/models/facade.py:856-873; packages/data-designer-engine/src/data_designer/engine/models/facade.py:875-910",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-1 (omitted): Completion converts each ChatMessage to a dictionary and builds its chat request from those messages and recognized request fields.\nQualification: No completion request was executed.\n\nFact FACT-3 (omitted): Dropped completion kwarg names produce a warning for their first observed name-set and debug logging for repeats.\nQualification: The logging path was not executed.\n\nFact FACT-4 (omitted): Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.\nQualification: Model-name classification and either request path were not executed.\n\nFact FACT-5 (omitted): ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.\nQualification: Conversion was inspected in source, not executed.\n\nFact FACT-6 (omitted): Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.\nQualification: No provider response was observed.",
        "id": "TECH-001",
        "location": "architecture/models.md:44-50",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Completion converts each ChatMessage to a dictionary and builds its chat request from those messages and recognized request fields.\nQualification: No completion request was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): Dropped completion kwarg names produce a warning for their first observed name-set and debug logging for repeats.\nQualification: The logging path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-4 (omitted): Image request construction puts multimodal context into chat messages for a model not classified as diffusion; its diffusion branch builds a request without messages.\nQualification: Model-name classification and either request path were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): ModelConfig accepts chat-completion, embedding, or image inference parameters; a raw inference-parameters dictionary is converted by explicit generation_type or, for embeddings, by the presence of encoding_format or dimensions.\nQualification: Conversion was inspected in source, not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-6 (omitted): Text-embedding generation passes its list of input strings to an EmbeddingRequest and returns the response vectors only when their count equals the input count.\nQualification: No provider response was observed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-config/src/data_designer/config/models.py:424-451; packages/data-designer-config/src/data_designer/config/models.py:639-656; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-86; packages/data-designer-engine/src/data_designer/engine/models/clients/types.py:160-183; packages/data-designer-engine/src/data_designer/engine/models/facade.py:192-209; packages/data-designer-engine/src/data_designer/engine/models/facade.py:210-226",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-10 (omitted): The client factory uses a 60-second timeout when inference timeout is unset.\nQualification: No client was constructed or timed.\n\nFact FACT-11 (omitted): TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.\nQualification: The transport preparation path was not executed.\n\nFact FACT-12 (omitted): When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.\nQualification: Telemetry configuration and resulting outbound headers were not observed.\n\nFact FACT-7 (omitted): Call kwargs override model inference kwargs during consolidation.\nQualification: The consolidation path was not executed.\n\nFact FACT-9 (omitted): ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.\nQualification: Configuration validation was not executed.",
        "id": "TECH-002",
        "location": "architecture/models.md:30-50",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): The client factory uses a 60-second timeout when inference timeout is unset.\nQualification: No client was constructed or timed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-11 (omitted): TransportKwargs merges extra_body over collected optional request-body fields, while extracting extra_headers and timeout outside the body.\nQualification: The transport preparation path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-12 (omitted): When provider extra_headers are present, they override same-named call headers; enabled telemetry subsequently fills missing attribution headers without replacing existing values.\nQualification: Telemetry configuration and resulting outbound headers were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-7 (omitted): Call kwargs override model inference kwargs during consolidation.\nQualification: The consolidation path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): ModelConfig defaults to chat-completion inference parameters, whose max_parallel_requests defaults to 4 and whose timeout is unset.\nQualification: Configuration validation was not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/facade.py:386-428; packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472; packages/data-designer-engine/src/data_designer/engine/models/registry.py:360-379; packages/data-designer-engine/src/data_designer/engine/models/registry.py:95-114",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-14 (omitted): Registering model configs updates the registry's configuration mapping.\nQualification: Registration was not executed.\n\nFact FACT-15 (omitted): After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.\nQualification: No tool interaction or restart was executed.\n\nFact FACT-16 (omitted): After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.\nQualification: Parser-failure and restart paths were not executed.",
        "id": "TECH-003",
        "location": "architecture/models.md:44-59",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-14 (omitted): Registering model configs updates the registry's configuration mapping.\nQualification: Registration was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): After a tool-call response, synchronous generate updates its restart checkpoint so a subsequent restart resumes after those tool calls.\nQualification: No tool interaction or restart was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-16 (omitted): After correction attempts are exhausted, synchronous generate can reset its message history and parse-attempt count to the restart checkpoint when a restart remains.\nQualification: Parser-failure and restart paths were not executed.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/facade.py:230-265; packages/data-designer-engine/src/data_designer/engine/models/facade.py:912-930",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-17 (conflicting): Completion updates request-usage state in a finally block unless skip_usage_tracking is true.\nQualification: No completion or skip-usage path was executed.",
        "id": "TECH-004",
        "location": "architecture/models.md:57-59",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-17 (conflicting): Completion updates request-usage state in a finally block unless skip_usage_tracking is true.\nQualification: No completion or skip-usage path was executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-config/src/data_designer/config/models.py:681-698; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:188-200; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:144-150; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/openai_compatible.py:64-106; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:128-132; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-83; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-96",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-19 (omitted): For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.\nQualification: Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed.\n\nFact FACT-20 (omitted): For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.\nQualification: No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed.\n\nFact FACT-21 (omitted): When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.\nQualification: The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination.",
        "id": "TECH-005",
        "location": "architecture/models.md:23-28",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): For OpenAI-compatible chat or embedding requests, the adapter parses the JSON returned by the configured endpoint into its response type.\nQualification: Response availability, schema compatibility, and access permissions at a deployed endpoint were not verified; provider response evidence is needed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): For an OpenAI-compatible provider with a resolved API key, the adapter places that key in a Bearer Authorization header; extra headers are then applied.\nQualification: No secret value, provider authorization requirement, or server acceptance was inspected; provider configuration and authorization evidence are needed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): When a model request is made, the selected provider's configured endpoint is the destination for an HTTP POST containing the request payload.\nQualification: The configured endpoint, its operator, and any actual data transfer were not observed; deployment evidence is needed to assess the destination.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/facade.py:439-472; packages/data-designer-engine/src/data_designer/engine/models/facade.py:625-633; packages/data-designer-engine/src/data_designer/engine/models/facade.py:710-728",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-22 (omitted): On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.\nQualification: Parser and retry paths were not executed.\n\nFact FACT-23 (omitted): Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.\nQualification: A mismatched provider response was not observed.\n\nFact FACT-24 (omitted): Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.\nQualification: No image-provider response was observed.",
        "id": "TECH-006",
        "location": "architecture/models.md:44-50",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): On a ParserException, synchronous generate requests a correction while its correction budget remains, otherwise restarts while its restart budget remains, and raises GenerationValidationFailureError when neither path is available.\nQualification: Parser and retry paths were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): Synchronous embedding generation raises ValueError when the number of response vectors differs from the number of input texts, even though a received response is counted for request-usage tracking.\nQualification: A mismatched provider response was not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): Synchronous image generation raises ImageGenerationError for an empty image list and counts request success only after obtaining a nonempty image list.\nQualification: No image-provider response was observed.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:110-120; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-76",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-26 (conflicting): When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.\nQualification: No wrapped client or retry was executed.",
        "id": "TECH-007",
        "location": "architecture/models.md:71-75",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-26 (conflicting): When request admission wraps a client, the factory disables adapter-level transport retries and passes the configured retry policy to ModelRequestExecutor.\nQualification: No wrapped client or retry was executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:176-200; packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:111-119; packages/data-designer-engine/src/data_designer/engine/models/clients/model_request_executor.py:217-245",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-25 (omitted): The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.\nQualification: No HTTP response was observed.\n\nFact FACT-27 (omitted): With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.\nQualification: No retry sequence, admission outcome, or external provider status was observed.",
        "id": "TECH-008",
        "location": "architecture/models.md:30-42",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): The synchronous HTTP helper maps a response status of 400 or higher to a provider error rather than parsing it as a successful JSON response.\nQualification: No HTTP response was observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): With request admission enabled, the executor retries eligible provider errors up to max_retries additional attempts; it does not retry rate limits or request-admission queue timeouts.\nQualification: No retry sequence, admission outcome, or external provider status was observed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "packages/data-designer-engine/src/data_designer/engine/model_provider.py:22-53; packages/data-designer-engine/src/data_designer/engine/model_provider.py:56-59; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:102-137; packages/data-designer-engine/src/data_designer/engine/models/clients/adapters/http_model_client.py:27-44; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:46-56; packages/data-designer-engine/src/data_designer/engine/models/clients/factory.py:71-108; packages/data-designer-engine/src/data_designer/engine/models/facade.py:818-827; packages/data-designer-engine/src/data_designer/engine/models/registry.py:363-379",
          "source_id": "fb18489fcab47259b055b83a29e8ac8081fbb992"
        },
        "finding": "Fact FACT-28 (omitted): A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.\nQualification: Neither concurrency mode was exercised.\n\nFact FACT-29 (omitted): If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.\nQualification: No MCP registry or external tool configuration was verified.\n\nFact FACT-30 (omitted): Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.\nQualification: No provider registry was validated or queried.\n\nFact FACT-32 (omitted): The client factory raises DataDesignerError for another provider type.\nQualification: No unsupported-provider path was executed.\n\nFact FACT-33 (omitted): When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.\nQualification: No direct-factory or registered request path was executed.",
        "id": "TECH-009",
        "location": "architecture/models.md:23-55",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): A native HTTP model client is constructed for one concurrency mode; invoking its unavailable sync or async client path raises an error.\nQualification: Neither concurrency mode was exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): If tool_alias is supplied, generation requires a configured MCPRegistry containing that alias; otherwise facade lookup raises MCPConfigurationError.\nQualification: No MCP registry or external tool configuration was verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-30 (omitted): Model-provider registration requires at least one provider with a unique name, and lookup of an unregistered name raises UnknownProviderError.\nQualification: No provider registry was validated or queried.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-32 (omitted): The client factory raises DataDesignerError for another provider type.\nQualification: No unsupported-provider path was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-33 (omitted): When a request-admission controller is supplied, its provider/model pair must be registered before the first client request; the standard registry path registers the pair while creating the facade.\nQualification: No direct-factory or registered request path was executed.",
        "severity": "minor"
      }
    ],
    "verdict": "needs-revision"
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
        "locator": ".docsfab-governed-assets/skills/review-documentation/SKILL.md:84-88",
        "source_id": "review-documentation:review-guide"
      },
      "finding": "The title and opening paragraph do not identify DataDesigner, and the paragraph does not link to its parent architecture page. A reader arriving directly at this page lacks the required product and navigation context. This review covers 1 of 184 tracked Markdown pages, not the whole documentation set.",
      "id": "EDIT-001",
      "location": "architecture/models.md:1-3",
      "required_change": "Include DataDesigner in the title and first sentence, and end the first paragraph with the prescribed 'For more information, refer to' link to System Architecture at overview.md.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": ".docsfab-governed-assets/quality/profiles/nvidia-technical-documentation/style-guide.md:19-20",
        "source_id": "profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68"
      },
      "finding": "LLM and MCP appear without expansions on first use, leaving readers unfamiliar with those terms to infer them. The bound NVIDIA technical documentation profile explicitly requires LLM and uncommon abbreviations to be spelled out on first use.",
      "id": "EDIT-002",
      "location": "architecture/models.md:3",
      "required_change": "Expand large language model (LLM) and Model Context Protocol (MCP) at their first prose mentions.",
      "severity": "minor"
    },
    {
      "category": "information_architecture",
      "evidence": {
        "locator": "architecture/models.md:30-34",
        "source_id": "architecture/models.md"
      },
      "finding": "The layer diagram presents RetryTransport as an unconditional part of every client path, while the Client Factory section says the transport wrapper is optional. A reader cannot tell from the overview which part of the path is conditional.",
      "id": "EDIT-003",
      "location": "architecture/models.md:11-17",
      "required_change": "Mark RetryTransport as optional in the diagram or its introduction, preserving the condition stated in the Client Factory section.",
      "severity": "minor"
    },
    {
      "category": "information_architecture",
      "evidence": {
        "locator": "architecture/models.md:3",
        "source_id": "architecture/models.md"
      },
      "finding": "The Data Flow section describes only a completion request without identifying it as an example, although the opening says the subsystem also handles embeddings and image generation. A reader looking for those paths cannot tell whether this flow applies to them.",
      "id": "EDIT-004",
      "location": "architecture/models.md:61-69",
      "required_change": "Identify the numbered flow as the completion path and briefly distinguish where the embedding and image-generation paths differ, without implying that they use completion().",
      "severity": "minor"
    }
  ],
  "verdict": "needs-revision"
}
~~~~

## Step 7: test-audience-understanding

~~~~text
**Result: insufficient-evidence.** The prerequisite check did not establish a runnable audience test. Missing are an immutable documentation and delivery-surface identity with product version; a versioned authoritative reference model and approved evidence revision; a frozen scenario corpus with oracles, acceptance criteria, and sampling policy; a declared audience profile and representative independent participant; evaluator independence; and a retention boundary and run authority. The supplied repository revision and approved path do not establish those missing inputs.

No candidate revision mismatch or invalid evidence was established. **No new participant attempt ran**, and this check is not audience evidence or a quality pass.

This run reviewed **1 of 184 tracked Markdown pages**—`architecture/models.md`—not the whole documentation set. Repository discovery remains incomplete, so broader coverage is unverified.
~~~~

## Step 8: evaluate-document-quality

~~~~text
# Documentation quality evaluation report

## Findings

- Major — TECH-004 / FACT-17: unconditional usage tracking ignores the skip switch (`architecture/models.md:57-59`; `facade.py:230-265,912-930`).
- Major — TECH-007 / FACT-26: admission-enabled requests disable transport retries and use executor retry policy (`architecture/models.md:71-75`; `factory.py:71-76,110-120`).
- Major — TECH-005 / FACT-19–21: provider destination, payload, response parsing, and conditional authorization are omitted; deployed endpoint behavior is unverified (`architecture/models.md:23-28`; `http_model_client.py:183-200`).
- Minor — TECH-001 / FACT-1,3–6: distinct request inputs and generation-type behavior omitted (`verify-technical-accuracy:factInventory.input-representations`).
- Minor — TECH-002 / FACT-7,9–12: precedence and defaults omitted (`verify-technical-accuracy:factInventory.defaults-and-overrides`).
- Minor — TECH-003 / FACT-14–16: registry and restart state omitted (`verify-technical-accuracy:factInventory.mutable-state`).
- Minor — TECH-006 / FACT-22–24 and TECH-008 / FACT-25,27: validation, HTTP error, and retry exclusions omitted (`verify-technical-accuracy:factInventory.error-status-retry`).
- Minor — TECH-009 / FACT-28–30,32–33: mode, tool, provider, and admission prerequisites omitted (`verify-technical-accuracy:factInventory.environment-prerequisite`).
- Minor — EDIT-001–004: direct-entry context, acronym expansion, conditional diagram, and completion-only flow need clarification (`architecture/models.md:1-3,11-17,61-69`; `review-documentation:issues`).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No approved product-model version, declared audience or outcomes, rendered delivery test, or representative human or agent attempt.
- Evidence gap: No deployed-provider configuration, authorization policy, live responses, or source execution evidence.
- Limitation: Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.
- Limitation: Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified.
- Limitation: This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set; 137 host discovery gaps preclude exhaustive repository coverage.
- Limitation: The approved product-reference-model revision, product version, audience and outcomes, and rendered delivery-surface identity were not supplied; target metadata above are explicitly inferred or unverified.
- Limitation: Native documentation checks unavailable and no independent deterministic delivery check supplied.
- Limitation: No representative human or agent audience attempt ran; outcome baselines and longitudinal evidence unavailable.
- Limitation: Functional-validity, currency-version-fidelity, delivery-integrity, audience-fit, examples, mental-model-transfer, findability, task-effectiveness, efficiency-friction, workflow-continuity, interaction-responsiveness, and presentation-coherence remain not-assessed for the stated missing evidence.
- Limitation: Accessibility, legal-policy-support, and human-agent parity are unassessed; localization applicability is unresolved without declared locales.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicts found | Bounded source comparison, `verify-technical-accuracy:TECH-004,TECH-007`; not a comprehensive correctness score. |
| Clarity | Flow scope ambiguous | Independent editorial judgment, `review-documentation:EDIT-004`, `architecture/models.md:61-69`. |
| Consistency | Retry path inconsistent | Source/page comparison, `review-documentation:EDIT-003`, `architecture/models.md:11-17,30-34`. |
| Terminology | First-use expansions missing | Bound style first-use rule and page text, `review-documentation:EDIT-002`, `architecture/models.md:3`. |
| Tone of Voice | unavailable | No systematic method or inputs. |
| Inclusive Language | unavailable | No systematic method or inputs. |
| Scannability | unavailable | No measured or systematic method. |
| Flesch Reading Ease | unavailable | No calculated reading sample. |
| Informality Index | unavailable | No documented index method. |
| Liveliness Index | unavailable | No documented index method. |

## Separate evidence views

- Layered vector and cross-layer constraints: `evaluation.json`; trustworthy information fails on evidenced contradictions; understanding and experience retain missing audience and delivered-task evidence; security destination explanation gap is not proof of deployment violation.
- Rubric score: `quality-score.json`, concept-guide-v0.1, 51/100 (Red); separate from layer decisions and not release eligible.
- Human outcomes: Unavailable; no attempt ran.
- Agent outcomes: Unavailable; no attempt ran.
- Assurance-system measures: Unavailable; no process measure supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["architecture/models.md"],"repository_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992","documentation_revision":"fb18489fcab47259b055b83a29e8ac8081fbb992"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"available","id":"concept-guide-v0.1","dimension_scores":{"clarity":8,"completeness":9,"source_grounding":12,"style_compliance":2,"task_success":1,"technical_accuracy":19},"total":51,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.25,"hard_gates":{"broken_required_examples":0,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:bf96126713e3f16510e60639d28b5f203b784629013d34781ddfd24909639f8a","quality_score":"record:sha256:e036baa2d9d44fdb3b8748fc0dc397c504a190b5e7625c024d8a0593e4de9f69","quality_report":"run:310ccfb3-48f0-4f9b-aa7e-9d02256142f3:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 137 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 56 host-owned metadata fields and derived 10 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No approved product-model version, declared audience or outcomes, rendered delivery test, or representative human or agent attempt.","No deployed-provider configuration, authorization policy, live responses, or source execution evidence.","Execution was not authorized in this step; source-observed paths do not establish runtime results, provider compatibility, deployed endpoint configuration, or external-service behavior.","Inventory is bounded to the inspected implementation spans; repository discovery is incomplete, so material facts outside them may remain unidentified.","This run reviewed 1 of 184 tracked Markdown pages in the repository, not the whole documentation set; 137 host discovery gaps preclude exhaustive repository coverage.","The approved product-reference-model revision, product version, audience and outcomes, and rendered delivery-surface identity were not supplied; target metadata above are explicitly inferred or unverified.","Native documentation checks unavailable and no independent deterministic delivery check supplied.","No representative human or agent audience attempt ran; outcome baselines and longitudinal evidence unavailable.","Functional-validity, currency-version-fidelity, delivery-integrity, audience-fit, examples, mental-model-transfer, findability, task-effectiveness, efficiency-friction, workflow-continuity, interaction-responsiveness, and presentation-coherence remain not-assessed for the stated missing evidence.","Accessibility, legal-policy-support, and human-agent parity are unassessed; localization applicability is unresolved without declared locales."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```

~~~~
