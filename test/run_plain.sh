#!/bin/bash
# Usage: ./run_plain.sh <case-id>   Baseline: the plain Pi agent (what DocsFab is built on), same model, no DocsFab workflow.
set -u
cd "$(dirname "$0")"
ID="$1"
C=$(jq -c --arg id "$ID" '.[] | select(.id==$id)' cases/cases.json)
PAGE=$(echo "$C" | jq -r '.doc_files[0]')
T="targets/$ID"; OUT="${PRUNS:-runs-plain}/$ID"; mkdir -p "$OUT"
[ -d "$T/.git" ] || { echo "no checkout for $ID" > "$OUT/host.log"; exit 3; }
set -a; . ./secrets.env; set +a; export OPENROUTER_API_KEY="$COMPATIBLE_API_KEY"
PROMPT="Review the documentation page $PAGE in this repository against the repository's source code. Report every place where the page states something the code contradicts: wrong names, flags, defaults, values, commands, file paths, or examples. For each one give the line on the page, what the page says, what the code actually does, and the code file that proves it. Only report things the page gets wrong. Do not modify any files."
START=$(date +%s)
docker run --rm -e OPENROUTER_API_KEY -e PMODEL -v "$PWD/$T:/work/repo:ro" -w /work/repo docsfab-eval bash -lc '
  node /opt/docsfab/packages/runtime/node_modules/@earendil-works/pi-coding-agent/dist/bundle/cli.js -p --provider openrouter --model ${PMODEL:-openai/gpt-6-sol} --tools read,grep,find,ls --no-extensions --no-skills --no-context-files --no-prompt-templates --no-session --no-mcp -- "$0"' "$PROMPT" > "$OUT/answer.md" 2> "$OUT/stderr.log"
echo "exit=$?" >> "$OUT/stderr.log"
END=$(date +%s)
echo "case=$ID page=$PAGE seconds=$((END-START)) answer_words=$(wc -w < "$OUT/answer.md")" | tee "$OUT/host.log"
