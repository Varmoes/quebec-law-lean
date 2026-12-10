import QuebecLaw.HistoricalPrivateEducation.Schedules

namespace QuebecLaw.HistoricalPrivateEducation.Schedules

example : originalConsolidationRepeals True True True "76" :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ originalConsolidationRepeals True True True "80" :=
  fun proof => proof.2.2.2 (by decide)

example : ¬ consolidationUpdateRepealsSection62a True True False :=
  fun proof => proof.2.2

end QuebecLaw.HistoricalPrivateEducation.Schedules
