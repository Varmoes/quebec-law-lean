import QuebecLaw.OccupationalHealthAndSafety.InspectorEnforcementAndReview

namespace QuebecLaw.OccupationalHealthAndSafety

example : occupationalSafetyInspectorAppointmentMeetsSection177 true false = false := rfl
example : commissionOfficerSections160And161ApplyToInspector true = true := rfl
example : occupationalSafetyInspectorMayEnterAndInspect true true true false false false =
    true := rfl
example : occupationalSafetyInspectorMayEnterAndInspect true true true true false false =
    false := rfl
example : courtMayAuthorizeTeleworkDwellingInspection true false true = false := rfl
example : inspectorSampleHandlingMeetsSection180 true false false = true := rfl
example : inspectorMayPlaceMeasuringDeviceOnWorker false = false := rfl
example : inspectorArrivalNoticeMeetsSection181 true true false = false := rfl
example : inspectorMayIssueComplianceOrder true = true := rfl
example : employerMustPostRemedialOrderWhenNoCommittee true false = true := rfl
example : remedialOrderAddresseeMeetsSection184 true false = false := rfl
example : occupationalInspectionObstructionProhibited .refuseNameAndAddress = true := rfl
example : safetyClosureOrderDocumentationComplies true false true = false := rfl
example : workersDeemedAtWorkForWagesAndBenefitsDuringSafetyClosure true = true := rfl
example : entryToClosedWorkplaceFitsSection188Exception false true true true = true := rfl
example : closedWorkplaceMayReopenOrSuspendedWorkResume false = false := rfl
example : inspectorMayOrderOccupationalProductControl .sealOrConfiscateCoveredObject false =
    false := rfl
example : occupationalSafetyInspectorOrderOrDecisionEffectiveDespiteReview = true := rfl
example : personMaySeekCommissionReviewOfInspectorOrderOrDecision true true 10 = true := by decide
example : personMaySeekCommissionReviewOfInspectorOrderOrDecision true true 11 = false := by decide
example : OccupationalInspectorReviewMatter.mustBeReviewedWithPriority
    .completeOrPartialWorkplaceClosure = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
