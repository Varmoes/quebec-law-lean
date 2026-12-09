import QuebecLaw.AdministrativeLabourTribunal.ConciliationAndHearings

namespace QuebecLaw.AdministrativeLabourTribunal

example : mayJoinTribunalMatters true false true = true := by decide
example : tribunalConciliatorReferralAuthorized false true = false := by decide
example : conciliationEvidenceBarApplies true false = true := by decide
example : conciliationAgreementDisposition true false false true =
    .pending := by decide
example : conciliationAgreementDisposition false false false true =
    .terminatedByExpiryOfApprovalPeriod := by decide
example : conciliationAgreementDisposition true true false false =
    .terminatedByRatificationAsTribunalDecision := by decide
example : conciliationDocumentAccessBarApplies true true false = true := by decide
example : recordedPrehearingPointGovernsProceeding true true = false := by decide
example : ordinaryTribunalMemberHearingRuleApplies true = false := by decide
example : partyRecusationApplicationRequirementsMet true false true true = false := by decide
example : tribunalMayProceedOnRecord true false = false := by decide
example : tribunalFactPresumedIrrelevant true (.allegedVictimSexualBehaviour false true) =
    true := by decide
example : tribunalFactPresumedIrrelevant true (.allegedVictimSexualBehaviour true true) =
    false := by decide
example : tribunalFactPresumedIrrelevant true (.delayedReporting true) = false := by decide
example : courtClerkMustProvideTribunalPremisesFree true true = false := by decide
example : tribunalMayProceedAfterAbsenceOrChoiceNotToBeHeard true true true false =
    false := by decide
example : tribunalMayProceedAfterAbsenceOrChoiceNotToBeHeard true true false false =
    true := by decide

end QuebecLaw.AdministrativeLabourTribunal
