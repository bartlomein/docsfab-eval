# triton-9114: what each step wrote

## Step 1: audit-documentation

~~~~text
## Revision-bound documentation audit

**Scope:** Documentation-set method, restricted to the approved page `docs/customization_guide/build.md` at repository revision `45ac51335c8a510d809c45b546af4055d064af57`. This run reviewed **1 of 125 tracked Markdown pages**, not the whole documentation set. The reviewed page covers source builds, Docker and non-Docker builds, build secrets, presets, and development builds. Its directly relevant documentation dependencies include `docs/customization_guide/compose.md` and `test.md`; `docs/README.md:291–295` provides an entry point to the page.

**Finding — missing local preset references (high confidence; material findability risk).** `docs/customization_guide/build.md:330–332` directs readers to `tools/build/build_presets.example.json` and `tools/build/build_presets.py`. The inspected `tools/` directory contains only `add_copyright.py`; the referenced `tools/build/` directory was unavailable. This leaves the preset example and schema unlocatable in this snapshot. **Acceptance condition:** Independently confirm that the intended references resolve on the declared delivery surface and revision, or that readers have another accessible, authoritative example and schema.

**Verification need — non-Docker task sequence (medium confidence; not an adjudicated technical defect).** The text at `build.md:358–360` says to use `--dryrun` to inspect `Dockerfile.buildbase`, but the immediately following example at lines 363–365 omits `--dryrun`. A task-oriented review should establish whether following the example produces the intended inspection step. This audit did not execute it or classify its technical behavior.

| Required lens | Method and evidence inspected | State |
|---|---|---|
| Technical and product-model fidelity | Target inventory; bounded `build.py` source locators | **Not assessed** as verification; no approved product-model revision supplied |
| Editorial quality | Target and packaged NVIDIA style profile | **Not assessed** as an editorial review |
| Information architecture and findability | Target references, `docs/README.md`, adjacent linked pages, local path inventory | **Partially assessed**; missing-reference finding above |
| Task and recovery support | Target’s non-Docker sequence and testing-page dependency | **Partially assessed**; execution and reader outcome unverified |
| Audience outcomes; human and agent separately | No declared audience exercise or participant results | **Insufficient evidence** for each |
| Security and other applicable constraints | Target’s credential and package-mirror sections identified for specialist review | **Not assessed**; no security conclusion |

**Checks and limitations:** Read-only file reads, directory listings, and bounded text searches were used. No build, lint, rendered-link, syntax, audience, or scored-quality check was run; no report artifacts were written. The granted tools did not include a bound change-manifest reader. The host reports 69 discovery gaps and blocked navigation evidence, so neither repository-wide coverage nor rendered navigation is established. Audiences, requested outcomes, risk boundaries, evaluation context, and product-model revision were not supplied. **Overall evidence state: insufficient for a scored judgment or release-readiness verdict.**
~~~~

## Step 2: derive-source-obligations

