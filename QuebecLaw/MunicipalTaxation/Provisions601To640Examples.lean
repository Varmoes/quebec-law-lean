import QuebecLaw.MunicipalTaxation.Provisions601To640

namespace QuebecLaw.MunicipalTaxation.Provisions601To640

example : firstYearReplacementAmount 2 100 80 190 0 := by
  unfold firstYearReplacementAmount
  decide

example : firstYearProratedAdjustment 10 30 100 200 (-10) := by
  unfold firstYearProratedAdjustment
  decide

example : ¬ surchargeYearGate 3 True False := by simp [surchargeYearGate]

example : surchargeBylawScopeGate True 10 := by simp [surchargeBylawScopeGate]

example : ¬ surchargeBylawScopeGate True 9 := by simp [surchargeBylawScopeGate]

example : threeClassRateOrdering 8 6 4 := by simp [threeClassRateOrdering]

example : standardizedMunicipalPropertyValue 1 2 3 4 5 6 7 8 36 := by
  simp [standardizedMunicipalPropertyValue]

example : nonTaxableStandardizedPartRelation 40 100 200 80 := by
  simp [nonTaxableStandardizedPartRelation]

end QuebecLaw.MunicipalTaxation.Provisions601To640
