module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Data.Set.Finite.Basic

/-!
# Erdős Problem 886: Erdős–Rosenfeld Theorems on Divisors Near $\sqrt{n}$

Statements reproduced verbatim from Google DeepMind's `formal-conjectures` repository
(`FormalConjectures/ErdosProblems/886.lean`), formalizing the two results of
Paul Erdős and Moshe Rosenfeld, *The factor-difference set of integers*,
Acta Arithmetica 78 (1997), 353–359.
-/

@[expose] public section

open Nat Filter

namespace Erdos886

/--
The finite set of positive divisors $d$ of $n$ satisfying
$n^{1/2} < d < n^{1/2} + C n^{1/2-\epsilon}$.
-/
noncomputable def Erdos886Divisors (n : ℕ) (ε : ℝ) (C : ℝ) : Finset ℕ :=
  (divisors n).filter (fun d =>
    (n : ℝ) ^ (1/2 : ℝ) < d ∧ (d : ℝ) < (n : ℝ) ^ (1/2 : ℝ) + C * (n : ℝ) ^ (1/2 - ε))

/--
Erdős and Rosenfeld [ErRo97] proved that there are infinitely many $n$ such that there are
four divisors of $n$ in $(n^{1/2},n^{1/2}+16n^{1/4})$.
-/
theorem erdos_886.variants.rosenfeld_infinite :
    Set.Infinite {n | 4 ≤ (Erdos886Divisors n (1/4) 16).card} := by
  sorry

/--
Erdős and Rosenfeld [ErRo97] proved that, for any constant $C>0$, all large $n$ have at most
$1+C^2$ many divisors in $[n^{1/2}, n^{1/2}+Cn^{1/4}]$.
-/
theorem erdos_886.variants.rosenfeld_bound :
    ∀ C > 0, ∀ᶠ (n : ℕ) in atTop,
      ((divisors n).filter (fun (d : ℕ) =>
        (n : ℝ) ^ (1 / 2 : ℝ) ≤ (d : ℝ) ∧ (d : ℝ) ≤ (n : ℝ) ^ (1 / 2 : ℝ) + C * (n : ℝ) ^ (1 / 4 : ℝ))).card
          ≤ 1 + C ^ 2 := by
  sorry

end Erdos886
