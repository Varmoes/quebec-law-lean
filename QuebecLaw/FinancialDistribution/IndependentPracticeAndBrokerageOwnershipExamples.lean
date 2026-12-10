import QuebecLaw.FinancialDistribution.IndependentPracticeAndBrokerageOwnership

namespace QuebecLaw.FinancialDistribution.IndependentPracticeAndBrokerageOwnership

example : ¬ DamageBrokerageRegistrationCapitalBar True False 20 100 50 100 := by
  simp [DamageBrokerageRegistrationCapitalBar]

example : DamageBrokerageRegistrationCapitalBar True False 21 100 50 100 := by
  simp [DamageBrokerageRegistrationCapitalBar]

example : ¬ IndependentReceiptOfDepositPermitted True True False := by
  simp [IndependentReceiptOfDepositPermitted]

example : IndependentDepartureReportingSatisfied True True False False := by
  simp [IndependentDepartureReportingSatisfied]

end QuebecLaw.FinancialDistribution.IndependentPracticeAndBrokerageOwnership
