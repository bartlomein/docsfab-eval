# Logs

- `normal-review`: DocsFab's normal review, one folder per page
- `with-my-prompt`: the same review with my prompt added
- `higher-limit-only`: the pages it missed, with only the reading limit raised
- `without-docsfab`: the same model and prompt, with no DocsFab
- `step-notes`: what each step wrote on the 11 pages it missed
- `clean-pages`: 5 pages I thought had no mistakes
- `nemotron`: DocsFab with Nemotron on 5 pages
- `nemotron-higher-limit`: the 4 failed pages again, with longer answers allowed
- `nemotron-without-docsfab`: Nemotron by itself on the same 5 pages
- `oko-review`: the review of one page of Oko's docs
- `oko-update` and `oko-create`: DocsFab fixing old docs and writing a page
- `stopped-run`: one run that stopped on a payment error, so I ran that page again
- `times.md`: time per page
- `freshness-check.txt`: the check for outdated docs

In each folder, `screen-output.txt` is what I saw on the screen and `report.md` is the report DocsFab saved. `findings.json` has every finding. Some runs don't have all three, mostly the ones that stopped early. `nemotron-without-docsfab/warp-1245.md` is empty because the model returned nothing.
