import QuebecLaw.PetroleumArchive.Schedules

namespace QuebecLaw.PetroleumArchive

example : ¬ petroleumTradeConsolidationRepeals True True True 37 := by
  simp [petroleumTradeConsolidationRepeals]

example : petroleumTradeConsolidationRepeals True True True 38 := by
  simp [petroleumTradeConsolidationRepeals]

example : petroleumProductsConsolidationRepeals True True True := by
  simp [petroleumProductsConsolidationRepeals]

example : ¬ petroleumProductsConsolidationRepeals True False True := by
  simp [petroleumProductsConsolidationRepeals]

end QuebecLaw.PetroleumArchive
