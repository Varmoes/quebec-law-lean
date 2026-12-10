import QuebecLaw.HistoricalTaxiServices.Schedules

open QuebecLaw.HistoricalTaxiServices.Schedules

example : april2002VersionRepealed True True 151 := by simp [april2002VersionRepealed]
example : ¬ april2002VersionRepealed True True 152 := by simp [april2002VersionRepealed]
example : april2003VersionRepealed True True 48 := by simp [april2003VersionRepealed]
example : ¬ april2003VersionRepealed True True 47 := by simp [april2003VersionRepealed]
example : ¬ april2003VersionRepealed False True 48 := by simp [april2003VersionRepealed]
