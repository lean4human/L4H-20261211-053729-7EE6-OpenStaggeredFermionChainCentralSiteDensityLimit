import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let Configuration (length : ℕ) :=
      {a : Fin length → Bool //
        ∀ i j : Fin length, i.val + 1 = j.val → a i = false ∨ a j = false}
    let State (length : ℕ) := Configuration length → ℂ
    let supercharge (length : ℕ) (y : ℝ) :
        Matrix (Configuration length) (Configuration length) ℂ :=
      Matrix.of fun a b =>
        Finset.univ.sum fun j : Fin length =>
          if b.val j = true ∧ a.val j = false ∧
              (∀ i : Fin length, i ≠ j → a.val i = b.val i) then
            (if j.val % 3 = 1 then (1 : ℂ) else (y : ℂ)) *
              (-1 : ℂ) ^
                (Finset.univ.filter (fun i : Fin length => i < j ∧ b.val i = true)).card
          else 0
    let isKink (n : ℕ) (a : Configuration (3 * n)) : Prop :=
      ∃ m : Fin (n + 1), ∀ j : Fin (3 * n),
        a.val j =
          decide (if j.val / 3 < m.val then j.val % 3 = 0 else j.val % 3 = 2)
    let isGroundState (n : ℕ) (y : ℝ) (ψ : State (3 * n)) : Prop :=
      ψ ≠ 0 ∧
      (∀ a : Configuration (3 * n),
        (Finset.univ.filter (fun j : Fin (3 * n) => a.val j = true)).card ≠ n →
          ψ a = 0) ∧
      Matrix.mulVec (supercharge (3 * n) y) ψ = 0 ∧
      Matrix.mulVec (Matrix.conjTranspose (supercharge (3 * n) y)) ψ = 0 ∧
      (y = 0 → ∃ c : ℂ, c ≠ 0 ∧ ψ = (fun a => if isKink n a then c else 0))
    let centre (n : ℕ) : ℕ :=
      if n % 2 = 0 then (3 * n) / 2 - 1 else (3 * n + 1) / 2
    let squaredWeight (n : ℕ) (ψ : State (3 * n))
        (p : Configuration (3 * n) → Prop) : ℝ :=
      (Finset.univ.filter p).sum fun a => Complex.normSq (ψ a)
    let density (n : ℕ) (ψ : State (3 * n)) : ℝ :=
      squaredWeight n ψ
        (fun a => ∃ j : Fin (3 * n), j.val + 1 = centre n ∧ a.val j = true) /
        squaredWeight n ψ (fun _ => True)
    let limitDensity (r : ℝ) : ℝ :=
      if r ≤ 1 then
        (2 * r ^ 2) / (1 + 2 * r ^ 2 + Real.sqrt (1 + 8 * r ^ 2))
      else
        (4 * r ^ 2 - 1 + 4 * r * Real.sqrt (r ^ 2 - 1)) / (1 + 8 * r ^ 2)
    ∀ y : ℝ,
      (∀ m : ℕ, ∃ ψ : State (3 * (m + 1)), isGroundState (m + 1) y ψ) ∧
      (∀ ψ : (m : ℕ) → State (3 * (m + 1)),
        (∀ m : ℕ, isGroundState (m + 1) y (ψ m)) →
        Filter.Tendsto (fun m : ℕ => density (m + 1) (ψ m)) Filter.atTop
          (nhds (limitDensity |y|)))
