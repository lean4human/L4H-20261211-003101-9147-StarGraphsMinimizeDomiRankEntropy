import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (hn : 2 ≤ n),
      let center : Fin n := ⟨0, by omega⟩
      let star : SimpleGraph (Fin n) :=
        { Adj := fun i j => (i = center ∧ j ≠ center) ∨ (j = center ∧ i ≠ center)
          symm := by
            constructor
            aesop
          loopless := ⟨by
            intro i h
            exact h.elim (fun h => h.2 h.1) (fun h => h.2 h.1)⟩ }
      let cutoff (H : SimpleGraph (Fin n)) : ℝ :=
        -1 / Finset.univ.inf' ⟨center, Finset.mem_univ center⟩
          (H.isHermitian_adjMatrix ℝ).eigenvalues
      let entropy (H : SimpleGraph (Fin n)) (s : ℝ) : ℝ :=
        let A := H.adjMatrix ℝ
        let degrees : Fin n → ℝ := Matrix.mulVec A (fun _ => 1)
        let gamma : Fin n → ℝ := s • Matrix.mulVec ((1 + s • A)⁻¹) degrees
        let clipped (i : Fin n) : ℝ := max (gamma i) 0
        let p (i : Fin n) : ℝ := clipped i / Finset.sum Finset.univ clipped
        (Finset.sum Finset.univ (fun i => Real.negMulLog (p i))) / Real.log 2
      ∀ (G : SimpleGraph (Fin n)), G.Connected →
        ∀ x : ℝ, 0 < x → x < 1 →
          entropy star (x * cutoff star) ≤ entropy G (x * cutoff G)
