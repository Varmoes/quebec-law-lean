import QuebecLaw.UniversityLevelInstitutions.Schedules

namespace QuebecLaw.UniversityLevelInstitutions.Schedules

example : repealScheduleRepealsSection 1 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide, by decide⟩

example : ¬ repealScheduleRepealsSection 8 True True True :=
  fun h => h.2.2.2.1 rfl

example : ¬ repealScheduleRepealsSection 9 True True True :=
  fun h => h.2.2.2.2.1 rfl

example : ¬ repealScheduleRepealsSection 11 True True True :=
  fun h => h.2.2.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 1 True False True :=
  fun h => h.2.2.1

end QuebecLaw.UniversityLevelInstitutions.Schedules
