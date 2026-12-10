import QuebecLaw.QuebecPensionPlan.Schedules

namespace QuebecLaw.QuebecPensionPlan.Schedules

example : consolidationRepeals True True True .other :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ consolidationRepeals True True True .exceptedPartOfSection224 :=
  fun h => PredecessorUnit.noConfusion h.2.2.2

example : ¬ updateRepealsParagraph165aE True True False :=
  fun h => h.2.2

end QuebecLaw.QuebecPensionPlan.Schedules
