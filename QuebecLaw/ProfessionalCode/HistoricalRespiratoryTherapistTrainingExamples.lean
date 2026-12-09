import QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistTraining

namespace QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistTraining

def historicalCase : HistoricalContext := ⟨20250101, True⟩

example : referenceTrainingRequirement historicalCase 2024 1800 True True := by
  simp [referenceTrainingRequirement, HistoricalContext.applies, historicalCase]

example : ¬ referenceTrainingRequirement historicalCase 2025 1800 True True := by
  simp [referenceTrainingRequirement]

example : Activity.defaultLimit .superviseTrainee 200 = 150 := by decide

example : Activity.defaultLimit .publication 12000 = 600 := by decide

example : ¬ unlistedActivityRefusalPermitted historicalCase True True True := by
  simp [unlistedActivityRefusalPermitted]

example : ¬ remedialResponseTimely historicalCase 61 True := by
  simp [remedialResponseTimely]

example : ¬ suspensionEffective ⟨20261102, True⟩ True True True := by
  simp [suspensionEffective, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistTraining
