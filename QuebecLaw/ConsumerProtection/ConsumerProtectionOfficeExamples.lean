import QuebecLaw.ConsumerProtection.ConsumerProtectionOffice

namespace QuebecLaw.ConsumerProtection.ConsumerProtectionOffice

example : bylawEffective304 true false true = false := by decide
example : inquiryPower305 true .orderImprisonment = false := by decide
example : copyOriginalProbativeValue306_1 true false = false := by decide
example : prohibitedInterference307 true true false false true false = false := by decide
example : trustInjunctionApplication310 true true false = false := by decide
example : undertakingMayBeAccepted314 true true false false = true := by decide
example : undertakingMayBeAccepted314 true false true false = false := by decide
example : applicantStanding316 (.consumerAdvocacyBody true) = true := by decide
example : courtMayDecide316 .merchantUnpermittedActivity (.consumerAdvocacyBody true) false =
    false := by decide
example : contemptApplication316 .president true true = true := by decide
example : additionalCourtOrder317 .reimburseInvestigationCosts false = false := by decide
example : interventionOfRight318 true false = false := by decide
example : orderAuthorized318_1 true (.preserveEvidenceAsPotentialSubject false true) =
    false := by decide
example : orderAuthorized318_1 true (.preserveEvidenceOfPotentialSubject true true) =
    true := by decide

end QuebecLaw.ConsumerProtection.ConsumerProtectionOffice
