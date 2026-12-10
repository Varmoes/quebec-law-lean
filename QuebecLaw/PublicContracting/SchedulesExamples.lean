import QuebecLaw.PublicContracting.Schedules

open QuebecLaw.PublicContracting.Schedules

example : august2009VersionRepealed True True 59 := by simp [august2009VersionRepealed]
example : ¬ august2009VersionRepealed True True 60 := by simp [august2009VersionRepealed]
example : ¬ august2009VersionRepealed False True 59 := by simp [august2009VersionRepealed]
