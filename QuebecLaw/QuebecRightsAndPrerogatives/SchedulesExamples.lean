import QuebecLaw.QuebecRightsAndPrerogatives.Schedules

namespace QuebecLaw.QuebecRightsAndPrerogatives.Schedules

example : repealScheduleRepealsSection 13 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 13 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 13 True True False :=
  fun h => h.1

example : ¬ repealScheduleRepealsSection 14 True True True :=
  fun h => h.2.2.2 rfl

end QuebecLaw.QuebecRightsAndPrerogatives.Schedules
