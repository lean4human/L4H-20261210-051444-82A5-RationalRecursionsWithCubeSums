import Mathlib

open scoped MatrixGroups
open OnePoint

noncomputable def cubeRecursionRationalMap (t : ℕ) : RatFunc ℂ :=
  let u : Polynomial ℂ := Polynomial.X + Polynomial.C (t : ℂ)
  algebraMap (Polynomial ℂ) (RatFunc ℂ) u /
    algebraMap (Polynomial ℂ) (RatFunc ℂ) ((u + 1) ^ 3 - u)

noncomputable def cubeRecursionProjectiveMap (t : ℕ) : OnePoint ℂ → OnePoint ℂ
  | ∞ => (0 : ℂ)
  | (z : ℂ) =>
    let d := (z + t + 1) ^ 3 - (z + t)
    if d = 0 then ∞ else ((z + t) / d : ℂ)

noncomputable def cubeRecursionPowerMap : OnePoint ℂ → OnePoint ℂ
  | ∞ => ∞
  | (z : ℂ) => (z ^ 3 : ℂ)

noncomputable def cubeRecursionMobius (g : PGL(2, ℂ)) : Equiv.Perm (OnePoint ℂ) :=
  ((OnePoint.equivProjectivization ℂ).trans (MulAction.toPerm g)).trans
    (OnePoint.equivProjectivization ℂ).symm

def cubeRecursionStep (t : ℕ) (x : ℚ) : ℚ :=
  (x + t) / ((x + t + 1) ^ 3 - (x + t))

def cubeRecursionOrbit (t : ℕ) (x : ℚ) (n : ℕ) : ℚ :=
  (cubeRecursionStep t)^[n] x

def wishpool_target_prop : Prop :=
  ∀ t : ℕ,
    let f := cubeRecursionRationalMap t
    max f.num.natDegree f.denom.natDegree = 3 ∧
    (cubeRecursionProjectiveMap t ∞ = (0 : ℂ) ∧
      ∀ z : ℂ, cubeRecursionProjectiveMap t z =
        if f.denom.eval z = 0 then ∞
        else (RatFunc.eval (RingHom.id ℂ) z f : ℂ)) ∧
    (∀ g : PGL(2, ℂ), ¬ ∀ p : OnePoint ℂ,
      cubeRecursionMobius g (cubeRecursionProjectiveMap t (cubeRecursionMobius g⁻¹ p)) =
        cubeRecursionPowerMap p) ∧
    ∀ x : ℚ, 0 < x →
      (∀ n : ℕ, 0 < cubeRecursionOrbit t x n ∧ 0 < (cubeRecursionOrbit t x n).num ∧
        0 < (cubeRecursionOrbit t x n).den ∧
        (cubeRecursionOrbit t x n).num.natAbs.Coprime (cubeRecursionOrbit t x n).den ∧
        (cubeRecursionOrbit t x n).num / ((cubeRecursionOrbit t x n).den : ℚ) =
          cubeRecursionOrbit t x n) ∧
      (∀ n : ℕ, 1 ≤ n →
        (cubeRecursionOrbit t x n).num + ((cubeRecursionOrbit t x n).den : ℤ) =
          ((cubeRecursionOrbit t x (n - 1)).num +
            ((t + 1 : ℕ) : ℤ) * (cubeRecursionOrbit t x (n - 1)).den) ^ 3) ∧
      (∀ n : ℕ,
        cubeRecursionProjectiveMap t (((cubeRecursionOrbit t x n) : ℂ) : OnePoint ℂ) =
          (((cubeRecursionOrbit t x (n + 1)) : ℂ) : OnePoint ℂ))
