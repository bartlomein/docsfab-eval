# What each step wrote

These are the notes DocsFab saved from each step of the normal review, for the 11 pages it missed. I searched them for the wrong text, the right text, and related words, then read the matches.

**On 2 pages it had the right facts but didn't call the page wrong**

- [triton-9114](triton-9114.md): it wrote down `ubuntu:24.04` from the code and marked it "documented." The page says that once, but it also says Ubuntu 22.04 in several places.
- [nct-2151](nct-2151.md): it wrote down that the default names are index and UUID. It also said it couldn't confirm the names on lines 58 to 60. Those are the wrong ones.

**On the other 9, I found nothing that pointed to the mistake**

garak-1253, nat-1035, k8sdp-1714, perf-analyzer-396, cudf-24647, datadesigner-1009, datadesigner-780, uv-20876, pytest-14216

**Why I think it happens**

Step 2 collects the facts. Its instructions in `review-documentation.json` say "Do not inspect or edit the documentation candidate." So it doesn't see what the page says. I haven't changed that step to prove it.
