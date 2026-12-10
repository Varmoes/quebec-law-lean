import QuebecLaw.LandUsePlanning.RepealSchedules

namespace QuebecLaw.LandUsePlanning.RepealSchedules

example : ¬ originalRepealApplies 247 True True := by
  simp [originalRepealApplies]

example : originalRepealApplies 246 True True := by
  simp [originalRepealApplies]

example : listedForRevision .january1984 (.wholeSection 247) := by
  simp [listedForRevision]

example : ¬ listedForRevision .september1985 (.wholeSection 261) := by
  simp [listedForRevision]

example : listedForRevision .september1993 (.paragraph 261 6) := by
  simp [listedForRevision]

example : ¬ revisionRepealApplies .march1996 (.paragraph 261 10) True False := by
  simp [revisionRepealApplies]

end QuebecLaw.LandUsePlanning.RepealSchedules
