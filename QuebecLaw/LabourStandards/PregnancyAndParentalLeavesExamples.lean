import QuebecLaw.LabourStandards.PregnancyAndParentalLeaves

namespace QuebecLaw.LabourStandards

example : section81_4DurationPermitted 19 true false false = true := by decide
example : section81_4DurationPermitted 19 false false false = false := by decide
example : section81_4_1PostDeliveryLeaveMinimum true = some 2 := rfl
example : section81_5OrdinaryLeaveWithinWindow 40 41 24 61 = true := by decide
example : section81_5OrdinaryLeaveWithinWindow 40 41 23 61 = false := by decide
example : section81_5_1DeemedOrdinaryLeave true 40 36 = true := by decide
example : section81_5_2EarlyTerminationDurationValid false 4 = false := by decide
example : section81_5_3EventNoticeComplete true true true false = false := rfl
example : section81_6NoticeRequirements (.certificateAttestsPregnancyAndExpectedDeliveryDate true)
    true 1 = true := by decide
example : section81_6NoticeRequirements .signedReportFromAuthorizedPregnancyCareProfessional
    true 1 = false := by decide
example : section81_8FitToWorkCertificateMayBeRequired true true 40 34 = true := by decide
example : section81_9EmployerMayRequireFitnessCertificate false = false := rfl
example : section81_10ParentalLeaveAvailable .adoption 66 = false := by decide
example : section81_11EarliestStartWeek (.surrogacy 40 (some 37)) = 37 := by decide
example : section81_11OrdinaryLatestEndWeek (.adoption 40 (some 37)) = 125 := rfl
example : section81_11EndPermitted false true false = false := rfl
example : section81_12ParentalNoticeComplies true 1 (some .newlyAdoptedChildNeedsEmployeeForHealth)
    = true := by decide
example : section81_13EarlyReturnNoticeComplies .section81_6 true 2 = false := by decide
example : section81_14ResignationPresumed true true = true := rfl
example : section81_14_1DivisionIntoWeeksRequired .section81_4 true false false false true =
    false := by decide
example : section81_14_1DivisionIntoWeeksRequired .section81_10 true false false false true =
    true := by decide
example : section81_14_2MedicalExtensionAvailable .section81_4 true false true = true := by decide
example : section81_14_2MedicalExtensionAvailable .section81_10 true false true = false := by decide
example : section81_15InsuranceAndPensionParticipationProtected true false = false := rfl
example : section81_15_1DutyOnReturn .section81_10 false =
    .recognizeRightsAndPrivilegesOnEliminationOfPosition := rfl

end QuebecLaw.LabourStandards
