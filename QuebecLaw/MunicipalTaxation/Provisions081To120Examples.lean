import QuebecLaw.MunicipalTaxation.Provisions081To120

namespace QuebecLaw.MunicipalTaxation.Provisions081To120

example : assessmentLandArea (some 40) (some 42) true none = some 42 := by decide
example : assessmentLandArea (some 40) (some 42) true (some 39) = some 39 := by decide
example : assessmentLandArea none (some 42) false none = some 42 := by decide

example : ¬ unworkedAgriculturalLandIdentificationRequired True True True True True False False := by
  simp [unworkedAgriculturalLandIdentificationRequired]

example : unworkedAgriculturalLandIdentificationRequired True True True False False False True := by
  simp [unworkedAgriculturalLandIdentificationRequired]

example : commercialWarehouseRobotExcluded True False True := by
  simp [commercialWarehouseRobotExcluded]

example : ¬ deferredRollDepositAuthorized True True False := by
  simp [deferredRollDepositAuthorized]

example : ¬ rollDepositNoticeSatisfied 16 True := by
  simp [rollDepositNoticeSatisfied]

end QuebecLaw.MunicipalTaxation.Provisions081To120
