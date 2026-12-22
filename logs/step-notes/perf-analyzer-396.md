# perf-analyzer-396: what each step wrote

## Step 1: audit-documentation

~~~~text
# Documentation audit — revision-bound inventory

**Scope:** documentation-set method, restricted to the approved page `genai-perf/README.md` at repository revision `b060a8f93699e8b80e4bd04ab60941dcc1c12793`. This run reviewed **1 of 27 tracked Markdown pages**, not the whole documentation set. The README serves as an introduction, quick start, and option reference; no separate audience or reader-outcome brief, product-model revision, change manifest, or evidence-retention location was supplied. The applicable experimental profile is `docsfab-documentation-quality` v0.1, with the packaged NVIDIA technical-documentation style baseline. Human and agent reader outcomes remain separate and unobserved.

**Inventory and evidence locators.** The target contains installation (`genai-perf/README.md:80`), quick start (`:120`), configuration (`:192`), input guidance (`:319`), authentication (`:468`), metrics (`:486`), command-line options (`:576`), and known issues (`:964`). Its local topic links name tutorials and supporting pages under `genai-perf/docs/`; the directory listing confirms those named Markdown files exist. `docs/install.md` is also referenced at `:108`. This is **path-presence context**, not a link, anchor, rendered-navigation, or technical-validity check. Source code and those supporting pages were not audited.

## Consequential findings and risks

| ID | Finding, evidence, and reader consequence | Severity / confidence | Acceptance evidence |
|---|---|---|---|
| A1 | **Related-task findability gap on the approved page.** The README describes generated CSV/JSON results at `:43–46` and documents `--goodput` at `:946–954`, but provides no local route there to the existing `genai-perf/docs/files.md` and `genai-perf/docs/goodput.md` guides. A reader using this entry page may miss the fuller output or goodput guidance. This is a bounded navigation observation, **not** an orphan-page finding. | Moderate / medium; direct page observation, limited delivery context. | Verify the intended entry-page journeys, then provide and independently check appropriate routes if these guides are intended dependencies. |
| R1 | **Security-sensitive instruction needs specialist review.** Authentication guidance says an API key “must” be added directly in the command (`:468–477`). Whether the documented method meets the applicable credential-handling policy was not established; no exposure incident or hard-gate violation is asserted. | Material review risk / medium confidence in the wording, low confidence in policy compliance. | An authorized security reviewer checks the instruction against approved credential-handling guidance and independently verifies any resulting documentation decision. |

**Source/claim and example-validity questions were not adjudicated.** In particular, the quick-start procedure (`:120–183`) and payload examples (`:372–463`) were read as inventory, not executed or technically verified. No finding is closed by this audit.

## Coverage matrix and checks

All rows apply only to `genai-perf/README.md`. “Observed” means a bounded source observation, not a dimension pass. The provider was this source-only audit context; no independent reviewer or clean audience context was available.

| Profile dimensions or constraints | Method and evidence class | State |
|---|---|---|
| Factual accuracy, functional validity, currency/version fidelity, grounding/authority, conceptual fidelity, examples | Source and approved-product comparison or independent technical/product-model review required; none performed | **Not assessed** |
| Scoped sufficiency, consistency, boundary clarity, purpose/rationale, terminology, clarity, editorial style, visual explanation, presentation coherence | Bounded README inventory only; editorial and model review required | **Insufficient evidence** for sufficiency; remainder **not assessed** |
| Information architecture, findability, orientation/navigation, workflow continuity, efficiency/friction, contextualization | Target links and named supporting-file presence; direct source observation | **Partially observed**; A1. Rendered retrieval and full navigation **not assessed** |
| Audience fit, mental-model transfer, calibrated confidence, task effectiveness, prevention/recovery, interaction responsiveness | Separate human and clean-agent task/outcome evaluation required; no contexts or attempts supplied | **Insufficient evidence** for audience/outcome judgments |
| Delivery integrity | Link, anchor, rendering, and delivery checks required; file presence is only a proxy | **Not assessed** |
| Accessibility/inclusion; safety/security/privacy; legal/policy/support; human–agent representation parity; conditional localization readiness | Qualified constraint review and applicable authority required | **Not assessed**; R1 flagged for review. Localization applicability **unknown** |

**Deterministic activity:** read-only `read`, `grep`, and `ls` calls inspected the approved page, governed profile and skill references, and named supporting-file presence. No deterministic lint, link, syntax, formatting, rendering, source execution, or product procedure was run; no artifact was produced. No host check receipt was supplied.

**Limitations and decision:** Host discovery reports incomplete text/navigation coverage and ten recorded gaps. The granted tools did not include a bound-source reader or revision-verification command, so the supplied immutable SHA is the audit binding rather than an independently rechecked checkout state. No approved product oracle, audience exercise, or scored evaluation was available. Required dimensions therefore remain **insufficient-evidence** or **not-assessed**, not passed. The experimental profile is not release-gate eligible; this source-only audit makes **no release-readiness judgment**. Priorities are to resolve the security-policy question, confirm the intended README-to-guide journeys, and obtain independent technical, deterministic, editorial, and separate human/agent evidence.
~~~~

## Step 2: derive-source-obligations

