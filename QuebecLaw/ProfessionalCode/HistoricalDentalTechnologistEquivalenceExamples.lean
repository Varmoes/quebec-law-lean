import QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistEquivalence

namespace QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistEquivalence

example : ¬historicalRegulationApplies True 20230921 := by simp [historicalRegulationApplies]
example : creditDistributionMet ⟨6, 1, 20, 18, 5, 4, 2⟩ := by simp [creditDistributionMet]
example : ¬creditDistributionMet ⟨7, 1, 19, 18, 5, 4, 2⟩ := by simp [creditDistributionMet]
example : ¬datedDegreeMayBeRefused 5 True True := by simp [datedDegreeMayBeRefused]
example : examinationPassed 60 := by simp [examinationPassed]
example : ¬alloyRecoveryRequestTimely True 10 101 := by simp [alloyRecoveryRequestTimely]

end QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistEquivalence
