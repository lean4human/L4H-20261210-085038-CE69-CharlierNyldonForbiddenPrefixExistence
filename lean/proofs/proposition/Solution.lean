-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Forbidden.NyldonPrefix

/-- The target's Nyldon predicate agrees with the upstream one, by recursion on length. -/
private theorem NyldonBridge.nyldon_iff (w : NyldonForbiddenPrefix.Word) :
    NyldonForbiddenPrefix.Nyldon w ↔ D5.S1.Words.Forbidden.NyldonPrefix.Nyldon w := by
  rw [NyldonForbiddenPrefix.Nyldon, D5.S1.Words.Forbidden.NyldonPrefix.Nyldon]
  refine and_congr_right fun _ => not_congr (exists_congr fun fs => and_congr_right fun _ =>
    and_congr_right fun _ => forall₂_congr fun x _ => ?_)
  exact ⟨fun ⟨h, hx⟩ => ⟨h, (NyldonBridge.nyldon_iff x).mp hx⟩,
    fun ⟨h, hx⟩ => ⟨h, (NyldonBridge.nyldon_iff x).mpr hx⟩⟩
termination_by w.length

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨p, _, hForbidden, hOutside⟩ := D5.S1.Words.Forbidden.NyldonPrefix.result
  refine ⟨p, fun u hu => hForbidden u ((NyldonBridge.nyldon_iff _).mp hu), fun hF => hOutside ?_⟩
  obtain ⟨p₁, p₂, p₃, hp, h₁, h₁₂, hcut⟩ := hF
  refine ⟨p₁, p₂, p₃, hp, (NyldonBridge.nyldon_iff _).mp h₁, h₁₂, fun u n ns hfac => ?_⟩
  obtain ⟨hflat, hpair, hall⟩ := hfac
  exact hcut u n ns ⟨hflat, hpair, fun x hx => (NyldonBridge.nyldon_iff x).mpr (hall x hx)⟩