~~~~text
{
  "completeness": "bounded-not-proven",
  "digest": "13b936e4f714e70530adc397bbaea0eac0d4701278be363453e945e172d0734b",
  "dimensions": [
    {
      "dimension": "input-representations",
      "obligations": [
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-1",
          "sourceLocators": [
            "build.py:2921-2927"
          ],
          "statement": "A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.",
          "uncertainty": "Parsing was inspected but not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-2",
          "sourceLocators": [
            "build.py:2907-2919"
          ],
          "statement": "Each --image value must split into exactly two comma-separated parts, with an image name of base, gpu-base, pytorch, or inference; other forms trigger an error.",
          "uncertainty": "Validation was inspected but not executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-3",
          "sourceLocators": [
            "build.py:2604-2626",
            "build.py:2871-2905"
          ],
          "statement": "Repeated --backend, --repoagent, and --cache specifications select components; an omitted component tag is replaced with the computed default repository tag.",
          "uncertainty": "The parser and selection code were inspected; no build was executed."
        },
        {
          "dimension": "input-representations",
          "evidenceClass": "source-observation",
          "id": "OBL-INPUT-REPRESENTATIONS-4",
          "sourceLocators": [
            "build.py:2724-2743",
            "build.py:864-918"
          ],
          "statement": "Repeated --docker-build-secret specifications are parsed into comma-separated key/value fields; only recognized Docker build-secret keys are forwarded in generated docker build arguments.",
          "uncertainty": "The generated command was not executed; Docker's acceptance of any specification was not verified."
        }
      ],
      "reason": "The build entry point accepts command-line build selections and component specifications.",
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
            "build.py:2310-2368",
            "build.py:2788-2791"
          ],
          "statement": "--enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.",
          "uncertainty": "The list is a build-script selection, not proof that every selected component builds or is supported in a deployment."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-2",
          "sourceLocators": [
            "build.py:2499-2509",
            "build.py:2682-2698",
            "build.py:2814-2817",
            "build.py:76-85"
          ],
          "statement": "Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.",
          "uncertainty": "These are defaults in this repository revision, not evidence of published image availability; no build was run."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-3",
          "sourceLocators": [
            "build.py:111-153",
            "build.py:2475-2489",
            "build.py:2835-2836"
          ],
          "statement": "Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.",
          "uncertainty": "Host affinity and available memory were not measured and the build was not run."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-4",
          "sourceLocators": [
            "build.py:2929-2942",
            "build.py:347-374",
            "build.py:453-510"
          ],
          "statement": "For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.",
          "uncertainty": "The resulting CMake configuration was not executed or inspected."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-5",
          "sourceLocators": [
            "build.py:2846-2855"
          ],
          "statement": "The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.",
          "uncertainty": "No remote branch existence or build success was verified."
        },
        {
          "dimension": "defaults-and-overrides",
          "evidenceClass": "source-observation",
          "id": "OBL-DEFAULTS-AND-OVERRIDES-6",
          "sourceLocators": [
            "build.py:1665-1685"
          ],
          "statement": "Without an explicit base image, generated container builds choose a cuda-dl-base build image when GPU is enabled and ubuntu:24.04 otherwise; an inference image is used only when explicitly supplied.",
          "uncertainty": "Image resolution, availability, and actual image contents were not verified."
        }
      ],
      "reason": "The build entry point computes defaults and applies selected overrides.",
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
            "build.py:2390-2395",
            "build.py:3062-3065",
            "build.py:3222-3241"
          ],
          "statement": "--dryrun still generates build scripts and, in container mode, Dockerfiles, but skips executing the generated build script.",
          "uncertainty": "Generation and execution paths were inspected, not run."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-2",
          "sourceLocators": [
            "build.py:2793-2812",
            "build.py:3047-3065"
          ],
          "statement": "Container mode assigns the repository's build directory and creates it for generated scripts; non-container mode requires a caller-specified build directory and defaults its install directory beneath it.",
          "uncertainty": "No filesystem changes were made in this read-only review."
        },
        {
          "dimension": "mutable-state",
          "evidenceClass": "source-observation",
          "id": "OBL-MUTABLE-STATE-3",
          "sourceLocators": [
            "build.py:2871-2887"
          ],
          "statement": "When vllm is selected without python, the backend selection map gains python at the vllm tag.",
          "uncertainty": "Selection was inspected; downstream clone and build success were not observed."
        }
      ],
      "reason": "The build script changes parsed selections and writes generated build artifacts.",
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
            "build.py:2492-2497",
            "build.py:3150-3177",
            "build.py:317-344"
          ],
          "statement": "Backend clone commands target the selected Git organization, except armnn_tflite uses the specified GitLab organization and a backend preset may supply an organization override.",
          "uncertainty": "Remote access, authentication, and preset-file behavior were not verified; the referenced preset implementation was unavailable to read."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-2",
          "sourceLocators": [
            "build.py:1823-1830",
            "build.py:1846-1864"
          ],
          "statement": "If TRITON_GITCONFIG is set, the generated Docker run passes it by environment-variable name and writes its contents to /tmp/gitconfig inside the builder for Git use during cmake_build.",
          "uncertainty": "No credential value was read or exposed; container execution and external Git authorization were not verified."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-3",
          "sourceLocators": [
            "build.py:1790-1810"
          ],
          "statement": "The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.",
          "uncertainty": "Docker daemon access, path existence, and credential handling in a running container were not observed."
        },
        {
          "dimension": "destination-and-trust",
          "evidenceClass": "source-observation",
          "id": "OBL-DESTINATION-AND-TRUST-4",
          "sourceLocators": [
            "build.py:1753-1774",
            "build.py:1900-1913",
            "build.py:921-938"
          ],
          "statement": "When a docker-build-secret specification has id apt_sources, the generated apt-step mount uses its target or the default apt source-list path; generated build commands forward filtered secret specifications to Docker builds.",
          "uncertainty": "The apt-step generation was not traced exhaustively, and no Docker build or package-mirror access was executed."
        }
      ],
      "reason": "Generated builds access remote repositories, Docker, host resources, and optional credentials.",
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
            "build.py:156-163",
            "build.py:2793-2812"
          ],
          "statement": "--no-container-build without --build-dir exits with an error; container mode rejects caller-specified --build-dir, --install-dir, or --cmake-dir.",
          "uncertainty": "Exit paths were inspected, not executed."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-2",
          "sourceLocators": [
            "CMakeLists.txt:86-108"
          ],
          "statement": "CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.",
          "uncertainty": "These declared checks were not run against a configured build."
        },
        {
          "dimension": "error-status-retry",
          "evidenceClass": "source-observation",
          "id": "OBL-ERROR-STATUS-RETRY-3",
          "sourceLocators": [
            "build.py:156-163",
            "build.py:3235-3241"
          ],
          "statement": "Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.",
          "uncertainty": "No generated script was executed; this does not establish the status of any particular build."
        }
      ],
      "reason": "The build entry point rejects incompatible options and propagates generated-build failure.",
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
            "build.py:1731-1774",
            "build.py:1790-1802",
            "build.py:3222-3241"
          ],
          "statement": "Executing the default container-build path requires a usable Docker build/run environment because its generated script invokes docker build and docker run.",
          "uncertainty": "Docker installation, daemon access, permissions, and actual execution were not verified."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-2",
          "sourceLocators": [
            "build.py:1665-1679"
          ],
          "statement": "For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.",
          "uncertainty": "The RHEL path was not run and external image suitability was not established."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-3",
          "sourceLocators": [
            "build.py:166-184"
          ],
          "statement": "Target-platform detection rejects Windows, including an explicit --target-platform windows selection.",
          "uncertainty": "No platform-specific build was executed; this is a script rejection, not an exhaustive support policy."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-4",
          "sourceLocators": [
            "build.py:1665-1679",
            "build.py:194-203"
          ],
          "statement": "The default GPU build-container image is a cuda-dl-base devel Ubuntu 24.04 image, whereas the default CPU-only container base is ubuntu:24.04.",
          "uncertainty": "Image availability and host compatibility were not verified."
        },
        {
          "dimension": "environment-prerequisite",
          "evidenceClass": "source-observation",
          "id": "OBL-ENVIRONMENT-PREREQUISITE-5",
          "sourceLocators": [
            "CMakeLists.txt:27-34"
          ],
          "statement": "The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.",
          "uncertainty": "No installed CMake or compiler version was inspected."
        }
      ],
      "reason": "Build modes and selected features have platform, tool, or conditional configuration requirements.",
      "sourceLocators": [],
      "status": "applicable"
    }
  ],
  "identity": {
    "originalSourceAuthority": {
      "digest": "f4022791ffc5e6a9ba7760def685396cfc44818269108698ff4fc01107a04dfe",
      "kind": "docsfab-original-source-authority",
      "memberCount": 1765,
      "membersSha256": "f8b64ff4aa8eccea3e5cfbbef9135aea51da5d22d46db995d0dac72bd0ca2f52",
      "repositoryRevision": "45ac51335c8a510d809c45b546af4055d064af57",
      "schemaVersion": 1,
      "scope": "review-tracked-workspace",
      "scopeSha256": "75278226c42ffba94912a99d2350fff442ca2b790b0c1337a6c5536f7028084f",
      "workspaceSnapshotSha256": "0ddbf2e5a4db4d64bd0f1c96bdd1d83a53bb820f11288740b648908c768d9385"
    },
    "repositoryRevision": "45ac51335c8a510d809c45b546af4055d064af57",
    "scopeSha256": "75278226c42ffba94912a99d2350fff442ca2b790b0c1337a6c5536f7028084f",
    "sourceEvidenceSha256": "5749193f90ebd57c9820f2e449bee95bcb7f4694c3080ef8e01a235d945331db",
    "sources": [
      {
        "path": "build.py",
        "sha256": "a58c94e0528d3e9813556f92266ce8fc9618333376200812023044047badf63e"
      },
      {
        "path": "CMakeLists.txt",
        "sha256": "78abe8b82242e00c505b3c2a78ffddeb27741244f21e6610a21dcb591582fe80"
      }
    ],
    "workspaceSnapshotSha256": "0ddbf2e5a4db4d64bd0f1c96bdd1d83a53bb820f11288740b648908c768d9385"
  },
  "kind": "docsfab-source-obligation-ledger",
  "limitations": [
    "No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.",
    "No documentation candidate was inspected in this inventory-only phase.",
    "The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.",
    "This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps."
  ],
  "schemaVersion": 2
}
~~~~

## Step 3: lint-documentation

~~~~text
{"status":"unavailable","coverage":"Repository-required checks and selected repository-native documentation checks; commands may cover more than the requested pages. This is check execution evidence, not a quality approval.","snapshotSha256":"8c1c31bb4df38160731e8efa2a0bce73c48a1c82c1cd40ae53c2b61b6741c8c7","requiredChecks":[],"checks":[{"status":"unavailable","reason":"No supported native documentation checks were found. Supported entry points are documentation lint/check/link package scripts and documentation check Make targets."}],"templateConformance":{"schemaVersion":1,"kind":"docsfab-template-audit","mappingPolicy":{"id":"docsfab:template-audit-mapping","version":"2","digest":"9cf68be4a4edc6ef0db7ed86cb5a5ea0f838e9d874de344c3751ca77bc73557d"},"catalogDigest":"7b6b8c9bdaa1843294bb016da4a6e75a1d26fac3ca5a5b87861ab160cf7ac23b","scope":{"kind":"focused-set","enumeration":"complete","omittedEntries":0,"limitations":[]},"coverage":{"enumerated":1,"checked":0,"passed":0,"failed":0,"unmapped":1,"refused":0},"pages":[{"path":"docs/customization_guide/build.md","status":"unmapped","reason":"no-template-signal","candidates":[]}],"digest":"043cd2d1c88522f9262069097fafda9662b58a0ef8e1cebc83f493626ae51669"}}
~~~~

## Step 4: provisional-technical-verification

~~~~text
{
  "coverage": [
    {
      "evidence": [
        "CMakeLists.txt:27-34",
        "CMakeLists.txt:86-108",
        "build.py:1665-1685",
        "build.py:2310-2368",
        "build.py:2793-2942",
        "build.py:3047-3241",
        "build.py:864-918"
      ],
      "path": "docs/customization_guide/build.md",
      "reason": "Compared the target with the admitted build script and CMake configuration. This run reviewed 1 of 125 tracked Markdown pages, not the whole documentation set. No commands or builds were run; external service behavior and repository discovery remain unverified.",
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
              "build.py:2921-2927"
            ],
            "statement": "A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.",
            "uncertainty": "Parsing was inspected but not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-2",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2907-2919"
            ],
            "statement": "Each --image specification must contain exactly two comma-separated parts.",
            "uncertainty": "Validation in build.py:2909-2919 was inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "build.py:2907-2919"
            ],
            "statement": "The accepted --image names are base, gpu-base, pytorch, and inference; other names trigger an error.",
            "uncertainty": "Validation in build.py:2914-2919 was inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-4",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2604-2626",
              "build.py:2871-2905"
            ],
            "statement": "A backend or repository-agent specification without a tag uses the computed default repository tag.",
            "uncertainty": "Selection in build.py:2871-2896 was inspected; no clone was run."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "build.py:2604-2626",
              "build.py:2871-2905"
            ],
            "statement": "Repeated --backend, --repoagent, and --cache specifications populate their respective component selection maps.",
            "uncertainty": "Selection in build.py:2604-2626 and build.py:2871-2905 was inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "conflicting",
            "id": "FACT-6",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "build.py:2724-2743",
              "build.py:864-918"
            ],
            "statement": "Repeated --docker-build-secret specifications are parsed into comma-separated key/value fields; only recognized Docker build-secret keys are forwarded in generated docker build arguments.",
            "uncertainty": "The generated command was not executed; Docker's acceptance of any specification was not verified."
          }
        ],
        "reason": "The build entry point accepts command-line build selections and component specifications.",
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
              "TECH-005"
            ],
            "sourceLocators": [
              "build.py:2929-2942",
              "build.py:347-374",
              "build.py:453-510"
            ],
            "statement": "For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.",
            "uncertainty": "The resulting CMake configuration was not executed or inspected."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-11",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "build.py:2846-2855"
            ],
            "statement": "The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.",
            "uncertainty": "No remote branch existence or build success was verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-12",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1665-1685"
            ],
            "statement": "Without an explicit base image, generated container builds choose a cuda-dl-base build image when GPU is enabled and ubuntu:24.04 otherwise; an inference image is used only when explicitly supplied.",
            "uncertainty": "Image resolution, availability, and actual image contents were not verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-7",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "build.py:2310-2368",
              "build.py:2788-2791"
            ],
            "statement": "--enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.",
            "uncertainty": "The list is a build-script selection, not proof that every selected component builds or is supported in a deployment."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-8",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "build.py:2499-2509",
              "build.py:2682-2698",
              "build.py:2814-2817",
              "build.py:76-85"
            ],
            "statement": "Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.",
            "uncertainty": "These are defaults in this repository revision, not evidence of published image availability; no build was run."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-9",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "build.py:111-153",
              "build.py:2475-2489",
              "build.py:2835-2836"
            ],
            "statement": "Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.",
            "uncertainty": "Host affinity and available memory were not measured and the build was not run."
          }
        ],
        "reason": "The build entry point computes defaults and applies selected overrides.",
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
              "build.py:2390-2395",
              "build.py:3062-3065",
              "build.py:3222-3241"
            ],
            "statement": "--dryrun still generates build scripts and, in container mode, Dockerfiles, but skips executing the generated build script.",
            "uncertainty": "Generation and execution paths were inspected, not run."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-14",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2793-2812",
              "build.py:3047-3065"
            ],
            "statement": "Container mode assigns the repository build directory and creates it for generated scripts; non-container mode requires a caller-specified build directory.",
            "uncertainty": "Directory selection and creation in build.py:2793-2812 and build.py:3047-3065 were inspected; no filesystem changes were made."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-15",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "build.py:2793-2812",
              "build.py:3047-3065"
            ],
            "statement": "When non-container mode has no explicit install directory, it defaults beneath the caller-specified build directory.",
            "uncertainty": "The assignment in build.py:2798-2804 was inspected, not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-16",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "build.py:2871-2887"
            ],
            "statement": "When vllm is selected without python, the backend selection map gains python at the vllm tag.",
            "uncertainty": "Selection was inspected; downstream clone and build success were not observed."
          }
        ],
        "reason": "The build script changes parsed selections and writes generated build artifacts.",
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
              "TECH-009"
            ],
            "sourceLocators": [
              "build.py:2492-2497",
              "build.py:3150-3177",
              "build.py:317-344"
            ],
            "statement": "Backend clone commands target the selected Git organization, except armnn_tflite uses the specified GitLab organization and a backend preset may supply an organization override.",
            "uncertainty": "Remote access, authentication, and preset-file behavior were not verified; the referenced preset implementation was unavailable to read."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-18",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1823-1830",
              "build.py:1846-1864"
            ],
            "statement": "If TRITON_GITCONFIG is set, the generated Docker run passes it by environment-variable name and writes its contents to /tmp/gitconfig inside the builder for Git use during cmake_build.",
            "uncertainty": "No credential value was read or exposed; container execution and external Git authorization were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-19",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "build.py:1790-1810"
            ],
            "statement": "The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.",
            "uncertainty": "Docker daemon access, path existence, and credential handling in a running container were not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-20",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1753-1774",
              "build.py:1900-1913",
              "build.py:921-938"
            ],
            "statement": "When a docker-build-secret specification has id apt_sources, the generated apt-step mount uses its target or the default apt source-list path; generated build commands forward filtered secret specifications to Docker builds.",
            "uncertainty": "The apt-step generation was not traced exhaustively, and no Docker build or package-mirror access was executed."
          }
        ],
        "reason": "Generated builds access remote repositories, Docker, host resources, and optional credentials.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "documented",
            "id": "FACT-21",
            "issueIds": [],
            "sourceLocators": [
              "build.py:156-163",
              "build.py:2793-2812"
            ],
            "statement": "--no-container-build without --build-dir exits with an error.",
            "uncertainty": "The exit branch in build.py:2798-2800 was inspected, not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-22",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "build.py:156-163",
              "build.py:2793-2812"
            ],
            "statement": "Container mode rejects a caller-specified --build-dir, --install-dir, or --cmake-dir.",
            "uncertainty": "The exit branches in build.py:2805-2812 were inspected, not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-011"
            ],
            "sourceLocators": [
              "CMakeLists.txt:86-108"
            ],
            "statement": "CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.",
            "uncertainty": "These declared checks were not run against a configured build."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-24",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "build.py:156-163",
              "build.py:3235-3241"
            ],
            "statement": "Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.",
            "uncertainty": "No generated script was executed; this does not establish the status of any particular build."
          }
        ],
        "reason": "The build entry point rejects incompatible options and propagates generated-build failure.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-25",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1731-1774",
              "build.py:1790-1802",
              "build.py:3222-3241"
            ],
            "statement": "Executing the default container-build path requires a usable Docker build/run environment because its generated script invokes docker build and docker run.",
            "uncertainty": "Docker installation, daemon access, permissions, and actual execution were not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-26",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "build.py:1665-1679"
            ],
            "statement": "For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.",
            "uncertainty": "The RHEL path was not run and external image suitability was not established."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "conflicting",
            "id": "FACT-27",
            "issueIds": [
              "TECH-013"
            ],
            "sourceLocators": [
              "build.py:166-184"
            ],
            "statement": "Target-platform detection rejects Windows, including an explicit --target-platform windows selection.",
            "uncertainty": "No platform-specific build was executed; this is a script rejection, not an exhaustive support policy."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-28",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1665-1679",
              "build.py:194-203"
            ],
            "statement": "The default GPU build-container image is a cuda-dl-base devel Ubuntu 24.04 image, whereas the default CPU-only container base is ubuntu:24.04.",
            "uncertainty": "Image availability and host compatibility were not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-011"
            ],
            "sourceLocators": [
              "CMakeLists.txt:27-34"
            ],
            "statement": "The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.",
            "uncertainty": "No installed CMake or compiler version was inspected."
          }
        ],
        "reason": "Build modes and selected features have platform, tool, or conditional configuration requirements.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.",
      "No documentation candidate was inspected in this inventory-only phase.",
      "The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.",
      "This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2604-2626; build.py:2871-2905; build.py:2921-2927",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-1 (omitted): A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.\nQualification: Parsing was inspected but not executed.\n\nFact FACT-5 (omitted): Repeated --backend, --repoagent, and --cache specifications populate their respective component selection maps.\nQualification: Selection in build.py:2604-2626 and build.py:2871-2905 was inspected, not executed.",
        "id": "TECH-001",
        "location": "docs/customization_guide/build.md:158",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.\nQualification: Parsing was inspected but not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): Repeated --backend, --repoagent, and --cache specifications populate their respective component selection maps.\nQualification: Selection in build.py:2604-2626 and build.py:2871-2905 was inspected, not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2907-2919",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-3 (omitted): The accepted --image names are base, gpu-base, pytorch, and inference; other names trigger an error.\nQualification: Validation in build.py:2914-2919 was inspected, not executed.",
        "id": "TECH-002",
        "location": "docs/customization_guide/build.md:139",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): The accepted --image names are base, gpu-base, pytorch, and inference; other names trigger an error.\nQualification: Validation in build.py:2914-2919 was inspected, not executed.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:2724-2743; build.py:864-918",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-6 (conflicting): Repeated --docker-build-secret specifications are parsed into comma-separated key/value fields; only recognized Docker build-secret keys are forwarded in generated docker build arguments.\nQualification: The generated command was not executed; Docker's acceptance of any specification was not verified.",
        "id": "TECH-003",
        "location": "docs/customization_guide/build.md:187",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-6 (conflicting): Repeated --docker-build-secret specifications are parsed into comma-separated key/value fields; only recognized Docker build-secret keys are forwarded in generated docker build arguments.\nQualification: The generated command was not executed; Docker's acceptance of any specification was not verified.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:2310-2368; build.py:2788-2791",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-7 (conflicting): --enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.\nQualification: The list is a build-script selection, not proof that every selected component builds or is supported in a deployment.",
        "id": "TECH-004",
        "location": "docs/customization_guide/build.md:150",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-7 (conflicting): --enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.\nQualification: The list is a build-script selection, not proof that every selected component builds or is supported in a deployment.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:111-153; build.py:2475-2489; build.py:2499-2509; build.py:2682-2698; build.py:2814-2817; build.py:2835-2836; build.py:2929-2942; build.py:347-374; build.py:453-510; build.py:76-85",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-10 (omitted): For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.\nQualification: The resulting CMake configuration was not executed or inspected.\n\nFact FACT-8 (omitted): Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.\nQualification: These are defaults in this repository revision, not evidence of published image availability; no build was run.\n\nFact FACT-9 (omitted): Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.\nQualification: Host affinity and available memory were not measured and the build was not run.",
        "id": "TECH-005",
        "location": "docs/customization_guide/build.md:158",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.\nQualification: The resulting CMake configuration was not executed or inspected.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-8 (omitted): Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.\nQualification: These are defaults in this repository revision, not evidence of published image availability; no build was run.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-9 (omitted): Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.\nQualification: Host affinity and available memory were not measured and the build was not run.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:2846-2855",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-11 (conflicting): The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.\nQualification: No remote branch existence or build success was verified.",
        "id": "TECH-006",
        "location": "docs/customization_guide/build.md:174-185",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-11 (conflicting): The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.\nQualification: No remote branch existence or build success was verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:156-163; build.py:2793-2812; build.py:3047-3065; build.py:3235-3241",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-15 (omitted): When non-container mode has no explicit install directory, it defaults beneath the caller-specified build directory.\nQualification: The assignment in build.py:2798-2804 was inspected, not executed.\n\nFact FACT-22 (omitted): Container mode rejects a caller-specified --build-dir, --install-dir, or --cmake-dir.\nQualification: The exit branches in build.py:2805-2812 were inspected, not executed.\n\nFact FACT-24 (omitted): Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.\nQualification: No generated script was executed; this does not establish the status of any particular build.",
        "id": "TECH-007",
        "location": "docs/customization_guide/build.md:348-380",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-15 (omitted): When non-container mode has no explicit install directory, it defaults beneath the caller-specified build directory.\nQualification: The assignment in build.py:2798-2804 was inspected, not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-22 (omitted): Container mode rejects a caller-specified --build-dir, --install-dir, or --cmake-dir.\nQualification: The exit branches in build.py:2805-2812 were inspected, not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-24 (omitted): Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.\nQualification: No generated script was executed; this does not establish the status of any particular build.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2871-2887",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-16 (omitted): When vllm is selected without python, the backend selection map gains python at the vllm tag.\nQualification: Selection was inspected; downstream clone and build success were not observed.",
        "id": "TECH-008",
        "location": "docs/customization_guide/build.md:334",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-16 (omitted): When vllm is selected without python, the backend selection map gains python at the vllm tag.\nQualification: Selection was inspected; downstream clone and build success were not observed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2492-2497; build.py:3150-3177; build.py:317-344",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-17 (omitted): Backend clone commands target the selected Git organization, except armnn_tflite uses the specified GitLab organization and a backend preset may supply an organization override.\nQualification: Remote access, authentication, and preset-file behavior were not verified; the referenced preset implementation was unavailable to read.",
        "id": "TECH-009",
        "location": "docs/customization_guide/build.md:162-185",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-17 (omitted): Backend clone commands target the selected Git organization, except armnn_tflite uses the specified GitLab organization and a backend preset may supply an organization override.\nQualification: Remote access, authentication, and preset-file behavior were not verified; the referenced preset implementation was unavailable to read.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:1790-1810",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-19 (omitted): The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.\nQualification: Docker daemon access, path existence, and credential handling in a running container were not observed.",
        "id": "TECH-010",
        "location": "docs/customization_guide/build.md:221-263",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-19 (omitted): The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.\nQualification: Docker daemon access, path existence, and credential handling in a running container were not observed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "CMakeLists.txt:27-34; CMakeLists.txt:86-108",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-23 (omitted): CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.\nQualification: These declared checks were not run against a configured build.\n\nFact FACT-29 (omitted): The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.\nQualification: No installed CMake or compiler version was inspected.",
        "id": "TECH-011",
        "location": "docs/customization_guide/build.md:334-380",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.\nQualification: These declared checks were not run against a configured build.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.\nQualification: No installed CMake or compiler version was inspected.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:1665-1679",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-26 (omitted): For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.\nQualification: The RHEL path was not run and external image suitability was not established.",
        "id": "TECH-012",
        "location": "docs/customization_guide/build.md:429-436",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-26 (omitted): For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.\nQualification: The RHEL path was not run and external image suitability was not established.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:166-184",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-27 (conflicting): Target-platform detection rejects Windows, including an explicit --target-platform windows selection.\nQualification: No platform-specific build was executed; this is a script rejection, not an exhaustive support policy.",
        "id": "TECH-013",
        "location": "docs/customization_guide/build.md:411-420",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-27 (conflicting): Target-platform detection rejects Windows, including an explicit --target-platform windows selection.\nQualification: No platform-specific build was executed; this is a script rejection, not an exhaustive support policy.",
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
        "CMakeLists.txt:27-34",
        "CMakeLists.txt:86-108",
        "build.py:166-203",
        "build.py:1665-1864",
        "build.py:2310-2368",
        "build.py:2752-2942",
        "build.py:2990-3241",
        "build.py:864-938"
      ],
      "path": "docs/customization_guide/build.md",
      "reason": "Compared the page with the admitted build script and CMake configuration. This run reviewed 1 of 125 tracked Markdown pages, not the whole documentation set. No builds or commands were run; repository discovery remains incomplete.",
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
              "build.py:2921-2927"
            ],
            "statement": "A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.",
            "uncertainty": "Parsing was inspected but not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-2",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2907-2919"
            ],
            "statement": "Each --image value must split into exactly two comma-separated parts.",
            "uncertainty": "Validation at build.py:2909-2913 was inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-3",
            "issueIds": [
              "TECH-002"
            ],
            "sourceLocators": [
              "build.py:2907-2919"
            ],
            "statement": "The accepted --image names are base, gpu-base, pytorch, and inference; other names trigger an error.",
            "uncertainty": "Validation at build.py:2914-2919 was inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-4",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2604-2626",
              "build.py:2871-2905"
            ],
            "statement": "A backend or repository-agent specification without a tag uses the computed default repository tag.",
            "uncertainty": "Selection at build.py:2873-2896 was inspected; no clone was run."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-5",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "build.py:2604-2626",
              "build.py:2871-2905"
            ],
            "statement": "A cache specification without a tag uses the computed default repository tag.",
            "uncertainty": "Selection at build.py:2898-2905 was inspected; no build was run."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "omitted",
            "id": "FACT-6",
            "issueIds": [
              "TECH-001"
            ],
            "sourceLocators": [
              "build.py:2604-2626",
              "build.py:2871-2905"
            ],
            "statement": "Repeated --backend, --repoagent, and --cache specifications populate their respective component selection maps.",
            "uncertainty": "Parsing and selection at build.py:2604-2626 and build.py:2873-2905 were inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "documented",
            "id": "FACT-7",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2724-2743",
              "build.py:864-918"
            ],
            "statement": "--docker-build-secret may be specified repeatedly.",
            "uncertainty": "The parser at build.py:2724-2727 was inspected, not executed."
          },
          {
            "dimension": "input-representations",
            "documentationDisposition": "conflicting",
            "id": "FACT-8",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "build.py:2724-2743",
              "build.py:864-918"
            ],
            "statement": "Secret specifications are parsed into comma-separated key/value fields; generated docker build arguments forward only fields whose keys appear in DOCKER_BUILD_SECRET_KEYS.",
            "uncertainty": "Generation at build.py:846-849 and build.py:864-918 was inspected, not executed; Docker acceptance was not verified."
          }
        ],
        "reason": "The build entry point accepts command-line build selections and component specifications.",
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
              "TECH-005"
            ],
            "sourceLocators": [
              "build.py:2499-2509",
              "build.py:2682-2698",
              "build.py:2814-2817",
              "build.py:76-85"
            ],
            "statement": "Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.",
            "uncertainty": "These are defaults in this repository revision, not evidence of published image availability; no build was run."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-11",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "build.py:111-153",
              "build.py:2475-2489",
              "build.py:2835-2836"
            ],
            "statement": "Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.",
            "uncertainty": "Host affinity and available memory were not measured and the build was not run."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "omitted",
            "id": "FACT-12",
            "issueIds": [
              "TECH-005"
            ],
            "sourceLocators": [
              "build.py:2929-2942",
              "build.py:347-374",
              "build.py:453-510"
            ],
            "statement": "For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.",
            "uncertainty": "The resulting CMake configuration was not executed or inspected."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-13",
            "issueIds": [
              "TECH-006"
            ],
            "sourceLocators": [
              "build.py:2846-2855"
            ],
            "statement": "The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.",
            "uncertainty": "No remote branch existence or build success was verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "documented",
            "id": "FACT-14",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1665-1685"
            ],
            "statement": "Without an explicit base image, generated container builds choose a cuda-dl-base build image when GPU is enabled and ubuntu:24.04 otherwise; an inference image is used only when explicitly supplied.",
            "uncertainty": "Image resolution, availability, and actual image contents were not verified."
          },
          {
            "dimension": "defaults-and-overrides",
            "documentationDisposition": "conflicting",
            "id": "FACT-9",
            "issueIds": [
              "TECH-004"
            ],
            "sourceLocators": [
              "build.py:2310-2368",
              "build.py:2788-2791"
            ],
            "statement": "--enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.",
            "uncertainty": "The list is a build-script selection, not proof that every selected component builds or is supported in a deployment."
          }
        ],
        "reason": "The build entry point computes defaults and applies selected overrides.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "mutable-state",
        "facts": [
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-15",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2390-2395",
              "build.py:3062-3065",
              "build.py:3222-3241"
            ],
            "statement": "--dryrun still generates build scripts and, in container mode, Dockerfiles, but skips executing the generated build script.",
            "uncertainty": "Generation and execution paths were inspected, not run."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "documented",
            "id": "FACT-16",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2793-2812",
              "build.py:3047-3065"
            ],
            "statement": "Container mode assigns the repository build directory and creates it for generated scripts; non-container mode requires a caller-specified build directory.",
            "uncertainty": "Directory handling at build.py:2798-2812 and build.py:3062-3065 was inspected; no filesystem changes were made."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-17",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "build.py:2793-2812",
              "build.py:3047-3065"
            ],
            "statement": "In non-container mode without an explicit install directory, the install directory defaults to opt/tritonserver beneath the caller-specified build directory.",
            "uncertainty": "The assignment at build.py:2798-2804 was inspected, not executed."
          },
          {
            "dimension": "mutable-state",
            "documentationDisposition": "omitted",
            "id": "FACT-18",
            "issueIds": [
              "TECH-008"
            ],
            "sourceLocators": [
              "build.py:2871-2887"
            ],
            "statement": "When vllm is selected without python, the backend selection map gains python at the vllm tag.",
            "uncertainty": "Selection was inspected; downstream clone and build success were not observed."
          }
        ],
        "reason": "The build script changes parsed selections and writes generated build artifacts.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "destination-and-trust",
        "facts": [
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-19",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2492-2497",
              "build.py:3150-3177",
              "build.py:317-344"
            ],
            "statement": "Backend clone commands ordinarily use the selected Git organization.",
            "uncertainty": "The selected organization at build.py:2492-2497 and build.py:3150-3177 was inspected; remote access and authorization were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-20",
            "issueIds": [
              "TECH-009"
            ],
            "sourceLocators": [
              "build.py:2492-2497",
              "build.py:3150-3177",
              "build.py:317-344"
            ],
            "statement": "armnn_tflite backend clone commands instead use the GitLab organization specified in build.py.",
            "uncertainty": "The branch at build.py:3150-3156 was inspected; no remote clone was run."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-21",
            "issueIds": [],
            "sourceLocators": [
              "build.py:2492-2497",
              "build.py:3150-3177",
              "build.py:317-344"
            ],
            "statement": "An applied backend preset may provide a per-backend clone-organization override.",
            "uncertainty": "The override handoff at build.py:2990-3024 and its use at build.py:3153-3156 were inspected; preset implementation and actual clone behavior were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-22",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1823-1830",
              "build.py:1846-1864"
            ],
            "statement": "If TRITON_GITCONFIG is set, the generated Docker run passes it by environment-variable name and writes its contents to /tmp/gitconfig inside the builder for Git use during cmake_build.",
            "uncertainty": "No credential value was read or exposed; container execution and external Git authorization were not verified."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "omitted",
            "id": "FACT-23",
            "issueIds": [
              "TECH-010"
            ],
            "sourceLocators": [
              "build.py:1790-1810"
            ],
            "statement": "The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.",
            "uncertainty": "Docker daemon access, path existence, and credential handling in a running container were not observed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "documented",
            "id": "FACT-24",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1753-1774",
              "build.py:1900-1913",
              "build.py:921-938"
            ],
            "statement": "For an apt_sources secret, the generated apt-step mount uses its specified target or the default apt source-list path.",
            "uncertainty": "Generation at build.py:921-938 was inspected; no Docker build or package-mirror access was executed."
          },
          {
            "dimension": "destination-and-trust",
            "documentationDisposition": "conflicting",
            "id": "FACT-25",
            "issueIds": [
              "TECH-003"
            ],
            "sourceLocators": [
              "build.py:1753-1774",
              "build.py:1900-1913",
              "build.py:921-938"
            ],
            "statement": "Generated Docker build commands forward only recognized secret-specification fields, rather than forwarding the specification unchanged.",
            "uncertainty": "Command generation at build.py:846-849, build.py:902-918, and build.py:1753-1774 was inspected, not executed."
          }
        ],
        "reason": "Generated builds access remote repositories, Docker, host resources, and optional credentials.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "error-status-retry",
        "facts": [
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "documented",
            "id": "FACT-26",
            "issueIds": [],
            "sourceLocators": [
              "build.py:156-163",
              "build.py:2793-2812"
            ],
            "statement": "--no-container-build without --build-dir exits with an error.",
            "uncertainty": "The branch at build.py:2798-2800 was inspected, not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-27",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "build.py:156-163",
              "build.py:2793-2812"
            ],
            "statement": "Container mode rejects a caller-specified --build-dir, --install-dir, or --cmake-dir.",
            "uncertainty": "The branches at build.py:2805-2812 were inspected, not executed."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-28",
            "issueIds": [
              "TECH-011"
            ],
            "sourceLocators": [
              "CMakeLists.txt:86-108"
            ],
            "statement": "CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.",
            "uncertainty": "These declared checks were not run against a configured build."
          },
          {
            "dimension": "error-status-retry",
            "documentationDisposition": "omitted",
            "id": "FACT-29",
            "issueIds": [
              "TECH-007"
            ],
            "sourceLocators": [
              "build.py:156-163",
              "build.py:3235-3241"
            ],
            "statement": "Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.",
            "uncertainty": "No generated script was executed; this does not establish the status of any particular build."
          }
        ],
        "reason": "The build entry point rejects incompatible options and propagates generated-build failure.",
        "sourceLocators": [],
        "status": "applicable"
      },
      {
        "dimension": "environment-prerequisite",
        "facts": [
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-30",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1731-1774",
              "build.py:1790-1802",
              "build.py:3222-3241"
            ],
            "statement": "Executing the default container-build path requires a usable Docker build/run environment because its generated script invokes docker build and docker run.",
            "uncertainty": "Docker installation, daemon access, permissions, and actual execution were not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-31",
            "issueIds": [
              "TECH-012"
            ],
            "sourceLocators": [
              "build.py:1665-1679"
            ],
            "statement": "For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.",
            "uncertainty": "The RHEL path was not run and external image suitability was not established."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-32",
            "issueIds": [
              "TECH-013"
            ],
            "sourceLocators": [
              "build.py:166-184"
            ],
            "statement": "Target-platform detection rejects Windows, including an explicit --target-platform windows selection.",
            "uncertainty": "No platform-specific build was executed; this is a script rejection, not an exhaustive support policy."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "documented",
            "id": "FACT-33",
            "issueIds": [],
            "sourceLocators": [
              "build.py:1665-1679",
              "build.py:194-203"
            ],
            "statement": "The default GPU build-container image is a cuda-dl-base devel Ubuntu 24.04 image, whereas the default CPU-only container base is ubuntu:24.04.",
            "uncertainty": "Image availability and host compatibility were not verified."
          },
          {
            "dimension": "environment-prerequisite",
            "documentationDisposition": "omitted",
            "id": "FACT-34",
            "issueIds": [
              "TECH-011"
            ],
            "sourceLocators": [
              "CMakeLists.txt:27-34"
            ],
            "statement": "The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.",
            "uncertainty": "No installed CMake or compiler version was inspected."
          }
        ],
        "reason": "Build modes and selected features have platform, tool, or conditional configuration requirements.",
        "sourceLocators": [],
        "status": "applicable"
      }
    ],
    "limitations": [
      "No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.",
      "No documentation candidate was inspected in this inventory-only phase.",
      "The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.",
      "This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps."
    ]
  },
  "review": {
    "issues": [
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2604-2626; build.py:2871-2905; build.py:2921-2927",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-1 (omitted): A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.\nQualification: Parsing was inspected but not executed.\n\nFact FACT-5 (omitted): A cache specification without a tag uses the computed default repository tag.\nQualification: Selection at build.py:2898-2905 was inspected; no build was run.\n\nFact FACT-6 (omitted): Repeated --backend, --repoagent, and --cache specifications populate their respective component selection maps.\nQualification: Parsing and selection at build.py:2604-2626 and build.py:2873-2905 were inspected, not executed.",
        "id": "TECH-001",
        "location": "docs/customization_guide/build.md:158-160",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-1 (omitted): A --library-paths value is added to the backend path map only when splitting it on colons produces exactly two parts.\nQualification: Parsing was inspected but not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-5 (omitted): A cache specification without a tag uses the computed default repository tag.\nQualification: Selection at build.py:2898-2905 was inspected; no build was run.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-6 (omitted): Repeated --backend, --repoagent, and --cache specifications populate their respective component selection maps.\nQualification: Parsing and selection at build.py:2604-2626 and build.py:2873-2905 were inspected, not executed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2907-2919",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-3 (omitted): The accepted --image names are base, gpu-base, pytorch, and inference; other names trigger an error.\nQualification: Validation at build.py:2914-2919 was inspected, not executed.",
        "id": "TECH-002",
        "location": "docs/customization_guide/build.md:139-144",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-3 (omitted): The accepted --image names are base, gpu-base, pytorch, and inference; other names trigger an error.\nQualification: Validation at build.py:2914-2919 was inspected, not executed.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:1753-1774; build.py:1900-1913; build.py:2724-2743; build.py:864-918; build.py:921-938",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-8 (conflicting): Secret specifications are parsed into comma-separated key/value fields; generated docker build arguments forward only fields whose keys appear in DOCKER_BUILD_SECRET_KEYS.\nQualification: Generation at build.py:846-849 and build.py:864-918 was inspected, not executed; Docker acceptance was not verified.\n\nFact FACT-25 (conflicting): Generated Docker build commands forward only recognized secret-specification fields, rather than forwarding the specification unchanged.\nQualification: Command generation at build.py:846-849, build.py:902-918, and build.py:1753-1774 was inspected, not executed.",
        "id": "TECH-003",
        "location": "docs/customization_guide/build.md:189-204",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-8 (conflicting): Secret specifications are parsed into comma-separated key/value fields; generated docker build arguments forward only fields whose keys appear in DOCKER_BUILD_SECRET_KEYS.\nQualification: Generation at build.py:846-849 and build.py:864-918 was inspected, not executed; Docker acceptance was not verified.\n\nCorrect the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-25 (conflicting): Generated Docker build commands forward only recognized secret-specification fields, rather than forwarding the specification unchanged.\nQualification: Command generation at build.py:846-849, build.py:902-918, and build.py:1753-1774 was inspected, not executed.",
        "severity": "major"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:2310-2368; build.py:2788-2791",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-9 (conflicting): --enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.\nQualification: The list is a build-script selection, not proof that every selected component builds or is supported in a deployment.",
        "id": "TECH-004",
        "location": "docs/customization_guide/build.md:150-155",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-9 (conflicting): --enable-all sets the listed feature flags and adds listed backends, repository agents, caches, filesystems, and endpoints that were not already requested.\nQualification: The list is a build-script selection, not proof that every selected component builds or is supported in a deployment.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:111-153; build.py:2475-2489; build.py:2499-2509; build.py:2682-2698; build.py:2814-2817; build.py:2835-2836; build.py:2929-2942; build.py:347-374; build.py:453-510; build.py:76-85",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-10 (omitted): Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.\nQualification: These are defaults in this repository revision, not evidence of published image availability; no build was run.\n\nFact FACT-11 (omitted): Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.\nQualification: Host affinity and available memory were not measured and the build was not run.\n\nFact FACT-12 (omitted): For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.\nQualification: The resulting CMake configuration was not executed or inspected.",
        "id": "TECH-005",
        "location": "docs/customization_guide/build.md:158-160",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-10 (omitted): Absent --version, the build uses release_version 2.77.0dev from DEFAULT_TRITON_VERSION_MAP; the map also supplies default Triton, upstream, and cuda-dl-base container-version flags.\nQualification: These are defaults in this repository revision, not evidence of published image availability; no build was run.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-11 (omitted): Absent -j/--build-parallel, the build chooses at least one job from usable CPU count and, when available memory can be determined, caps jobs using approximately 2 GiB per job.\nQualification: Host affinity and available memory were not measured and the build was not run.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-12 (omitted): For generated core CMake arguments, --override-core-cmake-arg replaces a matching build-script value, while --extra-core-cmake-arg appends a CMake definition after the generated definitions.\nQualification: The resulting CMake configuration was not executed or inspected.",
        "severity": "minor"
      },
      {
        "category": "technical_accuracy",
        "evidence": {
          "locator": "build.py:2846-2855",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-13 (conflicting): The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.\nQualification: No remote branch existence or build success was verified.",
        "id": "TECH-006",
        "location": "docs/customization_guide/build.md:174-185",
        "required_change": "Correct the documentation to this source-supported behavior and preserve its qualifications.\nFact FACT-13 (conflicting): The default component repository tag is main when --triton-container-version ends in dev; otherwise it is that container version prefixed with r.\nQualification: No remote branch existence or build success was verified.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:156-163; build.py:2793-2812; build.py:3047-3065; build.py:3235-3241",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-17 (omitted): In non-container mode without an explicit install directory, the install directory defaults to opt/tritonserver beneath the caller-specified build directory.\nQualification: The assignment at build.py:2798-2804 was inspected, not executed.\n\nFact FACT-27 (omitted): Container mode rejects a caller-specified --build-dir, --install-dir, or --cmake-dir.\nQualification: The branches at build.py:2805-2812 were inspected, not executed.\n\nFact FACT-29 (omitted): Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.\nQualification: No generated script was executed; this does not establish the status of any particular build.",
        "id": "TECH-007",
        "location": "docs/customization_guide/build.md:348-380",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-17 (omitted): In non-container mode without an explicit install directory, the install directory defaults to opt/tritonserver beneath the caller-specified build directory.\nQualification: The assignment at build.py:2798-2804 was inspected, not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-27 (omitted): Container mode rejects a caller-specified --build-dir, --install-dir, or --cmake-dir.\nQualification: The branches at build.py:2805-2812 were inspected, not executed.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-29 (omitted): Outside --dryrun, build.py waits for its generated build script and exits with an error if that script returns a nonzero status.\nQualification: No generated script was executed; this does not establish the status of any particular build.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2871-2887",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-18 (omitted): When vllm is selected without python, the backend selection map gains python at the vllm tag.\nQualification: Selection was inspected; downstream clone and build success were not observed.",
        "id": "TECH-008",
        "location": "docs/customization_guide/build.md:334-346",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-18 (omitted): When vllm is selected without python, the backend selection map gains python at the vllm tag.\nQualification: Selection was inspected; downstream clone and build success were not observed.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:2492-2497; build.py:3150-3177; build.py:317-344",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-20 (omitted): armnn_tflite backend clone commands instead use the GitLab organization specified in build.py.\nQualification: The branch at build.py:3150-3156 was inspected; no remote clone was run.",
        "id": "TECH-009",
        "location": "docs/customization_guide/build.md:162-185",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-20 (omitted): armnn_tflite backend clone commands instead use the GitLab organization specified in build.py.\nQualification: The branch at build.py:3150-3156 was inspected; no remote clone was run.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:1790-1810",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-23 (omitted): The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.\nQualification: Docker daemon access, path existence, and credential handling in a running container were not observed.",
        "id": "TECH-010",
        "location": "docs/customization_guide/build.md:221-263",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-23 (omitted): The generated container build mounts the host Docker socket into the builder and, if the specified Docker config path exists, mounts it at /root/.docker/config.json.\nQualification: Docker daemon access, path existence, and credential handling in a running container were not observed.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "CMakeLists.txt:27-34; CMakeLists.txt:86-108",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-28 (omitted): CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.\nQualification: These declared checks were not run against a configured build.\n\nFact FACT-34 (omitted): The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.\nQualification: No installed CMake or compiler version was inspected.",
        "id": "TECH-011",
        "location": "docs/customization_guide/build.md:334-380",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-28 (omitted): CMake configuration rejects metrics without stats, tracing without stats, CPU or GPU metrics without metrics, GPU metrics without GPU support, and ASAN with GPU support.\nQualification: These declared checks were not run against a configured build.\n\nDocument this source-supported behavior and preserve its qualifications.\nFact FACT-34 (omitted): The root CMake configuration declares a minimum CMake version of 3.31.8 and a cached minimum C++ standard of 20.\nQualification: No installed CMake or compiler version was inspected.",
        "severity": "minor"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:1665-1679",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-31 (omitted): For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.\nQualification: The RHEL path was not run and external image suitability was not established.",
        "id": "TECH-012",
        "location": "docs/customization_guide/build.md:429-436",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-31 (omitted): For a RHEL-targeted container build, a caller-supplied base image is required; otherwise Dockerfile generation raises KeyError.\nQualification: The RHEL path was not run and external image suitability was not established.",
        "severity": "major"
      },
      {
        "category": "completeness",
        "evidence": {
          "locator": "build.py:166-184",
          "source_id": "45ac51335c8a510d809c45b546af4055d064af57"
        },
        "finding": "Fact FACT-32 (omitted): Target-platform detection rejects Windows, including an explicit --target-platform windows selection.\nQualification: No platform-specific build was executed; this is a script rejection, not an exhaustive support policy.",
        "id": "TECH-013",
        "location": "docs/customization_guide/build.md:411-420",
        "required_change": "Document this source-supported behavior and preserve its qualifications.\nFact FACT-32 (omitted): Target-platform detection rejects Windows, including an explicit --target-platform windows selection.\nQualification: No platform-specific build was executed; this is a script rejection, not an exhaustive support policy.",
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
      "category": "task_success",
      "evidence": {
        "locator": "docs/customization_guide/build.md:358-364",
        "source_id": "docs/customization_guide/build.md"
      },
      "finding": "The non-Docker instructions tell readers to use `--dryrun` to identify dependencies, but the immediately following command omits that flag. A reader following the example cannot obtain the described dry-run result. This is a static documentation inconsistency; the command was not executed. This run reviewed 1 of 125 tracked Markdown pages, not the whole documentation set.",
      "id": "DOC-001",
      "location": "docs/customization_guide/build.md:358",
      "required_change": "Make the example match the stated dependency-inspection step, and distinguish it from the later build command.",
      "severity": "major"
    },
    {
      "category": "information_architecture",
      "evidence": {
        "locator": ".docsfab-governed-assets/skills/review-documentation/SKILL.md:84-88",
        "source_id": "review-documentation/SKILL.md"
      },
      "finding": "The first paragraph routes readers to related tasks but does not end with the required link to the parent page. Readers entering this child page lack the prescribed route back to its broader context. The review-documentation guide applies this first-paragraph rule to each page.",
      "id": "DOC-002",
      "location": "docs/customization_guide/build.md:31",
      "required_change": "End the first paragraph with the prescribed 'For more information, refer to' sentence linking to the parent page.",
      "severity": "minor"
    },
    {
      "category": "style_compliance",
      "evidence": {
        "locator": ".docsfab-governed-assets/skills/review-documentation/SKILL.md:101-103",
        "source_id": "review-documentation/SKILL.md"
      },
      "finding": "Bash command blocks include `$` shell prompts, including the build, secret, and authentication examples. Readers copying a command must remove the prompt first. The review-documentation guide explicitly requires command blocks without shell prompt markers.",
      "id": "DOC-003",
      "location": "docs/customization_guide/build.md:154",
      "required_change": "Remove shell prompt markers from command blocks on this page while preserving the commands and their placeholders.",
      "severity": "minor"
    }
  ],
  "verdict": "needs-revision"
}
~~~~

