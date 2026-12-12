import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (K : Type*) [Field K] [CharZero K], ∀ (n d : ℕ), 1 ≤ d →
    (4 ≤ n ∨ (n = 3 ∧ d = 3)) →
    let Variables := Fin (2 * n + 1)
    let Generators := Fin (2 * n + 2)
    let R := MvPolynomial Variables K
    let linearForm (coefficients : Variables → K) : R :=
      Finset.sum Finset.univ
        (fun i : Variables => (MvPolynomial.C (coefficients i) : R) * MvPolynomial.X (R := K) i)
    ∃ openCondition : MvPolynomial (Generators × Variables) K,
      openCondition ≠ 0 ∧
        ∀ coefficients : Generators → Variables → K,
          MvPolynomial.eval (fun index : Generators × Variables =>
            coefficients index.1 index.2) openCondition ≠ 0 →
          let I : Ideal R :=
            Ideal.span (Set.range (fun i : Generators => (linearForm (coefficients i)) ^ d))
          let gradedPiece (degree : ℕ) : Set (R ⧸ I) :=
            {a | ∃ p : R,
              (∀ exponent ∈ MvPolynomial.support p,
                Finset.sum Finset.univ (fun i : Variables => exponent i) = degree) ∧
              Ideal.Quotient.mk I p = a}
          let failsWeakLefschetz : Prop :=
            ∃ degree : ℕ, ∀ lefschetz ∈ gradedPiece 1,
              let multiply (a : R ⧸ I) := lefschetz * a
              ¬ (Set.InjOn multiply (gradedPiece degree) ∨
                Set.SurjOn multiply (gradedPiece degree) (gradedPiece (degree + 1)))
          IsArtinianRing (R ⧸ I) ∧
            (4 ≤ n → (failsWeakLefschetz ↔ 1 < d)) ∧
            (n = 3 → d = 3 → failsWeakLefschetz)
