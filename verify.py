"""Audit the frozen signed-kernel records and exponent-one witnesses."""
import json
import sys
from math import isqrt
from pathlib import Path
from sympy import factorint, isprime

folder = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("certificates")
kernels = candidates = 0
for lo in range(243001, 350001, 1000):
    hi = lo + 999
    rows = [json.loads(line) for line in (folder / f"kernels_{lo}.jsonl").read_text().splitlines()]
    assert rows and rows[-1] == ["DONE", lo, hi]
    assert all(row[0] in {"K", "Z"} and len(row) == {"K": 3, "Z": 4}[row[0]] for row in rows[:-1])
    keys = [row[1] for row in rows[:-1] if row[0] == "K"]
    expected = [sign*n for n in range(lo, hi+1)
                if all(e == 1 for e in factorint(n).values()) for sign in (1, -1)]
    assert keys == expected
    kernels += len(keys)
    for _, k, w, disc in (row for row in rows if row[0] == "Z"):
        val = w**3 - 1
        assert isinstance(disc, int) and k in keys and val % k == 0
        q = val // k
        assert q > 0 and isqrt(q)**2 == q
        p = next(p for p,e in factorint(abs(val)).items() if e == 1)
        assert isprime(p) and val % p == 0 and val % (p*p) != 0
        candidates += 1
assert (kernels, candidates) == (130132, 56)
print(f"PASS: {kernels} signed square-free kernels; {candidates} candidate records rejected.")
