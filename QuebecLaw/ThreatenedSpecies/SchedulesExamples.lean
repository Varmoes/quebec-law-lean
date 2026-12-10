import QuebecLaw.ThreatenedSpecies.Schedules

open QuebecLaw.ThreatenedSpecies.Schedules

example : predecessorSectionRepealed True True 58 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 59 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 58 := by simp [predecessorSectionRepealed]
