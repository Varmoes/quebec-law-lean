import QuebecLaw.CreeHealthServices.RepealSchedule

namespace QuebecLaw.CreeHealthServices

example : ¬ scheduleRepealsSection True True 160 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : scheduleRepealsSection True True 164 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : ¬ scheduleRepealsSection False True 164 := by
  simp [scheduleRepealsSection]

end QuebecLaw.CreeHealthServices
