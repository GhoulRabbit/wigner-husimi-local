# Wigner negativity near coherent states and a three-mode counterexample

Zirun Nie · Qiuzhen College, Tsinghua University · 17 December 2026 · Version 1.0

[Paper](paper.pdf) · [Source](paper.tex) · [Permanent version](https://github.com/GhoulRabbit/wigner-husimi-local/tree/v1.0) · [Lean files](lean/README.md) · [Research page](https://ghoulrabbit.github.io/wigner-husimi-local/)

**Are coherent states local maximizers of the Wigner negativity ratio?** Yes in one mode, in a trace-norm neighborhood uniform over all coherent states, including mixed perturbations with no energy cutoff. The sharp global factor is attained and lies in [1, √2). Its exact value remains open.

**Does the Wigner negativity bound extend to several modes?** It fails from three modes onward. Proposition 3.2 gives a finite superposition of twelve squeezed packets with ratio strictly greater than 1.00017. Theorem 1.2 constructs violations arbitrarily close to the vacuum in trace norm. At small excess Husimi entropy the strengthened bound holds in every fixed dimension.

**Lean 4.37.1.** [`lean-v4.37.1`](https://github.com/GhoulRabbit/wigner-husimi-local/tree/lean-v4.37.1) fixes the proof files and toolchain for this check. See [build instructions](lean/README.md) and the [Lean 4.19.0 snapshot](https://github.com/GhoulRabbit/wigner-husimi-local/tree/2388c95095a6b09f942d5648fa351491533f6113). The manuscript remains at version 1.0. Its statements and the scope of the formalization are unchanged.

## Problem and normalization

These results address [Gagatsos, Conjecture 1, questions (i) and (iii)](https://arxiv.org/abs/2611.30969) and [Open Quantum Problems F19](https://openquantumproblems.com/p/F19). For physical Wigner and Husimi densities with respect to all real quadratures, let W be the L¹ norm of the Wigner function and E the integral of the square root of the Husimi density divided by (8π)^(d/2). The proposed inequality is W ≤ E². In one mode we prove W − 1 ≤ (1 − δ)(E² − 1) near the coherent states, for some δ > 0. The optimal factor C_d in W ≤ C_d E² satisfies 2^(d/2)/π ≤ C_d < 2^(d/2).

## Verification

[Lean](lean/README.md) checks 18 statements, including the angular sum, finite margin and scalar inequalities for the holomorphic estimate. The analytic proofs are in the [paper](paper.pdf). See the [clean build record](lean/verification-4.37.1.json).

Run `python checks.py` with Python 3.10 or later to reproduce [exact arithmetic checks](checks.txt). There are no package dependencies. The 7,214 rational triangles test formulas also treated symbolically in Lean.

## 相干态附近的维格纳负性与三模反例

Gagatsos 猜想，单模量子态的维格纳对数负性至多等于其 Husimi 分布的二分之一阶 Rényi 熵超过相干态的部分。相干态是局部极大点吗？多模时还成立吗？本文证明单模下所有相干态都有统一的迹范数邻域，其中加强不等式对纯态、混态都成立，无需能量上界。单模最优因子可以取到，位于 [1, √2) 内，具体数值仍待确定。三模起存在任意接近真空的纯态反例。十二个方向的有限压缩态还给出一个比值严格超过 1.00017 的显式例子。 两模的最优常数仍待确定。全文为英文，Lean 核验范围单列。

## Citation

Zirun Nie (2026). *Wigner negativity near coherent states and a three-mode counterexample*. Version 1.0. https://github.com/GhoulRabbit/wigner-husimi-local/tree/v1.0

Astra, an AI assistant from OpenAI, identified the questions, developed and checked the arguments, and prepared the paper and verification files.
