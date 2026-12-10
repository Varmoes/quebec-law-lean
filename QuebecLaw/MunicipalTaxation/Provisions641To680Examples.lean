import QuebecLaw.MunicipalTaxation.Provisions641To680

namespace QuebecLaw.MunicipalTaxation.Provisions641To680

example : aggregateTaxRateInMillionths 1 128 = some 7813 := by decide

example : aggregateTaxRateInMillionths 1 0 = none := by decide

example : effectiveRateStatutoryAverage 200 202 = 202 := by decide

example : ¬ nonResidentialAdjustedValueRequired 2 True True True := by
  simp [nonResidentialAdjustedValueRequired]

example : comparativeFactorIsInverse 3 4 4 3 := by
  simp [comparativeFactorIsInverse]

example : ¬ assessmentReviewFeeBylawComplies True True True False True := by
  simp [assessmentReviewFeeBylawComplies]

end QuebecLaw.MunicipalTaxation.Provisions641To680
