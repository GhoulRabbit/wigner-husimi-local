# Scope of the Lean verification

The four proof modules are checked together with [Phase.lean](Phase.lean). The audit covers 18 theorems.

- [Angles](Phase/Angles.lean) proves the twelve-term trigonometric lower bound (12) and the final comparison in Proposition 3.2, including the bound on π.
- [Geometry](Phase/Geometry.lean) proves the scalar distance estimates in Lemma 5.2. It assumes a ≥ 0, b > 0, −1 ≤ t ≤ 1 and b² = 1 + a² + 2at. In the paper a = |w|, b = |1+w| and t = Re(w)/a away from the foci.
- [Barrier](Phase/Barrier.lean) checks the bounds on U and the residual after substitution of the polar Laplacians from Lemma 5.2. The residual is ΔJ − a ΔU away from the exceptional sets. The factor a is included in the definition of the angular term.
- [Gap](Phase/Gap.lean) proves the strict one-mode oscillation discount, the no-splitting implication with a coefficient below one, and the scalar combination of the limiting costs in Proposition 6.1.

The Wigner identities, trace and entropy estimates, packet separation, analytic differentiations, weak Laplacian, convergence arguments and the operator theorems themselves are proved in the manuscript. They are outside the formalization.

## Lean 4.37.1

5 source files compiled with 0 warnings. The [record](verification-4.37.1.json) gives the source hashes, build order, warning counts and dependency revisions. The [toolchain](lean-toolchain) and [Lake configuration](lakefile.toml) fix Lean and [mathlib](https://github.com/leanprover-community/mathlib4/tree/58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf).

All 18 axiom sets agree with the Lean 4.19.0 record.

The direct build used the default warning policy. The logs were checked separately for warnings. The earlier scripts and verification records refer to Lean 4.19.0. The current run used direct compilation and separate axiom checks.

From this directory, with Elan, Git and Python 3.11 or later installed, run

```sh
lake update
lake exe cache get
python verify-4.37.1.py
```

The [rebuild script](verify-4.37.1.py) checks the pinned revisions and source hashes, compiles the files in a fresh directory and compares the axiom reports by name. Use `python verify-4.37.1.py --inputs-only` for a source and configuration check without compilation. For the original commands and evidence, check out the [Lean 4.19.0 snapshot](https://github.com/GhoulRabbit/wigner-husimi-local/tree/2388c95095a6b09f942d5648fa351491533f6113).
