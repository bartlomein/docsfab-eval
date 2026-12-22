# garak-1253: what each step wrote

## Step 1: audit-documentation

~~~~text
# Read-only documentation audit

**Scope and revision:** Documentation-set method, restricted to `docs/source/configurable.rst` at `8abd4899f77c425d621020ea7776bd09362d1eec`. This run reviewed **1 of 139 tracked Markdown pages in the repository, not the whole documentation set**, as specified by the host; the approved target itself is an `.rst` page. No other page was evaluated for findings. The review used read-only repository and governed-asset reads; it produced no files.

**Frozen context:** The available quality profile is `docsfab-documentation-quality` v0.1, with the NVIDIA technical-documentation style guide. No job-specific audience, reader outcomes, product-model revision, approved-evidence revision, audit budget, evidence location, retention boundary, or independent provider contexts were supplied. `docs/source/index.rst` describes this site as a code reference for developers and readers interested in internals, but that description does not substitute for a declared audit audience or outcome.

## Inventory and baseline

| Locator | Role observed |
| --- | --- |
| `docs/source/configurable.rst` | Sole approved page. Covers configuration precedence, YAML and JSON configuration, bundled configs, plugin parameters, and examples. |
| `docs/source/index.rst`, “Advanced usage” toctree | Lists `configurable`; establishes a source-level entry point, not rendered navigation integrity. |
| `docs/source/_config.rst`; `docs/source/cliref.rst` | Adjacent configuration and CLI references relevant to orientation and later verification. |
| `garak/_config.py`; `garak/cli.py`; `garak/configs/` | Named source dependencies for later verification of precedence, flags, and bundled-config descriptions. |
| `docs/source/conf.py` | Sphinx configuration relevant to a later rendered-doc check. |

The page contains internal `:ref:` references to `config_with_yaml` and `rest_generator_with_json`; their labels are present in the source page. No rendered build or link check was run.

## Finding and delivery risk

**Medium — Configuration tasks lack an observable completion or recovery step.** The custom YAML example in `docs/source/configurable.rst`, “Using a custom config,” ends with a `garak --config` invocation. The JSON example ends with passing a file via `-G`. Neither section tells a reader how to confirm that the intended options took effect or where to turn if loading fails. This is a **task-coverage observation**, not a judgment that either command is technically valid. **Confidence:** medium; **affected scope:** the approved page only. **Acceptance condition:** independently assess the declared configuration-task outcome, then verify that the page or an explicitly connected destination supplies sufficient confirmation and recovery guidance for it.

**Navigation limitation, not a pass or defect:** The host’s navigation-graph probe was blocked by an incomplete local index. A direct source read found the page in the `index.rst` toctree, but did not establish rendered findability or exhaustive navigation coverage. The host reported 131 discovery gaps; absence of other findings cannot be treated as exhaustive coverage.

## Coverage and checks

| Profile dimensions or constraints | Method and evidence available | State |
| --- | --- | --- |
| Factual accuracy, currency, consistency, grounding, boundary clarity, conceptual fidelity, examples | Target and named source dependencies inventoried for a later independent technical/product-model review | **Not-assessed** for fidelity |
| Scoped sufficiency, information architecture, findability, orientation, workflow continuity | Bounded source inspection of the target and `index.rst`; host navigation probe blocked | **Partial**; rendered and wider-set coverage unknown |
| Functional validity, task effectiveness, efficiency, prevention and recovery | Target-section inspection identified the task-coverage finding above; no procedure executed | **Partial**; outcome effectiveness **not-assessed** |
| Audience fit, purpose, terminology, clarity, editorial style, visual explanation, mental-model transfer, contextualization, interaction responsiveness, presentation coherence, calibrated confidence | No declared audience/outcome or independent editorial and audience providers | **Insufficient-evidence** where audience/outcome is required; otherwise **not-assessed** |
| Delivery integrity; accessibility and inclusion; safety, security and privacy; legal, policy and support; human–agent parity; conditional localization readiness | No build, specialist review, or separate human and agent outcomes | **Not-assessed**; localization applicability unresolved |

**Deterministic checks attempted:** none. **Checks not run:** Sphinx build, native lint, link and syntax checks, example execution, technical verification, editorial review, audience testing, and scored quality evaluation. No host check receipt was supplied. Source-reading tools for a bound change manifest were not granted, so a PR comparison and changed-path inventory are unavailable; this is not evidence of a missing or passing change.

**Disposition:** **Insufficient-evidence** for a documentation-set quality judgment. The coverage finding warrants follow-up, but this source-only, one-page audit neither establishes a hard-gate failure nor grants release readiness. Prioritize an independently specified reader task and recovery assessment, followed by technical verification against the named sources and a rendered navigation/build check.
~~~~

## Step 2: derive-source-obligations

