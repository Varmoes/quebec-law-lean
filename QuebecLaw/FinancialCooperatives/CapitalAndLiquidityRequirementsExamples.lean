import QuebecLaw.FinancialCooperatives.CapitalAndLiquidityRequirements

namespace QuebecLaw.FinancialCooperatives.CapitalAndLiquidityRequirements

example : ¬ NetworkProgramOrderAvailable True True False := by
  simp [NetworkProgramOrderAvailable]

example : DepositSolicitationAndReceiptBarApplies False True False := by
  simp [DepositSolicitationAndReceiptBarApplies]

example : ¬ SeparateFundReportingSatisfied True True True False := by
  simp [SeparateFundReportingSatisfied]

end QuebecLaw.FinancialCooperatives.CapitalAndLiquidityRequirements
