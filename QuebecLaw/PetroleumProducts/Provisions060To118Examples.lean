import QuebecLaw.PetroleumProducts.Provisions060To118

namespace QuebecLaw.PetroleumProducts.Provisions060To118

example : ¬ merchantPricePublicationRequired False True False False False 500000 := by
  simp [merchantPricePublicationRequired]
example : merchantPricePublicationRequired True True False False False 500000 := by
  simp [merchantPricePublicationRequired]
example : ¬ merchantPricePublicationRequired True True False False False 499999 := by
  simp [merchantPricePublicationRequired]
example : ¬ merchantPricePublicationRequired True True False True False 500000 := by
  simp [merchantPricePublicationRequired]
example : belowCostFuelRetailPresumption True True 99 70 5 20 5 := by
  simp [belowCostFuelRetailPresumption]
example : ¬ belowCostFuelRetailPresumption True True 100 70 5 20 5 := by
  simp [belowCostFuelRetailPresumption]
example : ¬ petroleumInspectionDesignationAuthorized True true False True True := by
  simp [petroleumInspectionDesignationAuthorized]
example : merchantPriceReportingFineWithinRange True false 4000 := by
  simp [merchantPriceReportingFineWithinRange]
example : ¬ merchantPriceReportingFineWithinRange True true 4000 := by
  simp [merchantPriceReportingFineWithinRange]
example : financialGainFineBounds True 5000 125000 60000 60000 125000 := by
  unfold financialGainFineBounds
  decide
example : continuedOffenceCountingCompliant True True 4 4 := by
  simp [continuedOffenceCountingCompliant]

end QuebecLaw.PetroleumProducts.Provisions060To118
