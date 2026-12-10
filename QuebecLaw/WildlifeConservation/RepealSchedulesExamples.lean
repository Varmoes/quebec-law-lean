import QuebecLaw.WildlifeConservation.RepealSchedules

namespace QuebecLaw.WildlifeConservation.RepealSchedules

example : ¬ initialRepealApplies 197 True True := by
  simp [initialRepealApplies]

example : initialRepealApplies 196 True True := by
  simp [initialRepealApplies]

example : revisionRepealsSection .march1986 141 = true := by decide
example : revisionRepealsSection .march1993 26 = false := by decide
example : revisionRepealsSection .september1993 26 = true := by decide
example : revisionRepealsSection .april2000 43 = true := by decide

example : ¬ revisionRepealApplies .april2000 43 True False := by
  simp [revisionRepealApplies]

end QuebecLaw.WildlifeConservation.RepealSchedules
