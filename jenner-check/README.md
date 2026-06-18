# Jenner compatibility bundles

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory is
a small, self-contained SAS bundle built from code in this repository. Each
one runs against the Jenner SAS engine and pins the result it produced, so
you can confirm that this repo's logic runs the same way on Jenner.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # runner (also .bat / .sas variants)
├── tNNN_<name>/
│   ├── autoexec.sas     # options + the sample data the script reads
│   ├── script.sas       # the SAS under test, adapted from this repo
│   ├── expected.json    # the stable fields pinned from a passing run
│   ├── expected/        # human-readable snapshot (log, listing, file URLs)
│   └── meta.json        # which file in this repo it came from
└── ...
```

Each bundle's `meta.json` names the source file and commit it was adapted
from. The data in `autoexec.sas` is small synthetic input shaped to match
the variables each script reads — no NESARC microdata is included or needed.

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --all          # run every bundle
./run_jenner.sh t001_changelevel_macro   # run one
```

The runner concatenates each bundle's `autoexec.sas` and `script.sas`,
submits them to the Jenner API, and checks the response against
`expected.json`. There is also a hosted workspace at
[jenneranalytics.com](https://jenneranalytics.com) where you can paste a
script and run it interactively.

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`.
