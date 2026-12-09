import QuebecLaw.LabourStandards.ProhibitedPracticesAndHarassmentComplaints

namespace QuebecLaw.LabourStandards

example : employerMeasureProhibitedUnderSection122 .reprisals
    (.refusalOfExtraHoursForQualifyingCare false) true true = false := rfl
example : employerMeasureProhibitedUnderSection122 .dismissal .pregnancy true true = true := rfl
example : employerMustTransferPregnantEmployee true true = true := rfl
example : retirementThresholdMeasureProhibited .retirement true true = true := rfl
example : prohibitedPracticeComplaintTimelyFiled .section122 .tribunal 45 = true := by decide
example : prohibitedPracticeComplaintTimelyFiled .section122 .commission 46 = false := by decide
example : prohibitedPracticeComplaintTimelyFiled .retirementDismissalSuspensionOrRetirementUnderSection122_1
    .commission 90 = true := by decide
example : prohibitedPracticePresumptionWithinGuaranteedPostLeavePeriod .section81_2 true true 20 =
    true := by decide
example : commissionMayAppointComplaintMediator true false = false := rfl
example : mediatorMayBeCompelledToDiscloseForPenalDefence false true = false := rfl
example : commissionMustReferUnsettledProhibitedPracticeComplaintWithoutDelay true true =
    true := rfl
example : reinstatementBarUnderSection123_4 true false = false := rfl
example : commissionMayRepresentEmployeeInProhibitedPracticeProceeding true false = false := rfl
example : psychologicalHarassmentComplaintMayBeFiled true
    (.nonprofitDefendingEmployeeRights false) = false := rfl
example : psychologicalHarassmentComplaintWithinLimitation false = false := rfl
example : commissionMustPromptlyInquireIntoPsychologicalHarassmentComplaint true = true := rfl
example : employeeOrOrganizationMayRequestHarassmentComplaintReferral true true true 31 =
    false := by decide
example : commissionMayAskMinisterToAppointHarassmentMediator true false = false := rfl
example : employeeDeemedAtWorkDuringHarassmentMediation true false = false := rfl
example : commissionMustReferHarassmentComplaintWithoutDelay true true false = false := rfl
example : commissionMayRepresentEmployeeInTribunalHarassmentProceeding true = true := rfl
example : HarassmentTribunalRulesSource.appliesWithAdaptation .labourCodeSection100_12 =
    true := rfl

end QuebecLaw.LabourStandards
