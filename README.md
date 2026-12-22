# DocsFab: how I tested it and where I'd take it

## How I tested it

I found 20 pull requests where someone fixed a mistake in the docs. I went back to right before each fix and ran DocsFab on the page to see if it would catch the same mistake.[^1]

It could run on 16 of them. I used GPT-6 Sol through OpenRouter and ran each page once.

**First run.** I used the normal review with DocsFab's built-in instructions. I didn't add anything.

It caught 5 of 16, and 2 of those only partly. It took about 5 minutes per page.[^2]

**Second run.** I used the same review and added my own prompt. I wrote it after seeing what the first run missed:

> Review the documentation page `<page>` in this repository against the repository's source code. Report every place where the page states something the code contradicts: wrong names, flags, defaults, values, commands, file paths, or examples. For each one give the line on the page, what the page says, what the code actually does, and the code file that proves it. Only report things the page gets wrong. Do not modify any files.

It caught 12 of 16, at about 8 minutes per page. If you count the 4 pages that couldn't run as misses, that's 5 and then 12 out of 20.[^3]

I also raised the limit on how much DocsFab can read at once. To make sure that wasn't the reason, I raised only the limit on the 11 pages it missed, without my prompt. It missed all 11 again, so I think it was the prompt.[^4]

Then I gave the same model my prompt without DocsFab, and it caught all 16. So the model can find these mistakes.[^14]

I wanted to know why the normal review missed 11 pages, so I read the notes DocsFab saves as it works. On 9 of them, it never noticed the mistake. On the other 2, it found the right answer in the code but didn't say the page was wrong. For example, it wrote down Ubuntu 24.04, but the page still says 22.04 in most places. I think it's because the step that picks which facts to check never sees the page.[^15]

I'd still use DocsFab. If it runs on every pull request, people need to trust it. DocsFab shows its proof, can't merge anything on its own, and saves a record of every run. It just needs to catch as much as the plain model does.

I also ran 5 pages I thought were fine, to check for false alarms. DocsFab's normal review could run on 4 of them. It listed 159 things, mostly missing details. It said the page was wrong 8 times, and 3 were real mistakes. The model without DocsFab had my prompt and ran on all 5. It said so 7 times, and 3 were real.[^1]