~~~~text
{
  "completeness": "bounded-not-proven",
  "digest": "9a74558026d37f329133452deebcd37867c51d63d00d7751c6e50750b7f389d2",
  "dimensions": [
    {
      "dimension": "input-representations",
      "obligations": [
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-1",
          "sourceLocators": [
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:370-378",
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:75-92",
            "genai-perf/genai_perf/parser.py:845-852",
            "genai-perf/genai_perf/parser.py:879-888"
          ],
          "statement": "Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.",
          "uncertainty": "Source inspected; downstream argument acceptance not tested."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-2",
          "sourceLocators": [
            "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176",
            "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76",
            "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
          ],
          "statement": "For file input, a directory contributes its `*.jsonl` files; nonblank JSONL lines can supply `text` or `text_input` and an `image` value.",
          "uncertainty": "Source inspected; file contents and directory behavior not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-3",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_input.py:152-162",
            "genai-perf/genai_perf/config/input/config_input.py:178-210",
            "genai-perf/genai_perf/parser.py:160-168",
            "genai-perf/genai_perf/parser.py:448-464"
          ],
          "statement": "Input-file processing distinguishes an existing file or directory, a `synthetic:` prefix, and a `payload:` prefix; a payload-prefixed value is resolved to a file after the colon.",
          "uncertainty": "Source inspected; paths and payload files not exercised."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-4",
          "sourceLocators": [
            "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
            "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
            "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
            "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
          ],
          "statement": "Payload JSONL entries use `text` or `text_input`, or generate a prompt when neither has a value; a truthy `output_length` becomes optional request data named `max_tokens`.",
          "uncertainty": "Source inspected; payload conversion not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-5",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/create_config.py:248-255",
            "genai-perf/genai_perf/parser.py:419-425",
            "genai-perf/genai_perf/subcommand/common.py:60-104"
          ],
          "statement": "Repeated `--extra-inputs` accepts JSON-object strings, bare names assigned null, or single-colon name/value strings; parsed inputs are assigned to configuration when nonempty.",
          "uncertainty": "Source inspected; parsing not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-6",
          "sourceLocators": [
            "genai-perf/genai_perf/main.py:40-45",
            "genai-perf/genai_perf/parser.py:742-800",
            "genai-perf/genai_perf/parser.py:803-811",
            "genai-perf/genai_perf/parser.py:818-840"
          ],
          "statement": "The CLI registers profile, analyze, config, create-template, and process-export-files subcommands and dispatches the selected handler after creating configuration.",
          "uncertainty": "Source inspected; CLI not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-7",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_command.py:100-126",
            "genai-perf/genai_perf/config/input/create_config.py:42-54",
            "genai-perf/genai_perf/utils.py:76-79"
          ],
          "statement": "The config subcommand loads a YAML file and parses recognized top-level configuration sections; other non-template subcommands begin with an empty user configuration.",
          "uncertainty": "Source inspected; YAML files not loaded in this review."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-8",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_command.py:131-137",
            "genai-perf/genai_perf/config/input/create_config.py:153-164"
          ],
          "statement": "YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.",
          "uncertainty": "Source inspected; inputs not exercised."
        }
      ],
      "reason": "The CLI and configuration loader accept several input forms.",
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
            "genai-perf/genai_perf/config/input/create_config.py:220-232",
            "genai-perf/genai_perf/config/input/create_config.py:363-372"
          ],
          "statement": "CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.",
          "uncertainty": "Source inspected; combinations not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-2",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/create_config.py:106-129",
            "genai-perf/genai_perf/config/input/create_config.py:42-55"
          ],
          "statement": "For the config subcommand, a truthy nonexempt CLI value requires `--override-config`; exempt fields include file and verbose.",
          "uncertainty": "Source inspected; override combinations not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-3",
          "sourceLocators": [
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
            "genai-perf/genai_perf/config/input/config_defaults.py:80-94",
            "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135",
            "genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109"
          ],
          "statement": "Request-count measurement is the default mode; absent a user-set measurement number, the generated request count is the greater of 10 and twice the selected concurrency.",
          "uncertainty": "Source inspected; generated command not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-4",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_defaults.py:67-77",
            "genai-perf/genai_perf/config/input/config_endpoint.py:173-207"
          ],
          "statement": "The endpoint defaults to Triton/kserve and `localhost:8001`; an explicitly set endpoint type determines service kind, and an unset custom endpoint can be filled from the endpoint-type mapping.",
          "uncertainty": "Source inspected; no server configuration verified."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-5",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_defaults.py:174-178",
            "genai-perf/genai_perf/config/input/config_tokenizer.py:69-79",
            "genai-perf/genai_perf/tokenizer.py:86-97"
          ],
          "statement": "The tokenizer revision defaults to `main` and remote-code trust defaults to false; unless a tokenizer name was set, a nonempty model name is used for tokenizer loading.",
          "uncertainty": "Source inspected; tokenizer loading and remote repository availability not verified."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-6",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_defaults.py:89-94",
            "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135"
          ],
          "statement": "When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.",
          "uncertainty": "Source inspected; measurement not executed."
        }
      ],
      "reason": "Configuration declares defaults and conditional CLI precedence.",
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
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:467-485"
          ],
          "statement": "Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.",
          "uncertainty": "Source inspected; repeated command creation not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-2",
          "sourceLocators": [
            "genai-perf/genai_perf/inputs/inputs.py:43-62"
          ],
          "statement": "Input creation seeds the process random generator from configured random_seed before retrieving and converting input data.",
          "uncertainty": "Source inspected; random outputs not observed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-3",
          "sourceLocators": [
            "genai-perf/genai_perf/subcommand/profile.py:62-89",
            "genai-perf/genai_perf/subcommand/subcommand.py:106-116",
            "genai-perf/genai_perf/subcommand/subcommand.py:147-163"
          ],
          "statement": "When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.",
          "uncertainty": "Source inspected; checkpoint reuse not executed."
        }
      ],
      "reason": "The profile path updates run state and can reuse checkpoints.",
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
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307",
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360",
            "genai-perf/genai_perf/config/input/create_config.py:195-206",
            "genai-perf/genai_perf/parser.py:316-326",
            "genai-perf/genai_perf/parser.py:346-353"
          ],
          "statement": "Endpoint type, URL, custom endpoint, and dynamic-gRPC method settings affect the endpoint and service arguments passed to Perf Analyzer.",
          "uncertainty": "The target server's routes, authorization requirements, and supported method require external server evidence; no request was observed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-2",
          "sourceLocators": [
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368",
            "genai-perf/genai_perf/config/input/create_config.py:257-260",
            "genai-perf/genai_perf/parser.py:439-445",
            "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
          ],
          "statement": "Supplied request headers are forwarded as `-H` arguments to the Perf Analyzer process.",
          "uncertainty": "The source establishes subprocess arguments, not receipt or authorization by an endpoint; verifying transmission requires the Perf Analyzer version and endpoint evidence."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-3",
          "sourceLocators": [
            "genai-perf/genai_perf/subcommand/subcommand.py:196-217",
            "genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37"
          ],
          "statement": "Telemetry collector construction targets configured metrics URLs with a DCGM collector and skips URLs it judges unreachable.",
          "uncertainty": "No exporter or deployed URL was checked; obtaining GPU telemetry requires an accessible, suitable DCGM metrics endpoint, established by deployment evidence."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-4",
          "sourceLocators": [
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147",
            "genai-perf/genai_perf/config/input/config_defaults.py:166-171",
            "genai-perf/genai_perf/inputs/inputs.py:50-74"
          ],
          "statement": "The default artifact root is `./artifacts`; profiling constructs a run-specific directory, writes converted inputs there as `inputs.json`, and passes that file and a profile-export path to Perf Analyzer.",
          "uncertainty": "Source inspected; filesystem writes and final artifacts not observed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-5",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/create_config.py:75-81",
            "genai-perf/genai_perf/tokenizer.py:43-61"
          ],
          "statement": "Tokenizer loading passes the configured name, revision, and trust_remote_code value to `AutoTokenizer.from_pretrained`; enabling trust_remote_code permits a custom-code trust boundary.",
          "uncertainty": "No tokenizer repository or code was inspected; safe repository selection requires owner or repository evidence."
        }
      ],
      "reason": "Profiling writes local artifacts and passes data toward external services.",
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
            "genai-perf/genai_perf/config/input/config_input.py:201-214",
            "genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60",
            "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
          ],
          "statement": "A payload-prefixed path must resolve to an existing file, and a directory used for ordinary file input must contain a JSONL file; missing inputs raise errors.",
          "uncertainty": "Source inspected; invalid paths not exercised."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-2",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_endpoint.py:117-162"
          ],
          "statement": "For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.",
          "uncertainty": "Source inspected; URL validation and endpoint reachability not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-3",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_command.py:199-217"
          ],
          "statement": "Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.",
          "uncertainty": "Source inspected; invalid combinations not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-4",
          "sourceLocators": [
            "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
          ],
          "statement": "Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.",
          "uncertainty": "Source inspected; external process failures not exercised."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-5",
          "sourceLocators": [
            "genai-perf/genai_perf/main.py:40-62"
          ],
          "statement": "The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.",
          "uncertainty": "Source inspected; exit status not observed in execution."
        }
      ],
      "reason": "Source defines validation errors and subprocess failure handling.",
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
            "genai-perf/genai_perf/subcommand/subcommand.py:196-217"
          ],
          "statement": "If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.",
          "uncertainty": "Exporter deployment, reachability, and metric availability require external deployment evidence."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-2",
          "sourceLocators": [
            "genai-perf/genai_perf/config/input/config_tokenizer.py:69-79",
            "genai-perf/genai_perf/subcommand/profile.py:70-82",
            "genai-perf/genai_perf/tokenizer.py:43-61"
          ],
          "statement": "On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.",
          "uncertainty": "No local tokenizer files, network access, or remote repository were verified."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-3",
          "sourceLocators": [
            "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245",
            "genai-perf/genai_perf/config/input/config_defaults.py:80-85",
            "genai-perf/genai_perf/subcommand/subcommand.py:81-101",
            "genai-perf/pyproject.toml:27-73"
          ],
          "statement": "The package declares Python >=3.10,<4 and a `genai-perf` entry point; profiling constructs and executes a `perf_analyzer` command by default, so that binary must be available for this path.",
          "uncertainty": "Package installation, binary availability, and compatible Perf Analyzer version were not verified."
        }
      ],
      "reason": "The CLI delegates to an external binary, tokenizer library, and optional telemetry endpoint.",
      "sourceLocators": [],
      "status": "applicable"
    }
  ],
  "identity": {
    "originalSourceAuthority": {
      "digest": "55138926b3f43b4e0d62bf90c9c759bbd891d0cf79a36041d734b97c22384f8c",
      "kind": "docsfab-original-source-authority",
      "memberCount": 912,
      "membersSha256": "84546122f14c7937abe80366221d894e9ce4f80194c5db11d8bcfda64bc37509",
      "repositoryRevision": "b060a8f93699e8b80e4bd04ab60941dcc1c12793",
      "schemaVersion": 1,
      "scope": "review-tracked-workspace",
      "scopeSha256": "0e2125c12ab4e5771fd91e81544fdb71aed3018b9c5df3206e4c453c647a289a",
      "workspaceSnapshotSha256": "cbd9858eb74a4e34967b2ab85bccd85682c9a0bf4edec23100f5307e0e1229ab"
    },
    "repositoryRevision": "b060a8f93699e8b80e4bd04ab60941dcc1c12793",
    "scopeSha256": "0e2125c12ab4e5771fd91e81544fdb71aed3018b9c5df3206e4c453c647a289a",
    "sourceEvidenceSha256": "a3d99bd14e6aceb443c197767cda338db9bb5c90bd41fcc126703a317640cbc1",
    "sources": [
      {
        "path": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py",
        "sha256": "da85069cbf08af69bdd9bd74d9cf11a2d0893db87a5803ebb3fcf438d2c75e2b"
      },
      {
        "path": "genai-perf/genai_perf/config/input/config_command.py",
        "sha256": "a0948c6e42fb7713fffe19726d33d0fc880e63e41b726e99506ed812f9625b13"
      },
      {
        "path": "genai-perf/genai_perf/config/input/config_defaults.py",
        "sha256": "e6d721119fdf3baa004a35f1acf031f3512fb11b4f50bca6a64636b74f5ca30a"
      },
      {
        "path": "genai-perf/genai_perf/config/input/config_endpoint.py",
        "sha256": "5f19ef92b5528ab926a7ab5d5077afa4f87bd33edb6adbc876da06cff55f7907"
      },
      {
        "path": "genai-perf/genai_perf/config/input/config_input.py",
        "sha256": "80f41714fe03c8174d4925546efa1bbd7afba9be6a1548ec08f306a9eae99f66"
      },
      {
        "path": "genai-perf/genai_perf/config/input/config_perf_analyzer.py",
        "sha256": "dceab623490765611d9b4b0998bbafa87e01b8469354ef92ef5913b3b5e0f296"
      },
      {
        "path": "genai-perf/genai_perf/config/input/config_tokenizer.py",
        "sha256": "569475166cea2a428ecd87b0a8bf3530f539642b9cff525b5fc642e3f3ab6776"
      },
      {
        "path": "genai-perf/genai_perf/config/input/create_config.py",
        "sha256": "2ed1daf1f2a27508b1b76d54f26ed8ac4f567bf0e2da3efa676269d740b7b30f"
      },
      {
        "path": "genai-perf/genai_perf/inputs/inputs.py",
        "sha256": "0043576cfe578fe74ab12da52ea7ed7e57359918428fe4c27a9b1eb9870b4691"
      },
      {
        "path": "genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py",
        "sha256": "ab39118a58ba811d99bdd7610750c2a4ea3558d9627addcdcb8ee8eba4850a95"
      },
      {
        "path": "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py",
        "sha256": "d1912c17506b1482ec4ef9f2a420bc92b892d01e8ad0661cc727d0e64434c62c"
      },
      {
        "path": "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py",
        "sha256": "fa4c269b753cf4b1a195b90184dc34da97f4bd7fa51d87c8064a0cbf1df8e289"
      },
      {
        "path": "genai-perf/genai_perf/main.py",
        "sha256": "1271c2dc076c7c41ee5f0ce47d01f0465f4cb31e273a2303a3ecaabe66990582"
      },
      {
        "path": "genai-perf/genai_perf/parser.py",
        "sha256": "c7d519df3129eaea075ce80b93a1bad8df1da430ac96dfca5ec01613d5d9f69a"
      },
      {
        "path": "genai-perf/genai_perf/subcommand/common.py",
        "sha256": "6584a644f405f8c123e331069fb36b764becad4f689f15c45b81b2d68abe8726"
      },
      {
        "path": "genai-perf/genai_perf/subcommand/profile.py",
        "sha256": "0f762f26d73d3b5c6740c943b9fc472c41724868b0930de635398e7b6ebd7a75"
      },
      {
        "path": "genai-perf/genai_perf/subcommand/subcommand.py",
        "sha256": "49fbe31a3a21ff6ddbe04c464221c8a2fd9d74adbbd6a13217d6e8508720ad24"
      },
      {
        "path": "genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py",
        "sha256": "436f6b34563be9167030f621f57a561eb7c406b734a1c144fbd4490f76800fbd"
      },
      {
        "path": "genai-perf/genai_perf/tokenizer.py",
        "sha256": "28da7c1fd10f09f1a1c46fe271a6e70cbdabec4fcb96e46fbeef91ee137a96e6"
      },
      {
        "path": "genai-perf/genai_perf/utils.py",
        "sha256": "ff2c75cdf4a4701bb8eaf4e9356e898621fd4d79bd634ed587d9ee56813a1fec"
      },
      {
        "path": "genai-perf/pyproject.toml",
        "sha256": "c16442f9a76cdea5242dfe6a3e5ba9d903fbb56b9ba83975763b8da14c964918"
      }
    ],
    "workspaceSnapshotSha256": "cbd9858eb74a4e34967b2ab85bccd85682c9a0bf4edec23100f5307e0e1229ab"
  },
  "kind": "docsfab-source-obligation-ledger",
  "limitations": [
    "Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.",
    "No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified."
  ],
  "schemaVersion": 2
}
~~~~

## Step 3: lint-documentation

