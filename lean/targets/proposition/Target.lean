import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Nat.Prime.Basic

/-!
Definitions adapted from TrureTuring's DefantC41Settlement.lean at
0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.
-/

/-- The nine radicands in Defant's introduction. -/
def DefantPowerfulSolitude.K : Finset ℤ := {-163, -67, -43, -19, -11, -7, -3, -2, -1}

/-- In the basis with generator ω, the two parameters encode ω² = a + bω. -/
abbrev DefantPowerfulSolitude.R (d : ℤ) :=
  QuadraticAlgebra ℤ (if d % 4 = 1 then (d - 1) / 4 else d) (if d % 4 = 1 then 1 else 0)

abbrev DefantPowerfulSolitude.Nonzero (d : ℤ) :=
  {z : DefantPowerfulSolitude.R d // z ≠ 0}

noncomputable def DefantPowerfulSolitude.absoluteValue {d : ℤ}
    (z : DefantPowerfulSolitude.R d) : ℝ :=
  Real.sqrt ((QuadraticAlgebra.norm z : ℤ) : ℝ)

/-- The paper's half-open sectors in the integral basis. -/
def DefantPowerfulSolitude.A (d : ℤ) : Set (DefantPowerfulSolitude.R d) :=
  {z | if d = -1 ∨ d = -3 then 0 < z.re ∧ 0 ≤ z.im
       else 0 < z.im ∨ (z.im = 0 ∧ 0 < z.re)}

/-- Defant, Definition 2.1. Only the divisors in the chosen sector contribute. -/
noncomputable def DefantPowerfulSolitude.delta {d : ℤ} (n : ℤ)
    (z : DefantPowerfulSolitude.Nonzero d) : ℝ := by
  classical
  exact ∑ᶠ x : DefantPowerfulSolitude.R d,
    if x ∣ z.val ∧ x ∈ DefantPowerfulSolitude.A d then
      DefantPowerfulSolitude.absoluteValue x ^ n
    else 0

/-- Defant, Definition 2.2. -/
noncomputable def DefantPowerfulSolitude.I {d : ℤ} (n : ℕ)
    (z : DefantPowerfulSolitude.Nonzero d) : ℝ :=
  DefantPowerfulSolitude.delta (n : ℤ) z / DefantPowerfulSolitude.absoluteValue z.val ^ n

def DefantPowerfulSolitude.PowerfullyFriendly {d : ℤ} (n : ℕ)
    (z w : DefantPowerfulSolitude.Nonzero d) : Prop :=
  DefantPowerfulSolitude.I n z = DefantPowerfulSolitude.I n w ∧
    DefantPowerfulSolitude.absoluteValue z.val ≠ DefantPowerfulSolitude.absoluteValue w.val

def DefantPowerfulSolitude.primePower (d : ℤ) (p k : ℕ) (hp : p.Prime) :
    DefantPowerfulSolitude.Nonzero d :=
  ⟨((p ^ k : ℕ) : DefantPowerfulSolitude.R d), by
    intro h
    have hcoord := congrArg QuadraticAlgebra.re h
    rw [QuadraticAlgebra.re_natCast, QuadraticAlgebra.re_zero] at hcoord
    exact (pow_ne_zero k hp.ne_zero) (Int.natCast_eq_zero.mp hcoord)⟩

/-- Defant, Conjecture 4.1, arXiv:1506.05416v1, p. 23. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℤ), d ∈ DefantPowerfulSolitude.K →
    ∀ (p : ℕ) (hp : p.Prime) (k : ℕ), 0 < k →
      ∀ (n : ℕ), 0 < n →
        ∀ (z : DefantPowerfulSolitude.Nonzero d),
          ¬ DefantPowerfulSolitude.PowerfullyFriendly n
            (DefantPowerfulSolitude.primePower d p k hp) z
