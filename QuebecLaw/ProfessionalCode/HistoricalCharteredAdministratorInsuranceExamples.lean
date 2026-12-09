import QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInsurance

namespace QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInsurance

example : ¬ minimumPolicyTerms True 1000000 1000000 10001 True True True True True True True True True := by
  simp [minimumPolicyTerms]

example : ¬ transition False True True := by simp [transition]

end QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInsurance
