# Which flags were real

I checked each "this page is wrong" flag against the code.

**guardrails-list-configs**
- Real: a config inside a `config/` subfolder also counts, but the page doesn't say that. (both)
- Real: folders starting with `.` or `_` are skipped, but the page says every subfolder counts. (both, the model without DocsFab put these two in one flag)
- Real: one-config mode also works from a `config/` subfolder, but the page says "not in sub-folders." (without DocsFab only)
- Not real: two flags from the model without DocsFab. One treated a short example as a full list, and one was about an edge case.

**nct-cdi-hook-readme**
- Real: the page says the output is a YAML file, but it can also be JSON. (both)
- Not real: DocsFab's other 5 flags. They're true about the code, but the page doesn't say anything different.
- Not real: two flags from the model without DocsFab about loose wording.

A few of these are judgment calls.
