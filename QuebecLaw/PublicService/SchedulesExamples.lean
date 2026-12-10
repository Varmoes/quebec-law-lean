import QuebecLaw.PublicService.Schedules

open QuebecLaw.PublicService.Schedules

example : july1984VersionRepealed True True 173 := by simp [july1984VersionRepealed]
example : ¬ july1984VersionRepealed True True 174 := by simp [july1984VersionRepealed]
example : march1985VersionRepealed True True 53 := by simp [march1985VersionRepealed]
example : ¬ march1985VersionRepealed True True 51 := by simp [march1985VersionRepealed]
