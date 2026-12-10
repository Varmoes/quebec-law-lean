import QuebecLaw.SustainableDevelopment.Schedules

open QuebecLaw.SustainableDevelopment.Schedules

example : predecessorSectionRepealed True True 37 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 38 := by simp [predecessorSectionRepealed]
