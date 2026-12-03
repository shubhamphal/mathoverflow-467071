# Projective and Injective Dimensions of Indecomposable Modules over Endomorphism Algebras of Two-Term Silting Complexes (MathOverflow 467071)

This repository contains a self-contained Lean 4 negative resolution of [MathOverflow question 467071](https://mathoverflow.net/questions/467071) (posed by Mare on March 14, 2024) together with the realization of all 64 homological dimension pairs in $\{0, 1, \dots, 7\}^2$, two companion dichotomy theorems, and an 18-page AMS paper in [`paper/mathoverflow_467071.pdf`](paper/mathoverflow_467071.pdf) ([LaTeX source](paper/mathoverflow_467071.tex)).

## Mathematical summary

For a finite-dimensional algebra $A$ over a field $K$ with $\mathrm{gldim}(A) \le 2$ and a two-term silting complex $P$ in $\mathbf{K}^b(\mathrm{proj}\text{-}A)$, Buan and Zhou (2018) proved the sharp bound $\mathrm{gldim}(B) \le 7$ on $B = \mathrm{End}_{\mathbf{K}^b(\mathrm{proj}\text{-}A)}(P)$. Mare (MathOverflow 467071) asked whether every finitely generated indecomposable $B$-module $X$ satisfies $\mathrm{idim}_B(X) \le 3$ or $\mathrm{pdim}_B(X) \le 3$, an analogue of the shod condition for silted algebras that would imply $\mathrm{gldim}(B) \le 7$.

We resolve this question negatively over every field $K$ (`K : Type u`) and establish the following results in namespace `Mathoverflow467071`:

1. **Sharp $(7, 7)$ counterexample and negative answer to MathOverflow 467071** (`exists_sharp_seven_seven`, `not_injective_or_projective_dimension_le_three`): Gluing two copies of the 8-vertex monomial algebra of Buan and Zhou across a 2-vertex, 3-arrow monomial $W$-bridge yields a 66-dimensional $K$-algebra $A$ of exact global dimension $2$, an 18-summand two-term silting complex $P$ whose endomorphism algebra $B = \mathrm{End}(P)$ is 35-dimensional with $J(B)^2 = 0$ and $\mathrm{gldim}(B) = 7$, and a 4-dimensional indecomposable $B$-module $X$ with $\mathrm{pdim}_B(X) = 7$ and $\mathrm{idim}_B(X) = 7$, refuting $\mathrm{idim}_B(X) \le m$ or $\mathrm{pdim}_B(X) \le m$ for all $m \le 6$ (including $m = 3$).
2. **Realization of all 64 dimension pairs** (`exists_exact_homological_dimensions`): Varying the left and right arms via convex full subquivers of the Buan-Zhou arm and truncated linear quivers realizes every pair $(p, q) \in \{0, 1, \dots, 7\}^2$ as $(\mathrm{pdim}_B(X), \mathrm{idim}_B(X))$ for a finitely generated indecomposable module $X$ over a finite-dimensional radical-square-zero endomorphism algebra $B = \mathrm{End}(P)$ with $\mathrm{gldim}(A) = 2$ and $\mathrm{gldim}(B) \le 7$.
3. **Global-dimension bound and simple-module dichotomy** (`global_dimension_le_of_indecomposable_dichotomy`, `radical_square_zero_simple_dichotomy`): Over every field $K$ and every finite-dimensional $K$-algebra $B$, if every finitely generated indecomposable $B$-module satisfies $\mathrm{idim}_B(X) \le m$ or $\mathrm{pdim}_B(X) \le m$, then $\mathrm{gldim}(B) \le 2m + 1$; conversely, if $J(B)^2 = 0$ and $\mathrm{gldim}(B) \le 2m + 1$, then every simple $B$-module $S$ satisfies $\mathrm{idim}_B(S) \le m$ or $\mathrm{pdim}_B(S) \le m$.

## Repository layout

- `Mathoverflow467071.lean` (9,719 lines): Self-contained Lean 4 formalization (namespace `Mathoverflow467071`) with zero `sorry`, zero `decide` or `native_decide`, zero heartbeat overrides, and standard axioms (`propext`, `Classical.choice`, `Quot.sound`).
- `Challenge.lean` (110 lines), `Solution.lean` (3 lines), `comparator.json`: Challenge/solution specification verifying all five exported theorems with [`leanprover/comparator`](https://github.com/leanprover/comparator).
- `paper/mathoverflow_467071.tex`, `paper/mathoverflow_467071.pdf`: 18-page AMS paper aligned with the public declarations in `Mathoverflow467071.lean`.
- `formalization.yaml`: Palomar `v0.4` formalization manifest.
- `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`: Lean `v4.35.0-rc2` and Mathlib build configuration.

## Building and verifying

```bash
lake exe cache get
lake build
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
```

## Authors and license

Authored by Shubham Milind Phal and Gemini (Google DeepMind), and released under the [Apache License 2.0](LICENSE).
