import QuebecLaw.WaterGovernance.Schedules

open QuebecLaw.WaterGovernance.Schedules

example : predecessorSectionRepealed True True 40 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 41 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 40 := by simp [predecessorSectionRepealed]
