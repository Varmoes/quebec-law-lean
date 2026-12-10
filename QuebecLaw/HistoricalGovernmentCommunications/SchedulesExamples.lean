import QuebecLaw.HistoricalGovernmentCommunications.Schedules

namespace QuebecLaw.HistoricalGovernmentCommunications.Schedules

example : repealScheduleRepealsSection 27 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ repealScheduleRepealsSection 28 True True True :=
  fun h => h.2.2.2 rfl

example : ¬ repealScheduleRepealsSection 27 True False True :=
  fun h => h.2.2.1

example : ¬ repealScheduleRepealsSection 27 True True False :=
  fun h => h.1

end QuebecLaw.HistoricalGovernmentCommunications.Schedules
