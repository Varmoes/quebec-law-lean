import QuebecLaw.ColonizationRoads.Schedules

open QuebecLaw.ColonizationRoads.Schedules

example : predecessorVersionRepealed True := by simp [predecessorVersionRepealed]
example : ¬ predecessorVersionRepealed False := by simp [predecessorVersionRepealed]
