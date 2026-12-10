import QuebecLaw.FinancialDistribution.ClaimsAdjustmentExperience

namespace QuebecLaw.FinancialDistribution.ClaimsAdjustmentExperience

example : independentRegistrationMeetsExperience 5 := by
  unfold independentRegistrationMeetsExperience sufficientRecentEmployment
  decide
example : ¬ independentRegistrationMeetsExperience 4 := by
  unfold independentRegistrationMeetsExperience sufficientRecentEmployment
  decide
example : ¬ independentRegistrationMeetsExperience 8 := by
  unfold independentRegistrationMeetsExperience sufficientRecentEmployment
  decide
example : partnershipMeetsExperience 0 (partnerExperienceQualifies 5) := by
  unfold partnershipMeetsExperience sufficientRecentEmployment partnerExperienceQualifies
  decide
example : ¬ partnershipMeetsExperience 0 (partnerExperienceQualifies 4) := by
  unfold partnershipMeetsExperience sufficientRecentEmployment partnerExperienceQualifies
  decide

end QuebecLaw.FinancialDistribution.ClaimsAdjustmentExperience
