import QuebecLaw.HistoricalRoads.Provisions081To119

namespace QuebecLaw.HistoricalRoads.Provisions081To119

example : ¬ roadWorkResolutionCopyTimely False 5 True := by
  simp [roadWorkResolutionCopyTimely]

example : ¬ roadWorkResolutionCopyTimely True 8 True := by
  simp [roadWorkResolutionCopyTimely]

example : bridgeCostChargedTo .linksTwoCounties = .bothCountyMunicipalities := by decide

example : ¬ ministerMayPerformUncompletedDitchWork True True True False := by
  simp [ministerMayPerformUncompletedDitchWork]

example : tollRegulationCommencementDay 40 (some 50) = 50 := by decide

end QuebecLaw.HistoricalRoads.Provisions081To119
