import QuebecLaw.IndustrialAccidents.ComplaintOrdersAndInjuryClaims

namespace QuebecLaw.IndustrialAccidents

example : commissionMayOrderInterimComplaintReinstatement true (.suitable false) = false := rfl
example : commissionMayOrderFinalWorkerComplaintRemedy true .ceaseDiscriminationOrReprisals =
    true := rfl
example : workerComplaintCompensationAfterDeductions 200 30 20 = 150 := rfl
example : commissionMayOrderInterestOnLostWagesAndBenefits true = true := rfl
example : commissionComplaintDecisionWithinThirtyDays 31 = false := by decide
example : employerOrderComplianceWithinEightDays 8 = true := by decide
example : workerMayFileCommissionComplaintDecision .interimSection256 true true 16 =
    false := by decide
example : employmentInjuryNoticeMeetsSection265 true true false false true = true := rfl
example : employmentInjuryNoticeHasSufficientContent true false = false := rfl
example : injuryMedicalCertificateRecipient true false = some .commission := rfl
example : EmployerInitialIndemnityClaimForm.meetsSection268
    ⟨true, true, true, true, true, true, true, true, false⟩ = false := rfl
example : employerClaimTransmissionMeetsSection269 .fourteenFullDaysExpireWithoutReturn
    true true 2 = true := by decide
example : beneficiaryClaimBarredBySection91_1Prescription true = true := rfl
example : occupationalClaimOrdinaryDeadline .longerIncapacityOrPermanentImpairment true =
    (.injury, .years, 2) := rfl
example : occupationalClaimOrdinaryDeadline .noIncapacityAfterAppearanceDayOrNoSection60Employer
    false = (.injury, .months, 6) := rfl
example : occupationalClaimOrdinaryDeadline .occupationalDiseaseDeathKnownToBeneficiary true =
    (.beneficiaryKnowsOccupationalDiseaseDeath, .months, 6) := rfl
example : reservedHarassmentDecisionChangesOccupationalClaimDeadlineOrigin true true =
    false := rfl

end QuebecLaw.IndustrialAccidents
