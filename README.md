# Erdős Problem 886 — Palomar Formalization

Lean 4 + Mathlib formal proofs of the two solved theorems in Google DeepMind's [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/886.lean) for [Erdős Problem #886](https://www.erdosproblems.com/886), prepared for submission to the [Palomar Registry](https://submit.palomar-registry.org/).

Originally proved by Paul Erdős and Moshe Rosenfeld, *The factor-difference set of integers*, Acta Arithmetica 78 (1997), 353–359:

1. **`Erdos886.erdos_886.variants.rosenfeld_infinite`**: Infinitely many $n \in \mathbb{N}$ have at least $4$ divisors in $(n^{1/2}, n^{1/2} + 16 n^{1/4})$.
2. **`Erdos886.erdos_886.variants.rosenfeld_bound`**: For every $C > 0$, all sufficiently large $n$ (in fact every $n \ge 1$) have at most $1 + C^2$ divisors in $[n^{1/2}, n^{1/2} + C n^{1/4}]$.

## Verification

```bash
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
./scripts/verify-comparator.sh
```
