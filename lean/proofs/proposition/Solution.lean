-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Forbidden.NyldonPrefix

open D5.S1.Words.Forbidden.NyldonPrefix in
theorem wishpool_solution : wishpool_target_prop := by
  change ∃ p : Word, ForbiddenPrefix p ∧ ¬ FamilyF p
  obtain ⟨p, _, hForbidden, hOutside⟩ := D5.S1.Words.Forbidden.NyldonPrefix.result
  exact ⟨p, hForbidden, hOutside⟩
