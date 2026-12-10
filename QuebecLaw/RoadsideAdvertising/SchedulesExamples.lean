import QuebecLaw.RoadsideAdvertising.Schedules

open QuebecLaw.RoadsideAdvertising.Schedules

example : predecessorSectionRepealed True True 37 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True True 38 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed False True 37 := by simp [predecessorSectionRepealed]
example : ¬ predecessorSectionRepealed True False 37 := by simp [predecessorSectionRepealed]
