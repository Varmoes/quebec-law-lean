import QuebecLaw.PrivateEducation.Provisions184To243

namespace QuebecLaw.PrivateEducation.Provisions184To243

example : ¬ ordinarySubsidyWithholdingAvailable True False True True True :=
  fun h => h.2.2.1

example : prohibitedReprisalFine 500000 false true True True :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : ¬ prohibitedReprisalFine 500001 false true True True :=
  fun h => (by decide : ¬ 500001 ≤ 500000) h.2.2.2

example : specialTransferDutyBasis 300000 330000 330000 True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, rfl⟩

example : transitionalPermitExpiryMatches [19941001, 19940420, 19940810] 19940420 True True :=
  ⟨True.intro, True.intro, rfl⟩

example : transitionalPermitExpiryMatches [] 19940630 True True :=
  ⟨True.intro, True.intro, rfl⟩

example : collegeSubsidyBasePerTerm1993 12000 6000 True True :=
  ⟨True.intro, True.intro, rfl⟩

example : ¬ predecessorPrivateEducationActReplaced True False True :=
  fun h => h.2.2

example : integratedAmendmentTimingApplies 1987 False False True True True :=
  ⟨True.intro, Or.inr ⟨True.intro, True.intro⟩⟩

end QuebecLaw.PrivateEducation.Provisions184To243
