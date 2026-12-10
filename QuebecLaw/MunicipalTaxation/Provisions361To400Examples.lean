import QuebecLaw.MunicipalTaxation.Provisions361To400

namespace QuebecLaw.MunicipalTaxation.Provisions361To400

example : agriculturalSchoolTaxValueCapForWholeHectares 4 = 1500 := rfl

example : oilRefineryTaxValueInHalfDollarUnits 100 33 = 167 := rfl

example : ¬ TrailerPermitThirtyDayChargeGate True 900 89 10 := by
  simp [TrailerPermitThirtyDayChargeGate]

example : ¬ MunicipalTaxRecognitionReapplicationRestrictionApplies True True True := by
  simp [MunicipalTaxRecognitionReapplicationRestrictionApplies]

end QuebecLaw.MunicipalTaxation.Provisions361To400
