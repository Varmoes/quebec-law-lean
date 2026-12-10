import QuebecLaw.UniversiteDuQuebec.Schedules

namespace QuebecLaw.UniversiteDuQuebec.Schedules

example : repealScheduleRepealsSection 1 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ repealScheduleRepealsSection 59 True True True :=
  fun h => h.2.2.2.1 rfl

example : ¬ repealScheduleRepealsSection 61 True True True :=
  fun h => h.2.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 1 True False True :=
  fun h => h.2.2.1

end QuebecLaw.UniversiteDuQuebec.Schedules
