import QuebecLaw.Referendum.Schedules

namespace QuebecLaw.Referendum.Schedules

example : consolidationRepealsPredecessor True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ consolidationRepealsPredecessor True False True :=
  fun h => h.2.1

example : ¬ consolidationRepealsPredecessor True True False :=
  fun h => h.2.2

end QuebecLaw.Referendum.Schedules
