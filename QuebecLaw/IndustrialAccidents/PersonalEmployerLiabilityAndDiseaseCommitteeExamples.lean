import QuebecLaw.IndustrialAccidents.PersonalEmployerLiabilityAndDiseaseCommittee

namespace QuebecLaw.IndustrialAccidents

example : personalLiabilityIndemnityDecisionFiledForEnforcement true true false = false := rfl
example : PersonalEmployerBenefitsNotice.meetsSection341 ⟨true, true, true, false⟩ true true =
    false := rfl
example : commissionMayAdvanceBenefitsForPersonallyLiableEmployer true true = true := rfl
example : personalLiabilityAnnualAdministrationAssessment 40 50 = 50 := by decide
example : commissionMustPayBenefitsOnPersonalEmployerDefault true true false = false := rfl
example : personalLiabilityAdditionalAnnualAssessmentWithinLimit 25 100 = true := by decide
example : personalLiabilityAdditionalAnnualAssessmentWithinLimit 26 100 = false := by decide
example : PersonalLiabilityAssessmentRule.appliesUnderSection345 .section321Through321_3 =
    false := rfl
example : personallyLiableEmployerMaySeekCivilRecovery true true false = false := rfl
example : personallyLiableEmployerMayExerciseCommissionSubrogationRecourse true true = true := rfl
example : commissionMayChargePreChangeLiabilitiesToFund true true false = false := rfl
example : employerRetainingPreChangeLiabilitiesHasRequiredSecurity false true = true := rfl
example : scientificCommitteeOnOccupationalDiseasesEstablished = true := rfl
example : OccupationalDiseaseCommitteeMandate.withinStatutoryScope
    .analyzeCausalLinksWithOccupationalContaminantsAndRisks = true := rfl
example : occupationalDiseaseCommitteePublicationDeadline true false true =
    .beforeDraftRegulationPublication := rfl
example : OccupationalDiseaseCommitteeComposition.meetsSection348_4
    ⟨5, true, true, true, true, true, false⟩ = false := by decide
example : occupationalDiseaseCommitteeTermWithinLimit 6 = false := by decide
example : occupationalDiseaseCommitteeMemberHoldsOver true false = true := rfl
example : committeeVacancyMustBeFilledByOriginalMethod true = true := rfl
example : occupationalDiseaseCommitteeAnnualReportComplies true false true = false := rfl
example : occupationalDiseaseCommitteeFundingAgreementComplies true true false true = false := rfl
example : occupationalDiseaseCommitteeMemberProtectedFromProceedings true true false = false :=
  rfl

end QuebecLaw.IndustrialAccidents