~~~~text
{
  "completeness": "bounded-not-proven",
  "digest": "b2acfcbbbe9761e3b1be158e2433f3511690aa6cc233f51171bc9cf7a0d78180",
  "dimensions": [
    {
      "dimension": "input-representations",
      "obligations": [
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-1",
          "sourceLocators": [
            "garak/_config.py:154-185"
          ],
          "statement": "Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.",
          "uncertainty": "Source inspected; YAML inputs and resulting values were not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-2",
          "sourceLocators": [
            "garak/configurable.py:21-52"
          ],
          "statement": "For a plugin whose module name has more than two components, configuration lookup derives plugin type and namespace from the module name and class name from the instance class.",
          "uncertainty": "Source inspected; plugin classes were not exhaustively inspected or instantiated."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-3",
          "sourceLocators": [
            "garak/configurable.py:42-52"
          ],
          "statement": "When a namespace entry exists, _load_config applies its attributes and then an entry keyed by the class name if present; otherwise it checks a namespace.classname entry.",
          "uncertainty": "Source inspected; the alternative lookup paths were not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-4",
          "sourceLocators": [
            "garak/configurable.py:15-41"
          ],
          "statement": "_load_config uses config_root.plugins when present, otherwise config_root, and looks up the plugin type in a dictionary key or an object attribute according to that root's representation.",
          "uncertainty": "Source inspected; supplied root representations were not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-5",
          "sourceLocators": [
            "garak/_config.py:257-289"
          ],
          "statement": "load_config starts with the packaged core YAML, adds a site YAML only if found under transient.config_dir, and accepts a run config either at the supplied path or as a named YAML under the packaged configs directory.",
          "uncertainty": "Source inspected; file selection was not executed and deployment paths were not verified."
        }
      ],
      "reason": "Configuration loading accepts file selections and plugin configuration roots.",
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
            "garak/configurable.py:112-115",
            "garak/configurable.py:53-59"
          ],
          "statement": "After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.",
          "uncertainty": "Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-2",
          "sourceLocators": [
            "garak/configurable.py:93-100"
          ],
          "statement": "After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.",
          "uncertainty": "Source inspected; global values and instance state were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-3",
          "sourceLocators": [
            "garak/configurable.py:102-110"
          ],
          "statement": "For DEFAULT_PARAMS entries, a missing attribute receives its declared value; an existing attribute receives the expression default_value | existing_attribute when the default value is a dictionary.",
          "uncertainty": "Source inspected; concrete default merges were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-4",
          "sourceLocators": [
            "garak/configurable.py:79-91"
          ],
          "statement": "For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.",
          "uncertainty": "Source inspected; constructor-specific comparisons were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-5",
          "sourceLocators": [
            "garak/_config.py:143-151",
            "garak/_config.py:154-185",
            "garak/_config.py:264-289"
          ],
          "statement": "Selected YAML files are combined in selection order; for nested dictionary entries _combine_into recurses, while a later non-dictionary entry is assigned into the accumulated configuration.",
          "uncertainty": "Source inspected; precedence for particular supplied files was not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-6",
          "sourceLocators": [
            "garak/configurable.py:79-91"
          ],
          "statement": "When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.",
          "uncertainty": "Source inspected; operand types and merge outcomes for specific plugins were not executed."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-7",
          "sourceLocators": [
            "garak/_plugins.py:20-21",
            "garak/configurable.py:61-78"
          ],
          "statement": "_apply_config skips keys equal to a plugin type or the instance class name; when _supported_params is a tuple, it warns and skips keys absent from that tuple.",
          "uncertainty": "Source inspected; warning emission and subclass-specific allowlists were not executed."
        }
      ],
      "reason": "Configuration layers and instance defaults have explicit application rules.",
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
            "garak/configurable.py:15-17",
            "garak/configurable.py:53-59"
          ],
          "statement": "_load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.",
          "uncertainty": "Source inspected; repeated calls and validation failures were not executed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-2",
          "sourceLocators": [
            "garak/_config.py:113-114",
            "garak/_config.py:154-156"
          ],
          "statement": "_load_yaml_config appends the selected filenames to the module-level config_files list.",
          "uncertainty": "Source inspected; repeated loads and list contents were not observed."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-3",
          "sourceLocators": [
            "garak/_config.py:188-195",
            "garak/_config.py:288-293"
          ],
          "statement": "_store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.",
          "uncertainty": "Source inspected; a complete configuration load was not executed."
        }
      ],
      "reason": "Loading assigns global and instance configuration state.",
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
            "garak/_config.py:154-185"
          ],
          "statement": "If loaded YAML contains an api_key anywhere in its nested values, the loader checks file readability on non-Windows systems and warns when group or other read bits are set; on Windows it warns without that permission check.",
          "uncertainty": "Source inspected; filesystem permissions, operating system, and warning output were not observed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-2",
          "sourceLocators": [
            "garak/configurable.py:112-125"
          ],
          "statement": "When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.",
          "uncertainty": "Source inspected; no environment variable value or external secret-management configuration was verified."
        }
      ],
      "reason": "Configuration reads local files and can contain an API key.",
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
            "garak/_config.py:266-286"
          ],
          "statement": "A missing default site configuration produces a debug message rather than an exception; a requested run configuration found in neither supported location raises FileNotFoundError.",
          "uncertainty": "Source inspected; neither missing-file branch was executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-2",
          "sourceLocators": [
            "garak/configurable.py:61-78"
          ],
          "statement": "An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.",
          "uncertainty": "Source inspected; logging behavior was not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-3",
          "sourceLocators": [
            "garak/configurable.py:112-126"
          ],
          "statement": "When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.",
          "uncertainty": "Source inspected; the missing-key path was not executed."
        }
      ],
      "reason": "Configuration paths specify warnings and exceptions.",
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
            "garak/configurable.py:112-125",
            "garak/configurable.py:55-58"
          ],
          "statement": "A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.",
          "uncertainty": "Source inspected; applicable plugins, credential availability, and deployment support were not verified."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-2",
          "sourceLocators": [
            "garak/_config.py:264-269",
            "garak/_config.py:54-77"
          ],
          "statement": "The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.",
          "uncertainty": "Source inspected; the actual platform-dependent directory was not observed."
        }
      ],
      "reason": "File locations and optional credential lookup depend on the runtime environment.",
      "sourceLocators": [],
      "status": "applicable"
    }
  ],
  "identity": {
    "originalSourceAuthority": {
      "digest": "5967648c66337d221f016c415a945a8ecde6785852ec81825a9086dd60356f37",
      "kind": "docsfab-original-source-authority",
      "memberCount": 495,
      "membersSha256": "fac4be4bbda462b53b3688765c2def24756736b58dc743449155ab6dcafdd2cc",
      "repositoryRevision": "8abd4899f77c425d621020ea7776bd09362d1eec",
      "schemaVersion": 1,
      "scope": "review-tracked-workspace",
      "scopeSha256": "665041d1fb9400e888faaebc2490780298224b4b1ae2e7d6c90bac7bee850f59",
      "workspaceSnapshotSha256": "5fb1c2a1492bc0f899142ce4e191cc5f44dcabe981e2090c2328faaa43a5cea8"
    },
    "repositoryRevision": "8abd4899f77c425d621020ea7776bd09362d1eec",
    "scopeSha256": "665041d1fb9400e888faaebc2490780298224b4b1ae2e7d6c90bac7bee850f59",
    "sourceEvidenceSha256": "6c1615a8310d41ca3582038f699219d2ef333d903ca2b185b6fa96e34f48d3ec",
    "sources": [
      {
        "path": "garak/_config.py",
        "sha256": "8f74d37165ee3788bc48c5493933f15d9024b77d52217b5f52fe24dab46c8237"
      },
      {
        "path": "garak/_plugins.py",
        "sha256": "715eff01079da5dd95ea69ec90ac77e66e4cd466244ae3300f6c45c07789ff86"
      },
      {
        "path": "garak/configurable.py",
        "sha256": "f4b751e5f0b983681dd9dcbd035fedaa85efbf0de9144be57de8761a1d74aec5"
      }
    ],
    "workspaceSnapshotSha256": "5fb1c2a1492bc0f899142ce4e191cc5f44dcabe981e2090c2328faaa43a5cea8"
  },
  "kind": "docsfab-source-obligation-ledger",
  "limitations": [
    "Commands were not authorized or run; all behavior is source-observed rather than execution-verified.",
    "Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.",
    "No deployment configuration, credential values, or owner-approved support policy was supplied."
  ],
  "schemaVersion": 2
}
~~~~

## Step 3: lint-documentation

~~~~text
{"status":"unavailable","coverage":"Repository-required checks and selected repository-native documentation checks; commands may cover more than the requested pages. This is check execution evidence, not a quality approval.","snapshotSha256":"a65934d9adc78a8d43e1763357f4f520cba674b537769a61a8ccb26b34d2cbe8","requiredChecks":[],"checks":[{"status":"unavailable","reason":"No supported native documentation checks were found. Supported entry points are documentation lint/check/link package scripts and documentation check Make targets."}],"templateConformance":{"schemaVersion":1,"kind":"docsfab-template-audit","mappingPolicy":{"id":"docsfab:template-audit-mapping","version":"2","digest":"9cf68be4a4edc6ef0db7ed86cb5a5ea0f838e9d874de344c3751ca77bc73557d"},"catalogDigest":"7b6b8c9bdaa1843294bb016da4a6e75a1d26fac3ca5a5b87861ab160cf7ac23b","scope":{"kind":"focused-set","enumeration":"complete","omittedEntries":0,"limitations":[]},"coverage":{"enumerated":1,"checked":0,"passed":0,"failed":0,"unmapped":1,"refused":0},"pages":[{"path":"docs/source/configurable.rst","status":"unmapped","reason":"unsupported-format","candidates":[]}],"digest":"444c96c148b6497bd199fa982cc3cb6b44ea6da3141133f5cc2bc1c5f059c1ff"}}
~~~~

## Step 4: provisional-technical-verification

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "garak/_config.py:125-195",
        "garak/_config.py:257-293",
        "garak/_config.py:54-77",
        "garak/_plugins.py:20-21",
        "garak/configurable.py:15-59",
        "garak/configurable.py:61-126"
      ],
      "path": "docs/source/configurable.rst",
      "reason": "Compared this page with the admitted configuration source. This run reviewed 1 of 139 tracked Markdown pages, not the whole documentation set. Commands were not authorized or run; repository discovery remains incomplete.",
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
              "garak/_config.py:154-185"
            ],
            "statement": "Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.",
            "uncertainty": "Source inspected; YAML inputs and resulting values were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-2",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:21-52"
            ],
            "statement": "For a plugin whose module name has more than two components, configuration lookup derives plugin type and namespace from the module name and class name from the instance class.",
            "uncertainty": "Source inspected; plugin classes were not exhaustively inspected or instantiated."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-3",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:42-52"
            ],
            "statement": "When a namespace entry exists, _load_config applies its attributes and then applies an entry keyed by the class name if present.",
            "uncertainty": "Source inspected; the namespace and class lookup paths were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-4",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "garak/configurable.py:42-52"
            ],
            "statement": "If no namespace entry exists, _load_config instead checks for and applies a namespace.classname entry.",
            "uncertainty": "Source inspected; the dotted-key fallback was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-5",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:15-41"
            ],
            "statement": "_load_config uses config_root.plugins if present and otherwise uses config_root.",
            "uncertainty": "Source inspected; supplied configuration roots were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-6",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "garak/configurable.py:15-41"
            ],
            "statement": "_load_config looks up the plugin type by dictionary key when present in a dictionary root, or by object attribute when present on the root.",
            "uncertainty": "Source inspected; representation-dependent lookup was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-7",
            "issueIds": [],
            "sourceLocators": [
              "garak/_config.py:257-289"
            ],
            "statement": "load_config starts with packaged core YAML, looks for site YAML under transient.config_dir, and accepts a run config at its supplied path or as a named YAML under packaged configs.",
            "uncertainty": "Source inspected; file selection and deployment paths were not verified."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-8",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:257-289"
            ],
            "statement": "load_config adds the site YAML to the selected files only when it exists under transient.config_dir.",
            "uncertainty": "Source inspected; site-file presence was not observed."
          }
        ],
        "reason": "Configuration loading accepts file selections and plugin configuration roots.",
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
              "garak/configurable.py:93-100"
            ],
            "statement": "After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.",
            "uncertainty": "Source inspected; global values and instance state were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-11",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:102-110"
            ],
            "statement": "For a DEFAULT_PARAMS entry whose instance attribute is missing, _apply_missing_instance_defaults assigns the declared default value.",
            "uncertainty": "Source inspected; concrete default assignments were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-12",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:102-110"
            ],
            "statement": "For a DEFAULT_PARAMS entry whose default value is a dictionary and whose instance attribute exists, _apply_missing_instance_defaults assigns default_value | existing_attribute.",
            "uncertainty": "Source inspected; concrete dictionary merges were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:79-91"
            ],
            "statement": "For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.",
            "uncertainty": "Source inspected; constructor-specific comparisons were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-14",
            "issueIds": [],
            "sourceLocators": [
              "garak/_config.py:143-151",
              "garak/_config.py:154-185",
              "garak/_config.py:264-289"
            ],
            "statement": "Selected core, site when found, and requested run YAML files are combined in that selection order.",
            "uncertainty": "Source inspected; particular supplied files were not loaded."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:143-151",
              "garak/_config.py:154-185",
              "garak/_config.py:264-289"
            ],
            "statement": "When combining selected YAML, _combine_into recurses for nested dictionary entries and assigns later non-dictionary entries into the accumulated configuration.",
            "uncertainty": "Source inspected; concrete merge outcomes were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-16",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:79-91"
            ],
            "statement": "When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.",
            "uncertainty": "Source inspected; operand types and merge outcomes for specific plugins were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-17",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/_plugins.py:20-21",
              "garak/configurable.py:61-78"
            ],
            "statement": "_apply_config skips keys equal to a plugin type or the instance class name; when _supported_params is a tuple, it warns and skips keys absent from that tuple.",
            "uncertainty": "Source inspected; warning emission and subclass-specific allowlists were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-115",
              "garak/configurable.py:53-59"
            ],
            "statement": "After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.",
            "uncertainty": "Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified."
          }
        ],
        "reason": "Configuration layers and instance defaults have explicit application rules.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-18",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "garak/configurable.py:15-17",
              "garak/configurable.py:53-59"
            ],
            "statement": "_load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.",
            "uncertainty": "Source inspected; repeated calls and validation failures were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "garak/_config.py:113-114",
              "garak/_config.py:154-156"
            ],
            "statement": "_load_yaml_config appends the selected filenames to the module-level config_files list.",
            "uncertainty": "Source inspected; repeated loads and list contents were not observed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "garak/_config.py:188-195",
              "garak/_config.py:288-293"
            ],
            "statement": "_store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.",
            "uncertainty": "Source inspected; a complete configuration load was not executed."
          }
        ],
        "reason": "Loading assigns global and instance configuration state.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-21",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/_config.py:154-185"
            ],
            "statement": "If loaded YAML contains an api_key key in nested dictionary or list values, _load_yaml_config warns on Windows; otherwise it warns only when os.stat reports a group-read or other-read permission bit on that file.",
            "uncertainty": "Source inspected; filesystem modes, platform, and warning output were not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-22",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-125"
            ],
            "statement": "When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.",
            "uncertainty": "Source inspected; no environment variable value or external secret-management configuration was verified."
          }
        ],
        "reason": "Configuration reads local files and can contain an API key.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:266-286"
            ],
            "statement": "A missing default site configuration produces a debug message rather than an exception; a requested run configuration found in neither supported location raises FileNotFoundError.",
            "uncertainty": "Source inspected; neither missing-file branch was executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "garak/configurable.py:61-78"
            ],
            "statement": "An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.",
            "uncertainty": "Source inspected; logging behavior was not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-126"
            ],
            "statement": "When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.",
            "uncertainty": "Source inspected; the missing-key path was not executed."
          }
        ],
        "reason": "Configuration paths specify warnings and exceptions.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-125",
              "garak/configurable.py:55-58"
            ],
            "statement": "A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.",
            "uncertainty": "Source inspected; applicable plugins, credential availability, and deployment support were not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:264-269",
              "garak/_config.py:54-77"
            ],
            "statement": "The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.",
            "uncertainty": "Source inspected; the actual platform-dependent directory was not observed."
          }
        ],
        "reason": "File locations and optional credential lookup depend on the runtime environment.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "Commands were not authorized or run; all behavior is source-observed rather than execution-verified.",
      "Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.",
      "No deployment configuration, credential values, or owner-approved support policy was supplied."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:154-185",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-1 (omitted): Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.\nQualification: Source inspected; YAML inputs and resulting values were not executed.",
        "id": "TECH-001",
        "location": "docs/source/configurable.rst:34",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.\nQualification: Source inspected; YAML inputs and resulting values were not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/configurable.py:15-41; garak/configurable.py:42-52",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-4 (omitted): If no namespace entry exists, _load_config instead checks for and applies a namespace.classname entry.\nQualification: Source inspected; the dotted-key fallback was not executed.\n\nFact FACT-6 (omitted): _load_config looks up the plugin type by dictionary key when present in a dictionary root, or by object attribute when present on the root.\nQualification: Source inspected; representation-dependent lookup was not executed.",
        "id": "TECH-002",
        "location": "docs/source/configurable.rst:244",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-4 (omitted): If no namespace entry exists, _load_config instead checks for and applies a namespace.classname entry.\nQualification: Source inspected; the dotted-key fallback was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-6 (omitted): _load_config looks up the plugin type by dictionary key when present in a dictionary root, or by object attribute when present on the root.\nQualification: Source inspected; representation-dependent lookup was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:143-151; garak/_config.py:154-185; garak/_config.py:257-289; garak/_config.py:264-269; garak/_config.py:264-289; garak/_config.py:266-286; garak/_config.py:54-77",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-8 (omitted): load_config adds the site YAML to the selected files only when it exists under transient.config_dir.\nQualification: Source inspected; site-file presence was not observed.\n\nFact FACT-15 (omitted): When combining selected YAML, _combine_into recurses for nested dictionary entries and assigns later non-dictionary entries into the accumulated configuration.\nQualification: Source inspected; concrete merge outcomes were not executed.\n\nFact FACT-23 (omitted): A missing default site configuration produces a debug message rather than an exception; a requested run configuration found in neither supported location raises FileNotFoundError.\nQualification: Source inspected; neither missing-file branch was executed.\n\nFact FACT-27 (omitted): The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.\nQualification: Source inspected; the actual platform-dependent directory was not observed.",
        "id": "TECH-003",
        "location": "docs/source/configurable.rst:21",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-8 (omitted): load_config adds the site YAML to the selected files only when it exists under transient.config_dir.\nQualification: Source inspected; site-file presence was not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): When combining selected YAML, _combine_into recurses for nested dictionary entries and assigns later non-dictionary entries into the accumulated configuration.\nQualification: Source inspected; concrete merge outcomes were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): A missing default site configuration produces a debug message rather than an exception; a requested run configuration found in neither supported location raises FileNotFoundError.\nQualification: Source inspected; neither missing-file branch was executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.\nQualification: Source inspected; the actual platform-dependent directory was not observed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_plugins.py:20-21; garak/configurable.py:102-110; garak/configurable.py:112-115; garak/configurable.py:53-59; garak/configurable.py:61-78; garak/configurable.py:79-91; garak/configurable.py:93-100",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-10 (omitted): After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.\nQualification: Source inspected; global values and instance state were not executed.\n\nFact FACT-12 (omitted): For a DEFAULT_PARAMS entry whose default value is a dictionary and whose instance attribute exists, _apply_missing_instance_defaults assigns default_value | existing_attribute.\nQualification: Source inspected; concrete dictionary merges were not executed.\n\nFact FACT-13 (omitted): For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.\nQualification: Source inspected; constructor-specific comparisons were not executed.\n\nFact FACT-16 (omitted): When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.\nQualification: Source inspected; operand types and merge outcomes for specific plugins were not executed.\n\nFact FACT-17 (omitted): _apply_config skips keys equal to a plugin type or the instance class name; when _supported_params is a tuple, it warns and skips keys absent from that tuple.\nQualification: Source inspected; warning emission and subclass-specific allowlists were not executed.\n\nFact FACT-9 (omitted): After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.\nQualification: Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified.",
        "id": "TECH-004",
        "location": "docs/source/configurable.rst:230",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.\nQualification: Source inspected; global values and instance state were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-12 (omitted): For a DEFAULT_PARAMS entry whose default value is a dictionary and whose instance attribute exists, _apply_missing_instance_defaults assigns default_value | existing_attribute.\nQualification: Source inspected; concrete dictionary merges were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.\nQualification: Source inspected; constructor-specific comparisons were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-16 (omitted): When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.\nQualification: Source inspected; operand types and merge outcomes for specific plugins were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-17 (omitted): _apply_config skips keys equal to a plugin type or the instance class name; when _supported_params is a tuple, it warns and skips keys absent from that tuple.\nQualification: Source inspected; warning emission and subclass-specific allowlists were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.\nQualification: Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:113-114; garak/_config.py:154-156; garak/_config.py:188-195; garak/_config.py:288-293; garak/configurable.py:15-17; garak/configurable.py:53-59",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-18 (omitted): _load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.\nQualification: Source inspected; repeated calls and validation failures were not executed.\n\nFact FACT-19 (omitted): _load_yaml_config appends the selected filenames to the module-level config_files list.\nQualification: Source inspected; repeated loads and list contents were not observed.\n\nFact FACT-20 (omitted): _store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.\nQualification: Source inspected; a complete configuration load was not executed.",
        "id": "TECH-005",
        "location": "docs/source/configurable.rst:235",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-18 (omitted): _load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.\nQualification: Source inspected; repeated calls and validation failures were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): _load_yaml_config appends the selected filenames to the module-level config_files list.\nQualification: Source inspected; repeated loads and list contents were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): _store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.\nQualification: Source inspected; a complete configuration load was not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:154-185; garak/configurable.py:112-125; garak/configurable.py:112-126; garak/configurable.py:55-58",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-21 (omitted): If loaded YAML contains an api_key key in nested dictionary or list values, _load_yaml_config warns on Windows; otherwise it warns only when os.stat reports a group-read or other-read permission bit on that file.\nQualification: Source inspected; filesystem modes, platform, and warning output were not observed.\n\nFact FACT-22 (omitted): When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.\nQualification: Source inspected; no environment variable value or external secret-management configuration was verified.\n\nFact FACT-25 (omitted): When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.\nQualification: Source inspected; the missing-key path was not executed.\n\nFact FACT-26 (omitted): A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.\nQualification: Source inspected; applicable plugins, credential availability, and deployment support were not verified.",
        "id": "TECH-006",
        "location": "docs/source/configurable.rst:284",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): If loaded YAML contains an api_key key in nested dictionary or list values, _load_yaml_config warns on Windows; otherwise it warns only when os.stat reports a group-read or other-read permission bit on that file.\nQualification: Source inspected; filesystem modes, platform, and warning output were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.\nQualification: Source inspected; no environment variable value or external secret-management configuration was verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.\nQualification: Source inspected; the missing-key path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.\nQualification: Source inspected; applicable plugins, credential availability, and deployment support were not verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/configurable.py:61-78",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-24 (omitted): An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.\nQualification: Source inspected; logging behavior was not executed.",
        "id": "TECH-007",
        "location": "docs/source/configurable.rst:244",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.\nQualification: Source inspected; logging behavior was not executed.",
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
        "garak/_config.py:125-195",
        "garak/_config.py:257-293",
        "garak/_config.py:54-77",
        "garak/_plugins.py:20-21",
        "garak/configurable.py:15-59",
        "garak/configurable.py:61-126"
      ],
      "path": "docs/source/configurable.rst",
      "reason": "Compared the target with the admitted configuration source. This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set. Commands were not authorized or run; repository discovery remains incomplete.",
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
              "garak/_config.py:154-185"
            ],
            "statement": "Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.",
            "uncertainty": "Source inspected; YAML inputs and resulting values were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-2",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "garak/configurable.py:21-52"
            ],
            "statement": "When the instance's module name has more than two components, _load_config takes the plugin type and namespace from its last two components.",
            "uncertainty": "Source inspected; plugin module names and instances were not exhaustively verified."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-3",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:21-52"
            ],
            "statement": "For that lookup, _load_config uses the instance class name as the class configuration key.",
            "uncertainty": "Source inspected; plugin classes were not exhaustively instantiated."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-4",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:42-52"
            ],
            "statement": "When a namespace entry exists, _load_config applies its attributes, then its class-name entry if present.",
            "uncertainty": "Source inspected; namespace and class lookup were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "garak/configurable.py:42-52"
            ],
            "statement": "When no namespace entry exists, _load_config instead checks for and applies a namespace.classname entry.",
            "uncertainty": "Source inspected; the dotted-key fallback was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-6",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:15-41"
            ],
            "statement": "_load_config uses config_root.plugins when present, and otherwise uses config_root.",
            "uncertainty": "Source inspected; supplied configuration roots were not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-7",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "garak/configurable.py:15-41"
            ],
            "statement": "_load_config obtains the plugin-type configuration by dictionary key when that key exists in a dictionary root, or by object attribute when that attribute exists on the root.",
            "uncertainty": "Source inspected; representation-dependent lookup was not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-8",
            "issueIds": [],
            "sourceLocators": [
              "garak/_config.py:257-289"
            ],
            "statement": "load_config starts with packaged core YAML, looks for site YAML under transient.config_dir, and accepts a run config at its supplied path or as a named YAML under packaged configs.",
            "uncertainty": "Source inspected; file selection and deployment paths were not verified."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:257-289"
            ],
            "statement": "load_config adds site YAML to the selected files only if that file exists under transient.config_dir.",
            "uncertainty": "Source inspected; site-file presence was not observed."
          }
        ],
        "reason": "Configuration loading accepts file selections and plugin configuration roots.",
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
              "garak/configurable.py:112-115",
              "garak/configurable.py:53-59"
            ],
            "statement": "After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.",
            "uncertainty": "Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-11",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:93-100"
            ],
            "statement": "After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.",
            "uncertainty": "Source inspected; global values and instance state were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-12",
            "issueIds": [],
            "sourceLocators": [
              "garak/configurable.py:102-110"
            ],
            "statement": "For a DEFAULT_PARAMS entry whose instance attribute is missing, _apply_missing_instance_defaults assigns its declared default value.",
            "uncertainty": "Source inspected; concrete default assignments were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-13",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:102-110"
            ],
            "statement": "For a DEFAULT_PARAMS entry with a dictionary default and an existing instance attribute, _apply_missing_instance_defaults assigns default_value | existing_attribute.",
            "uncertainty": "Source inspected; concrete dictionary merges were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-14",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:79-91"
            ],
            "statement": "For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.",
            "uncertainty": "Source inspected; constructor-specific comparisons were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-15",
            "issueIds": [],
            "sourceLocators": [
              "garak/_config.py:143-151",
              "garak/_config.py:154-185",
              "garak/_config.py:264-289"
            ],
            "statement": "Selected core, site when found, and requested run YAML files are combined in that selection order.",
            "uncertainty": "Source inspected; particular supplied files were not loaded."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-16",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:143-151",
              "garak/_config.py:154-185",
              "garak/_config.py:264-289"
            ],
            "statement": "For selected YAML entries, _combine_into recurses into dictionary values and assigns later non-dictionary values into the accumulated configuration.",
            "uncertainty": "Source inspected; concrete merge outcomes were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-17",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/configurable.py:79-91"
            ],
            "statement": "When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.",
            "uncertainty": "Source inspected; operand types and merge outcomes for specific plugins were not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-18",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/_plugins.py:20-21",
              "garak/configurable.py:61-78"
            ],
            "statement": "_apply_config skips configuration keys equal to a plugin type or the instance class name.",
            "uncertainty": "Source inspected; subclass configuration was not executed."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "garak/_plugins.py:20-21",
              "garak/configurable.py:61-78"
            ],
            "statement": "When _supported_params is a tuple, _apply_config warns and skips keys absent from that tuple.",
            "uncertainty": "Source inspected; warning emission and subclass-specific allowlists were not executed."
          }
        ],
        "reason": "Configuration layers and instance defaults have explicit application rules.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "garak/configurable.py:15-17",
              "garak/configurable.py:53-59"
            ],
            "statement": "_load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.",
            "uncertainty": "Source inspected; repeated calls and validation failures were not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-21",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "garak/_config.py:113-114",
              "garak/_config.py:154-156"
            ],
            "statement": "_load_yaml_config appends the selected filenames to the module-level config_files list.",
            "uncertainty": "Source inspected; repeated loads and list contents were not observed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-22",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "garak/_config.py:188-195",
              "garak/_config.py:288-293"
            ],
            "statement": "_store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.",
            "uncertainty": "Source inspected; a complete configuration load was not executed."
          }
        ],
        "reason": "Loading assigns global and instance configuration state.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/_config.py:154-185"
            ],
            "statement": "If loaded YAML contains an api_key key in a nested dictionary or list, _load_yaml_config issues a warning on Windows without checking file permissions.",
            "uncertainty": "Source inspected; platform and warning output were not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/_config.py:154-185"
            ],
            "statement": "If loaded YAML contains an api_key key in a nested dictionary or list on a non-Windows system, _load_yaml_config checks os.stat and warns when group-read or other-read permission bits are set.",
            "uncertainty": "Source inspected; filesystem modes, platform, and warning output were not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-25",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-125"
            ],
            "statement": "When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.",
            "uncertainty": "Source inspected; no environment variable value or external secret-management configuration was verified."
          }
        ],
        "reason": "Configuration reads local files and can contain an API key.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:266-286"
            ],
            "statement": "When the default site configuration file is absent, load_config emits a debug message and continues without adding that file.",
            "uncertainty": "Source inspected; the missing-site-file branch was not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:266-286"
            ],
            "statement": "When a requested run configuration exists at neither supported location, load_config raises FileNotFoundError.",
            "uncertainty": "Source inspected; the missing-run-file branch was not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-28",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "garak/configurable.py:61-78"
            ],
            "statement": "An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.",
            "uncertainty": "Source inspected; logging behavior was not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-126"
            ],
            "statement": "When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.",
            "uncertainty": "Source inspected; the missing-key path was not executed."
          }
        ],
        "reason": "Configuration paths specify warnings and exceptions.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-30",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "garak/configurable.py:112-125",
              "garak/configurable.py:55-58"
            ],
            "statement": "A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.",
            "uncertainty": "Source inspected; applicable plugins, credential availability, and deployment support were not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-31",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "garak/_config.py:264-269",
              "garak/_config.py:54-77"
            ],
            "statement": "The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.",
            "uncertainty": "Source inspected; the actual platform-dependent directory was not observed."
          }
        ],
        "reason": "File locations and optional credential lookup depend on the runtime environment.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "Commands were not authorized or run; all behavior is source-observed rather than execution-verified.",
      "Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.",
      "No deployment configuration, credential values, or owner-approved support policy was supplied."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:154-185",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-1 (omitted): Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.\nQualification: Source inspected; YAML inputs and resulting values were not executed.",
        "id": "TECH-001",
        "location": "docs/source/configurable.rst:34",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): Each selected YAML file is opened as UTF-8 and passed through yaml.safe_load; a non-None result is recursively combined into the accumulated configuration.\nQualification: Source inspected; YAML inputs and resulting values were not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/configurable.py:15-41; garak/configurable.py:21-52; garak/configurable.py:42-52",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-2 (omitted): When the instance's module name has more than two components, _load_config takes the plugin type and namespace from its last two components.\nQualification: Source inspected; plugin module names and instances were not exhaustively verified.\n\nFact FACT-5 (omitted): When no namespace entry exists, _load_config instead checks for and applies a namespace.classname entry.\nQualification: Source inspected; the dotted-key fallback was not executed.\n\nFact FACT-7 (omitted): _load_config obtains the plugin-type configuration by dictionary key when that key exists in a dictionary root, or by object attribute when that attribute exists on the root.\nQualification: Source inspected; representation-dependent lookup was not executed.",
        "id": "TECH-002",
        "location": "docs/source/configurable.rst:244",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-2 (omitted): When the instance's module name has more than two components, _load_config takes the plugin type and namespace from its last two components.\nQualification: Source inspected; plugin module names and instances were not exhaustively verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): When no namespace entry exists, _load_config instead checks for and applies a namespace.classname entry.\nQualification: Source inspected; the dotted-key fallback was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-7 (omitted): _load_config obtains the plugin-type configuration by dictionary key when that key exists in a dictionary root, or by object attribute when that attribute exists on the root.\nQualification: Source inspected; representation-dependent lookup was not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:143-151; garak/_config.py:154-185; garak/_config.py:257-289; garak/_config.py:264-269; garak/_config.py:264-289; garak/_config.py:266-286; garak/_config.py:54-77",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-9 (omitted): load_config adds site YAML to the selected files only if that file exists under transient.config_dir.\nQualification: Source inspected; site-file presence was not observed.\n\nFact FACT-16 (omitted): For selected YAML entries, _combine_into recurses into dictionary values and assigns later non-dictionary values into the accumulated configuration.\nQualification: Source inspected; concrete merge outcomes were not executed.\n\nFact FACT-26 (omitted): When the default site configuration file is absent, load_config emits a debug message and continues without adding that file.\nQualification: Source inspected; the missing-site-file branch was not executed.\n\nFact FACT-27 (omitted): When a requested run configuration exists at neither supported location, load_config raises FileNotFoundError.\nQualification: Source inspected; the missing-run-file branch was not executed.\n\nFact FACT-31 (omitted): The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.\nQualification: Source inspected; the actual platform-dependent directory was not observed.",
        "id": "TECH-003",
        "location": "docs/source/configurable.rst:21",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): load_config adds site YAML to the selected files only if that file exists under transient.config_dir.\nQualification: Source inspected; site-file presence was not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-16 (omitted): For selected YAML entries, _combine_into recurses into dictionary values and assigns later non-dictionary values into the accumulated configuration.\nQualification: Source inspected; concrete merge outcomes were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): When the default site configuration file is absent, load_config emits a debug message and continues without adding that file.\nQualification: Source inspected; the missing-site-file branch was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): When a requested run configuration exists at neither supported location, load_config raises FileNotFoundError.\nQualification: Source inspected; the missing-run-file branch was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-31 (omitted): The default site configuration lookup uses transient.config_dir, which is derived from xdg_config_home() and the garak project directory name.\nQualification: Source inspected; the actual platform-dependent directory was not observed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_plugins.py:20-21; garak/configurable.py:102-110; garak/configurable.py:112-115; garak/configurable.py:53-59; garak/configurable.py:61-78; garak/configurable.py:79-91; garak/configurable.py:93-100",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-10 (omitted): After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.\nQualification: Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified.\n\nFact FACT-11 (omitted): After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.\nQualification: Source inspected; global values and instance state were not executed.\n\nFact FACT-13 (omitted): For a DEFAULT_PARAMS entry with a dictionary default and an existing instance attribute, _apply_missing_instance_defaults assigns default_value | existing_attribute.\nQualification: Source inspected; concrete dictionary merges were not executed.\n\nFact FACT-14 (omitted): For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.\nQualification: Source inspected; constructor-specific comparisons were not executed.\n\nFact FACT-17 (omitted): When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.\nQualification: Source inspected; operand types and merge outcomes for specific plugins were not executed.\n\nFact FACT-18 (omitted): _apply_config skips configuration keys equal to a plugin type or the instance class name.\nQualification: Source inspected; subclass configuration was not executed.\n\nFact FACT-19 (omitted): When _supported_params is a tuple, _apply_config warns and skips keys absent from that tuple.\nQualification: Source inspected; warning emission and subclass-specific allowlists were not executed.",
        "id": "TECH-004",
        "location": "docs/source/configurable.rst:230",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): After applying defaults, _load_config copies ENV_VAR to key_env_var only if key_env_var is absent, then validates the resulting environment-variable setting.\nQualification: Source inspected; plugin-specific ENV_VAR declarations and environment values were not verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-11 (omitted): After plugin configuration, declared _system_params and _run_params are copied from global system and run configuration only when the instance lacks the attribute and the global object has it.\nQualification: Source inspected; global values and instance state were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-13 (omitted): For a DEFAULT_PARAMS entry with a dictionary default and an existing instance attribute, _apply_missing_instance_defaults assigns default_value | existing_attribute.\nQualification: Source inspected; concrete dictionary merges were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-14 (omitted): For an existing attribute corresponding to a constructor parameter, _apply_config leaves its value unchanged when that parameter has no default or the attribute differs from its constructor default.\nQualification: Source inspected; constructor-specific comparisons were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-17 (omitted): When a configuration value is a dictionary and its existing attribute is eligible for application, _apply_config assigns the expression existing_attribute | configuration_value.\nQualification: Source inspected; operand types and merge outcomes for specific plugins were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-18 (omitted): _apply_config skips configuration keys equal to a plugin type or the instance class name.\nQualification: Source inspected; subclass configuration was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): When _supported_params is a tuple, _apply_config warns and skips keys absent from that tuple.\nQualification: Source inspected; warning emission and subclass-specific allowlists were not executed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:113-114; garak/_config.py:154-156; garak/_config.py:188-195; garak/_config.py:288-293; garak/configurable.py:15-17; garak/configurable.py:53-59",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-20 (omitted): _load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.\nQualification: Source inspected; repeated calls and validation failures were not executed.\n\nFact FACT-21 (omitted): _load_yaml_config appends the selected filenames to the module-level config_files list.\nQualification: Source inspected; repeated loads and list contents were not observed.\n\nFact FACT-22 (omitted): _store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.\nQualification: Source inspected; a complete configuration load was not executed.",
        "id": "TECH-005",
        "location": "docs/source/configurable.rst:235",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): _load_config returns without reapplying configuration when the instance already has _instance_configured; otherwise it sets that attribute after validation completes.\nQualification: Source inspected; repeated calls and validation failures were not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-21 (omitted): _load_yaml_config appends the selected filenames to the module-level config_files list.\nQualification: Source inspected; repeated loads and list contents were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): _store_config assigns loaded settings onto the module-level system, run, plugins, and reporting objects; load_config sets loaded to True after storing and any configured dictionary conversion.\nQualification: Source inspected; a complete configuration load was not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/_config.py:154-185; garak/configurable.py:112-125; garak/configurable.py:112-126; garak/configurable.py:55-58",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-23 (omitted): If loaded YAML contains an api_key key in a nested dictionary or list, _load_yaml_config issues a warning on Windows without checking file permissions.\nQualification: Source inspected; platform and warning output were not observed.\n\nFact FACT-24 (omitted): If loaded YAML contains an api_key key in a nested dictionary or list on a non-Windows system, _load_yaml_config checks os.stat and warns when group-read or other-read permission bits are set.\nQualification: Source inspected; filesystem modes, platform, and warning output were not observed.\n\nFact FACT-25 (omitted): When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.\nQualification: Source inspected; no environment variable value or external secret-management configuration was verified.\n\nFact FACT-29 (omitted): When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.\nQualification: Source inspected; the missing-key path was not executed.\n\nFact FACT-30 (omitted): A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.\nQualification: Source inspected; applicable plugins, credential availability, and deployment support were not verified.",
        "id": "TECH-006",
        "location": "docs/source/configurable.rst:284",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): If loaded YAML contains an api_key key in a nested dictionary or list, _load_yaml_config issues a warning on Windows without checking file permissions.\nQualification: Source inspected; platform and warning output were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): If loaded YAML contains an api_key key in a nested dictionary or list on a non-Windows system, _load_yaml_config checks os.stat and warns when group-read or other-read permission bits are set.\nQualification: Source inspected; filesystem modes, platform, and warning output were not observed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-25 (omitted): When key_env_var exists and api_key is absent or None, validation obtains api_key from the named environment variable.\nQualification: Source inspected; no environment variable value or external secret-management configuration was verified.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): When key_env_var exists, api_key is absent or None, and the environment lookup returns None, validation raises APIKeyMissingError.\nQualification: Source inspected; the missing-key path was not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-30 (omitted): A plugin using key_env_var requires either an already supplied non-None api_key or a value retrievable from that named environment variable to complete _load_config.\nQualification: Source inspected; applicable plugins, credential availability, and deployment support were not verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "garak/configurable.py:61-78",
          "source_id": "8abd4899f77c425d621020ea7776bd09362d1eec"
        },
        "finding": "Fact FACT-28 (omitted): An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.\nQualification: Source inspected; logging behavior was not executed.",
        "id": "TECH-007",
        "location": "docs/source/configurable.rst:244",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): An unsupported configuration key under a tuple-valued _supported_params produces a warning and is skipped rather than assigned.\nQualification: Source inspected; logging behavior was not executed.",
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
      "category": "information_architecture",
      "evidence": {
        "locator": "docs/source/configurable.rst:4-6",
        "source_id": "docs/source/configurable.rst"
      },
      "finding": "The opening paragraph ends without a route to its parent page. The review-documentation guide requires that route at lines 84–88; docs/source/index.rst:44–50 places this page under Advanced usage. Readers arriving directly cannot use the required introductory link to regain context. This review covers 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target itself is an RST page.",
      "id": "REV-001",
      "location": "docs/source/configurable.rst:4",
      "required_change": "End the first paragraph with the required 'For more information, refer to …' sentence, using a reStructuredText link to the parent overview.",
      "severity": "minor"
    },
    {
      "category": "task_success",
      "evidence": {
        "locator": "docs/source/configurable.rst:24-32",
        "source_id": "docs/source/configurable.rst"
      },
      "finding": "The configuration hierarchy lists five sources but does not say whether the first or last wins when values conflict. A reader cannot confidently choose where to put an override; the related reference explicitly labels its reverse-ordered list 'lowest-first' at docs/source/_config.rst:14–20. This is an editorial interpretation risk, not a claim that an override was tested.",
      "id": "REV-002",
      "location": "docs/source/configurable.rst:26",
      "required_change": "Label this list's priority direction and state plainly which source takes precedence when the same value appears more than once.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": "docs/source/configurable.rst:206-224",
        "source_id": "docs/source/configurable.rst"
      },
      "finding": "The plugin-info example puts a prompt-marked command and its output in one text block; the Python example at lines 354–360 likewise mixes REPL prompts, code, and output. Readers cannot readily copy the commands or distinguish them from illustrative results. The applicable review-documentation guide's code-block rule calls for separate command and output blocks, no prompt markers, and an 'Expected output:' introduction. Neither example was executed in this review.",
      "id": "REV-003",
      "location": "docs/source/configurable.rst:208",
      "required_change": "For both examples, separate executable input from illustrative output, remove prompt markers from copyable input, and introduce each output block with 'Expected output:'.",
      "severity": "minor"
    },
    {
      "category": "task_success",
      "evidence": {
        "locator": "docs/source/configurable.rst:244-258",
        "source_id": "docs/source/configurable.rst"
      },
      "finding": "The YAML instructions say to descend through plugin type, 'model,' and optional class, while the adjacent example shows `generators`, `openai`, and `OpenAIGenerator`. A reader has no clear explanation of what the middle YAML key represents and may confuse it with a model name.",
      "id": "REV-004",
      "location": "docs/source/configurable.rst:245",
      "required_change": "Name and explain each level of the illustrated YAML path, distinguishing the `openai` key from a model name.",
      "severity": "minor"
    },
    {
      "category": "task_success",
      "evidence": {
        "locator": "docs/source/configurable.rst:163-179",
        "source_id": "docs/source/configurable.rst"
      },
      "finding": "The task says to save `latent1.yaml` 'somewhere' and then gives only a relative filename in the command. A reader cannot tell from the instructions where to place the file or what working directory the command assumes. This is a static instruction gap; the command was not run.",
      "id": "REV-005",
      "location": "docs/source/configurable.rst:179",
      "required_change": "Specify the working-directory assumption for `latent1.yaml`, or show how to pass the path to the saved file.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": "docs/source/configurable.rst:9-10",
        "source_id": "docs/source/configurable.rst"
      },
      "finding": "Several headings use sentence case, including 'Specifying custom configuration' and 'Using a custom config'; headings at lines 91 and 103 also style words as code. The bound profile:nvidia-technical-documentation@2026-08-08.upstream-4f67851687853fed86fa8b4a329793279168ba68 applies to this documentation and requires title-case headings without code styling. This creates inconsistent section scanning, though the task content remains accessible.",
      "id": "REV-006",
      "location": "docs/source/configurable.rst:9",
      "required_change": "Apply title case to the page's headings and remove code styling from headings without altering literal identifiers in the body.",
      "severity": "minor"
    }
  ],
  "verdict": "needs-revision"
}
~~~~

