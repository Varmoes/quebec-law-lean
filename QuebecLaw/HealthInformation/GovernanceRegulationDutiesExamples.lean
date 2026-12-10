import QuebecLaw.HealthInformation.GovernanceRegulationDuties

namespace QuebecLaw.HealthInformation.GovernanceRegulationDuties

example : ¬ trainingRoleCovered False .independentLabourUnder2023Chapter34Section668 := by
  simp [trainingRoleCovered]

example : trainingRoleCovered True .independentLabourUnder2023Chapter34Section668 := by
  simp [trainingRoleCovered]

example : ¬ annualGovernanceReviewComplies True True False True False True := by
  simp [annualGovernanceReviewComplies]

example : accessUseAndDisclosureReviewComplies True True True True False := by
  simp [accessUseAndDisclosureReviewComplies]

example : ¬ accessUseAndDisclosureReviewComplies False True True True False := by
  simp [accessUseAndDisclosureReviewComplies]

end QuebecLaw.HealthInformation.GovernanceRegulationDuties