~~~~text
{"status":"unavailable","coverage":"Repository-required checks and selected repository-native documentation checks; commands may cover more than the requested pages. This is check execution evidence, not a quality approval.","snapshotSha256":"5e7238a3a4cb3ff46e95cb2c3db2433f4ac76b2c11549636ca8599d119cfc8b8","requiredChecks":[],"checks":[{"status":"unavailable","reason":"No supported native documentation checks were found. Supported entry points are documentation lint/check/link package scripts and documentation check Make targets."}],"templateConformance":{"schemaVersion":1,"kind":"docsfab-template-audit","mappingPolicy":{"id":"docsfab:template-audit-mapping","version":"2","digest":"9cf68be4a4edc6ef0db7ed86cb5a5ea0f838e9d874de344c3751ca77bc73557d"},"catalogDigest":"7b6b8c9bdaa1843294bb016da4a6e75a1d26fac3ca5a5b87861ab160cf7ac23b","scope":{"kind":"focused-set","enumeration":"complete","omittedEntries":0,"limitations":[]},"coverage":{"enumerated":1,"checked":0,"passed":0,"failed":0,"unmapped":1,"refused":0},"pages":[{"path":"genai-perf/README.md","status":"unmapped","reason":"section-index","candidates":[]}],"digest":"f3f02830a74a77a9881330a7add45b10260b09189315fd463cea7facae89dba8"}}
~~~~

