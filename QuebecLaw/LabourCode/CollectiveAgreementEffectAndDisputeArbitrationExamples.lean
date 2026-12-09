import QuebecLaw.LabourCode.CollectiveAgreementEffectAndDisputeArbitration

namespace QuebecLaw.LabourCode

example : collectiveAgreementPresumedOneYearTerm false = true := rfl
example : collectiveAgreementBindsEmployee false = false := rfl
example : certifiedPartiesMayConcludeAnotherAgreementForSameGroup true = false := rfl
example : EmployerAssociationAgreementKind.bindsEmployer (.schoolServicesOrBoards false) =
    false := rfl
example : certifiedAssociationMayExerciseEmployeesAgreementRecourse true true true = true := rfl
example : combinedEmployeeClaimTotal [100, 200, 300] = 600 := rfl
example : grievanceProcedureInterruptsCollectiveAgreementPrescription true = true := rfl
example : CollectiveAgreementFiling.meetsSection72 ⟨true, false, true, true⟩ = false := rfl
example : collectiveAgreementRetroactiveEffectiveDate true (some 12) 20 = some 12 := rfl
example : anotherAssociationAcquiresCertificationAfterFilingDefault true true false = false := rfl
example : CollectiveAgreementAffiliationWindow.permitsSteps (.agreementOverThreeYears true) =
    true := rfl
example : disputeMustBeSubmittedToArbitrator true = true := rfl
example : ministerMustNotifyPartiesOfDisputeReferral true = true := rfl
example : labourDisputeArbitratorEligible false true = false := rfl
example : arbitratorConsultationWithinSection77Limit 11 = false := by decide
example : labourDisputeArbitratorAppointmentRoute false = .exOfficioFromMinisterialList := rfl
example : labourAssessorDesignationTimely 15 = true := by decide
example : labourArbitratorMayProceedWithoutPartysAssessor false true = true := rfl
example : labourDisputeArbitratorMayConsiderComparator .similarCircumstances = true := rfl
example : labourDisputeArbitratorReplacedByOriginalProcedure true = true := rfl
example : labourDisputeInquiryMeetsSection81 false true = false := rfl

end QuebecLaw.LabourCode