## Step 7: test-audience-understanding

~~~~text
**Result: insufficient-evidence.** The supplied repository context identifies `docs/customization_guide/build.md` at repository revision `45ac51335c8a510d809c45b546af4055d064af57`, and I inspected that page directly. It does not supply an immutable documentation revision and delivery surface for the candidate, an authoritative versioned product reference model and approved evidence revision, or a versioned scenario corpus with a usable independent oracle. The declared audience and representative participant, evaluator independence, retention boundary, and run authority are also missing.

No candidate revision mismatch or invalid evidence was established; those questions remain unverified. **No new participant attempt ran.** This prerequisite check is not audience evidence or a quality pass. The approved review scope was **1 of 125 tracked Markdown pages**, not the whole documentation set; repository discovery remains incomplete.
~~~~

## Step 8: evaluate-document-quality

~~~~text
# Documentation Quality Evaluation Report

## Findings

- Major — TECH-003, TECH-004, TECH-006: secret forwarding, enable-all scope, and repository-tag claims conflict with build.py (docs/customization_guide/build.md:150-204; build.py:846-849,902-918,2310-2368,2846-2855).
- Major — TECH-010 and TECH-012: omitted Docker socket/config mounts and RHEL base-image requirement (docs/customization_guide/build.md:221-263,429-436; build.py:1790-1810,1665-1679).
- Major — DOC-001: non-Docker dry-run example omits --dryrun (docs/customization_guide/build.md:358-364).
- Moderate — preset example/schema paths unresolved in inspected tree (docs/customization_guide/build.md:330-332; tools/).
- Minor — TECH-001, TECH-002, TECH-005, TECH-007, TECH-008, TECH-009, TECH-011, TECH-013: additional option, default, state, destination, error, and prerequisite gaps; fact-level trace retained in evaluation findings (build.py; CMakeLists.txt).
- Minor — DOC-002 and DOC-003: prescribed parent link missing and command blocks include shell prompts (docs/customization_guide/build.md:29-37,154-155,194-195).

## Evidence gaps and limitations

- Limitation: Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.
- Limitation: The host supplied or replaced 59 host-owned metadata fields and derived 11 rule-derived fields; counts only.
- Limitation: The selected quality profile has pending human and agent outcome baselines.

- Evidence gap: Product reference model, declared product version, release environment, approved audience and outcome baselines, and validated delivery surface were not supplied.
- Evidence gap: Human and agent attempts, rendered navigation/accessibility, legal/support review, and interaction/localization assessment are unavailable.
- Limitation: No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.
- Limitation: No documentation candidate was inspected in this inventory-only phase.
- Limitation: The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.
- Limitation: This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps.
- Limitation: This run reviewed 1 of 125 tracked Markdown pages in the repository, not the whole documentation set.
- Limitation: Inventory-only candidate limitation pertains to the earlier technical inventory; subsequent reviews and this evaluation directly inspected the page.
- Limitation: No supported native documentation checks or rendered-link checks ran; 69 discovery gaps remain and template mapping was unmapped.
- Limitation: No rubric threshold, score, or experimental profile can grant release approval; no build or external security behavior was verified.

## Editorial Goal and Voice Diagnostics

| Diagnostic | Result | Method, inputs, and evidence locator |
| --- | --- | --- |
| Correctness | Conflicting claims | Source comparison, build.py:846-849,902-918,2310-2368,2846-2855 and docs/customization_guide/build.md:150-204; unexecuted. |
| Clarity | Dry-run ambiguity | Static prose/example comparison, docs/customization_guide/build.md:358-364. |
| Consistency | Dry-run contradiction | Static comparison, docs/customization_guide/build.md:358-364. |
| Terminology | unavailable | No systematic method or checked product vocabulary. |
| Tone of Voice | unavailable | No systematic method and result. |
| Inclusive Language | unavailable | No systematic method and result. |
| Scannability | unavailable | No measured or systematic method. |
| Flesch Reading Ease | unavailable | No measured inputs or method. |
| Informality Index | unavailable | No measured inputs or method. |
| Liveliness Index | unavailable | No measured inputs or method. |

