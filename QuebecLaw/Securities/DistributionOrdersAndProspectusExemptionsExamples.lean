import QuebecLaw.Securities.DistributionOrdersAndProspectusExemptions

namespace QuebecLaw.Securities.DistributionOrdersAndProspectusExemptions

example : authorityDeterminationRequired37 true = true := by decide
example : statutoryAppealAvailable37 = false := rfl
example : ceaseDistributionOrderAvailable38 false true = true := by decide
example : orderCommunicationSufficient39 false true = false := by decide
example : languageRequirementSatisfied40_1 .prospectus .frenchAndEnglish = true := by decide
example : languageRequirementSatisfied40_1 .prescribedRiskAcknowledgment .other = false := by decide
example : publicDebtExempt41 true true .other ⟨false, false, false⟩ = true := by decide
example : publicDebtExempt41 true false .quebecUniversity ⟨false, false, false⟩ = false := by decide
example : publicDebtExempt41 true false .quebecUniversity ⟨false, true, false⟩ = true := by decide
example : accreditedInvestorExempt43 true false = false := by decide

end QuebecLaw.Securities.DistributionOrdersAndProspectusExemptions
