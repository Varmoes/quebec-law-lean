import QuebecLaw.ElectoralLists.Schedules

namespace QuebecLaw.ElectoralLists.Schedules

example : predecessorEditionRepealed True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ predecessorEditionRepealed True False True :=
  fun h => h.2.1

example : ¬ predecessorEditionRepealed True True False :=
  fun h => h.2.2

end QuebecLaw.ElectoralLists.Schedules
