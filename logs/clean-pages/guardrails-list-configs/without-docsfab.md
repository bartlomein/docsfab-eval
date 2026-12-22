I found four discrepancies in `docs/run-rails/using-fastapi-server/list-guardrail-configs.mdx`:

| Page line(s) | What the page says | What the code does |
|---|---|---|
| 26–28, 51–53, 87–94 | The response examples and `examples/configs/` tree show only `content_safety`, `jailbreak_detection`, and `topic_safety`. | Those are not the complete results for `examples/configs/`: it also contains eligible configurations such as `ai_defense`. Without `--config`, the server instead starts with `examples/bots`, unless a local `./config` exists. See `nemoguardrails/server/api.py:238,257–273`, `nemoguardrails/cli/__init__.py:185–192`, and `examples/configs/ai_defense/config.yml`. |
| 83 | Multi-config mode is the default. | A local `./config` takes precedence when no `--config` is supplied. If it contains a configuration file, startup selects single-config mode. See `nemoguardrails/cli/__init__.py:185–192` and `nemoguardrails/server/api.py:139–150`. |
| 83–84 | Discovery looks for subfolders containing `config.yml` or `config.yaml`, and each subfolder becomes available. | The file may instead be in the subfolder’s `config/` directory. Subfolders beginning with `.` or `_` are excluded, even if they contain a configuration file. See `nemoguardrails/server/api.py:263–270,332–339`. |
| 96 | Single-config mode requires the configuration file directly in the selected folder, “not in sub-folders.” | A `config.yml` or `config.yaml` in that folder’s `config/` subdirectory also triggers single-config mode. See `nemoguardrails/server/api.py:139–150`. |
