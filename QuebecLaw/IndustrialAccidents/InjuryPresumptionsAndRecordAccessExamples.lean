import QuebecLaw.IndustrialAccidents.InjuryPresumptionsAndRecordAccess

namespace QuebecLaw.IndustrialAccidents

example : section28EmploymentInjuryPresumed true false = false := rfl
example : section28_0_1WorkConnectionPresumed true .other = false := rfl
example : section28_0_1WorkConnectionPresumed true .workerWhoseServicesEmployerUses = true := rfl
example : section28_0_2EmploymentInjuryPresumed true false = false := rfl
example : section28_1NoiseRelatedClaimMayBeFiled true false = false := rfl
example : section29OccupationalDiseasePresumed true false = false := rfl
example : section30OccupationalDiseaseEstablished true true false true = true := rfl
example : section30OccupationalDiseaseEstablished true true true true = false := rfl
example : section31DeemedEmploymentInjury true .receiptOrLackOfCareForEmploymentInjury
    .automobileInsurance = false := rfl
example : section31_1BenefitDates .chapterV_1 true 10 ⟨3, some 5⟩ = ⟨10, some 10⟩ := rfl
example : section31_1BenefitDates .chapterV true 10 ⟨3, some 12⟩ = ⟨10, some 12⟩ := rfl
example : section31_1BenefitDates .other true 10 ⟨3, none⟩ = ⟨3, none⟩ := rfl
example : section32EmployerActionProhibited .refuseReinstatementContraryToCommissionDecision true =
    true := rfl
example : section32RemedyAvailable true (.grievanceUnderApplicableCollectiveAgreement false) =
    false := rfl
example : section33EmployerContributionProhibited true true = true := rfl
example : section33CommissionMayOrderRepayment false = false := rfl
example : section33RepaymentOrderExecutoryAsFinalUnappealableJudgment true true = true := rfl
example : section33AssociationMemberContributionAvailable true true false = false := rfl
example : section34NewEmployerAssumesWorkerObligations (.judicialSale true) = true := rfl
example : section34NewEmployerAssumesAssessment (.judicialSale true) = false := rfl
example : section34AssessmentIncludesComputableAmount true false = true := rfl
example : section35OtherPartysObligationsContinue .employer = true := rfl
example : section36FreeFullRecordAccess true .deceasedWorkerAsApplicable = true := rfl
example : section37FreeAssessmentRecordAccess true false = false := rfl
example : section38FreeInjuryRecordAccess .personallyLiableForAllOrPartOfBenefits
    .expresslyAuthorizedPerson false = true := rfl
example : section38FreeInjuryRecordAccess .injuryDuringEmployment .expresslyAuthorizedPerson true =
    false := rfl
example : section38FreeInjuryRecordAccess .injuryDuringEmployment (.employerDesignatedHealthProfessional false) true =
    true := rfl
example : section38CommissionMustNotifyWorker true = true := rfl
example : section38_1UseOrCommunicationPermitted true false = false := rfl

end QuebecLaw.IndustrialAccidents
