import QuebecLaw.MunicipalTaxation.Provisions481To520

namespace QuebecLaw.MunicipalTaxation.Provisions481To520

example : nonResidentialClassWeightPerThousand ⟨0, by decide⟩ = 1 := by decide
example : nonResidentialClassWeightPerThousand ⟨9, by decide⟩ = 850 := by decide
example : industrialAreaClass 25 100 = some 2 := by decide
example : industrialAreaClass 75 100 = some 3 := by decide
example : industrialAreaClass 0 0 = none := by decide
example : nonReferenceSubcategoryRateInRange 666 1000 := by
  unfold nonReferenceSubcategoryRateInRange
  decide
example : ¬ nonReferenceSubcategoryRateInRange 1334 1000 := by
  unfold nonReferenceSubcategoryRateInRange
  decide
example : standardizedSectorRateFraction [(5, 10), (9, 20)] = some (230, 30) := by decide
example : standardizedSectorRateFraction [(5, 0)] = none := by decide

end QuebecLaw.MunicipalTaxation.Provisions481To520
