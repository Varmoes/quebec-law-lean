import QuebecLaw.Insurers.FederationSupervisionAndLiquidation

namespace QuebecLaw.Insurers.FederationSupervisionAndLiquidation

example : territoryResolutionSufficient437 3 4 = true := by decide
example : territoryResolutionSufficient437 2 4 = false := by decide
example : territoryResolutionSufficient437 0 0 = false := by decide
example : inspectionReportSufficient442 true true false false false = true := by decide
example : inspectionReportSufficient442 true true true true false = false := by decide
example : dissolutionAvailable453 true true false false 4 = true := by decide
example : dissolutionAvailable453 true true false false 5 = false := by decide
example : liquidationReportSufficient458 8 true true true = false := by decide
example : preferredRank459 .liquidationCostsAndFees = some 1 := rfl
example : preferredSalaryMonths459 5 = 3 := by decide
example : distributionEligible460 false true .guaranteeFund = false := by decide
example : distributionEligible460 false true .federationOrInvestmentFund = true := by decide

example : exactContributionShare460 100 25 1 4 = true := by decide
example : exactContributionShare460 100 30 1 4 = false := by decide

end QuebecLaw.Insurers.FederationSupervisionAndLiquidation
