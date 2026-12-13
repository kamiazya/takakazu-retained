# takakazu-retained

Results of [takakazu](https://github.com/kamiazya/takakazu) experiments that the maintainer decided to retain as records rather than develop further, moved here with the evidence pinned to them.

Each result is kept exactly as it was in takakazu at the last commit where its check passed. takakazu keeps the result's unit file, with its original identifier, and points here by repository, full commit SHA and path. See "Moved to an external research repository" in takakazu's `docs/placement-policy.md`.

## Layout

| Path | What it holds |
| --- | --- |
| `<name>/` | the experiment directory, byte for byte as `experiments/<name>/` in takakazu at the source revision |
| `provenance/<name>.json` | `repository`, `path` and `revision` (a full commit SHA) of that source, and the takakazu `units` of the result |
| `scripts/check-result.sh` | the check run by CI for each result |

## Results

| Result | takakazu units | Source revision |
| --- | --- | --- |
| [`cardinality-bounds`](cardinality-bounds/) | `cardinality-bounds/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/cardinality-bounds) |

## What CI checks

For every result, `scripts/check-result.sh <name>`:

1. fetches the source revision of takakazu;
2. checks that `<name>/` is identical to the experiment at that revision (`diff -r`);
3. runs the experiment's own `check.sh` inside that tree, unchanged, so its paths to the shared library and to other experiments resolve as they did in takakazu.

The evidence of a result is about that source revision. It is not re-evaluated here, and no later takakazu revision makes it current. A change to a result is a new result, not an update of this one.

To check one result locally (needs `git`, `python3` and [elan](https://github.com/leanprover/elan)):

```sh
bash scripts/check-result.sh cardinality-bounds
```

## License

The results are copied from takakazu and keep its license: [LICENSE](LICENSE) with the [output exception](OUTPUT-EXCEPTION.md).