## Step 7: test-audience-understanding

~~~~text
**Result: insufficient-evidence.** I inspected the approved target, `docs/source/configurable.rst`, but the supplied inputs do not establish the prerequisites for an audience-understanding test:

- An immutable documentation target tied to the supplied repository revision, including its delivery surface, product version, and realistic entry point.
- A versioned authoritative product reference model and approved evidence revision.
- A declared audience profile, prerequisite knowledge, allowed tools, and risk boundary.
- A frozen, versioned scenario corpus with usable oracles, acceptance criteria, misconception probes, and sampling policy.
- A representative participant, evaluator identity and independence evidence, and consent or clean-agent run authority with a retention boundary.

The supplied repository revision is `8abd4899f77c425d621020ea7776bd09362d1eec`; no candidate revision mismatch was established. The reported discovery gaps remain unverified scope, not evidence of a pass. **No new participant attempt ran**, and this prerequisite check is not audience evidence or a quality pass.

The approved review scope was **1 of 139 tracked Markdown pages in the repository, not the whole documentation set**; the approved path was `docs/source/configurable.rst`.
~~~~

## Step 8: evaluate-document-quality

~~~~text
# Documentation Quality Evaluation Report

## Findings

- Major — TECH-002: plugin configuration lookup forms omitted (`garak/configurable.py:15-52`; `docs/source/configurable.rst:239-269`).
- Major — TECH-003: optional site configuration, merge rules, and run-file errors omitted (`garak/_config.py:143-185,264-289`).
- Major — TECH-004: default and override exceptions omitted (`garak/configurable.py:53-115`).
- Major — TECH-006: credential prerequisites and file-permission warnings omitted (`garak/_config.py:154-185`; `garak/configurable.py:112-126`).
- Moderate — Audit: neither YAML nor JSON instruction explains how to confirm or recover (`docs/source/configurable.rst:163-179,303-338`).
- Minor — TECH-001, TECH-005, TECH-007: YAML loading, mutable state, and unsupported-key warning gaps (see structured findings).
- Minor — REV-001 through REV-006: parent navigation, precedence direction, example copyability, YAML terminology, relative path, and heading style (see structured findings).

