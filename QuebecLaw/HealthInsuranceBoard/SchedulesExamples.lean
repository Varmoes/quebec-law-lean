import QuebecLaw.HealthInsuranceBoard.Schedules

namespace QuebecLaw.HealthInsuranceBoard

example : ¬ scheduleRepealsSection True True False 25 := by
  simp [scheduleRepealsSection, exceptedSections]

example : scheduleRepealsSection True True False 1 := by
  simp [scheduleRepealsSection, exceptedSections]

example : ¬ scheduleRepealsSection True True True 24 := by
  simp [scheduleRepealsSection, exceptedSections]

end QuebecLaw.HealthInsuranceBoard
