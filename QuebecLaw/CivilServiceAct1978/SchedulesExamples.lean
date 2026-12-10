import QuebecLaw.CivilServiceAct1978.Schedules

namespace QuebecLaw.CivilServiceAct1978.Schedules

example : originalConsolidationRepeals True True True 132 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ originalConsolidationRepeals True True True 134 :=
  fun h => h.2.2.2 (by decide)

example : ¬ novemberUpdateRepeals True True False := fun h => h.2.2

end QuebecLaw.CivilServiceAct1978.Schedules
