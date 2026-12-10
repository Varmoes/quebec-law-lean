import QuebecLaw.HistoricalInternationalRelations.Schedules

namespace QuebecLaw.HistoricalInternationalRelations.Schedules

example : repealScheduleRepealsPredecessor True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ repealScheduleRepealsPredecessor True False True :=
  fun h => h.2.2

example : ¬ repealScheduleRepealsPredecessor True True False :=
  fun h => h.1

end QuebecLaw.HistoricalInternationalRelations.Schedules
