import QuebecLaw.Securities.RepealSchedule

namespace QuebecLaw.Securities.RepealSchedule

example : initialConsolidationRepeals (.paragraph 336 1) True True := by
  simp [initialConsolidationRepeals]

example : ¬ initialConsolidationRepeals (.paragraph 336 2) True True := by
  simp [initialConsolidationRepeals]

example : ¬ initialConsolidationRepeals (.wholeSection 354) True True := by
  simp [initialConsolidationRepeals]

example : january1984UpdateRepealsSection339 339 True True := ⟨rfl, trivial, trivial⟩

example : ¬ january1984UpdateRepealsSection339 339 True False := by
  simp [january1984UpdateRepealsSection339]

end QuebecLaw.Securities.RepealSchedule
