# Scope of the Lean verification

Use Lean 4.19.0 and Mathlib at the revision in [lakefile.toml](lakefile.toml). From this directory run

```sh
lake update
lake env python verify.py
```

The script rebuilds the four modules and the aggregate import from source in fresh directories, checks the axioms of all 18 theorems, and writes a [verification record](verification.txt). A matching Lean executable and compiled Mathlib can also be supplied via `--lean` and `LEAN_PATH`.

- [Angles](Phase/Angles.lean) proves the twelve-term trigonometric lower bound (12) and the final comparison in Proposition 3.2, including the bound on π.
- [Geometry](Phase/Geometry.lean) proves the scalar distance estimates in Lemma 5.2. It assumes a ≥ 0, b > 0, −1 ≤ t ≤ 1 and b² = 1 + a² + 2at. In the paper a = |w|, b = |1+w| and t = Re(w)/a away from the foci.
- [Barrier](Phase/Barrier.lean) checks the bounds on U and the residual after substitution of the polar Laplacians from Lemma 5.2. The residual is ΔJ − a ΔU away from the exceptional sets. The factor a is included in the definition of the angular term.
- [Gap](Phase/Gap.lean) proves the strict one-mode oscillation discount, the no-splitting implication with a coefficient below one, and the scalar combination of the limiting costs in Proposition 6.1.

The Wigner identities, trace and entropy estimates, packet separation, analytic differentiations, weak Laplacian, convergence arguments and the operator theorems themselves are proved in the manuscript. They are outside the formalization.
