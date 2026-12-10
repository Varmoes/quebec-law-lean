import QuebecLaw.HistoricalTruckTransport.Schedules

open QuebecLaw.HistoricalTruckTransport.Schedules

example : march1988VersionRepealed True True 130 := by simp [march1988VersionRepealed]
example : ¬ march1988VersionRepealed True True 131 := by simp [march1988VersionRepealed]
example : march1989VersionRepealed True True 101 := by simp [march1989VersionRepealed]
example : ¬ march1989VersionRepealed True True 102 := by simp [march1989VersionRepealed]
example : ¬ march1989VersionRepealed False True 101 := by simp [march1989VersionRepealed]
