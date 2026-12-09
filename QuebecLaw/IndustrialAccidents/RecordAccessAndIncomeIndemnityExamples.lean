import QuebecLaw.IndustrialAccidents.RecordAccessAndIncomeIndemnity

namespace QuebecLaw.IndustrialAccidents

example : ¬ section39_employerOrAuthorizedRecipientUseAllowed False := id

example : ¬ section40_computerizedRecordTranscriptDuty True False := fun duty => duty trivial

example : ¬ section41_timelyInformationDuty True False := fun duty => duty trivial

example : ¬ section42_regieInformationDuty .identificationOfWorkerWithEmploymentInjury True True False :=
  fun duty => duty ⟨trivial, trivial⟩

example : ¬ section42_1_primaryAgreementRequirements ⟨True, True, False, True, True⟩ :=
  fun agreement => agreement.2.2.1

example : section42_1_1_commissionCostComponents 10 5 3 2 = 20 := rfl

example : section43_provisionAppliesDespiteAccessAct .thirdParagraph280 := trivial

example : section44_incomeIndemnityEntitlement True False False True :=
  ⟨trivial, Or.inr ⟨id, trivial⟩⟩

example : section45_indemnityEqualsNinetyPercent 100 90 := rfl

example : ¬ section46_inabilityPresumed True True := fun presumption => presumption.2 trivial

example : section47_consolidatedInjuryRehabilitationIndemnity True False True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ section48_indemnityAfterLateRecovery True False False False :=
  fun indemnity => indemnity.2.2.2

example : section49_reducedIndemnity 90 40 = 50 := rfl

example : section50_grossIncomeForSuitableEmployment 12000 11000 10000 = 10000 := rfl

example : section50_firstBracketUpperIncome 12300 = 12000 := rfl

example : ¬ section51_recoversIndemnityAndOtherBenefits True True False False :=
  fun recovery => recovery.2.2.elim id id

end QuebecLaw.IndustrialAccidents
