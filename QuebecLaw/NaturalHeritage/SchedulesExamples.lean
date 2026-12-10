import QuebecLaw.NaturalHeritage.Schedules

open QuebecLaw.NaturalHeritage.Schedules

example : predecessorSectionRepealed True True 92 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 93 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 92 := by simp [predecessorSectionRepealed]
