import QuebecLaw.HistoricalGovernmentAirService.Schedules

namespace QuebecLaw.HistoricalGovernmentAirService.Schedules

example : repealsPredecessorChapter True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ repealsPredecessorChapter True False True :=
  fun h => h.2.2

example : ¬ repealsPredecessorChapter False True True :=
  fun h => h.2.1

example : ¬ repealsPredecessorChapter True True False :=
  fun h => h.1

end QuebecLaw.HistoricalGovernmentAirService.Schedules
