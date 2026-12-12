import Mathlib

/-- Definition 2.1 and the first construction task in Section 5. -/
def EvenCPECC.Admissible (n t w : ℕ) : Prop :=
  0 < t ∧ Even t ∧ t + 3 < w ∧ t + w ≤ n

/-- The binary support model at correction radius `w - 2`. -/
def EvenCPECC.IsCode (n t w M : ℕ)
    (classes : Fin M → Finset (Finset (Fin n))) : Prop :=
  0 < M ∧
  (∀ i A, A ∈ classes i → A.card = w) ∧
  (∀ i (T : Finset (Fin n)), T.card = t →
    ∃ A ∈ classes i, Disjoint T A) ∧
  (∀ i j, i ≠ j → ∀ A ∈ classes i, ∀ B ∈ classes j,
    (A ∩ B).card ≤ 1)

/-- Verify feasibility and optimality for a supplied construction on the full source domain. -/
def EvenCPECC.Verifies
    (size : ℕ → ℕ → ℕ → ℕ)
    (classes : (n t w : ℕ) → Fin (size n t w) → Finset (Finset (Fin n))) : Prop :=
  ∀ n t w : ℕ, EvenCPECC.Admissible n t w →
    EvenCPECC.IsCode n t w (size n t w) (classes n t w) ∧
    (∀ (m : ℕ) (other : Fin m → Finset (Finset (Fin n))),
      EvenCPECC.IsCode n t w m other → m ≤ size n t w)

/-- Candidate for the proposition workflow. Actual delivery of a construction is a manuscript requirement. -/
def wishpool_target_prop : Prop :=
  ∃ (size : ℕ → ℕ → ℕ → ℕ)
    (classes : (n t w : ℕ) → Fin (size n t w) → Finset (Finset (Fin n))),
    EvenCPECC.Verifies size classes
