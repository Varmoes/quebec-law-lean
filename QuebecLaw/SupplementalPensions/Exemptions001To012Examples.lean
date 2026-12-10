import QuebecLaw.SupplementalPensions.Exemptions001To012

namespace QuebecLaw.SupplementalPensions.Exemptions001To012

example : smallPlanMayUseAlternateAdministrator True True 50 False True True :=
  ⟨trivial, trivial, by decide, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ smallPlanMayUseAlternateAdministrator True True 51 True True True :=
  fun h => (by decide : ¬ 51 ≤ 50) h.2.2.1

example : chapterElevenCommitteeDue True True 51 180 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ eligibleAdministrator True True False .other :=
  fun h => h.2.1 rfl

end QuebecLaw.SupplementalPensions.Exemptions001To012