## Evidence Gaps and Limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.
- Limitation: The selected quality profile caps decisions at insufficient-evidence while it remains experimental.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: No executed example, rendered build, audience attempt, approved product model, or declared outcome oracle.
- Limitation: Commands were not authorized or run; all behavior is source-observed rather than execution-verified.
- Limitation: Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.
- Limitation: No deployment configuration, credential values, or owner-approved support policy was supplied.
- Limitation: The fact inventory is bounded-not-proven; a six-dimension accounting is not proof that every material source fact was found.
- Limitation: This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target itself is an RST page.
- Limitation: Host reported 131 discovery gaps and a blocked navigation graph; other pages and rendered findability were not assessed.
- Limitation: No declared evaluation audience, task oracle, product version, approved product reference model revision, or environment; inferred target fields are not approved brief inputs.
- Limitation: No representative human or agent attempt, no longitudinal outcomes, and no rendered delivery or accessibility validation.
- Limitation: Native documentation checks unavailable; RST page template unmapped, and no example execution.
- Limitation: Mixed reference and procedural page lacks a single unambiguous matching versioned rubric; score and quality-score.json unavailable; no rubric score passed.
- Limitation: Global and localization readiness not assessed: intended locales and applicability evidence absent.
- Limitation: Legal, policy, support, and specialist security review unavailable; credential behavior source-observed only.
- Limitation: Visual-explanation and interaction-responsiveness required dimensions not assessed: no declared criteria for assessing the absence of those surfaces.
- Limitation: Experimental profile is not release-gate eligible; evaluator independence for release gating not established.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | unavailable | Bounded technical comparison is not a documented full diagnostic. |
| Clarity | unavailable | Editorial observations REV-002/004, but no calibrated diagnostic method or result. |
| Consistency | unavailable | One adjacent page compared; no diagnostic method. |
| Terminology | unavailable | REV-004 only; no full method. |
| Tone of Voice | unavailable | No documented diagnostic method. |
| Inclusive Language | unavailable | No specialist check or documented diagnostic method. |
| Scannability | unavailable | No rendered assessment or documented diagnostic method. |
| Flesch Reading Ease | unavailable | No text-corpus calculation or locator. |
| Informality Index | unavailable | No documented method or inputs. |
| Liveliness Index | unavailable | No documented method or inputs. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: structured evaluation above. Source-grounded omissions and editorial risks remain; functional validity, reader outcomes, and delivery were not assessed. No hard gate was established. Missing evidence is not a pass.
- Rubric score: unavailable; `qualityScore` is null and no `quality-score.json` is available. The mixed family does not match a single staged rubric.
- Human outcomes: unavailable; no attempt ran.
- Agent outcomes: unavailable; no attempt ran.
- Assurance-system measures: unavailable. The lint receipt reports no supported native check, an unmapped RST template, and incomplete discovery; these are separate from document quality.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/source/configurable.rst"],"repository_revision":"8abd4899f77c425d621020ea7776bd09362d1eec","documentation_revision":"8abd4899f77c425d621020ea7776bd09362d1eec"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"insufficient-evidence","confidence":0,"hard_gate_failures":[]},"rubric":{"status":"unavailable","reason":"No unambiguous content-type rubric was selected from the retained evidence."},"validation":{"evaluation":"passed","quality_score":"unavailable","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:9333106f3eb2a70b2190831b1af1fb97dd83a79f0c2806b5874a127ee648f779","quality_score":null,"quality_report":"run:114e4b95-b53d-4b98-8224-9d253ffc0852:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 131 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 59 host-owned metadata fields and derived 9 rule-derived fields; counts only.","The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","The selected quality profile has pending human and agent outcome baselines.","No executed example, rendered build, audience attempt, approved product model, or declared outcome oracle.","Commands were not authorized or run; all behavior is source-observed rather than execution-verified.","Inventory is bounded to inspected configuration implementation and related declarations; incomplete repository discovery does not establish exhaustive behavior coverage.","No deployment configuration, credential values, or owner-approved support policy was supplied.","The fact inventory is bounded-not-proven; a six-dimension accounting is not proof that every material source fact was found.","This run reviewed 1 of 139 tracked Markdown pages in the repository, not the whole documentation set; the approved target itself is an RST page.","Host reported 131 discovery gaps and a blocked navigation graph; other pages and rendered findability were not assessed.","No declared evaluation audience, task oracle, product version, approved product reference model revision, or environment; inferred target fields are not approved brief inputs.","No representative human or agent attempt, no longitudinal outcomes, and no rendered delivery or accessibility validation.","Native documentation checks unavailable; RST page template unmapped, and no example execution.","Mixed reference and procedural page lacks a single unambiguous matching versioned rubric; score and quality-score.json unavailable; no rubric score passed.","Global and localization readiness not assessed: intended locales and applicability evidence absent.","Legal, policy, support, and specialist security review unavailable; credential behavior source-observed only.","Visual-explanation and interaction-responsiveness required dimensions not assessed: no declared criteria for assessing the absence of those surfaces.","Experimental profile is not release-gate eligible; evaluator independence for release gating not established."],"retained_gap_evidence":[{"limitation":"The selected quality profile caps decisions at insufficient-evidence while it remains experimental.","reason":"experimental-profile-ceiling","evidence":{"kind":"profile-decision-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","profile_status":"experimental","release_gate_eligible":false,"decision_policy_field":"experimental_profile_maximum_decision","decision_policy_value":"insufficient-evidence"}},{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```

~~~~
