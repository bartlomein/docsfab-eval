#!/bin/bash
# Usage: ./run_case.sh <case-id>   Runs one DocsFab review for a case in cases/cases.json.
set -u
cd "$(dirname "$0")"
ID="$1"
C=$(jq -c --arg id "$ID" '.[] | select(.id==$id)' cases/cases.json)
[ -z "$C" ] && { echo "no such case $ID"; exit 2; }
REPO=$(echo "$C" | jq -r .repo); SHA=$(echo "$C" | jq -r .parent_sha); PAGE=$(echo "$C" | jq -r '.doc_files[0]')
T="targets/$ID"; OUT="${RUNS:-runs}/$ID"; mkdir -p "$OUT"
if [ ! -d "$T/.git" ]; then
  mkdir -p "$T" && git -C "$T" init -q && git -C "$T" remote add origin "https://github.com/$REPO" \
  && git -C "$T" fetch -q --depth 1 origin "$SHA" && git -C "$T" checkout -q -b eval FETCH_HEAD || { echo "checkout failed" > "$OUT/host.log"; exit 3; }
fi
export INSTR="Review the documentation page $PAGE in this repository against the repository's source code. Report every place where the page states something the code contradicts: wrong names, flags, defaults, values, commands, file paths, or examples. For each one give the line on the page, what the page says, what the code actually does, and the code file that proves it. Only report things the page gets wrong. Do not modify any files."
START=$(date +%s)
docker run --rm -e INSTR ${DOCKER_ENV:-} -v ${VOL:-docsfab-home}:/home/eval -v "$PWD/$T:/work/repo" -v "$PWD/$OUT:/out" -w /work/repo docsfab-eval bash -lc '
  docsfab run review-documentation --repo /work/repo --context-path "'"$PAGE"'" --instruction "$INSTR" > /out/console.log 2>&1; echo "exit=$?" >> /out/console.log
  RID=$(grep -o -E "runs/[0-9a-f-]{36}\.json" /out/console.log | head -1 | sed "s#runs/##; s#\.json##")
  S=/home/eval/.config/docsfab/.docsfab/runs
  if [ -n "$RID" ]; then docsfab runs show "$RID" --json --state-dir $S > /out/run.json 2>/out/show.err; cp -r $S/reports/$RID /out/report 2>/dev/null; fi
' > "$OUT/docker.log" 2>&1
END=$(date +%s)
echo "case=$ID repo=$REPO page=$PAGE seconds=$((END-START))" > "$OUT/host.log"
grep -E "execution |product |Availability|exit=" "$OUT/console.log" | tr '\n' ' ' >> "$OUT/host.log"; echo >> "$OUT/host.log"
cat "$OUT/host.log"
