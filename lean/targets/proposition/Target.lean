import Mathlib

def wishpool_target_prop : Prop := (
let Good : (ℕ → ℕ) → Prop := fun u =>
  let a : ℕ → ℕ := fun k =>
    Nat.nth (fun m : ℕ => ∀ i : ℕ, ¬ (u i ∣ m)) k
  let t : ℕ → ℕ := fun x =>
    sSup {j : ℕ | Finset.prod (Finset.range j) u ≤ x}
  let density : ℝ := tprod (fun i : ℕ => 1 - (1 : ℝ) / (u i : ℝ))
  (∀ i : ℕ, 2 ≤ u i) ∧ StrictMono u ∧
    (∀ i j : ℕ, i ≠ j → Nat.Coprime (u i) (u j)) ∧
    Summable (fun i : ℕ => (1 : ℝ) / (u i : ℝ)) ∧
    (∀ ε : ℝ, 0 < ε →
      Filter.Eventually (fun x : ℕ =>
        ∀ k : ℕ, a k < x →
          (a (k + 1) : ℝ) - (a k : ℝ) <
            (1 + ε) * (t x : ℝ) * density⁻¹) Filter.atTop)
∃ u : ℕ → ℕ, Good u ∧
  Asymptotics.IsLittleO Filter.atTop
    (fun n : ℕ => Real.log (u n : ℝ)) (fun n : ℕ => (n : ℝ))
)
