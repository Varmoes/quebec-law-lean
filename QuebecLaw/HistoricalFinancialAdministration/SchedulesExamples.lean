import QuebecLaw.HistoricalFinancialAdministration.Schedules

open QuebecLaw.HistoricalFinancialAdministration.Schedules

example : predecessorSectionRepealed True True 105 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 104 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 106 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 105 := by simp [predecessorSectionRepealed]
