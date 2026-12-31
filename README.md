# Local stability and compactness for the Wigner–Husimi inequality

Zirun Nie · Qiuzhen College, Tsinghua University · Version 1.1, 31 December 2026

[Paper](https://ghoulrabbit.github.io/wigner-husimi-local/paper.pdf) · [Repository PDF](paper.pdf) · [Source](paper.tex) · [Paper page](https://ghoulrabbit.github.io/wigner-husimi-local/) · [Version 1.1](https://github.com/GhoulRabbit/wigner-husimi-local/tree/v1.1) · [Version 1.0](https://github.com/GhoulRabbit/wigner-husimi-local/tree/v1.0) · [Lean 4.37.1](https://github.com/GhoulRabbit/wigner-husimi-local/tree/lean-v4.37.1)

We prove one-mode trace-norm stability near coherent states for mixed states without an energy cutoff. We obtain pure attainment and compactness modulo displacements for normalized pure maximizing sequences. Version 1.1 corrects the attribution of prior bounds and examples.

## Problem and results

How does the Wigner–Husimi inequality behave near a coherent state? Is the one-mode optimum attained?

In one mode a strict quantitative margin holds near coherent states in trace norm, assuming finite integrated coherent amplitude. A pure state attains the optimal ratio.

In each fixed number of modes we determine the trace-local supremum and give a stability bound for small excess entropy. For three or more modes, pure violations occur arbitrarily close to the vacuum.

Nistal established the sharp bilinear estimate, the twelve-packet counterexample and the exponential rate. Zhang and Cui proved the stronger one-mode upper bound √(243/184). The exact one-mode constant remains open.

## 维格纳与 Husimi 不等式的局部稳定性和紧致性

单模下，相干态附近有一致的迹范数稳定性，适用于无能量截断且 Husimi 积分有限的混态。单模最优值由纯态取到，归一化纯态极大化序列经位移后具有强收敛子列。三模起，任意靠近真空也有纯态反例。第 1.1 版更正 Nistal 及 Zhang、Cui 等人的先行结果归属。

## Problem sources and related work

- [Gagatsos, Conjecture 1](https://arxiv.org/abs/2611.30969)
- [Open Quantum Problems F19](https://openquantumproblems.com/p/F19)
- [Nistal, bounds and counterexamples](https://github.com/n1stal/conjecture-lab/tree/9c7da374c9c38715e5515e878fde47b40592238a/research/f19-wigner-husimi)
- [Zhang and Cui, one-mode bound](https://github.com/DelicateNorman/pc-90038/tree/5b07b5ef053d70867347f80edcadd4b8ca732cdc)

## Supplementary files

- [checks.py](checks.py)
- [checks.txt](checks.txt)
- [lean/Phase.lean](lean/Phase.lean)
- [lean/Phase/Angles.lean](lean/Phase/Angles.lean)
- [lean/Phase/Barrier.lean](lean/Phase/Barrier.lean)
- [lean/Phase/Gap.lean](lean/Phase/Gap.lean)
- [lean/Phase/Geometry.lean](lean/Phase/Geometry.lean)
- [lean/README.md](lean/README.md)
- [lean/lakefile.toml](lean/lakefile.toml)
- [lean/lean-toolchain](lean/lean-toolchain)
- [lean/verification-4.37.1.json](lean/verification-4.37.1.json)
- [lean/verification.txt](lean/verification.txt)
- [lean/verify-4.37.1.py](lean/verify-4.37.1.py)
- [lean/verify.py](lean/verify.py)
- [Git attributes](repository-attributes.txt)
- [Repository .gitattributes](https://github.com/GhoulRabbit/wigner-husimi-local/blob/v1.1/.gitattributes)

## Verification

Lean 4.37.1 checks 18 auxiliary statements. The analytic stability and compactness arguments are in the paper. The attribution correction leaves the mathematical statements unchanged.

## Search terms

- Wigner Husimi Gagatsos inequality near coherent states one mode
- Wigner negativity vacuum counterexamples stability optimum
- 维格纳 Husimi 不等式 相干态 单模 稳定性

## Citation

Zirun Nie. Local stability and compactness for the Wigner–Husimi inequality. Preprint, version 1.1, 31 December 2026. https://github.com/GhoulRabbit/wigner-husimi-local/tree/v1.1

[Citation file](CITATION.cff) · [File checksums](SHA256SUMS)

```bibtex
@misc{Nie2026WignerHusimiLocal,
  author = {Nie, Zirun},
  title = {{Local stability and compactness for the Wigner–Husimi inequality}},
  year = {2026},
  note = {Preprint, version 1.1},
  url = {https://github.com/GhoulRabbit/wigner-husimi-local/tree/v1.1}
}
```
