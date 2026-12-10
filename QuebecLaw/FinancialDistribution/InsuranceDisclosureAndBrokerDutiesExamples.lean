import QuebecLaw.FinancialDistribution.InsuranceDisclosureAndBrokerDuties

namespace QuebecLaw.FinancialDistribution.InsuranceDisclosureAndBrokerDuties

example : ¬ DamageInsuranceQuoteAvailabilitySatisfied True True True 2 := by
  simp [DamageInsuranceQuoteAvailabilitySatisfied]

example : OutsideInsurerScarcityGateSatisfied True False := by
  simp [OutsideInsurerScarcityGateSatisfied]

example : ¬ AdjusterContractRescissionTimely True 11 := by
  simp [AdjusterContractRescissionTimely]

example : ¬ MortgageBrokerNeedsDutiesSatisfied True True True False := by
  simp [MortgageBrokerNeedsDutiesSatisfied]

end QuebecLaw.FinancialDistribution.InsuranceDisclosureAndBrokerDuties
