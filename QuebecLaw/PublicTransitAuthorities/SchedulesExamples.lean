import QuebecLaw.PublicTransitAuthorities.Schedules

open QuebecLaw.PublicTransitAuthorities.Schedules

example : predecessorSectionRepealed True True 262 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 263 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 262 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True False 262 := by simp [predecessorSectionRepealed]
