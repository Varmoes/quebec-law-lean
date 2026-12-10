import QuebecLaw.EqualAccessPublicEmployment.Schedules

namespace QuebecLaw.EqualAccessPublicEmployment.Schedules

example : consolidationRepeals True True True 34 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ consolidationRepeals True True True 35 := fun h => h.2.2.2 rfl

end QuebecLaw.EqualAccessPublicEmployment.Schedules
