import QuebecLaw.StudentFinancialAssistance.Schedules

namespace QuebecLaw.StudentFinancialAssistance.Schedules

example : repealScheduleRepealsSection 66 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 67 True True True :=
  fun h => h.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 66 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 66 True True False :=
  fun h => h.1

end QuebecLaw.StudentFinancialAssistance.Schedules
