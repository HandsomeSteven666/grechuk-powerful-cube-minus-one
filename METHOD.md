# Method and reproduction

This is a partial research snapshot, not a solution of the unrestricted problem.

## Finite band: 243,001 ≤ |K| ≤ 350,000

If w³−1=K y², the cubic X³−3wX+2 is irreducible for integer w≠1 by the rational-root test. A root is an integral element of trace zero, norm −2 and trace of its square equal to 6w. The polynomial discriminant is 108(w³−1); its square class, also that of the field discriminant, is 3K. It is not a square in the band in this release.

For p≥5 dividing the polynomial discriminant, the polynomial has one double and one distinct simple root modulo p. The field algebra locally splits into a linear and a quadratic factor; the field discriminant exponent is the parity of the polynomial discriminant valuation, namely v_p(K). Other primes p≥5 are unramified. The possible field discriminant exponents at 2 and 3 are bounded by 3 and 5 respectively. For a totally ramified local factor the derivative of an Eisenstein polynomial for a uniformizer bounds the different exponent by e·v_p(e)+e−1; terms of the derivative have distinct valuation classes. The square class further restricts the exponents.

For each permitted signed discriminant, the code enumerates S₃ cubic fields with PARI/GP, computes the full integral trace-zero rank-two lattice, and solves its binary cubic norm equation at −2 with certified Thue initialization. The data audit rejects every resulting candidate with an exact exponent-one prime witness.

## Replay

Requirements: Python 3 with SymPy. PARI/GP 2.19.1 was used for the field/Thue census.

    tar -xzf supporting-materials.tar.gz
    python3 verify.py certificates
    python3 families/audit_cyclotomic_ternary_mod24_2335.py
    python3 families/audit_cyclotomic_general_mod24_2315.py
    python3 families/audit_cyclotomic_ramified_mod24_2325.py

The data audit checks the recorded kernel labels and candidate witnesses; it does not independently establish the completeness of the stored field and Thue enumeration. To recompute a 1,000-magnitude shard:

    printf 'batch(243001,244000);\n' | gp -fq trace_norm.gp > replay.jsonl

Advance both limits by 1,000 per shard through batch(349001,350000). Compare kernel labels and candidate multisets. Disregard non-JSON console diagnostics.

## Cyclotomic exclusions

For w=b^(q^k) and j≤k, a nonexceptional prime dividing the q^j cyclotomic block of b has exact multiplicative order q^j. Such a prime cannot reappear in a different block in w−1. Any prime shared with w²+w+1 is 3, which is removed when exceptional. When q divides b−1, remove the one ramified factor of q from the cyclotomic block. The remaining N must be powerful if |w³−1| is powerful. If N is not a square and its square-free kernel is K_N, powerfulness implies N≥K_N³. The primes of K_N obey the multiplicative-order congruence. Since N is coprime to 6, K_N and N have the same residue modulo 24. These restrictions give a computable lower bound on K_N>1. The 473 ternary records were also checked by factoring N and finding a prime of valuation one.
