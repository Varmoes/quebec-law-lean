import QuebecLaw.AgriculturalLand.Provisions046To090

namespace QuebecLaw.AgriculturalLand.Provisions046To090

example : ContestationSuspendsExecution True True True False := by
  simp [ContestationSuspendsExecution]

example : ¬ ContestationSuspendsExecution True True False False := by
  simp [ContestationSuspendsExecution]

example : ¬ AdequateAreaAlienationExceptionApplies True 100 99 := by
  simp [AdequateAreaAlienationExceptionApplies]

example : ¬ HistoricalResidenceRouteAvailable True True True True 19870701 19880630 := by
  simp [HistoricalResidenceRouteAvailable]

end QuebecLaw.AgriculturalLand.Provisions046To090
