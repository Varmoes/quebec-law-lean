import QuebecLaw.CollectiveAgreementDecrees.DecreeScopeAndArbitration

namespace QuebecLaw.CollectiveAgreementDecrees

example : decreeCommencementDay 5 (some 8) = 8 := by decide
example : decreeExtensionCommencementDay 7 = 7 := by decide
example : governmentDecreeChangeAuthorized true true (.amendment false) = false := by decide
example : governmentDecreeChangeAuthorized true true .repeal = true := by decide
example : decreeMandatoryTermProhibited .increaseToEffectiveWageAboveDecreeRate = true := by decide
example : decreeOvertimeWageBase 2200 200 = 2000 := by decide
example : decreeDoubleCoverage true false = false := by decide
example : decreeFieldOverlap true true = true := by decide
example : decreeCoverageAgreementCopyTimely true 31 = false := by decide
example : decreeCoverageArbitratorSelectionCompliant false false true = true := by decide
example : decreeCoverageAwardRequirementsMet true true false = false := by decide
example : decreeCoverageArbitratorPowerAuthorized (.awardInterest true false) = false := by decide
example : adaptedLabourCodeProvisionAppliesToDecreeArbitration true true "100.10" =
    false := by decide
example : adaptedLabourCodeProvisionAppliesToDecreeArbitration true false "139.1" =
    true := by decide
example : decreeCoverageResolutionBindsParties true true false = false := by decide
example : decreeCoverageArbitrationCostShares 2001 = ((2001, 2), (2001, 2)) := by decide

end QuebecLaw.CollectiveAgreementDecrees
