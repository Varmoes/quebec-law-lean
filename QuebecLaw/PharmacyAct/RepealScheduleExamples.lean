import QuebecLaw.PharmacyAct.RepealSchedule

namespace QuebecLaw.PharmacyAct

example : ¬ scheduleRepealsSection True True 39 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : scheduleRepealsSection True True 1 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : ¬ scheduleRepealsSection False True 1 := by simp [scheduleRepealsSection]

end QuebecLaw.PharmacyAct
