import QuebecLaw.RegulationsAct.Schedules

namespace QuebecLaw.RegulationsAct.Schedules

example : repealScheduleRepealsSection 32 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 33 True True True :=
  fun h => h.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 32 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 32 False True True :=
  fun h => h.2.1

end QuebecLaw.RegulationsAct.Schedules
