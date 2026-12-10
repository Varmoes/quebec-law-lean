import QuebecLaw.PetroleumProducts.Provisions001To059

open QuebecLaw.PetroleumProducts.Provisions001To059

example : includedPetroleumProduct True .biodiesel False := by simp [includedPetroleumProduct]

example : ¬ includedPetroleumProduct True .otherLiquidHydrocarbonMixture False := by
  simp [includedPetroleumProduct]

example : ¬ governmentEntityBound (archivedEditionApplies False) True False False := by
  simp [governmentEntityBound, archivedEditionApplies]

example : productStandardsComplianceRequired True True False False True := by
  simp [productStandardsComplianceRequired]

example : ¬ environmentalRenewableFuelRegulationPrerequisiteMet True True False := by
  simp [environmentalRenewableFuelRegulationPrerequisiteMet]

example : ¬ plantDemolitionComplies True True True False := by simp [plantDemolitionComplies]
