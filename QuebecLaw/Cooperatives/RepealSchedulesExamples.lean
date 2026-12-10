import QuebecLaw.Cooperatives.RepealSchedules

namespace QuebecLaw.Cooperatives.RepealSchedules

example : initialRepealApplies 328 True True := by
  simp [initialRepealApplies]

example : ¬ initialRepealApplies 329 True True := by
  simp [initialRepealApplies]

example : ¬ initialRepealApplies 328 False True := by
  simp [initialRepealApplies]

example : january1984UpdateRepealApplies 243 True True := by
  simp [january1984UpdateRepealApplies, listedForJanuary1984Update]

example : ¬ january1984UpdateRepealApplies 244 True True := by
  simp [january1984UpdateRepealApplies, listedForJanuary1984Update]

example : ¬ january1984UpdateRepealApplies 282 True True := by
  simp [january1984UpdateRepealApplies, listedForJanuary1984Update]

example : ¬ january1984UpdateRepealApplies 327 True False := by
  simp [january1984UpdateRepealApplies]

end QuebecLaw.Cooperatives.RepealSchedules
