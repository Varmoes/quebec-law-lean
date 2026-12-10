import QuebecLaw.HistoricalExpropriation.Schedules

open QuebecLaw.HistoricalExpropriation.Schedules

example : lesseeDisclosureComplies True True True 15 := by simp [lesseeDisclosureComplies]
example : ¬ lesseeDisclosureComplies True True True 16 := by simp [lesseeDisclosureComplies]
example : occupantDisclosuresComply True True True := by simp [occupantDisclosuresComply]
example : possessionExtensionConditions True True True False 15 6 := by
  simp [possessionExtensionConditions]
example : ¬ possessionExtensionConditions True True True True 15 6 := by
  simp [possessionExtensionConditions]
example : ¬ possessionExtensionConditions True True True False 15 7 := by
  simp [possessionExtensionConditions]
example : december1977VersionRepealed True True 142 := by
  simp [december1977VersionRepealed, december1977Exception]
example : ¬ december1977VersionRepealed True True 141 := by
  simp [december1977VersionRepealed, december1977Exception]
example : november1980VersionRepealed True True 141 := by simp [november1980VersionRepealed]
example : january1984VersionRepealed True True 90 := by simp [january1984VersionRepealed]
