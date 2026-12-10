import QuebecLaw.ElectedMunicipalPension.Schedules

namespace QuebecLaw.ElectedMunicipalPension.Schedules

example : consolidationRepeals True True True 103 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩
example : ¬ consolidationRepeals True True True 102 := fun h => h.2.2.2.1 rfl
example : ¬ consolidationRepeals True True True 104 := fun h => h.2.2.2.2 rfl

end QuebecLaw.ElectedMunicipalPension.Schedules
