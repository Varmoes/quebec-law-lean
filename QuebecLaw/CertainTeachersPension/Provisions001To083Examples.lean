import QuebecLaw.CertainTeachersPension.Provisions001To083

namespace QuebecLaw.CertainTeachersPension.Provisions001To083

private def verified : Context := ⟨fun _ => True⟩

example : firstParagraphAgeServiceAlternatives verified False 55 32 := by
  exact ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by decide, by decide⟩))))⟩

example : ¬ laterRedemptionCohort verified True 19911231 := by
  intro h
  exact (by decide : ¬ 19911231 < 19911231) h.2.2

example : ordinaryRefundDay verified True 100 311 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ ordinaryRefundDay verified True 100 310 := by
  intro h
  exact (by decide : 310 ≠ 100 + 211) h.2.2

example : retainedTeachingBenefitAmount verified True (3 / 2) 336 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ combinedAgeAndService ⟨fun _ => False⟩ True 55 25 := by
  intro h
  exact h.1

end QuebecLaw.CertainTeachersPension.Provisions001To083
