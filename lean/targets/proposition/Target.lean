import Mathlib

abbrev NyldonForbiddenPrefix.Word := List (Fin 2)

/-- Nyldon membership uses only strictly shorter factors, as in Definition 4. -/
def NyldonForbiddenPrefix.Nyldon (w : NyldonForbiddenPrefix.Word) : Prop :=
  w ≠ [] ∧ ¬ ∃ fs : List NyldonForbiddenPrefix.Word, fs.flatten = w ∧ fs.Pairwise (· ≤ ·) ∧
    ∀ x ∈ fs, ∃ _ : x.length < w.length, NyldonForbiddenPrefix.Nyldon x
termination_by w.length

/-- A factorization into a lexicographically nondecreasing list of Nyldon words. -/
def NyldonForbiddenPrefix.Factorization
    (w : NyldonForbiddenPrefix.Word) (fs : List NyldonForbiddenPrefix.Word) : Prop :=
  fs.flatten = w ∧ fs.Pairwise (· ≤ ·) ∧ ∀ x ∈ fs, NyldonForbiddenPrefix.Nyldon x

def NyldonForbiddenPrefix.ForbiddenPrefix (p : NyldonForbiddenPrefix.Word) : Prop :=
  ∀ u : NyldonForbiddenPrefix.Word, ¬ NyldonForbiddenPrefix.Nyldon (p ++ u)

/-- Proposition 9 quantifies over all extensions and all factorizations with a first factor. -/
def NyldonForbiddenPrefix.FamilyF (p : NyldonForbiddenPrefix.Word) : Prop :=
  ∃ p₁ p₂ p₃ : NyldonForbiddenPrefix.Word,
    p = p₁ ++ p₂ ++ p₃ ∧ NyldonForbiddenPrefix.Nyldon p₁ ∧ p₁ ≤ p₂ ∧
    ∀ (u n : NyldonForbiddenPrefix.Word) (ns : List NyldonForbiddenPrefix.Word),
      NyldonForbiddenPrefix.Factorization (p₂ ++ p₃ ++ u) (n :: ns) →
        p₂.length ≤ n.length

/-- The existence question in Open Problem 11, over the ordered binary alphabet. -/
def wishpool_target_prop : Prop :=
  ∃ p : NyldonForbiddenPrefix.Word,
    NyldonForbiddenPrefix.ForbiddenPrefix p ∧ ¬ NyldonForbiddenPrefix.FamilyF p
