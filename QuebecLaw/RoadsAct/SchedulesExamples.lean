import QuebecLaw.RoadsAct.Schedules

open QuebecLaw.RoadsAct.Schedules

example : september1993VersionRepealed True True 78 := by simp [september1993VersionRepealed]
example : ¬ september1993VersionRepealed True True 79 := by simp [september1993VersionRepealed]
example : ¬ september1993VersionRepealed False True 78 := by simp [september1993VersionRepealed]
