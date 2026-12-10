import QuebecLaw.HistoricalOffHighwayVehicles.Schedules

open QuebecLaw.HistoricalOffHighwayVehicles.Schedules

example : april1998VersionRepealed True True 87 := by simp [april1998VersionRepealed]
example : ¬ april1998VersionRepealed True True 88 := by simp [april1998VersionRepealed]
example : april2000VersionRepealed True True 18 2 := by simp [april2000VersionRepealed]
example : ¬ april2000VersionRepealed True True 18 1 := by simp [april2000VersionRepealed]
example : ¬ april2000VersionRepealed False True 18 2 := by simp [april2000VersionRepealed]
