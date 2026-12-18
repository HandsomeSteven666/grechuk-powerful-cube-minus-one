# Grechuk’s cube-minus-one powerful-number problem: partial results

**Status: unfinished. The original question is not solved. No new solution is established, and no proof of nonexistence for all positive integers is claimed.**

未完成：这里只公开已核验的局部排除和有限计算。没有解决原题，也没有证明所有正整数都无解。

A positive integer is powerful if every prime dividing it occurs to exponent at least two. [Bogdan Grechuk’s MathOverflow question](https://mathoverflow.net/questions/432432) asks when z³+1 is powerful. This package works with the signed-variable expression w³−1 and checks its absolute value for w≥2 or w≤−2. The known nontrivial examples in this convention are w=−2,−23.

- **Finite census in this package:** no new solution with signed square-free kernel K satisfying 243,001 ≤ |K| ≤ 350,000, where w³−1=K y². The bundled census has 130,132 signed kernels and 56 candidate records; each candidate has a prime divisor of exponent one. This is a band in K, not a bound on w. Earlier bands are not included in this snapshot.
- **Infinite subfamilies:** the cyclotomic scripts exclude 473 selected signed-base families w=b^(3^k) for all k from the stated starting exponent. For example, b=−2,−23,18 are excluded for k≥2. Separate odd-prime-power screens include w=5^(7^k) and w=9^(7^k) for every k≥1. These are exclusions of particular families, not a classification of all inputs.

The [method and replay instructions](METHOD.md) distinguish the finite data audit from a rerun of the field and Thue computations. AI-assisted research notes; not peer-reviewed.
