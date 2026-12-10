import QuebecLaw.MedicalAct.RepealSchedule

namespace QuebecLaw.MedicalAct

example : ¬ scheduleRepealsSection True True 43 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : scheduleRepealsSection True True 1 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : ¬ scheduleRepealsSection False True 1 := by simp [scheduleRepealsSection]

end QuebecLaw.MedicalAct
