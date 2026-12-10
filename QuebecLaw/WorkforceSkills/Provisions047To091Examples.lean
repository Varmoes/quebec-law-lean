import QuebecLaw.WorkforceSkills.Provisions047To091

namespace QuebecLaw.WorkforceSkills.Provisions047To091

example : ¬ subsidyProgramCoreComplies True True True True True False :=
  fun h => h.1

example : ¬ subsidyProgramCoreComplies True True True True False True :=
  fun h => h.2.2.2.2.2

example : fiscalYearCommitmentWithinLimit 60 40 100 True True :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ fiscalYearCommitmentWithinLimit 61 40 100 True True :=
  fun h => (by decide : ¬ 61 + 40 ≤ 100) h.2.2

example : assemblyTablingTimely False False True True :=
  ⟨True.intro, Or.inr ⟨False.elim, True.intro⟩⟩

example : ¬ sectorWorkforceCommitteeRecognitionAvailable True True True True True True :=
  fun h => h.2.2.2.2.2 True.intro

example : constructionContributionIncludedFor1996 1995 True True True :=
  ⟨True.intro, True.intro, True.intro, Or.inl rfl⟩

example : constructionContributionIncludedFor1997 1997 True False True True :=
  ⟨True.intro, True.intro, rfl, Or.inr True.intro⟩

end QuebecLaw.WorkforceSkills.Provisions047To091
