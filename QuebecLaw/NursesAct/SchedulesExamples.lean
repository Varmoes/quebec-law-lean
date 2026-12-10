import QuebecLaw.NursesAct.Schedules

namespace QuebecLaw.NursesAct

example : ¬ scheduleRepealsSection True True 43 := by
  simp [scheduleRepealsSection, exceptedSections]

example : scheduleRepealsSection True True 1 := by
  simp [scheduleRepealsSection, exceptedSections]

end QuebecLaw.NursesAct
