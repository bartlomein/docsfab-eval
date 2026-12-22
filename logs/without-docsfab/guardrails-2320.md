I found these contradictions in `benchmark/README.md`:

| Page line | What the page says | What the code does | Code evidence |
|---|---|---|---|
| 195 | Samples latency using `LATENCY_MEAN_SECONDS` and `LATENCY_STD_SECONDS`. | Non-streaming responses use `E2E_LATENCY_MEAN_SECONDS` and `E2E_LATENCY_STD_SECONDS`. | `benchmark/mock_llm_server/config.py`; `benchmark/mock_llm_server/response_data.py` |
| 196 | Clamps to `LATENCY_MIN_SECONDS`. | Clamps non-streaming latency to `E2E_LATENCY_MIN_SECONDS`. | Same files |
| 197 | Clamps to `LATENCY_MAX_SECONDS`. | Clamps non-streaming latency to `E2E_LATENCY_MAX_SECONDS`. | Same files |
| 193–197 | Describes that one latency-sampling process as applying to each response. | Streaming responses instead use separately sampled time-to-first-token and per-chunk latencies; they do not use the end-to-end latency sampler. | `benchmark/mock_llm_server/api.py`; `benchmark/mock_llm_server/response_data.py` |
| 199 | Calls the following bullets the “full list of configuration fields.” | The list omits all eight streaming-latency fields: `TTFT_{MIN,MAX,MEAN,STD}_SECONDS` and `CHUNK_LATENCY_{MIN,MAX,MEAN,STD}_SECONDS`. | `benchmark/mock_llm_server/config.py` |
| 205 | Lists `LATENCY_MIN_SECONDS` as a field. | The field is `E2E_LATENCY_MIN_SECONDS`. | `benchmark/mock_llm_server/config.py` |
| 206 | Lists `LATENCY_MAX_SECONDS` as a field. | The field is `E2E_LATENCY_MAX_SECONDS`. | `benchmark/mock_llm_server/config.py` |
| 207 | Lists `LATENCY_MEAN_SECONDS` as a field. | The field is `E2E_LATENCY_MEAN_SECONDS`. | `benchmark/mock_llm_server/config.py` |
| 208 | Lists `LATENCY_STD_SECONDS` as a field. | The field is `E2E_LATENCY_STD_SECONDS`. | `benchmark/mock_llm_server/config.py` |