## Separate Evidence Views

- Layered vector and cross-layer constraints: Trustworthy information fails on material omission; transferable understanding has unassessed audience-transfer requirements; effective experience fails on the broken required example. Accessibility, legal/support, and human-agent parity lack evidence; security boundary is incomplete. See evaluation.json. Experimental profile is not release-gate eligible.
- Rubric score: task-guide-v0.1, 50/100 (Red), below 90; broken required example gate, fail. See quality-score.json. This score does not substitute for the layered decision.
- Human outcomes: unavailable; zero attempts recorded.
- Agent outcomes: unavailable; zero attempts recorded.
- Assurance-system measures: native checks unavailable and template unmapped (lint-documentation); no longitudinal measures supplied.

## Validated result summary

```json
{"report_contract":"docsfab-quality-report-v0.2","target":{"paths":["docs/customization_guide/build.md"],"repository_revision":"45ac51335c8a510d809c45b546af4055d064af57","documentation_revision":"45ac51335c8a510d809c45b546af4055d064af57"},"profile":{"id":"docsfab-documentation-quality","version":"v0.1"},"evaluation":{"decision":"fail","confidence":0,"hard_gate_failures":["broken-required-example","material-omission"]},"rubric":{"status":"available","id":"task-guide-v0.1","dimension_scores":{"clarity":6,"completeness":9,"source_grounding":8,"style_compliance":3,"task_success":6,"technical_accuracy":18},"total":50,"threshold":90,"interpretation_band":"Red","decision":"fail","confidence":0.5,"hard_gates":{"broken_required_examples":1,"critical_factual_errors":0,"invalid_required_artifacts":0,"missing_mandatory_content":0,"security_compliance_violations":0,"unsupported_critical_claims":0}},"validation":{"evaluation":"passed","quality_score":"passed","report_binding":"passed"},"artifact_locators":{"evaluation":"record:sha256:fd5b3c8d04da12b3a28b8e41086dba4a8551eced9e3b0caeeaba70e5a99bfd1f","quality_score":"record:sha256:46f490798b92865022eaf5040d558b6b0476c4a72c80c3bb4d5221dd08fe5183","quality_report":"run:564e1cbb-5e02-4a33-98be-8644e39cc404:evaluate-document-quality:quality-report"},"limitations":["Repository discovery is incomplete (structure, text, navigation, metadata; 69 recorded gap(s)). The quality profile applies to recognized documentation; this does not establish exhaustive repository coverage. Inspect the requested targets directly and report any unverified scope. Do not infer that missing evidence passed.","The host supplied or replaced 59 host-owned metadata fields and derived 11 rule-derived fields; counts only.","The selected quality profile has pending human and agent outcome baselines.","Product reference model, declared product version, release environment, approved audience and outcome baselines, and validated delivery surface were not supplied.","Human and agent attempts, rendered navigation/accessibility, legal/support review, and interaction/localization assessment are unavailable.","No commands, builds, tests, Docker operations, remote clones, or external integrations were executed.","No documentation candidate was inspected in this inventory-only phase.","The referenced tools/build/build_presets.py could not be read with the available repository tool; preset schema and precedence beyond the inspected build.py call remain unverified.","This is a bounded inventory of inspected build.py and CMakeLists.txt behavior, not proof of complete build-guide fact coverage; repository discovery has recorded gaps.","This run reviewed 1 of 125 tracked Markdown pages in the repository, not the whole documentation set.","Inventory-only candidate limitation pertains to the earlier technical inventory; subsequent reviews and this evaluation directly inspected the page.","No supported native documentation checks or rendered-link checks ran; 69 discovery gaps remain and template mapping was unmapped.","No rubric threshold, score, or experimental profile can grant release approval; no build or external security behavior was verified."],"retained_gap_evidence":[{"limitation":"The selected quality profile has pending human and agent outcome baselines.","reason":"audience-prerequisites-missing","evidence":{"kind":"audience-prerequisite-policy","artifact_locator":"profiles/docsfab-documentation-quality/profile.json","artifact_sha256":"579023cebc031149d559c070e86dfc0c43f596c0dac8fa68eb2f8dd65ad555a1","profile_id":"docsfab-documentation-quality","profile_version":"v0.1","prerequisites":[{"field":"calibration.human_outcome_baseline","value":"pending"},{"field":"calibration.agent_outcome_baseline","value":"pending"}]}}]}
```

~~~~
