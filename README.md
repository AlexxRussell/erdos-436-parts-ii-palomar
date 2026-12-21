# Erdős Problem #436, Part (ii) (Palomar Registry Package)

Lean `4.37.0` (`module`-mode) Lake repository packaged for the [Palomar Registry](https://palomar-registry.org/), unconditionally proving `Erdos436.erdos_436.parts.ii` and `Erdos436.erdos_436_positive_natural_density`.

**Author:** Alexander J. D. Russell ([ORCID 0009-0005-1759-4460](https://orcid.org/0009-0005-1759-4460))
**Archival Paper Repository:** [AlexxRussell/erdos-436-parts-ii (`v1.0.0`)](https://github.com/AlexxRussell/erdos-436-parts-ii/releases/tag/v1.0.0)
**Zenodo Version DOI (`v1.0.0`):** [`10.5281/zenodo.25476716`](https://doi.org/10.5281/zenodo.25476716)
**Zenodo Concept DOI:** [`10.5281/zenodo.25476715`](https://doi.org/10.5281/zenodo.25476715)
**Reference Statement:** `FormalConjectures/ErdosProblems/436.lean` (SHA-256 `6fd58530b10a6802046459b635979c8b602ed20770703b1f1f86774b23e8bc97`)

## Theorems

1. `Erdos436.erdos_436_positive_natural_density`: for every odd integer `k >= 3` and every completely multiplicative function `f : ℕ → ℂ` with `f 1 = 1`, `f (m * n) = f m * f n` for `m, n > 0`, and `f n ^ k = 1` for `n > 0`, the set `{n ≥ 1 | f n = 1 ∧ f (n + 1) = 1 ∧ f (n + 2) = 1}` has strictly positive natural density.
2. `Erdos436.erdos_436.parts.ii`: `∀ k ≥ 3, Odd k → runLimsup k 3 < ⊤`.

## Repository Layout

* `lean-toolchain`: `leanprover/lean4:v4.37.0`
* `lakefile.toml` and `lake-manifest.json`: pins Mathlib (`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`, plus its 8 transitive packages) and `Vulkin-prog/affine-elliott-lean` (`0ab1014590b54c25ad1ccee5bb29ad43281ac785`).
* `comparator.json`: registers `Erdos436Challenge` against `Erdos436Solution` for both target theorems with permitted axioms `["propext", "Quot.sound", "Classical.choice"]`.
* `Erdos436Challenge.lean`: Mathlib-only `module` statement surface matching `FormalConjectures/ErdosProblems/436.lean` (one `sorry` per advertised theorem).
* `Erdos436Core.lean`: Mathlib-only `module` reduction core (Fourier decomposition, finite-distance subgroup sieve, twist removal, and sequential compactness), zero `sorry`.
* `Erdos436Solution.lean`: `module` wrapper supplying `Erdos436.Core.Input` from `ElliottSolution`, `AffineElliott.{Divergence,SmallGap,Cutoff}`, and `AffineGRH.New.Main`, zero `sorry`.
* `formalization.yaml`: Palomar `v0.4` metadata manifest.
* `LICENSE`: Apache License 2.0 (covering this Lean repository snapshot).

## Scope and Prior Work

* **Part (i)** ($\Lambda(k, 2) < \infty$ for all $k \ge 2$): already proved by A. Hildebrand (1991, `doi:10.1307/mmj/1029004331`) and formalized at `PALOMAR-2026-12-15-000015`. Not claimed as new here.
* **Part (ii)** ($\Lambda(k, 3) < \infty$ for all odd $k \ge 3$): proved unconditionally here alongside strict positive natural density.
* **Part (iii)** (growth rate in $k$): remains open; the compactness proof yields no explicit quantitative bound on $\Lambda(k, 3)$ in terms of $k$.

Key upstream credits:
* **Brice Pouly** (`hexagon:2612.02133v2`, `PALOMAR-2026-12-19-000126`, commit `0ab1014590b54c25ad1ccee5bb29ad43281ac785`, Zenodo v2 `doi:10.5281/zenodo.25441937`).
* **Levent Alpöge** and Anthropic (`alpo.ge/remark.pdf`, Lean 4 proof `New.grh` ported via `Goldbach-Proofs/binary-goldbach-chowla` at `ed8973cdab5372e520a9be0f301d96791eddc615`).
* **Plasma AI** (`plasma-ai/erdos`, commit `da4fcd29c885f37e5932ad6d298a83342fae2269`).
* **Eldar Sufiyanov (Ellweb3)** (`doi:10.5281/zenodo.25032557`, v1.6.0) and **Yair Lavi** (`hexagon:2612.03140v1`).
* **O. Klurman, A. P. Mangerel, and J. Teräväinen** (`arXiv:2304.05344v2`, Lemma 5.1).
* **D. H. Lehmer, Emma Lehmer, W. H. Mills, and J. L. Selfridge** (`doi:10.1090/S0025-5718-1962-0162379-2`) and **W. H. Mills** (`doi:10.4153/CJM-1963-019-3`).

## Verification Notes

The underlying non-module Lean `4.37.0` proof (`Erdos436Core.lean` and `Erdos436PartsII.lean`) compiled end-to-end in unmodified stock Lean `4.37.0` (`ElliottSolution`, 27,480 jobs, `7,359.67s`; `Erdos436PartsII.lean`, `52.94s`; `Audit436PartsII.lean`, `4.95s`; transitive `leanchecker --fresh -v Erdos436PartsII`, `rc=0`, `4,845.07s`) using strictly `[propext, Classical.choice, Quot.sound]`, and the paper passed a zero-tool blinded Claude Fable 5.2 audit (`ACCEPT`).

This Palomar repository converts those exact files to Lean `4.37.0` `module` mode and adds the standalone `Erdos436Challenge.lean` surface. Reproduce with Lean `4.37.0` installed (and Linux `bwrap` for `lake comparator`):

```sh
lake exe cache get
lake build
lake comparator comparator.json
```

## Licensing

This repository snapshot is licensed under the Apache License, Version 2.0 (`LICENSE`). The companion archival preprint at `10.5281/zenodo.25476716` is licensed under CC-BY-4.0, and upstream dependencies retain their own licenses.
