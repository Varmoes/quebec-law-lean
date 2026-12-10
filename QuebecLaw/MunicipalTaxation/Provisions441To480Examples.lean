import QuebecLaw.MunicipalTaxation.Provisions441To480

namespace QuebecLaw.MunicipalTaxation.Provisions441To480

example : nonResidentialValueClassIndex 1 201 = some 1 := by decide

example : nonResidentialValueClassIndex 1 200 = some 2 := by decide

example : nonResidentialValueClassIndex 100 100 = some 12 := by decide

example : ordinaryNonResidentialCoefficient 4999 false = 410 := by decide

example : ¬ servicedVacantBuildingValueTest 10 100 False := by
  simp [servicedVacantBuildingValueTest]

example : agriculturalRateWithinLimits 666 1000 := by
  unfold agriculturalRateWithinLimits
  decide

example : ¬ forestRateWithinLimits 665 1000 := by
  unfold forestRateWithinLimits agriculturalRateWithinLimits
  decide

end QuebecLaw.MunicipalTaxation.Provisions441To480