Last, I had it update and write docs on a copy of my own project, [Oko](https://github.com/bartlomein/oko).[^5][^6]

## What I liked

- I love the general idea. Code is changing so fast now that docs can't keep up, so I see this being incredibly important in CI.
- It saves notes from every step. That's how I found out why it missed 11 pages.
- I could add my own prompt without changing its code. A bigger team could use that to check for the things that matter in their own docs.
- It gives me the file and line in the code for what it finds, so I can go check it.
- I like the commands. I used `doctor` to see if I was set up right, `plan` to see the steps before spending money, and `why` when a run failed.
- I like that the style guide is its own piece, so DocsFab isn't tied to just one. I only ran it with NVIDIA's.
- I renamed a setting in my copy of Oko and asked it to fix the docs. It found all 3 pages and only changed those lines.[^7]
- I had it write a page for Oko. It flagged one line it couldn't prove and said which file it needed.[^6]

## What I didn't like

- I had to know what to ask. The normal review caught 5 of 16, and it got to 12 once I added my prompt.[^1]
- I asked it to review one page of [Oko](https://github.com/bartlomein/oko)'s docs. I had changed a default in the code a few days before and forgot to update that page. DocsFab caught it, but I only saw it when I opened the saved report. The screen showed 5 of the 33 things it found, and this wasn't one of them.[^8][^9]
- The findings are hard to read. There's an example in idea 5.
- The page it wrote for Oko had no command to copy, even though the main facts I checked were right. It also asked for a file that was already in the repo.[^6]
- It takes 5 to 8 minutes for one page.[^10]
- OpenRouter worked, but DocsFab didn't recognize it, so on 10 of the 16 pages it gave the model less to read. The warning was easy to miss.[^2]
- I tried it with Nemotron on 5 pages, and 4 of the runs failed at the last step. NVIDIA's docs already say it has trouble there. All 4 went past the limit on how long an answer can be.[^11] DocsFab said to raise it, so I did and ran those 4 again. One finished and three failed.[^16]
- Some links on the docs site are broken.
  - On the [Runtime CLI page](https://docs.nvidia.com/docsfab/reference/status-and-configuration/runtime-cli-and-configuration), the "Runtime CLI usage" link goes to "Page not found."
- I couldn't run the check for outdated docs from the public repo.
  - I ran `check_freshness.py check` like the docs say, and it stopped because `.docsfab/reference-model/freshness.json` was missing.[^12]

## How I'd take it to the next level

I'd work on these in this order. The eval harness comes first because it tells us if the others are working.

### 1. Build an eval harness

What I did here is a small version of this. DocsFab already has a tool for comparing models with an AI judge, so I'd build on that. I'd take real doc fixes, run DocsFab on the pages from before the fix, and get a score every time we change something. If a change catches fewer mistakes or adds false alarms, it doesn't ship.

- I'd collect past pull requests that fixed a mistake in the docs, like I did here, and split them into two groups. One is for improving the prompts. The other is only for checking that a change works on pages we haven't tuned for.
- Adding a new test should be one command, something like `docsfab evals add <pull request link>`. It takes a pull request that fixed a mistake in the docs and turns it into a test. Writers don't do anything extra for this. They just fix the docs like they do now. The best ones are mistakes DocsFab missed.
- Some of the pages have nothing wrong with them, so we know DocsFab leaves those alone.
- A script checks the easy things, like whether the wrong name is gone. An AI judge handles the rest, like whether the fix means the same thing as the real one.
- The AI judge can be wrong too, so someone who writes the docs looks at a few of its answers and says if they agree. We save those answers. They show us where the judge gets it wrong so we can fix its prompt, and we can use them to test a new judge later.
- Writers would help DocsFab get better as they use it. When they accept or reject something it found, we save that. If they keep rejecting the same kind of thing, we fix the prompt and run the evals again to make sure it still catches real mistakes.
- I'd also test each step on its own, so we know which one missed the mistake.

### 2. Find the best prompt for the normal review

The normal review caught 5 of 16 mistakes. With my prompt, it caught 12. That was the only prompt I tried, and it still missed 4, so there is room for improvement.

I'd use the eval harness to try different versions and see which one catches the most without adding false alarms. I'd check it on new pages too, because I wrote mine after seeing what DocsFab missed on these. The best one would become the default, so nobody has to know what to ask.

### 3. Make it fast enough for CI

Docs go out of date when the code changes, so CI is the best time to catch it.

A review takes 5 to 8 minutes per page. If that runs on every pull request, people will turn it off.

Each pull request would get a quick check for wrong facts, and the full review could run overnight.

The same model checked a typical page for mistakes in about 45 seconds without DocsFab,[^10] so I think a quick check is possible. I'd track time in the eval harness too, so we notice if it gets slower.

### 4. Get Nemotron to finish

DocsFab ends by asking the model for one big report, and that's where most of the Nemotron runs failed. I raised the limit and ran the 4 failed pages a second time, but 3 failed again.[^16] Two still got cut off at the old limit, probably by OpenRouter, and one came back in the wrong format.

The first thing I'd try is having it write the report in a few short parts. Then I'd run the same 5 pages again to see if more of them finish.

Nemotron only caught 1 of the 5 mistakes [without DocsFab](logs/nemotron-without-docsfab) (2 of the 5 answers came back broken), so I'd expect this to fix the failed runs first. Catching more mistakes would take more work.

### 5. Make the findings easy to read

Here's what DocsFab printed for one real mistake:[^13]

```text
[warning] F-1 at README.md:1076: README.md:1076-1079 local-clone docker build
names deployments/container/Dockerfile.ubuntu, but this revision contains
deployments/container/Dockerfile; no build was run.
Identity: F-1; origin: agent
Evidence: README.md:1076-1079; deployments/container/Dockerfile;
deployments/container/Makefile: Audit high-severity local build-path finding.
Recommendation: Verify a local-clone build against a file present at the
selected revision.
```

There's already a standard format for this called [SARIF](https://docs.github.com/en/code-security/code-scanning/integrating-with-code-scanning/sarif-support-for-code-scanning). GitHub reads it and can show a finding on the exact line if the pull request changed it. DocsFab's pilot is on GitLab, so I'd check what it needs. The same mistake would be:

```json
{
  "ruleId": "wrong",
  "level": "error",
  "message": { "text": "Dockerfile.ubuntu doesn't exist. Use Dockerfile." },
  "locations": [{
    "physicalLocation": {
      "artifactLocation": { "uri": "README.md" },
      "region": { "startLine": 1078 }
    }
  }]
}
```

DocsFab already tags facts as conflicting or omitted, but the tag is buried in the text. It also checks every answer against a strict format. I'd add wrong, missing or style to that format, so every finding has to have one and the wrong ones go first.

### 6. Try a ranking model for finding outdated pages

When code changes, DocsFab's GitLab pilot already picks which pages to review. From the docs, it goes by things like which pages link to each other or name the file that changed.

I'd try a small ranking model that reads the change and scores every page. I built something close to this for code with Oko, but I haven't tried it on docs. I'd use the eval harness to see if it picks better pages than the current rules. If it doesn't, I'd drop it.

## Proof

- [All 20 pages](proof.md), with the pull requests and both results
- [The logs](logs) from every run
- [The rules](test/RULES.md) I wrote before testing, and [the scripts](test) to run it again

[^1]: [Every page, with the pull requests and results](https://github.com/bartlomein/docsfab-eval/blob/main/proof.md)
[^2]: [Logs from the normal review](https://github.com/bartlomein/docsfab-eval/tree/main/logs/normal-review)
[^3]: [Logs with my prompt](https://github.com/bartlomein/docsfab-eval/tree/main/logs/with-my-prompt)
[^4]: [Logs with only the limit raised](https://github.com/bartlomein/docsfab-eval/tree/main/logs/higher-limit-only)
[^5]: [Logs from updating Oko's docs](https://github.com/bartlomein/docsfab-eval/tree/main/logs/oko-update)
[^6]: [Logs from writing a page for Oko](https://github.com/bartlomein/docsfab-eval/tree/main/logs/oko-create)
[^7]: [The changes it made to Oko's docs](https://github.com/bartlomein/docsfab-eval/blob/main/logs/oko-update/changes.patch)
[^8]: [What the screen showed](https://github.com/bartlomein/docsfab-eval/blob/main/logs/oko-review/screen-output.txt)
[^9]: [The saved report](https://github.com/bartlomein/docsfab-eval/blob/main/logs/oko-review/report.md)
[^10]: [Time for every page](https://github.com/bartlomein/docsfab-eval/blob/main/logs/times.md)
[^11]: [Logs from the Nemotron runs](https://github.com/bartlomein/docsfab-eval/tree/main/logs/nemotron)
[^12]: [What the command printed](https://github.com/bartlomein/docsfab-eval/blob/main/logs/freshness-check.txt)
[^13]: [The full screen output](https://github.com/bartlomein/docsfab-eval/blob/main/logs/with-my-prompt/k8sdp-1714/screen-output.txt)
[^14]: [The answers from the model without DocsFab](https://github.com/bartlomein/docsfab-eval/tree/main/logs/without-docsfab)
[^15]: [What each step wrote](https://github.com/bartlomein/docsfab-eval/tree/main/logs/step-notes)
[^16]: [Logs from Nemotron with a higher limit](https://github.com/bartlomein/docsfab-eval/tree/main/logs/nemotron-higher-limit)
