import QuebecLaw.GuidedLandTransportSafety.Schedules

open QuebecLaw.GuidedLandTransportSafety.Schedules

example : march1990VersionRepealed True True 88 := by simp [march1990VersionRepealed]
example : ¬ march1990VersionRepealed True True 89 := by simp [march1990VersionRepealed]
example : april2001VersionRepealed True True True 63 := by simp [april2001VersionRepealed]
example : ¬ april2001VersionRepealed True True False 63 := by simp [april2001VersionRepealed]
example : ¬ april2001VersionRepealed False True True 63 := by simp [april2001VersionRepealed]
example : april2001VersionRepealed True True False 64 := by simp [april2001VersionRepealed]
