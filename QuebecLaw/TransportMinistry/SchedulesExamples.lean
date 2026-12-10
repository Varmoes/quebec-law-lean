import QuebecLaw.TransportMinistry.Schedules

open QuebecLaw.TransportMinistry.Schedules

example : december1977VersionRepealed True True 29 := by simp [december1977VersionRepealed]
example : ¬ december1977VersionRepealed True True 30 := by simp [december1977VersionRepealed]
example : ¬ december1977VersionRepealed True True 33 := by simp [december1977VersionRepealed]
example : december1977VersionRepealed True True 34 := by simp [december1977VersionRepealed]
example : ¬ december1977VersionRepealed False True 34 := by simp [december1977VersionRepealed]
