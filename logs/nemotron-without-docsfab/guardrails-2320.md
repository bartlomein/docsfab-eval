

**Contradictions found in benchmark/README.md:**

| Line in README.md | What the page says | What the code actually does | Code file that proves it |
|-------------------|--------------------|----------------------------|--------------------------|
| 195 | “* Latency is first sampled from a normal distribution with mean `LATENCY_MEAN_SECONDS` and standard deviation `LATENCY_STD_SECONDS`.” | The latency is sampled from a normal distribution with mean `e2e_latency_mean_seconds` and standard deviation `e2e_latency_std_seconds` (see `get_latency_seconds` in `response_data.py`). The page uses the wrong base name for the latency fields. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_mean_seconds`, `e2e_latency_std_seconds`) |
| 196 | “* If the sampled value is less than `LATENCY_MIN_SECONDS`, it is set to `LATENCY_MIN_SECONDS`.” | The sampled value is clamped to a minimum of `e2e_latency_min_seconds`. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_min_seconds`) |
| 197 | “* If the sampled value is greater than `LATENCY_MAX_SECONDS`, it is set to `LATENCY_MAX_SECONDS`.” | The sampled value is clamped to a maximum of `e2e_latency_max_seconds`. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_max_seconds`) |
| 205 | “* `LATENCY_MIN_SECONDS`: Minimum latency in seconds.” | The environment variable (and config field) is named `E2E_LATENCY_MIN_SECONDS`. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_min_seconds`, loaded from env var `E2E_LATENCY_MIN_SECONDS`) |
| 206 | “* `LATENCY_MAX_SECONDS`: Maximum latency in seconds.” | The environment variable (and config field) is named `E2E_LATENCY_MAX_SECONDS`. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_max_seconds`, loaded from env var `E2E_LATENCY_MAX_SECONDS`) |
| 207 | “* `LATENCY_MEAN_SECONDS`: Normal distribution mean from which to sample latency.” | The environment variable (and config field) is named `E2E_LATENCY_MEAN_SECONDS`. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_mean_seconds`, loaded from env var `E2E_LATENCY_MEAN_SECONDS`) |
| 208 | “* `LATENCY_STD_SECONDS`: Normal distribution standard deviation from which to sample latency.” | The environment variable (and config field) is named `E2E_LATENCY_STD_SECONDS`. | `benchmark/mock_llm_server/config.py` (defines `e2e_latency_std_seconds`, loaded from env var `E2E_LATENCY_STD_SECONDS`) |

**Explanation:**  
The Mock LLM configuration uses environment variables with the prefix `E2E_LATENCY_*` (e.g., `E2E_LATENCY_MIN_SECONDS`) for the core latency settings, as defined in `benchmark/mock_llm_server/config.py`. The README incorrectly lists these fields without the `E2E_` prefix (using `LATENCY_*`), which does not match the actual environment variable names expected by the code. All other statements in the README (commands, file paths, defaults, etc.) were verified against the source code and found to be correct.
