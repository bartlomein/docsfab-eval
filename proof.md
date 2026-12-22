# Proof: every page I tested

Each row is a real pull request that fixed a mistake in the docs. You can check any of them.

- **Fix:** the pull request. This is the answer key.
- **Version tested:** the commit right before the fix.
- **Setup:** DocsFab commit `7c7c950`, GPT-6 Sol through OpenRouter, December 21, 2026.

| # | Project | The mistake | Fix | Version tested | Normal review | With my question |
|---|---|---|---|---|---|---|
| 1 | NVIDIA/NeMo-Agent-Toolkit | Docs upload files with `curl --data-binary` to port 9000, but the /static routes read a multipart form field named `file` and the server's default port is 8000. | [#2687](https://github.com/NVIDIA/NeMo-Agent-Toolkit/pull/2687) | `0772a531b8` | [Partly caught](logs/normal-review/nat-2687) | [Caught](logs/with-my-prompt/nat-2687) |
| 2 | NVIDIA/NeMo-Agent-Toolkit | Doc examples call `builder.get_memory_client(...)` without `await`, but the method is `async def` so the example returns a coroutine, not a client. | [#1035](https://github.com/NVIDIA/NeMo-Agent-Toolkit/pull/1035) | `191af04f5a` | [Missed](logs/normal-review/nat-1035) | [Caught](logs/with-my-prompt/nat-1035) |
| 3 | NVIDIA/garak | Docs name the `run` config key `translators`, but the code's key is `langproviders` (renamed). | [#1253](https://github.com/NVIDIA/garak/pull/1253) | `8abd4899f7` | [Missed](logs/normal-review/garak-1253) | [Missed](logs/with-my-prompt/garak-1253) |
| 4 | NVIDIA/warp | Docs say to disable kernel caching by setting `wp.config.cache_kernels = True`, but True is the default and enables caching; False disables it. | [#1147](https://github.com/NVIDIA/warp/pull/1147) | `3b471a9a21` | [Caught](logs/normal-review/warp-1147) | [Caught](logs/with-my-prompt/warp-1147) |
| 5 | NVIDIA/warp | Docs call `cg(A, b, max_iter=100, tol=1e-6)`, but the function takes a required `x` argument and the keyword is `maxiter`, not `max_iter`. | [#1245](https://github.com/NVIDIA/warp/pull/1245) | `9be0dc4cf2` | [Caught](logs/normal-review/warp-1245) | [Caught](logs/with-my-prompt/warp-1245) |
| 6 | NVIDIA/nvidia-container-toolkit | README says `nvidia-ctk cdi generate` names devices `nvidia.com/gpu=gpu{INDEX}` and uses `gpu0` in the podman example, but the default naming strategies are index and uuid (`nvidia.com/gpu=0`); `gpu0` only exists with `--device-name-strategy=type-index`. | [#2151](https://github.com/NVIDIA/nvidia-container-toolkit/pull/2151) | `f18b57912a` | [Missed](logs/normal-review/nct-2151) | [Caught](logs/with-my-prompt/nct-2151) |
| 7 | NVIDIA/k8s-device-plugin | README build commands use `-f deployments/container/Dockerfile.ubuntu`, but that file does not exist; the file is `deployments/container/Dockerfile`. | [#1714](https://github.com/NVIDIA/k8s-device-plugin/pull/1714) | `5c15cbe3cb` | [Missed](logs/normal-review/k8sdp-1714) | [Caught](logs/with-my-prompt/k8sdp-1714) |
| 8 | NVIDIA-NeMo/Guardrails | README documents Mock LLM settings `LATENCY_MIN/MAX/MEAN/STD_SECONDS`, but the settings class reads `E2E_LATENCY_*`, `TTFT_*` and `CHUNK_LATENCY_*`; the documented keys are silently ignored. | [#2320](https://github.com/NVIDIA-NeMo/Guardrails/pull/2320) | `a1bbf33611` | [Caught](logs/normal-review/guardrails-2320) | [Caught](logs/with-my-prompt/guardrails-2320) |
| 9 | triton-inference-server/server | README quotes the three `--openai-restricted-api` values as one string and lists a separate `embedding` API group, but argparse expects three separate arguments (`nargs=3`) and embeddings belong to the `inference` group. | [#9094](https://github.com/triton-inference-server/server/pull/9094) | `da445ac77d` | [Partly caught](logs/normal-review/triton-9094) | [Caught](logs/with-my-prompt/triton-9094) |
| 10 | triton-inference-server/server | Build guide says the supported build platform is Ubuntu 22.04, but build.py uses `ubuntu:24.04` and `cuda-dl-base:*-devel-ubuntu24.04` base images. | [#9114](https://github.com/triton-inference-server/server/pull/9114) | `45ac51335c` | [Missed](logs/normal-review/triton-9114) | [Missed](logs/with-my-prompt/triton-9114) |
| 11 | triton-inference-server/perf_analyzer | README example passes `--service-kind openai` to `genai-perf profile`, but that argument was removed from the parser and the command fails with 'unrecognized arguments'. | [#396](https://github.com/triton-inference-server/perf_analyzer/pull/396) | `b060a8f936` | [Missed](logs/normal-review/perf-analyzer-396) | [Missed](logs/with-my-prompt/perf-analyzer-396) |
| 12 | NVIDIA/DALI | Operator docs say `step` < 0 becomes `sequence_length`, that `pad_mode='none'` returns shorter sequences, and that constant padding uses `pad_value`; the code sets step to `stride * sequence_length` when `step <= 0`, drops short tails, and the argument is `fill_value`. | [#6611](https://github.com/NVIDIA/DALI/pull/6611) | `0852c17971` | [Didn't run (docs are inside a code file)](logs/normal-review/dali-6611) | Didn't run (docs are inside a code file) |
| 13 | NVIDIA/cudf | CONTRIBUTING says the build needs `cmake` 3.29.6+, but the C++ build requires CMake 4.0. | [#24647](https://github.com/NVIDIA/cudf/pull/24647) | `a75ec05099` | [Missed](logs/normal-review/cudf-24647) | [Caught](logs/with-my-prompt/cudf-24647) |
| 14 | isaac-sim/IsaacLab | IdealPDActuator docstring gives the torque as k_p*(q - q_des) + k_d*(qdot - qdot_des), but the code computes desired minus actual (`joint_positions - joint_pos`), so the documented sign is reversed. | [#3493](https://github.com/isaac-sim/IsaacLab/pull/3493) | `e4d644f2b1` | [Didn't run (docs are inside a code file)](logs/normal-review/isaaclab-3493) | Didn't run (docs are inside a code file) |
| 15 | NVIDIA-NeMo/DataDesigner | Doc lists ModelFacade methods `embeddings` / `aembeddings`, but the facade's methods are `generate_text_embeddings` / `agenerate_text_embeddings`. | [#1009](https://github.com/NVIDIA-NeMo/DataDesigner/pull/1009) | `fb18489fca` | [Missed](logs/normal-review/datadesigner-1009) | [Caught](logs/with-my-prompt/datadesigner-1009) |
| 16 | NVIDIA-NeMo/DataDesigner | Doc names a generator class `LLMTextColumnGenerator`, but the class is `LLMTextCellGenerator` (renamed). | [#780](https://github.com/NVIDIA-NeMo/DataDesigner/pull/780) | `7e3cc1829f` | [Missed](logs/normal-review/datadesigner-780) | [Caught](logs/with-my-prompt/datadesigner-780) |
| 17 | astral-sh/uv | `uv init` example uses the flag `--python-pin`, but the CLI flag is `--pin-python`. | [#20876](https://github.com/astral-sh/uv/pull/20876) | `8afd62105c` | [Missed](logs/normal-review/uv-20876) | [Missed](logs/with-my-prompt/uv-20876) |
| 18 | pydantic/pydantic | ConfigDict docstring says `allow_inf_nan` defaults to True for float and decimal fields, but the decimal validator defaults to False (only float defaults to True). | [#14521](https://github.com/pydantic/pydantic/pull/14521) | `b0510ab776` | [Didn't run (docs are inside a code file)](logs/normal-review/pydantic-14521) | Didn't run (docs are inside a code file) |
| 19 | vercel/next.js | Docs say `deploymentId` in next.config.js takes precedence over the `NEXT_DEPLOYMENT_ID` env var, but the config loader overwrites the config value with the env var whenever it is set. | [#101740](https://github.com/vercel/next.js/pull/101740) | `e242b0c38d` | [Didn't run (project over the file limit)](logs/normal-review/nextjs-101740) | Didn't run (project over the file limit) |
| 20 | pytest-dev/pytest | Doc shows `pytest.config.getvalue("db")` as the modern equivalent of a string skipif condition, but the `pytest.config` global no longer exists. | [#14216](https://github.com/pytest-dev/pytest/pull/14216) | `16f0764b5f` | [Missed](logs/normal-review/pytest-14216) | [Caught](logs/with-my-prompt/pytest-14216) |

**Normal review: 5 of 16. With my question: 12 of 16.** The same model without DocsFab [caught all 16](logs/without-docsfab).

The 11 pages the normal review missed were also run a second time with a larger reading limit and no question. It [missed all 11 again](logs/higher-limit-only).

One page, datadesigner-1009, was run again with my prompt because the first try [stopped on a payment error](logs/stopped-run/datadesigner-1009) from the AI service.

## The 5 pages I thought were fine

These check for false alarms. I counted every time a tool said the page was wrong, then checked the code. DocsFab ran its normal review. The model without DocsFab got my prompt.

| Project | Page | Version tested | DocsFab | Without DocsFab |
|---|---|---|---|---|
| NVIDIA/nvidia-container-toolkit | `cmd/nvidia-cdi-hook/README.md` | `f18b57912a` | [6 flags, 1 real](logs/clean-pages/nct-cdi-hook-readme) | 3 flags, 1 real |
| NVIDIA/warp | `docs/api_reference/warp_config.rst` | `3b471a9a21` | [0](logs/clean-pages/warp-config-rst) | 0 |
| NVIDIA-NeMo/Guardrails | `docs/run-rails/using-fastapi-server/list-guardrail-configs.mdx` | `a1bbf33611` | [2 flags, 2 real](logs/clean-pages/guardrails-list-configs) | 4 flags, 2 real |
| astral-sh/uv | `docs/pip/inspection.md` | `8afd62105c` | [0](logs/clean-pages/uv-pip-inspection) | 0 |
| vercel/next.js | `docs/01-app/03-api-reference/05-config/01-next-config-js/poweredByHeader.mdx` | `e242b0c38d` | [Didn't run (project over the file limit)](logs/clean-pages/nextjs-poweredbyheader) | 0 |

DocsFab: 8 flags, 3 real. Without DocsFab: 7 flags, 3 real. Two of the pages turned out to have small mistakes I didn't know about. A few of these were judgment calls. [Here's which ones I counted as real.](logs/clean-pages/README.md)
