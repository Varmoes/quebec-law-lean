import QuebecLaw.FinancialSector.TribunalDecisionsAndMemberTerms

namespace QuebecLaw.FinancialSector.TribunalDecisionsAndMemberTerms

example : finalDecisionSufficient true true true true false true = true := by decide
example : decisionEnforceableByFiling true true true true false true = false := by decide
example : decisionEnforceableByFiling true true true false false true = true := by decide
example : correctionPermitted .other true false false = false := by decide
example : reviewOrRevocationPermitted true true .potentiallyInvalidatingDefect = false := by decide
example : executionSuspendedOnReview true false = false := by decide
example : membershipEligible true 9 = false := by decide
example : qualificationValidityMonths none = 18 := rfl
example : fixedTermAvailable 36 true false true = true := by decide
example : fixedTermAvailable 36 false true true = false := by decide
example : renewalRuleApplies true true false = false := by decide
example : regulationEffective 15 (some false) = false := by decide
example : oathSufficient true true true true false = false := by decide
example : conflictingInterestProhibited true true true true = false := by decide

end QuebecLaw.FinancialSector.TribunalDecisionsAndMemberTerms
