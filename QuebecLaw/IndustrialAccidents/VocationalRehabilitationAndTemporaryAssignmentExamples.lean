import QuebecLaw.IndustrialAccidents.VocationalRehabilitationAndTemporaryAssignment

namespace QuebecLaw.IndustrialAccidents

example : section171VocationalEvaluationAvailable true false = false := rfl
example : section172TrainingLocationComplies .industrialEstablishment false false = true := rfl
example : section173JobSearchSupportRequired true (.ableToResumeAfterReturnPeriod true false) =
    false := rfl
example : section174JobSearchSupportRequirements true true true false = false := rfl
example : section175HiringSubsidyAvailable .adaptationToNewEmployment true true true true false =
    false := rfl
example : section176AdaptationReimbursementAvailable .installationOfRequiredMaterialsOrEquipment
    true true false = false := rfl

example : section177MoveEligible 50001 50000 49999 = true := by decide
example : section177MoveEligible 50001 50000 50000 = false := by decide
example : section177ReimbursementWithinCeiling 300001 = false := by decide
example : section178EnterpriseSubsidyAvailable true true true true 100 99 = false := by decide
example : section179TemporaryAssignmentAvailable true ⟨true, true, true, false⟩ = false := rfl
example : section179FormRequirements true true true false = true := rfl
example : section179WorkerNeedNotPerformPendingFinalConfirmation true false = true := rfl

example : section180EmployerReimbursementRequestTimely 91 false = false := by decide
example : section180EmployerReimbursement 90 80 = 80 := by decide
example : section180WorkerSupplement 90 70 = 20 := by decide
example : section180CommissionPaymentKind true = .rehabilitationBenefit := rfl
example : section180_1MedicalEvaluationOrContestationExcluded true true = false := rfl
example : section181CommissionBearsRehabilitationCost true true false = false := rfl
example : section182ServiceDeliveryRecognized .commissionProvidesServices true = true := rfl
example : section182_1CooperationAgreementRequirements true true true false = false := rfl
example : section183SanctionMayBeApplied .suspendInWholeOrPart true true 4 = false := by decide
example : section183SanctionMayBeApplied .terminateInWholeOrPart true true 5 = true := by decide

end QuebecLaw.IndustrialAccidents
