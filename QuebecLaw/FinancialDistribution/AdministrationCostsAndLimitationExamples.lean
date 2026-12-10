import QuebecLaw.FinancialDistribution.AdministrationCostsAndLimitation

namespace QuebecLaw.FinancialDistribution.AdministrationCostsAndLimitation

example : expenseChargedToAuthority True True := by
  simp [expenseChargedToAuthority]

example : ¬ expenseChargedToAuthority True False := by
  simp [expenseChargedToAuthority]

example : coveredPenalProceedingTimely True True True := by
  simp [coveredPenalProceedingTimely, QuebecLaw.Insurers.PenalAndTransitionalRules.penalProceedingTimely]

example : ¬ coveredPenalProceedingTimely True True False := by
  simp [coveredPenalProceedingTimely, QuebecLaw.Insurers.PenalAndTransitionalRules.penalProceedingTimely]

example : ¬ certificateConclusive True True := by
  simp [certificateConclusive, QuebecLaw.Insurers.PenalAndTransitionalRules.certificateConclusive]

end QuebecLaw.FinancialDistribution.AdministrationCostsAndLimitation
