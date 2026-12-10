import QuebecLaw.FinancialDistribution.DistributionOffencesAndFines

namespace QuebecLaw.FinancialDistribution.DistributionOffencesAndFines

example : ¬ ExcessRemunerationNondisclosureOffence True False 30 100 := by
  simp [ExcessRemunerationNondisclosureOffence]

example : ExcessRemunerationNondisclosureOffence True False 31 100 := by
  simp [ExcessRemunerationNondisclosureOffence]

example : ¬ ContractOmittedPremiumRebateOffence True True False := by
  simp [ContractOmittedPremiumRebateOffence]

example : AdditionalContinuingOffenceDays 4 = 3 := by
  rfl

end QuebecLaw.FinancialDistribution.DistributionOffencesAndFines
