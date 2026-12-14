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
| [`assumed-ops-bound`](assumed-ops-bound/) | `assumed-ops-bound/package` | [`d4100d6`](https://github.com/kamiazya/takakazu/tree/d4100d6863233e17c46a83a9a8a409f09d2988c4/experiments/assumed-ops-bound) |
| [`cardinality-bounds`](cardinality-bounds/) | `cardinality-bounds/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/cardinality-bounds) |
| [`derived-reuse`](derived-reuse/) | `derived-reuse/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/derived-reuse) |
| [`end-to-end-request`](end-to-end-request/) | `end-to-end-request/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/end-to-end-request) |
| [`exp-realization-choice`](exp-realization-choice/) | `exp-realization-choice/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/exp-realization-choice) |
| [`failure-execution-kernels`](failure-execution-kernels/) | `failure-execution-kernels/package` | [`d4100d6`](https://github.com/kamiazya/takakazu/tree/d4100d6863233e17c46a83a9a8a409f09d2988c4/experiments/failure-execution-kernels) |
| [`failure-transitions`](failure-transitions/) | `failure-transitions/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/failure-transitions) |
| [`lifecycle-compose`](lifecycle-compose/) | `lifecycle-compose/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/lifecycle-compose) |
| [`model-frontend-models`](model-frontend-models/) | `model-frontend-models/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/model-frontend-models) |
| [`stateful-lifecycle`](stateful-lifecycle/) | `stateful-lifecycle/package` | [`d4100d6`](https://github.com/kamiazya/takakazu/tree/d4100d6863233e17c46a83a9a8a409f09d2988c4/experiments/stateful-lifecycle) |
| [`target-capabilities-models`](target-capabilities-models/) | `target-capabilities-models/package` | [`d4100d6`](https://github.com/kamiazya/takakazu/tree/d4100d6863233e17c46a83a9a8a409f09d2988c4/experiments/target-capabilities-models) |
| [`third-target-probe`](third-target-probe/) | `third-target-probe/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/third-target-probe) |
| [`typed-failure-request`](typed-failure-request/) | `typed-failure-request/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/typed-failure-request) |
| [`wgsl-let-barrier`](wgsl-let-barrier/) | `wgsl-let-barrier/package` | [`1e6045f`](https://github.com/kamiazya/takakazu/tree/1e6045f0937db2a5050843bafdbea819e5f96eeb/experiments/wgsl-let-barrier) |

The GPU host of `stateful-lifecycle` (its `PREREGISTRATION-gpu.md`) is not part of that directory: it is in `experiments/gpu-conformance` at the same source revision (`src/bin/lifecycle.rs`, `run-lifecycle.sh` and the record `records/lifecycle.json`, which `stateful-lifecycle`'s check reads there).

## What CI checks

For every result, `scripts/check-result.sh <name>`:

1. fetches the source revision of takakazu;
2. checks that `<name>/` is identical to the experiment at that revision (`diff -r`);
3. runs the experiment's own `check.sh` inside that tree, unchanged, so its paths to the shared library and to other experiments resolve as they did in takakazu.

The evidence of a result is about that source revision. It is not re-evaluated here, and no later takakazu revision makes it current. A change to a result is a new result, not an update of this one.

Before that, CI installs the tools that the result's `ci.json` lists, at the versions takakazu's workflow used: Rust 1.97.1 (`rust-toolchain`), naga-cli 30.0.2 (`naga-cli`), and the prebuilt mathlib in the experiment's `.lake` (`mathlib-cache`).

To check one result locally (needs `git`, `python3`, [elan](https://github.com/leanprover/elan), and the tools in its `ci.json`):

```sh
bash scripts/check-result.sh cardinality-bounds
```

## License

The results are copied from takakazu and keep its license: [LICENSE](LICENSE) with the [output exception](OUTPUT-EXCEPTION.md).
