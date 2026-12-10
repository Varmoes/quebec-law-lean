import QuebecLaw.PublicAdministration.Provisions093To138

namespace QuebecLaw.PublicAdministration.Provisions093To138

example : ¬ treasuryExpenditureReductionMethodRequired True False False True False :=
  by
  rintro ⟨_, _, h | h⟩
  · exact h True.intro
  · exact h

example : treasuryInformationRequired True True False True True :=
  ⟨True.intro, True.intro, Or.inr ⟨True.intro, True.intro⟩⟩

example : ¬ treasurySecretaryHasChairAuthority True True :=
  fun facts => facts.2 True.intro

example : ¬ treasurySecretarySubdelegationPermitted True True False :=
  fun facts => facts.2.2

example : treasuryChairSignatureRequirementMet False True True :=
  Or.inr ⟨True.intro, True.intro⟩

example : ¬ treasuryChairSignatureRequirementMet False True False := by
  rintro (h | ⟨_, h⟩) <;> exact h

example : treasuryActAuditPermitted True True False True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

end QuebecLaw.PublicAdministration.Provisions093To138
