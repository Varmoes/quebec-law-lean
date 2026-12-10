import QuebecLaw.GeneralAndVocationalColleges.Schedules

namespace QuebecLaw.GeneralAndVocationalColleges.Schedules

example : repealScheduleRepealsSection .french 17 30 True True True :=
  ⟨True.intro, rfl, True.intro, True.intro, by decide, by decide⟩

example : repealScheduleRepealsSection .english 71 30 True True True :=
  ⟨True.intro, rfl, True.intro, True.intro, by decide, by decide⟩

example : ¬ repealScheduleRepealsSection .english 17 30 True True True :=
  fun h => (by decide : 17 ≠ 71) h.2.1

example : ¬ repealScheduleRepealsSection .french 17 31 True True True :=
  fun h => h.2.2.2.2.1 rfl

example : ¬ repealScheduleRepealsSection .english 71 34 True True True :=
  fun h => h.2.2.2.2.2 rfl

end QuebecLaw.GeneralAndVocationalColleges.Schedules
