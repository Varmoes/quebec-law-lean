import QuebecLaw.QuebecFlagAndEmblems.Schedules

namespace QuebecLaw.QuebecFlagAndEmblems.Schedules

example : repealScheduleRepealsSection 15 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 16 True True True :=
  fun h => h.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 15 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 15 False True True :=
  fun h => h.2.1

end QuebecLaw.QuebecFlagAndEmblems.Schedules
