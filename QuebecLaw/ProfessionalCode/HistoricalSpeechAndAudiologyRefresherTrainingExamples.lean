import QuebecLaw.ProfessionalCode.HistoricalSpeechAndAudiologyRefresherTraining

namespace QuebecLaw.ProfessionalCode.HistoricalSpeechAndAudiologyRefresherTraining

def historicalCase : HistoricalContext := ⟨20250101, True⟩

example : prescriptionTimely historicalCase 90 := by
  simp [prescriptionTimely, HistoricalContext.applies, historicalCase]

example : ¬ prescriptionTimely historicalCase 91 := by
  simp [prescriptionTimely]

example : trainingWithinLimits historicalCase 1000 12 := by
  simp [trainingWithinLimits, HistoricalContext.applies, historicalCase]

example : ¬ trainingWithinLimits historicalCase 1000 13 := by simp [trainingWithinLimits]

example : ¬ prescriptionOrRestrictionEffective historicalCase 29 True := by
  simp [prescriptionOrRestrictionEffective]

example : ¬ prescriptionTimely ⟨20261102, True⟩ 90 := by
  simp [prescriptionTimely, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalSpeechAndAudiologyRefresherTraining
