import QuebecLaw.HistoricalTaxiTransport.Schedules

open QuebecLaw.HistoricalTaxiTransport.Schedules

example : january1984VersionRepealed True True 108 := by simp [january1984VersionRepealed]
example : ¬ january1984VersionRepealed True True 106 := by simp [january1984VersionRepealed]
example : ¬ january1984VersionRepealed True True 128 := by simp [january1984VersionRepealed]
example : ¬ january1984VersionRepealed False True 108 := by simp [january1984VersionRepealed]
