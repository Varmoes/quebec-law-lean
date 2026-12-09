import QuebecLaw.ConstructionLabour.GrievanceDecisionsAndEnforcement

namespace QuebecLaw.ConstructionLabour

example : grievanceInquiryEvidenceExclusive true = false := rfl
example : grievanceDisciplinaryVariationAvailable true false = true := rfl
example : settledGrievanceIssueMustBeRecordedAndExcluded true = true := rfl
example : grievanceDecisionFormComplies true false = false := rfl
example : grievanceDecisionDeadline none (some 12) = 72 := by decide
example : grievanceDecisionDeadline (some 45) (some 12) = 45 := rfl
example : lateGrievanceDecisionOrderAvailable 72 72 true = false := by decide
example : grievanceDecisionDispatchOrderAvailable true true false = true := rfl
example : grievanceDecisionEffective false = false := rfl
example : secretaryMayCertifyArbitrationDecision true = true := rfl
example : grievanceHomologationAvailable true true false false true true = true := rfl
example : homologatedGrievanceExecutory true 14 = false := by decide
example : commissionExclusiveWorkforceNormComplaintReceiver true true = false := rfl
example : constructionCommissionDecisionContestAvailable .denyRegionalHiringAuthorization
    false false = false := rfl
example : contractorDisregardApplicationTimely true 30 31 = false := by decide
example : contractorDisregardOrderAvailable true false true = true := rfl
example : regulatoryDecisionContestAvailable true true false = false := rfl
example : commissionMayStartEmployeeClaim true true 14 = false := by decide
example : commissionMayContinueEmployeeClaim true true 15 = true := by decide
example : commissionRemittanceAdditionPercent 7 = 7 := by decide
example : commissionRemittanceAdditionPercent 8 = 11 := by decide
example : commissionRemittanceAdditionPercent 15 = 20 := by decide
example : commissionSection81_0_1RequestAvailable true false true true = true := rfl
example : certifiedCommissionCopyHasOriginalProbativeForce false true true = true := rfl
example : allocateSection81c1OrC2Recovery .unionDues = .representativeAssociations := rfl
example : section82RegulationFormComplies true false = false := rfl
example : employerLiableForCompulsoryPayrollLevyOrAssessment true = true := rfl
example : section82_2InterestApplies false true = true := rfl
example : section82_2InterestCapitalized = false := rfl
example : section83InspectionOffence .denyOrDelayRecordAccess false true = false := rfl
example : constructionInspectionFineRange false = (3000, 60000) := rfl
example : section83_1ContinuingOffence false true true true = true := rfl
example : section83_2ContinuingOffence false true = false := rfl

end QuebecLaw.ConstructionLabour
