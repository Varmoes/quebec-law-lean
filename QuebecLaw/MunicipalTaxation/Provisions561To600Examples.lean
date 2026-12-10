import QuebecLaw.MunicipalTaxation.Provisions561To600

namespace QuebecLaw.MunicipalTaxation.Provisions561To600

example : servicedVacantLandCreditScaled 100 9 3 = 300 := rfl

example : ordinaryAveragedValueInThirds 90 150 false = 330 := rfl

example : ordinaryAveragedValueInThirds 90 150 true = 390 := rfl

example : ¬ MunicipalAbatementBylawThresholdFloorSatisfied 699 200 := by
  simp [MunicipalAbatementBylawThresholdFloorSatisfied]

end QuebecLaw.MunicipalTaxation.Provisions561To600
