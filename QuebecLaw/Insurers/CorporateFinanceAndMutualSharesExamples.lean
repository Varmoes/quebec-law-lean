import QuebecLaw.Insurers.CorporateFinanceAndMutualShares

namespace QuebecLaw.Insurers.CorporateFinanceAndMutualShares

example : reservedExpressionPermitted234 true false .reciprocalUnion = false := by decide
example : separateEntityRequirementAvailable238 true true true 199 = false := by decide
example : separateEntityRequirementAvailable238 true true true 200 = true := by decide
example : sameClassControlPermitted240 false true true false = false := by decide
example : debtIssueSufficient242 ⟨true,false,false,true,true,false⟩ = false := by decide
example : debtIssueSufficient242 ⟨true,false,false,true,true,true⟩ = true := by decide
example : dividendBar247 true false true = false := by decide
example : noticeTimely248 true 29 = false := by decide
example : votingAdministrationOrderAvailable252 true true = false := by decide
example : challengeAvailable254 true true 30 = true := by decide
example : mutualShareIssuePermitted257 true false true = true := by decide
example : ordinaryRedemptionPrice259 true false 100 10 = some 110 := by decide
example : successionTransmissionAllowed262 true true = false := by decide

end QuebecLaw.Insurers.CorporateFinanceAndMutualShares
