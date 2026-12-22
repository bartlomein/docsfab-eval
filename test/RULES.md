# Test Rules

Written December 21, 2026, before any of the 25 cases were run. Do not change after seeing results.

## The Question

When a doc page has a known mistake, does DocsFab find it? When a page is fine, does it stay quiet?

## The Cases

- 20 pages with a known mistake. Each comes from a real pull request that fixed it. The fix is the answer key.
- 5 pages we believe are correct. These test for false alarms.
- The list is in `cases/cases.json`. It was built before any run.

## How Each Case Runs

- Check out the repo as it was just before the fix.
- Run one command, default settings, one try:
  `docsfab run review-documentation --repo <repo> --context-path <page>`
- Model: GPT-6 Sol through OpenRouter. DocsFab commit `7c7c950`.
- A rerun is allowed only for a Docker or network failure. We note it.

## How We Score

Each known-mistake case gets one label:

- **Found:** a finding points at the mistake and says what the code really does.
- **Missed:** the run finished but no finding covers the mistake.
- **Did not run:** the run failed, stopped, or checked nothing. This counts as not found.

Every case stays in the total. Nothing is dropped.

For the 5 clean pages we count findings marked as "the page is wrong." Each one is a false alarm unless we check the code and it turns out to be a real mistake.

We also record, for every case: time taken, total findings, and how many say "wrong" vs. "left out."

## What We Will Call the Result

- Finds 14 or more of 20: strong.
- Finds 8 to 13: useful, needs help.
- Finds 7 or fewer: weak.

## Limits We Admit Up Front

- 25 cases is a small sample. It shows patterns, not proof.
- One model, one try each. Results can vary run to run.
- I pick "found" or "missed" by reading the findings. The quote that decided it is saved with each score.

# Round 5 Rules (Added Before Round 5 Ran)

- **Question:** does DocsFab catch more when it gets the exact same question as the plain agent?
- **Pages:** the 16 known-mistake pages DocsFab could review.
- **Command:** same as before, plus `--instruction` with the plain agent's prompt, word for word. Reading limit raised as in Round 2.
- **One try each.** Rerun only for a Docker or network failure.
- **Scoring:** same labels. Found, found (part), missed, did not run. Full and part are reported apart.
- We report the result whichever way it goes.

# Writing Tests (Added Before They Ran)

On throwaway copies of Oko with no link to the real repo and no git history.

- **Update:** one environment variable was renamed in code. Three doc pages still have the old name. DocsFab gets the commit range and is asked to update what it made out of date. It is not told the names or pages. Pass: all three pages fixed, nothing else broken or changed without reason.
- **Create:** `docs/diagnostics.md` was removed. DocsFab is asked to write it from the code. We compare its facts to the code and to the original page. This one is a judgment call.
- One try each. We record time, cost, and where it got stuck.

# Nemotron, Higher Answer Limit (Added Before It Ran)

- **Question:** do the 4 failed Nemotron runs finish when the model may write longer answers?
- **Change:** `--set maxOutputTokens=65536 --set contextWindow=262144`. DocsFab's own message said to raise the first. The second is the model's real size, and the larger answer needs it. Nothing else changes.
- **Pages:** the 4 that failed. One try each.
- **We report:** did it finish, and did it catch the mistake.
