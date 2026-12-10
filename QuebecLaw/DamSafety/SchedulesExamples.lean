import QuebecLaw.DamSafety.Schedules

open QuebecLaw.DamSafety.Schedules

example : predecessorSectionRepealed True True 49 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 50 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 49 := by simp [predecessorSectionRepealed]
