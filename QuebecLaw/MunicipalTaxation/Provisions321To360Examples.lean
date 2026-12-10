import QuebecLaw.MunicipalTaxation.Provisions321To360

namespace QuebecLaw.MunicipalTaxation.Provisions321To360

example : ¬ GolfCourseCapApplies211 True True True 19 := by simp [GolfCourseCapApplies211]
example : ¬ GolfCourseUseCessation213 True True True 11 := by simp [GolfCourseUseCessation213]
example : ForestReimbursementScaledCents220_3 100 80 = 6800 := rfl
example : ReimbursementReview220_8 False False False True := by simp [ReimbursementReview220_8]
example : ¬ UndueReimbursementReturn220_9 True True 91 := by simp [UndueReimbursementReturn220_9]
example : OrdinaryElectricTax223 100 80 100 100 := by unfold OrdinaryElectricTax223; decide

end QuebecLaw.MunicipalTaxation.Provisions321To360
