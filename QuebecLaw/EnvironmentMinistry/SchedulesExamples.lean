import QuebecLaw.EnvironmentMinistry.Schedules

open QuebecLaw.EnvironmentMinistry.Schedules

example : predecessorChapterRepealed True := by simp [predecessorChapterRepealed]
example : ¬ predecessorChapterRepealed False := by simp [predecessorChapterRepealed]
