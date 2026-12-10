import QuebecLaw.HighwaySafety.HistoricalDriverHealthConditions

namespace QuebecLaw.HighwaySafety.HistoricalDriverHealthConditions

example : ¬ severeHypertensionEssentiallyInconsistent True True 130 := by
  simp [severeHypertensionEssentiallyInconsistent]

example : ¬ severeHypertensionEssentiallyInconsistent False True 131 := by
  simp [severeHypertensionEssentiallyInconsistent]

example : ventricularClass true 5000 = none := by decide

example : ventricularClass true 3500 = some 2 := by decide

example : recurrenceThresholdMet True 1 3 := by simp [recurrenceThresholdMet]

end QuebecLaw.HighwaySafety.HistoricalDriverHealthConditions