## Step 4: provisional-technical-verification

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
        "genai-perf/genai_perf/config/input/create_config.py:106-129",
        "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
        "genai-perf/genai_perf/parser.py:818-888",
        "genai-perf/genai_perf/subcommand/subcommand.py:196-217",
        "genai-perf/genai_perf/subcommand/subcommand.py:81-101",
        "genai-perf/genai_perf/tokenizer.py:43-61",
        "genai-perf/pyproject.toml:27-73"
      ],
      "path": "genai-perf/README.md",
      "reason": "Reviewed 1 of 27 tracked Markdown pages, not the whole documentation set. Compared this page with the admitted source; commands, external services, and delivery behavior were not tested. Repository discovery remains incomplete.",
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
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:370-378",
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:75-92",
              "genai-perf/genai_perf/parser.py:845-852",
              "genai-perf/genai_perf/parser.py:879-888"
            ],
            "statement": "Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.",
            "uncertainty": "Source inspected; downstream argument acceptance not tested."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-10",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/main.py:40-45",
              "genai-perf/genai_perf/parser.py:742-800",
              "genai-perf/genai_perf/parser.py:803-811",
              "genai-perf/genai_perf/parser.py:818-840"
            ],
            "statement": "The CLI registers profile, analyze, config, create-template, and process-export-files subcommands and dispatches the selected handler after creating configuration.",
            "uncertainty": "Source inspected; CLI not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-11",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:100-126",
              "genai-perf/genai_perf/config/input/create_config.py:42-54",
              "genai-perf/genai_perf/utils.py:76-79"
            ],
            "statement": "The config subcommand loads a YAML file and parses recognized top-level configuration sections; other non-template subcommands begin with an empty user configuration.",
            "uncertainty": "Source inspected; YAML files not loaded in this review."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-12",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:131-137",
              "genai-perf/genai_perf/config/input/create_config.py:153-164"
            ],
            "statement": "YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.",
            "uncertainty": "Source inspected; inputs not exercised."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-2",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "For ordinary directory input, the retriever reads its `*.jsonl` files and raises an error if none exist.",
            "uncertainty": "file_input_retriever.py:93-104 was inspected; no directory was read."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "For nonblank ordinary JSONL lines, the retriever accepts `text_input` as an alternative to `text`, and also reads `image`; truthy `text` and `text_input` together raise an error.",
            "uncertainty": "file_input_retriever.py:152-176 was inspected; input was not processed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-4",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_input.py:152-162",
              "genai-perf/genai_perf/config/input/config_input.py:178-210",
              "genai-perf/genai_perf/parser.py:160-168",
              "genai-perf/genai_perf/parser.py:448-464"
            ],
            "statement": "Input-file processing distinguishes an existing file or directory, a `synthetic:` prefix, and a `payload:` prefix; a payload-prefixed value is resolved to a file after the colon.",
            "uncertainty": "Source inspected; paths and payload files not exercised."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "conflicting",
            "id": "FACT-5",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
            ],
            "statement": "A payload file is parsed one nonblank line at a time as a JSON value; the README's multiline objects and inline comment are not valid lines for this parser.",
            "uncertainty": "payload_input_retriever.py:112-125 was inspected; the README example was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-6",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
            ],
            "statement": "A payload entry can use `text` or `text_input`; if neither has a truthy value, the retriever generates a synthetic prompt.",
            "uncertainty": "payload_input_retriever.py:151-175 was inspected; prompt generation was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-7",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
            ],
            "statement": "A truthy payload `output_length` is placed in optional request data as `max_tokens`.",
            "uncertainty": "payload_input_retriever.py:212-225 was inspected; payload conversion was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-8",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:248-255",
              "genai-perf/genai_perf/parser.py:419-425",
              "genai-perf/genai_perf/subcommand/common.py:60-104"
            ],
            "statement": "Repeated `--extra-inputs` accepts JSON-object strings and single-colon name/value strings; nonempty parsed inputs are assigned to configuration.",
            "uncertainty": "common.py:60-104 and create_config.py:248-255 were inspected; parsing was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:248-255",
              "genai-perf/genai_perf/parser.py:419-425",
              "genai-perf/genai_perf/subcommand/common.py:60-104"
            ],
            "statement": "A bare `--extra-inputs` name without a colon is assigned a null value.",
            "uncertainty": "common.py:63-69 was inspected; parsing was not executed."
          }
        ],
        "reason": "The CLI and configuration loader accept several input forms.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "defaults-and-overrides",
        "facts": [
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:220-232",
              "genai-perf/genai_perf/config/input/create_config.py:363-372"
            ],
            "statement": "CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.",
            "uncertainty": "Source inspected; combinations not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-14",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:106-129",
              "genai-perf/genai_perf/config/input/create_config.py:42-55"
            ],
            "statement": "For the config subcommand, a truthy nonexempt CLI value requires `--override-config`; exempt fields include file and verbose.",
            "uncertainty": "Source inspected; override combinations not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-15",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-94",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109"
            ],
            "statement": "Request-count measurement is the default mode.",
            "uncertainty": "config_defaults.py:89-94 was inspected; no profile ran."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-16",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-94",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109"
            ],
            "statement": "Without a user-set measurement number, the generated request count is the greater of 10 and twice the selected concurrency, rather than always 10.",
            "uncertainty": "perf_analyzer_config.py:380-414 was inspected; no command was generated."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-17",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:67-77",
              "genai-perf/genai_perf/config/input/config_endpoint.py:173-207"
            ],
            "statement": "The default endpoint type is `kserve`, with Triton service kind; the default URL is `localhost:8001`, not `None` as the README's URL option states.",
            "uncertainty": "config_defaults.py:67-77 and config_endpoint.py:173-186 were inspected; no server was checked."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-18",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:67-77",
              "genai-perf/genai_perf/config/input/config_endpoint.py:173-207"
            ],
            "statement": "An explicitly set endpoint type determines service kind; an unset custom endpoint can be filled from the endpoint-type mapping.",
            "uncertainty": "config_endpoint.py:173-207 was inspected; no endpoint was contacted."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-19",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:174-178",
              "genai-perf/genai_perf/config/input/config_tokenizer.py:69-79",
              "genai-perf/genai_perf/tokenizer.py:86-97"
            ],
            "statement": "The tokenizer revision defaults to `main` and remote-code trust defaults to false; unless a tokenizer name was set, a nonempty model name is used for tokenizer loading.",
            "uncertainty": "Source inspected; tokenizer loading and remote repository availability not verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:89-94",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135"
            ],
            "statement": "When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.",
            "uncertainty": "Source inspected; measurement not executed."
          }
        ],
        "reason": "Configuration declares defaults and conditional CLI precedence.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-21",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:467-485"
            ],
            "statement": "Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.",
            "uncertainty": "Source inspected; repeated command creation not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-22",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/inputs.py:43-62"
            ],
            "statement": "Input creation seeds the process random generator from configured random_seed before retrieving and converting input data.",
            "uncertainty": "Source inspected; random outputs not observed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/profile.py:62-89",
              "genai-perf/genai_perf/subcommand/subcommand.py:106-116",
              "genai-perf/genai_perf/subcommand/subcommand.py:147-163"
            ],
            "statement": "When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.",
            "uncertainty": "Source inspected; checkpoint reuse not executed."
          }
        ],
        "reason": "The profile path updates run state and can reuse checkpoints.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-24",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307",
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360",
              "genai-perf/genai_perf/config/input/create_config.py:195-206",
              "genai-perf/genai_perf/parser.py:316-326",
              "genai-perf/genai_perf/parser.py:346-353"
            ],
            "statement": "Endpoint type, URL, custom endpoint, and dynamic-gRPC method settings affect arguments passed to Perf Analyzer.",
            "uncertainty": "perf_analyzer_config.py:276-307,350-360 was inspected; no request was observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307",
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360",
              "genai-perf/genai_perf/config/input/create_config.py:195-206",
              "genai-perf/genai_perf/parser.py:316-326",
              "genai-perf/genai_perf/parser.py:346-353"
            ],
            "statement": "When a configured route or dynamic-gRPC method is used, the target server must provide the corresponding route or method; deployed support requires target-server evidence.",
            "uncertainty": "perf_analyzer_config.py:276-307,350-360 establishes arguments only; target-server routes and methods were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-26",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368",
              "genai-perf/genai_perf/config/input/create_config.py:257-260",
              "genai-perf/genai_perf/parser.py:439-445",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
            ],
            "statement": "Supplied headers are forwarded as `-H` arguments to the Perf Analyzer process.",
            "uncertainty": "perf_analyzer_config.py:362-368 and subcommand.py:81-101 were inspected; transmission was not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368",
              "genai-perf/genai_perf/config/input/create_config.py:257-260",
              "genai-perf/genai_perf/parser.py:439-445",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
            ],
            "statement": "When using an authorization header, successful endpoint authorization depends on the target server accepting that credential; the server's requirements and acceptance need endpoint evidence.",
            "uncertainty": "perf_analyzer_config.py:362-368 establishes subprocess arguments only; endpoint authorization was not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-28",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:196-217",
              "genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37"
            ],
            "statement": "GPU telemetry collection uses a DCGM metrics collector for configured metrics URLs.",
            "uncertainty": "subcommand.py:196-213 was inspected; no exporter was contacted."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "conflicting",
            "id": "FACT-29",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:196-217",
              "genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37"
            ],
            "statement": "Unreachable configured metrics URLs are skipped; the source does not require the DCGM Exporter to run on the same machine as the inference server, contrary to the README's unconditional placement requirement.",
            "uncertainty": "subcommand.py:205-217 was inspected; deployment placement and reachability were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-30",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147",
              "genai-perf/genai_perf/config/input/config_defaults.py:166-171",
              "genai-perf/genai_perf/inputs/inputs.py:50-74"
            ],
            "statement": "The default artifact root is `./artifacts`, and profiling constructs a run-specific artifact directory.",
            "uncertainty": "config_defaults.py:166-171 and perf_analyzer_config.py:107-123 were inspected; directories were not created."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-31",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147",
              "genai-perf/genai_perf/config/input/config_defaults.py:166-171",
              "genai-perf/genai_perf/inputs/inputs.py:50-74"
            ],
            "statement": "Profiling writes converted input data as `inputs.json` in the run directory and passes that file and a profile-export path to Perf Analyzer.",
            "uncertainty": "inputs.py:50-74 and perf_analyzer_config.py:139-147 were inspected; files were not written."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-32",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:75-81",
              "genai-perf/genai_perf/tokenizer.py:43-61"
            ],
            "statement": "Tokenizer loading passes the configured name, revision, and trust_remote_code value to `AutoTokenizer.from_pretrained`; enabling trust_remote_code permits a custom-code trust boundary.",
            "uncertainty": "No tokenizer repository or code was inspected; safe repository selection requires owner or repository evidence."
          }
        ],
        "reason": "Profiling writes local artifacts and passes data toward external services.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-33",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_input.py:201-214",
              "genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "A payload-prefixed path must resolve to an existing file; a missing payload file raises an error.",
            "uncertainty": "config_input.py:201-214 was inspected; invalid paths were not exercised."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-34",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_input.py:201-214",
              "genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "A directory used for ordinary file input must contain a `*.jsonl` file or retrieval raises an error.",
            "uncertainty": "file_input_retriever.py:93-104 was inspected; empty directories were not exercised."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-35",
            "issueIds": [
              "TECH-011"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_endpoint.py:117-162"
            ],
            "statement": "For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.",
            "uncertainty": "Source inspected; URL validation and endpoint reachability not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-36",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:199-217"
            ],
            "statement": "Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.",
            "uncertainty": "Source inspected; invalid combinations not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-37",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
            ],
            "statement": "Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.",
            "uncertainty": "Source inspected; external process failures not exercised."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-38",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/main.py:40-62"
            ],
            "statement": "The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.",
            "uncertainty": "Source inspected; exit status not observed in execution."
          }
        ],
        "reason": "Source defines validation errors and subprocess failure handling.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-39",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:196-217"
            ],
            "statement": "If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.",
            "uncertainty": "Exporter deployment, reachability, and metric availability require external deployment evidence."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-40",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_tokenizer.py:69-79",
              "genai-perf/genai_perf/subcommand/profile.py:70-82",
              "genai-perf/genai_perf/tokenizer.py:43-61"
            ],
            "statement": "On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.",
            "uncertainty": "No local tokenizer files, network access, or remote repository were verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-41",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-85",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101",
              "genai-perf/pyproject.toml:27-73"
            ],
            "statement": "The package declares Python >=3.10,<4 and a `genai-perf` entry point.",
            "uncertainty": "pyproject.toml:27-73 was inspected; installation was not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-42",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-85",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101",
              "genai-perf/pyproject.toml:27-73"
            ],
            "statement": "For profiling that runs Perf Analyzer, the constructed command uses `perf_analyzer` by default; that executable must be available in the execution environment.",
            "uncertainty": "perf_analyzer_config.py:239-245 and subcommand.py:81-101 were inspected; binary availability and version were not verified."
          }
        ],
        "reason": "The CLI delegates to an external binary, tokenizer library, and optional telemetry endpoint.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.",
      "No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:370-378; genai-perf/genai_perf/config/generate/perf_analyzer_config.py:75-92; genai-perf/genai_perf/config/input/config_command.py:131-137; genai-perf/genai_perf/config/input/create_config.py:153-164; genai-perf/genai_perf/config/input/create_config.py:248-255; genai-perf/genai_perf/parser.py:419-425; genai-perf/genai_perf/parser.py:845-852; genai-perf/genai_perf/parser.py:879-888; genai-perf/genai_perf/subcommand/common.py:60-104",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-1 (omitted): Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.\nQualification: Source inspected; downstream argument acceptance not tested.\n\nFact FACT-12 (omitted): YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.\nQualification: Source inspected; inputs not exercised.\n\nFact FACT-9 (omitted): A bare `--extra-inputs` name without a colon is assigned a null value.\nQualification: common.py:63-69 was inspected; parsing was not executed.",
        "id": "TECH-001",
        "location": "genai-perf/README.md:576",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.\nQualification: Source inspected; downstream argument acceptance not tested.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-12 (omitted): YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.\nQualification: Source inspected; inputs not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): A bare `--extra-inputs` name without a colon is assigned a null value.\nQualification: common.py:63-69 was inspected; parsing was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176; genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76; genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-3 (omitted): For nonblank ordinary JSONL lines, the retriever accepts `text_input` as an alternative to `text`, and also reads `image`; truthy `text` and `text_input` together raise an error.\nQualification: file_input_retriever.py:152-176 was inspected; input was not processed.",
        "id": "TECH-002",
        "location": "genai-perf/README.md:729",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): For nonblank ordinary JSONL lines, the retriever accepts `text_input` as an alternative to `text`, and also reads `image`; truthy `text` and `text_input` together raise an error.\nQualification: file_input_retriever.py:152-176 was inspected; input was not processed.",
        "severity": "major"
      },
      {
        "category": "example_validity",
        "evidence": {
          "locator": "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130; genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175; genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225; genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-5 (conflicting): A payload file is parsed one nonblank line at a time as a JSON value; the README's multiline objects and inline comment are not valid lines for this parser.\nQualification: payload_input_retriever.py:112-125 was inspected; the README example was not executed.\n\nFact FACT-7 (omitted): A truthy payload `output_length` is placed in optional request data as `max_tokens`.\nQualification: payload_input_retriever.py:212-225 was inspected; payload conversion was not executed.",
        "id": "TECH-003",
        "location": "genai-perf/README.md:378-399",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-5 (conflicting): A payload file is parsed one nonblank line at a time as a JSON value; the README's multiline objects and inline comment are not valid lines for this parser.\nQualification: payload_input_retriever.py:112-125 was inspected; the README example was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-7 (omitted): A truthy payload `output_length` is placed in optional request data as `max_tokens`.\nQualification: payload_input_retriever.py:212-225 was inspected; payload conversion was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414; genai-perf/genai_perf/config/input/config_defaults.py:80-94; genai-perf/genai_perf/config/input/config_defaults.py:89-94; genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135; genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109; genai-perf/genai_perf/config/input/create_config.py:220-232; genai-perf/genai_perf/config/input/create_config.py:363-372",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-13 (omitted): CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.\nQualification: Source inspected; combinations not executed.\n\nFact FACT-16 (conflicting): Without a user-set measurement number, the generated request count is the greater of 10 and twice the selected concurrency, rather than always 10.\nQualification: perf_analyzer_config.py:380-414 was inspected; no command was generated.\n\nFact FACT-20 (omitted): When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.\nQualification: Source inspected; measurement not executed.",
        "id": "TECH-004",
        "location": "genai-perf/README.md:829",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.\nQualification: Source inspected; combinations not executed.\n\nCorrect the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-16 (conflicting): Without a user-set measurement number, the generated request count is the greater of 10 and twice the selected concurrency, rather than always 10.\nQualification: perf_analyzer_config.py:380-414 was inspected; no command was generated.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.\nQualification: Source inspected; measurement not executed.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/input/config_defaults.py:67-77; genai-perf/genai_perf/config/input/config_endpoint.py:173-207",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-17 (conflicting): The default endpoint type is `kserve`, with Triton service kind; the default URL is `localhost:8001`, not `None` as the README's URL option states.\nQualification: config_defaults.py:67-77 and config_endpoint.py:173-186 were inspected; no server was checked.",
        "id": "TECH-005",
        "location": "genai-perf/README.md:641-644",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-17 (conflicting): The default endpoint type is `kserve`, with Triton service kind; the default URL is `localhost:8001`, not `None` as the README's URL option states.\nQualification: config_defaults.py:67-77 and config_endpoint.py:173-186 were inspected; no server was checked.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147; genai-perf/genai_perf/config/generate/perf_analyzer_config.py:467-485; genai-perf/genai_perf/config/input/config_defaults.py:166-171; genai-perf/genai_perf/inputs/inputs.py:50-74; genai-perf/genai_perf/subcommand/profile.py:62-89; genai-perf/genai_perf/subcommand/subcommand.py:106-116; genai-perf/genai_perf/subcommand/subcommand.py:147-163",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-21 (omitted): Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.\nQualification: Source inspected; repeated command creation not executed.\n\nFact FACT-23 (omitted): When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.\nQualification: Source inspected; checkpoint reuse not executed.\n\nFact FACT-31 (omitted): Profiling writes converted input data as `inputs.json` in the run directory and passes that file and a profile-export path to Perf Analyzer.\nQualification: inputs.py:50-74 and perf_analyzer_config.py:139-147 were inspected; files were not written.",
        "id": "TECH-006",
        "location": "genai-perf/README.md:856",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.\nQualification: Source inspected; repeated command creation not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.\nQualification: Source inspected; checkpoint reuse not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-31 (omitted): Profiling writes converted input data as `inputs.json` in the run directory and passes that file and a profile-export path to Perf Analyzer.\nQualification: inputs.py:50-74 and perf_analyzer_config.py:139-147 were inspected; files were not written.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307; genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360; genai-perf/genai_perf/config/input/create_config.py:195-206; genai-perf/genai_perf/parser.py:316-326; genai-perf/genai_perf/parser.py:346-353",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-25 (omitted): When a configured route or dynamic-gRPC method is used, the target server must provide the corresponding route or method; deployed support requires target-server evidence.\nQualification: perf_analyzer_config.py:276-307,350-360 establishes arguments only; target-server routes and methods were not verified.",
        "id": "TECH-007",
        "location": "genai-perf/README.md:622-650",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): When a configured route or dynamic-gRPC method is used, the target server must provide the corresponding route or method; deployed support requires target-server evidence.\nQualification: perf_analyzer_config.py:276-307,350-360 establishes arguments only; target-server routes and methods were not verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368; genai-perf/genai_perf/config/input/create_config.py:257-260; genai-perf/genai_perf/parser.py:439-445; genai-perf/genai_perf/subcommand/subcommand.py:81-101",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-27 (omitted): When using an authorization header, successful endpoint authorization depends on the target server accepting that credential; the server's requirements and acceptance need endpoint evidence.\nQualification: perf_analyzer_config.py:362-368 establishes subprocess arguments only; endpoint authorization was not verified.",
        "id": "TECH-008",
        "location": "genai-perf/README.md:468-476",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): When using an authorization header, successful endpoint authorization depends on the target server accepting that credential; the server's requirements and acceptance need endpoint evidence.\nQualification: perf_analyzer_config.py:362-368 establishes subprocess arguments only; endpoint authorization was not verified.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "genai-perf/genai_perf/subcommand/subcommand.py:196-217; genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-29 (conflicting): Unreachable configured metrics URLs are skipped; the source does not require the DCGM Exporter to run on the same machine as the inference server, contrary to the README's unconditional placement requirement.\nQualification: subcommand.py:205-217 was inspected; deployment placement and reachability were not verified.\n\nFact FACT-39 (omitted): If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.\nQualification: Exporter deployment, reachability, and metric availability require external deployment evidence.",
        "id": "TECH-009",
        "location": "genai-perf/README.md:505-509",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-29 (conflicting): Unreachable configured metrics URLs are skipped; the source does not require the DCGM Exporter to run on the same machine as the inference server, contrary to the README's unconditional placement requirement.\nQualification: subcommand.py:205-217 was inspected; deployment placement and reachability were not verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-39 (omitted): If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.\nQualification: Exporter deployment, reachability, and metric availability require external deployment evidence.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/input/config_command.py:199-217; genai-perf/genai_perf/config/input/config_input.py:201-214; genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60; genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-33 (omitted): A payload-prefixed path must resolve to an existing file; a missing payload file raises an error.\nQualification: config_input.py:201-214 was inspected; invalid paths were not exercised.\n\nFact FACT-34 (omitted): A directory used for ordinary file input must contain a `*.jsonl` file or retrieval raises an error.\nQualification: file_input_retriever.py:93-104 was inspected; empty directories were not exercised.\n\nFact FACT-36 (omitted): Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.\nQualification: Source inspected; invalid combinations not executed.",
        "id": "TECH-010",
        "location": "genai-perf/README.md:729-737",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-33 (omitted): A payload-prefixed path must resolve to an existing file; a missing payload file raises an error.\nQualification: config_input.py:201-214 was inspected; invalid paths were not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-34 (omitted): A directory used for ordinary file input must contain a `*.jsonl` file or retrieval raises an error.\nQualification: file_input_retriever.py:93-104 was inspected; empty directories were not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-36 (omitted): Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.\nQualification: Source inspected; invalid combinations not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/input/config_endpoint.py:117-162",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-35 (omitted): For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.\nQualification: Source inspected; URL validation and endpoint reachability not executed.",
        "id": "TECH-011",
        "location": "genai-perf/README.md:630-635",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-35 (omitted): For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.\nQualification: Source inspected; URL validation and endpoint reachability not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245; genai-perf/genai_perf/config/input/config_defaults.py:80-85; genai-perf/genai_perf/config/input/config_tokenizer.py:69-79; genai-perf/genai_perf/main.py:40-62; genai-perf/genai_perf/subcommand/profile.py:70-82; genai-perf/genai_perf/subcommand/subcommand.py:81-101; genai-perf/genai_perf/tokenizer.py:43-61; genai-perf/pyproject.toml:27-73",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-37 (omitted): Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.\nQualification: Source inspected; external process failures not exercised.\n\nFact FACT-38 (omitted): The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.\nQualification: Source inspected; exit status not observed in execution.\n\nFact FACT-40 (omitted): On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.\nQualification: No local tokenizer files, network access, or remote repository were verified.\n\nFact FACT-42 (omitted): For profiling that runs Perf Analyzer, the constructed command uses `perf_analyzer` by default; that executable must be available in the execution environment.\nQualification: perf_analyzer_config.py:239-245 and subcommand.py:81-101 were inspected; binary availability and version were not verified.",
        "id": "TECH-012",
        "location": "genai-perf/README.md:155-164",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-37 (omitted): Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.\nQualification: Source inspected; external process failures not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-38 (omitted): The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.\nQualification: Source inspected; exit status not observed in execution.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-40 (omitted): On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.\nQualification: No local tokenizer files, network access, or remote repository were verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-42 (omitted): For profiling that runs Perf Analyzer, the constructed command uses `perf_analyzer` by default; that executable must be available in the execution environment.\nQualification: perf_analyzer_config.py:239-245 and subcommand.py:81-101 were inspected; binary availability and version were not verified.",
        "severity": "major"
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
        "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
        "genai-perf/genai_perf/config/input/create_config.py:106-129",
        "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-176",
        "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-225",
        "genai-perf/genai_perf/parser.py:818-888",
        "genai-perf/genai_perf/subcommand/profile.py:62-89",
        "genai-perf/genai_perf/subcommand/subcommand.py:81-217",
        "genai-perf/pyproject.toml:27-73"
      ],
      "path": "genai-perf/README.md",
      "reason": "Reviewed 1 of 27 tracked Markdown pages, not the whole documentation set. Compared this page with admitted source. Commands and external services were not run; repository discovery remains incomplete.",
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
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:370-378",
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:75-92",
              "genai-perf/genai_perf/parser.py:845-852",
              "genai-perf/genai_perf/parser.py:879-888"
            ],
            "statement": "Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.",
            "uncertainty": "Source inspected; downstream argument acceptance not tested."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-10",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:248-255",
              "genai-perf/genai_perf/parser.py:419-425",
              "genai-perf/genai_perf/subcommand/common.py:60-104"
            ],
            "statement": "A bare `--extra-inputs` name without a colon is assigned a null value.",
            "uncertainty": "common.py:63-69 was inspected; parsing was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-11",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/main.py:40-45",
              "genai-perf/genai_perf/parser.py:742-800",
              "genai-perf/genai_perf/parser.py:803-811",
              "genai-perf/genai_perf/parser.py:818-840"
            ],
            "statement": "The CLI registers profile, analyze, config, create-template, and process-export-files subcommands and dispatches the selected handler after creating configuration.",
            "uncertainty": "Source inspected; CLI not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-12",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:100-126",
              "genai-perf/genai_perf/config/input/create_config.py:42-54",
              "genai-perf/genai_perf/utils.py:76-79"
            ],
            "statement": "The config subcommand loads YAML and parses recognized top-level configuration sections.",
            "uncertainty": "create_config.py:47-54 and config_command.py:100-126 were inspected; YAML was not loaded."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:100-126",
              "genai-perf/genai_perf/config/input/create_config.py:42-54",
              "genai-perf/genai_perf/utils.py:76-79"
            ],
            "statement": "Other non-template subcommands begin with an empty user configuration.",
            "uncertainty": "create_config.py:44-53 was inspected; subcommands were not run."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-14",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:131-137",
              "genai-perf/genai_perf/config/input/create_config.py:153-164"
            ],
            "statement": "YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.",
            "uncertainty": "Source inspected; inputs not exercised."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-2",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "For ordinary directory input, the retriever reads `*.jsonl` files and raises an error if none exist.",
            "uncertainty": "file_input_retriever.py:93-104 was inspected; directory retrieval was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "For nonblank ordinary JSONL lines, `text_input` is accepted instead of `text`; truthy values for both raise an error.",
            "uncertainty": "file_input_retriever.py:152-170 was inspected; input was not processed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-4",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "Ordinary JSONL input also reads an `image` value.",
            "uncertainty": "file_input_retriever.py:172-175 was inspected; input was not processed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-5",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_input.py:152-162",
              "genai-perf/genai_perf/config/input/config_input.py:178-210",
              "genai-perf/genai_perf/parser.py:160-168",
              "genai-perf/genai_perf/parser.py:448-464"
            ],
            "statement": "Input-file processing distinguishes an existing file or directory, a `synthetic:` prefix, and a `payload:` prefix; a payload-prefixed value is resolved to a file after the colon.",
            "uncertainty": "Source inspected; paths and payload files not exercised."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "conflicting",
            "id": "FACT-6",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
            ],
            "statement": "The payload retriever parses each nonblank file line individually as JSON; the README's multiline objects and inline comment do not form valid lines for this parser.",
            "uncertainty": "payload_input_retriever.py:112-125 and utils.py:88-107 were inspected; the example was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-7",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
            ],
            "statement": "A payload entry uses `text` or `text_input`, generating a synthetic prompt if neither has a truthy value.",
            "uncertainty": "payload_input_retriever.py:151-175 was inspected; prompt generation was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-8",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225",
              "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257"
            ],
            "statement": "A truthy payload `output_length` is placed in optional request data as `max_tokens`.",
            "uncertainty": "payload_input_retriever.py:212-225 was inspected; conversion was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-9",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:248-255",
              "genai-perf/genai_perf/parser.py:419-425",
              "genai-perf/genai_perf/subcommand/common.py:60-104"
            ],
            "statement": "Repeated `--extra-inputs` accepts JSON-object strings or single-colon name/value strings; nonempty parsed inputs are assigned to configuration.",
            "uncertainty": "common.py:60-104 and create_config.py:248-255 were inspected; parsing was not executed."
          }
        ],
        "reason": "The CLI and configuration loader accept several input forms.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "defaults-and-overrides",
        "facts": [
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:220-232",
              "genai-perf/genai_perf/config/input/create_config.py:363-372"
            ],
            "statement": "CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.",
            "uncertainty": "Source inspected; combinations not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-16",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:106-129",
              "genai-perf/genai_perf/config/input/create_config.py:42-55"
            ],
            "statement": "For the config subcommand, a truthy nonexempt CLI value requires `--override-config`; exempt fields include file and verbose.",
            "uncertainty": "Source inspected; override combinations not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-17",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-94",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109"
            ],
            "statement": "Request-count measurement is the default mode.",
            "uncertainty": "config_defaults.py:89-94 was inspected; profiling was not run."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-18",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-94",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109"
            ],
            "statement": "Without a user-set measurement number, the generated request count is the greater of 10 and twice the configured concurrency value; the calculation uses zero if no concurrency value is selected.",
            "uncertainty": "perf_analyzer_config.py:380-414 was inspected; no command was generated."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-19",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:67-77",
              "genai-perf/genai_perf/config/input/config_endpoint.py:173-207"
            ],
            "statement": "The default endpoint type is `kserve` and the default service kind is Triton.",
            "uncertainty": "config_defaults.py:67-77 and config_endpoint.py:173-186 were inspected; no server was checked."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-20",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:67-77",
              "genai-perf/genai_perf/config/input/config_endpoint.py:173-207"
            ],
            "statement": "The default endpoint URL is `localhost:8001`, rather than the README URL option's stated `None`.",
            "uncertainty": "config_defaults.py:76 and config_endpoint.py:173-186 were inspected; no server was checked."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-21",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:67-77",
              "genai-perf/genai_perf/config/input/config_endpoint.py:173-207"
            ],
            "statement": "An explicitly set endpoint type determines service kind; an unset custom endpoint can be filled from the endpoint-type mapping.",
            "uncertainty": "config_endpoint.py:173-207 was inspected; no endpoint was contacted."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-22",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:174-178",
              "genai-perf/genai_perf/config/input/config_tokenizer.py:69-79",
              "genai-perf/genai_perf/tokenizer.py:86-97"
            ],
            "statement": "The tokenizer revision defaults to `main` and remote-code trust defaults to false; unless a tokenizer name was set, a nonempty model name is used for tokenizer loading.",
            "uncertainty": "Source inspected; tokenizer loading and remote repository availability not verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_defaults.py:89-94",
              "genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135"
            ],
            "statement": "When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.",
            "uncertainty": "Source inspected; measurement not executed."
          }
        ],
        "reason": "Configuration declares defaults and conditional CLI precedence.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:467-485"
            ],
            "statement": "Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.",
            "uncertainty": "Source inspected; repeated command creation not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/inputs/inputs.py:43-62"
            ],
            "statement": "Input creation seeds the process random generator from configured random_seed before retrieving and converting input data.",
            "uncertainty": "Source inspected; random outputs not observed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/profile.py:62-89",
              "genai-perf/genai_perf/subcommand/subcommand.py:106-116",
              "genai-perf/genai_perf/subcommand/subcommand.py:147-163"
            ],
            "statement": "When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.",
            "uncertainty": "Source inspected; checkpoint reuse not executed."
          }
        ],
        "reason": "The profile path updates run state and can reuse checkpoints.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-27",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307",
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360",
              "genai-perf/genai_perf/config/input/create_config.py:195-206",
              "genai-perf/genai_perf/parser.py:316-326",
              "genai-perf/genai_perf/parser.py:346-353"
            ],
            "statement": "Endpoint type, URL, custom endpoint, and dynamic-gRPC method settings affect arguments passed to Perf Analyzer.",
            "uncertainty": "perf_analyzer_config.py:276-307 and 350-360 were inspected; no request was observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-28",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307",
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360",
              "genai-perf/genai_perf/config/input/create_config.py:195-206",
              "genai-perf/genai_perf/parser.py:316-326",
              "genai-perf/genai_perf/parser.py:346-353"
            ],
            "statement": "When a configured route or dynamic-gRPC method is used, the target server must provide that route or method; deployed support requires target-server evidence.",
            "uncertainty": "perf_analyzer_config.py:276-307 and 350-360 establish arguments only; target-server routes and methods were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-29",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368",
              "genai-perf/genai_perf/config/input/create_config.py:257-260",
              "genai-perf/genai_perf/parser.py:439-445",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
            ],
            "statement": "Supplied headers are forwarded as `-H` arguments to the Perf Analyzer process.",
            "uncertainty": "perf_analyzer_config.py:362-368 and subcommand.py:81-101 were inspected; transmission was not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-30",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368",
              "genai-perf/genai_perf/config/input/create_config.py:257-260",
              "genai-perf/genai_perf/parser.py:439-445",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
            ],
            "statement": "When using an authorization header, successful endpoint authorization depends on the target server accepting the credential; its requirements and acceptance need endpoint evidence.",
            "uncertainty": "perf_analyzer_config.py:362-368 establishes subprocess arguments only; endpoint authorization was not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-31",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:196-217",
              "genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37"
            ],
            "statement": "GPU telemetry collection constructs a DCGM metrics collector for configured metrics URLs.",
            "uncertainty": "subcommand.py:196-213 was inspected; no exporter was contacted."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "conflicting",
            "id": "FACT-32",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:196-217",
              "genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37"
            ],
            "statement": "Unreachable configured metrics URLs are skipped; the collector code does not impose the README's same-machine placement requirement.",
            "uncertainty": "subcommand.py:205-217 was inspected; deployment placement and reachability were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-33",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147",
              "genai-perf/genai_perf/config/input/config_defaults.py:166-171",
              "genai-perf/genai_perf/inputs/inputs.py:50-74"
            ],
            "statement": "The default artifact root is `./artifacts`, and profiling constructs a run-specific directory.",
            "uncertainty": "config_defaults.py:166-171 and perf_analyzer_config.py:107-123 were inspected; directories were not created."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-34",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147",
              "genai-perf/genai_perf/config/input/config_defaults.py:166-171",
              "genai-perf/genai_perf/inputs/inputs.py:50-74"
            ],
            "statement": "On a profile run that generates inputs, converted input data is written as `inputs.json` in the run directory; its path and a profile-export path are passed to Perf Analyzer.",
            "uncertainty": "inputs.py:50-74, profile.py:70-82 and perf_analyzer_config.py:139-147 were inspected; files were not written."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-35",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/create_config.py:75-81",
              "genai-perf/genai_perf/tokenizer.py:43-61"
            ],
            "statement": "Tokenizer loading passes the configured name, revision, and trust_remote_code value to `AutoTokenizer.from_pretrained`; enabling trust_remote_code permits a custom-code trust boundary.",
            "uncertainty": "No tokenizer repository or code was inspected; safe repository selection requires owner or repository evidence."
          }
        ],
        "reason": "Profiling writes local artifacts and passes data toward external services.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-36",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_input.py:201-214",
              "genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "A payload-prefixed path must resolve to an existing file; a missing payload file raises an error.",
            "uncertainty": "config_input.py:201-210 was inspected; invalid paths were not exercised."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-37",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_input.py:201-214",
              "genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60",
              "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104"
            ],
            "statement": "An ordinary input directory must contain a `*.jsonl` file or retrieval raises an error.",
            "uncertainty": "file_input_retriever.py:93-104 was inspected; empty directories were not exercised."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-38",
            "issueIds": [
              "TECH-011"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_endpoint.py:117-162"
            ],
            "statement": "For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.",
            "uncertainty": "Source inspected; URL validation and endpoint reachability not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-39",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_command.py:199-217"
            ],
            "statement": "Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.",
            "uncertainty": "Source inspected; invalid combinations not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-40",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101"
            ],
            "statement": "Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.",
            "uncertainty": "Source inspected; external process failures not exercised."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-41",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/main.py:40-62"
            ],
            "statement": "The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.",
            "uncertainty": "Source inspected; exit status not observed in execution."
          }
        ],
        "reason": "Source defines validation errors and subprocess failure handling.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-42",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/subcommand/subcommand.py:196-217"
            ],
            "statement": "If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.",
            "uncertainty": "Exporter deployment, reachability, and metric availability require external deployment evidence."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-43",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/input/config_tokenizer.py:69-79",
              "genai-perf/genai_perf/subcommand/profile.py:70-82",
              "genai-perf/genai_perf/tokenizer.py:43-61"
            ],
            "statement": "On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.",
            "uncertainty": "No local tokenizer files, network access, or remote repository were verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-44",
            "issueIds": [],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-85",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101",
              "genai-perf/pyproject.toml:27-73"
            ],
            "statement": "The package declares Python >=3.10,<4 and a `genai-perf` entry point.",
            "uncertainty": "pyproject.toml:27-73 was inspected; installation was not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-45",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245",
              "genai-perf/genai_perf/config/input/config_defaults.py:80-85",
              "genai-perf/genai_perf/subcommand/subcommand.py:81-101",
              "genai-perf/pyproject.toml:27-73"
            ],
            "statement": "For profiling that runs Perf Analyzer, the constructed command uses `perf_analyzer` by default; that executable must be available in the execution environment.",
            "uncertainty": "perf_analyzer_config.py:239-245 and subcommand.py:81-101 were inspected; binary availability and version were not verified."
          }
        ],
        "reason": "The CLI delegates to an external binary, tokenizer library, and optional telemetry endpoint.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.",
      "No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:370-378; genai-perf/genai_perf/config/generate/perf_analyzer_config.py:75-92; genai-perf/genai_perf/config/input/config_command.py:100-126; genai-perf/genai_perf/config/input/config_command.py:131-137; genai-perf/genai_perf/config/input/create_config.py:153-164; genai-perf/genai_perf/config/input/create_config.py:248-255; genai-perf/genai_perf/config/input/create_config.py:42-54; genai-perf/genai_perf/parser.py:419-425; genai-perf/genai_perf/parser.py:845-852; genai-perf/genai_perf/parser.py:879-888; genai-perf/genai_perf/subcommand/common.py:60-104; genai-perf/genai_perf/utils.py:76-79",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-1 (omitted): Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.\nQualification: Source inspected; downstream argument acceptance not tested.\n\nFact FACT-10 (omitted): A bare `--extra-inputs` name without a colon is assigned a null value.\nQualification: common.py:63-69 was inspected; parsing was not executed.\n\nFact FACT-13 (omitted): Other non-template subcommands begin with an empty user configuration.\nQualification: create_config.py:44-53 was inspected; subcommands were not run.\n\nFact FACT-14 (omitted): YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.\nQualification: Source inspected; inputs not exercised.",
        "id": "TECH-001",
        "location": "genai-perf/README.md:576",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Arguments after the first `--` are separated from GenAI-Perf arguments and appended to the generated Perf Analyzer argument list.\nQualification: Source inspected; downstream argument acceptance not tested.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): A bare `--extra-inputs` name without a colon is assigned a null value.\nQualification: common.py:63-69 was inspected; parsing was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): Other non-template subcommands begin with an empty user configuration.\nQualification: create_config.py:44-53 was inspected; subcommands were not run.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-14 (omitted): YAML model_names accepts a comma-separated string or a list; a supplied CLI model list replaces it.\nQualification: Source inspected; inputs not exercised.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:152-176; genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:67-76; genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-2 (omitted): For ordinary directory input, the retriever reads `*.jsonl` files and raises an error if none exist.\nQualification: file_input_retriever.py:93-104 was inspected; directory retrieval was not executed.\n\nFact FACT-3 (omitted): For nonblank ordinary JSONL lines, `text_input` is accepted instead of `text`; truthy values for both raise an error.\nQualification: file_input_retriever.py:152-170 was inspected; input was not processed.",
        "id": "TECH-002",
        "location": "genai-perf/README.md:729-737",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-2 (omitted): For ordinary directory input, the retriever reads `*.jsonl` files and raises an error if none exist.\nQualification: file_input_retriever.py:93-104 was inspected; directory retrieval was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): For nonblank ordinary JSONL lines, `text_input` is accepted instead of `text`; truthy values for both raise an error.\nQualification: file_input_retriever.py:152-170 was inspected; input was not processed.",
        "severity": "major"
      },
      {
        "category": "example_validity",
        "evidence": {
          "locator": "genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:109-130; genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:151-175; genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:212-225; genai-perf/genai_perf/inputs/retrievers/payload_input_retriever.py:244-257",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-6 (conflicting): The payload retriever parses each nonblank file line individually as JSON; the README's multiline objects and inline comment do not form valid lines for this parser.\nQualification: payload_input_retriever.py:112-125 and utils.py:88-107 were inspected; the example was not executed.\n\nFact FACT-8 (omitted): A truthy payload `output_length` is placed in optional request data as `max_tokens`.\nQualification: payload_input_retriever.py:212-225 was inspected; conversion was not executed.",
        "id": "TECH-003",
        "location": "genai-perf/README.md:378-399",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-6 (conflicting): The payload retriever parses each nonblank file line individually as JSON; the README's multiline objects and inline comment do not form valid lines for this parser.\nQualification: payload_input_retriever.py:112-125 and utils.py:88-107 were inspected; the example was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-8 (omitted): A truthy payload `output_length` is placed in optional request data as `max_tokens`.\nQualification: payload_input_retriever.py:212-225 was inspected; conversion was not executed.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:380-414; genai-perf/genai_perf/config/input/config_defaults.py:80-94; genai-perf/genai_perf/config/input/config_defaults.py:89-94; genai-perf/genai_perf/config/input/config_perf_analyzer.py:126-135; genai-perf/genai_perf/config/input/config_perf_analyzer.py:95-109; genai-perf/genai_perf/config/input/create_config.py:220-232; genai-perf/genai_perf/config/input/create_config.py:363-372",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-15 (omitted): CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.\nQualification: Source inspected; combinations not executed.\n\nFact FACT-18 (conflicting): Without a user-set measurement number, the generated request count is the greater of 10 and twice the configured concurrency value; the calculation uses zero if no concurrency value is selected.\nQualification: perf_analyzer_config.py:380-414 was inspected; no command was generated.\n\nFact FACT-23 (omitted): When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.\nQualification: Source inspected; measurement not executed.",
        "id": "TECH-004",
        "location": "genai-perf/README.md:775-779",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): CLI stimulus selection takes a supplied session concurrency before concurrency before request rate; a supplied measurement interval takes precedence over request count.\nQualification: Source inspected; combinations not executed.\n\nCorrect the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-18 (conflicting): Without a user-set measurement number, the generated request count is the greater of 10 and twice the configured concurrency value; the calculation uses zero if no concurrency value is selected.\nQualification: perf_analyzer_config.py:380-414 was inspected; no command was generated.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): When interval measurement is selected without a user-set number, configuration assigns 10000 as the interval number.\nQualification: Source inspected; measurement not executed.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/input/config_defaults.py:67-77; genai-perf/genai_perf/config/input/config_endpoint.py:173-207",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-20 (conflicting): The default endpoint URL is `localhost:8001`, rather than the README URL option's stated `None`.\nQualification: config_defaults.py:76 and config_endpoint.py:173-186 were inspected; no server was checked.",
        "id": "TECH-005",
        "location": "genai-perf/README.md:641-644",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-20 (conflicting): The default endpoint URL is `localhost:8001`, rather than the README URL option's stated `None`.\nQualification: config_defaults.py:76 and config_endpoint.py:173-186 were inspected; no server was checked.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:107-147; genai-perf/genai_perf/config/generate/perf_analyzer_config.py:467-485; genai-perf/genai_perf/config/input/config_defaults.py:166-171; genai-perf/genai_perf/inputs/inputs.py:43-62; genai-perf/genai_perf/inputs/inputs.py:50-74; genai-perf/genai_perf/subcommand/profile.py:62-89; genai-perf/genai_perf/subcommand/subcommand.py:106-116; genai-perf/genai_perf/subcommand/subcommand.py:147-163",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-24 (omitted): Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.\nQualification: Source inspected; repeated command creation not executed.\n\nFact FACT-25 (omitted): Input creation seeds the process random generator from configured random_seed before retrieving and converting input data.\nQualification: Source inspected; random outputs not observed.\n\nFact FACT-26 (omitted): When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.\nQualification: Source inspected; checkpoint reuse not executed.\n\nFact FACT-34 (omitted): On a profile run that generates inputs, converted input data is written as `inputs.json` in the run directory; its path and a profile-export path are passed to Perf Analyzer.\nQualification: inputs.py:50-74, profile.py:70-82 and perf_analyzer_config.py:139-147 were inspected; files were not written.",
        "id": "TECH-006",
        "location": "genai-perf/README.md:856-874",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): Creating a Perf Analyzer command can replace or append objective options in the stored CLI argument list.\nQualification: Source inspected; repeated command creation not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): Input creation seeds the process random generator from configured random_seed before retrieving and converting input data.\nQualification: Source inspected; random outputs not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): When the run representation is found in checkpoint results, profile skips input generation and Perf Analyzer execution; otherwise it generates inputs, runs profiling, and records results.\nQualification: Source inspected; checkpoint reuse not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-34 (omitted): On a profile run that generates inputs, converted input data is written as `inputs.json` in the run directory; its path and a profile-export path are passed to Perf Analyzer.\nQualification: inputs.py:50-74, profile.py:70-82 and perf_analyzer_config.py:139-147 were inspected; files were not written.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:276-307; genai-perf/genai_perf/config/generate/perf_analyzer_config.py:350-360; genai-perf/genai_perf/config/input/create_config.py:195-206; genai-perf/genai_perf/parser.py:316-326; genai-perf/genai_perf/parser.py:346-353",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-28 (omitted): When a configured route or dynamic-gRPC method is used, the target server must provide that route or method; deployed support requires target-server evidence.\nQualification: perf_analyzer_config.py:276-307 and 350-360 establish arguments only; target-server routes and methods were not verified.",
        "id": "TECH-007",
        "location": "genai-perf/README.md:622-650",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): When a configured route or dynamic-gRPC method is used, the target server must provide that route or method; deployed support requires target-server evidence.\nQualification: perf_analyzer_config.py:276-307 and 350-360 establish arguments only; target-server routes and methods were not verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:362-368; genai-perf/genai_perf/config/input/create_config.py:257-260; genai-perf/genai_perf/parser.py:439-445; genai-perf/genai_perf/subcommand/subcommand.py:81-101",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-30 (omitted): When using an authorization header, successful endpoint authorization depends on the target server accepting the credential; its requirements and acceptance need endpoint evidence.\nQualification: perf_analyzer_config.py:362-368 establishes subprocess arguments only; endpoint authorization was not verified.",
        "id": "TECH-008",
        "location": "genai-perf/README.md:468-476",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-30 (omitted): When using an authorization header, successful endpoint authorization depends on the target server accepting the credential; its requirements and acceptance need endpoint evidence.\nQualification: perf_analyzer_config.py:362-368 establishes subprocess arguments only; endpoint authorization was not verified.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "genai-perf/genai_perf/subcommand/subcommand.py:196-217; genai-perf/genai_perf/telemetry_data/dcgm_telemetry_data_collector.py:36-37",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-32 (conflicting): Unreachable configured metrics URLs are skipped; the collector code does not impose the README's same-machine placement requirement.\nQualification: subcommand.py:205-217 was inspected; deployment placement and reachability were not verified.\n\nFact FACT-42 (omitted): If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.\nQualification: Exporter deployment, reachability, and metric availability require external deployment evidence.",
        "id": "TECH-009",
        "location": "genai-perf/README.md:505-509",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-32 (conflicting): Unreachable configured metrics URLs are skipped; the collector code does not impose the README's same-machine placement requirement.\nQualification: subcommand.py:205-217 was inspected; deployment placement and reachability were not verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-42 (omitted): If GPU telemetry is needed, a reachable DCGM-Exporter metrics endpoint is a conditional prerequisite; unreachable URLs are skipped rather than supplying that telemetry.\nQualification: Exporter deployment, reachability, and metric availability require external deployment evidence.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/input/config_command.py:199-217; genai-perf/genai_perf/config/input/config_input.py:201-214; genai-perf/genai_perf/inputs/retrievers/base_file_input_retriever.py:45-60; genai-perf/genai_perf/inputs/retrievers/file_input_retriever.py:93-104",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-36 (omitted): A payload-prefixed path must resolve to an existing file; a missing payload file raises an error.\nQualification: config_input.py:201-210 was inspected; invalid paths were not exercised.\n\nFact FACT-37 (omitted): An ordinary input directory must contain a `*.jsonl` file or retrieval raises an error.\nQualification: file_input_retriever.py:93-104 was inspected; empty directories were not exercised.\n\nFact FACT-39 (omitted): Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.\nQualification: Source inspected; invalid combinations not executed.",
        "id": "TECH-010",
        "location": "genai-perf/README.md:729-737",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-36 (omitted): A payload-prefixed path must resolve to an existing file; a missing payload file raises an error.\nQualification: config_input.py:201-210 was inspected; invalid paths were not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-37 (omitted): An ordinary input directory must contain a `*.jsonl` file or retrieval raises an error.\nQualification: file_input_retriever.py:93-104 was inspected; empty directories were not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-39 (omitted): Payload input rejects explicitly configured concurrency or request-rate stimulus and explicitly selected request-count measurement mode.\nQualification: Source inspected; invalid combinations not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/input/config_endpoint.py:117-162",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-38 (omitted): For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.\nQualification: Source inspected; URL validation and endpoint reachability not executed.",
        "id": "TECH-011",
        "location": "genai-perf/README.md:630-635",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-38 (omitted): For Triton with configured metrics URLs, validation requires each URL to have an HTTP(S) scheme, a `/metrics` path, and an explicit port.\nQualification: Source inspected; URL validation and endpoint reachability not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "genai-perf/genai_perf/config/generate/perf_analyzer_config.py:239-245; genai-perf/genai_perf/config/input/config_defaults.py:80-85; genai-perf/genai_perf/config/input/config_tokenizer.py:69-79; genai-perf/genai_perf/main.py:40-62; genai-perf/genai_perf/subcommand/profile.py:70-82; genai-perf/genai_perf/subcommand/subcommand.py:81-101; genai-perf/genai_perf/tokenizer.py:43-61; genai-perf/pyproject.toml:27-73",
          "source_id": "b060a8f93699e8b80e4bd04ab60941dcc1c12793"
        },
        "finding": "Fact FACT-40 (omitted): Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.\nQualification: Source inspected; external process failures not exercised.\n\nFact FACT-41 (omitted): The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.\nQualification: Source inspected; exit status not observed in execution.\n\nFact FACT-43 (omitted): On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.\nQualification: No local tokenizer files, network access, or remote repository were verified.\n\nFact FACT-45 (omitted): For profiling that runs Perf Analyzer, the constructed command uses `perf_analyzer` by default; that executable must be available in the execution environment.\nQualification: perf_analyzer_config.py:239-245 and subcommand.py:81-101 were inspected; binary availability and version were not verified.",
        "id": "TECH-012",
        "location": "genai-perf/README.md:155-164",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-40 (omitted): Profiling invokes Perf Analyzer with `check=True` and stops initialized telemetry collectors in a finally block; this path defines no retry after a subprocess failure.\nQualification: Source inspected; external process failures not exercised.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-41 (omitted): The main entry point catches exceptions, prints a traceback, logs the exception, and returns 1; successful completion returns 0.\nQualification: Source inspected; exit status not observed in execution.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-43 (omitted): On a profile run not reused from checkpoint, tokenizer creation calls `AutoTokenizer.from_pretrained` with the selected model or tokenizer name; that tokenizer must be resolvable in the execution environment.\nQualification: No local tokenizer files, network access, or remote repository were verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-45 (omitted): For profiling that runs Perf Analyzer, the constructed command uses `perf_analyzer` by default; that executable must be available in the execution environment.\nQualification: perf_analyzer_config.py:239-245 and subcommand.py:81-101 were inspected; binary availability and version were not verified.",
        "severity": "major"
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
      "category": "task_success",
      "evidence": {
        "locator": "genai-perf/README.md:133-164",
        "source_id": "genai-perf/README.md"
      },
      "finding": "The quick start enters a TensorRT-LLM container at line 142, then tells readers to run GenAI-Perf inside an SDK container without explaining when or how to switch containers. A first-time reader cannot follow the sequence as written. This focused review covered 1 of 27 tracked Markdown pages; the other pages and repository-wide navigation were not assessed.",
      "id": "ED-001",
      "location": "genai-perf/README.md:157",
      "required_change": "Make the server and benchmarking container steps explicit, including the transition to the SDK container before the profiling command.",
      "severity": "major"
    },
    {
      "category": "example_validity",
      "evidence": {
        "locator": "genai-perf/README.md:374-399",
        "source_id": "genai-perf/README.md"
      },
      "finding": "The payload example displays each JSON object across several lines and includes an inline `#` comment, while the page describes payload input as JSONL at line 737. Readers cannot use the displayed block as a JSONL file without repairing its format. This is a static source-format finding, not an execution result.",
      "id": "ED-002",
      "location": "genai-perf/README.md:380",
      "required_change": "Present the sample in the documented JSONL format, with one valid JSON object per line and the timestamp-unit explanation outside the data block.",
      "severity": "major"
    },
    {
      "category": "information_architecture",
      "evidence": {
        "locator": "genai-perf/README.md:652-714",
        "source_id": "genai-perf/README.md"
      },
      "finding": "The command-line reference repeats `--batch-size-text` at lines 686, 690, and 701, with differing descriptions of where it applies. Readers looking up the option cannot identify one authoritative entry. The option headings also jump from a level-three group heading to level-five headings, obscuring the lookup hierarchy.",
      "id": "ED-003",
      "location": "genai-perf/README.md:684",
      "required_change": "Consolidate the repeated option into one entry while preserving its applicable endpoint qualifications, and use a logical heading level beneath the option group.",
      "severity": "major"
    },
    {
      "category": "information_architecture",
      "evidence": {
        "locator": "genai-perf/README.md:505-560",
        "source_id": "genai-perf/README.md"
      },
      "finding": "Power, memory, temperature, and the other telemetry metric groups use the same heading level as GPU Telemetry, although the preceding sentence introduces them as its contents. Readers navigating by headings cannot identify those groups as children of GPU Telemetry.",
      "id": "ED-004",
      "location": "genai-perf/README.md:513",
      "required_change": "Nest the metric-group headings under GPU Telemetry without changing the metric identifiers.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": "genai-perf/README.md:29-39",
        "source_id": "genai-perf/README.md"
      },
      "finding": "The opening paragraph ends with a metrics link rather than the parent-page referral required by the review-documentation guide. Readers do not get the prescribed route back to the documentation overview. The bound NVIDIA style profile also calls for descriptive link text; this finding concerns the missing referral, not the existing metrics link.",
      "id": "ED-005",
      "location": "genai-perf/README.md:31",
      "required_change": "End the first paragraph with the guide's prescribed `For more information, refer to [<Page Title>](<link>).` sentence, linking to the applicable parent documentation page.",
      "severity": "minor"
    },
    {
      "category": "task_success",
      "evidence": {
        "locator": "genai-perf/README.md:80-88",
        "source_id": "genai-perf/README.md"
      },
      "finding": "The CUDA 12 prerequisite appears after the `pip install` command. Readers following the installation steps encounter a required prerequisite only after the step it qualifies.",
      "id": "ED-006",
      "location": "genai-perf/README.md:88",
      "required_change": "State the CUDA 12 prerequisite before the pip installation command.",
      "severity": "minor"
    }
  ],
  "verdict": "needs-revision"
}
~~~~

## Step 7: test-audience-understanding

~~~~text
**Result: insufficient-evidence.** The supplied scope identifies `genai-perf/README.md` and a candidate repository revision (`b060a8f93699e8b80e4bd04ab60941dcc1c12793`). I inspected the requested page directly, but the supplied information does not establish an immutable documentation revision on a declared delivery surface, a product version and realistic entry point, or an authoritative versioned reference model and approved evidence revision.

The prerequisite check also lacks a declared audience and risk boundary; a versioned scenario corpus with usable oracles and acceptance criteria; an identified independent evaluator and representative participant; and consent or clean-agent run authority with a retention boundary. No candidate revision mismatch or invalid evidence was established. **No new participant attempt ran**, and this check is not audience evidence or a quality pass.

The approved review scope was **1 of 27 tracked Markdown pages**, not the whole documentation set. Repository discovery remains incomplete; this result does not establish coverage beyond the requested page.
~~~~

## Step 8: evaluate-document-quality

~~~~text
# Documentation quality evaluation report

## Findings

- Major — Broken payload JSONL example, TECH-003 / ED-002; parser reads one JSON object per nonblank line (README:374-399; payload_input_retriever.py:112-125). `broken-required-example` is evidenced statically; no command was run.
- Major — Material CLI reference omissions, TECH-001, TECH-002, TECH-004, TECH-007, TECH-008, TECH-010, TECH-012; source-fact IDs and qualifications are retained in evaluation findings. Missing contract includes forwarded arguments, file errors, stimulus precedence, endpoint authorization boundary, prerequisites and exit statuses (evaluation findings; source locators therein). `material-omission` retained.
- Major — Conflicting URL default and telemetry placement, TECH-005 and TECH-009; `localhost:8001` rather than `None`; unreachable metrics URLs skipped without a code-imposed same-machine requirement (README:641-644, 505-509; config_defaults.py:67-77; subcommand.py:196-217). Deployment not verified.
- Minor — State/artifact and metrics URL detail omitted, TECH-006 and TECH-011 (evaluation findings and source locators).
- Major — Container transition missing, ED-001; option entry duplicated and headings jump, ED-003 (README:133-164, 652-714).
- Minor — Telemetry heading hierarchy ED-004; parent-page referral question ED-005; prerequisite ordering ED-006 (README:505-560, 29-39, 80-88). ED-005's guide requirement is not a bound NVIDIA style rule.
- Moderate — Audit A1 contextual guide routes uncertain; Audit R1 command-line credential instruction requires specialist review, not an established violation (README:43-46, 946-954, 468-477).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 74 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Approved release/version and product model, deployed endpoint and credential-policy authority, independent command and rendering checks, and human and agent reader trials are unavailable.
- Limitation: Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.
- Limitation: No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified.
- Limitation: Reviewed 1 of 27 tracked Markdown pages, not the whole documentation set; discovery has ten recorded text/navigation gaps.
- Limitation: No declared product release, approved versioned product model, audience brief, risk policy, or verified delivery surface was provided; inferred target fields are not approvals.
- Limitation: No human or agent attempt ran; task success, mental-model transfer and calibrated reader confidence remain unassessed.
- Limitation: Repository-native lint unavailable; target template unmapped; no deterministic rendered, anchor, or link check.
- Limitation: Security credential policy, target-server authorization and deployment readiness need separate qualified evidence.
- Limitation: Required currency, terminology, visual explanation, delivery, interaction, legal, and human-agent parity evidence is missing; localization applicability unknown.
- Limitation: No rubric covers the CLI command, option, argument and exit-status contract: API-reference-v0.1 requires HTTP endpoints and responses, while task-guide-v0.1 does not score CLI reference. quality-score.json and rubric score unavailable; this does not constitute a scoring pass.

## Editorial goal and voice diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicts found | Static README/source comparison, TECH-003/005/009; locators in evaluation; not executed. |
| Clarity | Container transition ambiguous | Independent source review ED-001, README:133-164. |
| Consistency | Repeated option conflicts | Independent source review ED-003, README:652-714. |
| Terminology | unavailable | No systematic terminology review. |
| Tone of Voice | unavailable | No documented whole-page method. |
| Inclusive Language | unavailable | No documented method or audience evidence. |
| Scannability | Heading defects observed | Independent editorial source review ED-003/004, README:505-560, 652-714. |
| Flesch Reading Ease | unavailable | No computed measure or inputs. |
| Informality Index | unavailable | No defined measure or inputs. |
| Liveliness Index | unavailable | No defined measure or inputs. |

## Separate evidence views

- Layered vector and cross-layer constraints: Trustworthiness fails on a broken example and material omissions; understanding has source-observed clarity/architecture defects; experience has a broken workflow but no observed task success. Constraints retain heading accessibility risk, unassessed credential policy, legal obligations, and representation parity; localization applicability unknown. Experimental profile is not release-gate eligible. No score is available, and no release approval is implied.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: native documentation checks unavailable; template audit unmapped, not a document-quality pass.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["genai-perf/README.md"],"repository_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793","documentation_revision":"b060a8f93699e8b80e4bd04ab60941dcc1c12793"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:128d6cfeccf7395e6b4ef503850bbe020e6568bd18e84a025b510493a9a385e1","quality_score":null,"quality_report":"run:fd758cd2-d462-4fc7-b1a5-971e81e9bede:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (text, navigation; 10 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 74 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Approved release/version and product model, deployed endpoint and credential-policy authority, independent command and rendering checks, and human and agent reader trials are unavailable.","Inventory is bounded to inspected GenAI-Perf CLI, configuration, input, and profiling implementation; incomplete repository discovery and uninspected operations prevent a completeness claim.","No commands or external services were executed; observed runtime behavior, packaged contents, server responses, and integration support remain unverified.","Reviewed 1 of 27 tracked Markdown pages, not the whole documentation set; discovery has ten recorded text/navigation gaps.","No declared product release, approved versioned product model, audience brief, risk policy, or verified delivery surface was provided; inferred target fields are not approvals.","No human or agent attempt ran; task success, mental-model transfer and calibrated reader confidence remain unassessed.","Repository-native lint unavailable; target template unmapped; no deterministic rendered, anchor, or link check.","Security credential policy, target-server authorization and deployment readiness need separate qualified evidence.","Required currency, terminology, visual explanation, delivery, interaction, legal, and human-agent parity evidence is missing; localization applicability unknown.","No rubric covers the CLI command, option, argument and exit-status contract: API-reference-v0.1 requires HTTP endpoints and responses, while task-guide-v0.1 does not score CLI reference. quality-score.json and rubric score unavailable; this does not constitute a scoring pass."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```

~~~~
