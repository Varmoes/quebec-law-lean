import QuebecLaw.DisclosureReprisals.InvestigationsAndEnforcement

namespace QuebecLaw.DisclosureReprisals.InvestigationsAndEnforcement

example : publicProtectorMayInvestigateOrRecommend .refused True False False :=
  ⟨Or.inl rfl, trivial, fun recourse => recourse.elim id id⟩
example : ¬ publicProtectorMayInvestigateOrRecommend .endedWithoutSettlement True False True :=
  fun investigation => investigation.2.2 (Or.inr trivial)
example : ¬ permittedRecommendationRecipient .municipal .tiedLocalMunicipality
    ⟨True, True, True, True⟩ := fun recipient => recipient.2.1 trivial
example : highestAdministrativeAuthority .section2Paragraph5SchoolBoard =
    .councilOfCommissioners := rfl
example : fineForOffence true (reprisalFine .other) = ⟨30000, 500000⟩ := rfl
example : fineForOffence true (obstructionFine .naturalPerson) = ⟨10000, 60000⟩ := rfl
example : ¬ penalProceedingWithinPrescription True False := fun timing => timing.2
example : ethicsCommissionerAdaptsSection 22 := by unfold ethicsCommissionerAdaptsSection; decide
example : ¬ ethicsCommissionerAdaptsSection 21 := by unfold ethicsCommissionerAdaptsSection; decide

end QuebecLaw.DisclosureReprisals.InvestigationsAndEnforcement
