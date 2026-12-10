import QuebecLaw.MunicipalTaxation.Provisions241To280

namespace QuebecLaw.MunicipalTaxation.Provisions241To280

example : ¬ assessmentRollQuashApplicationTimely true False True := by
  simp [assessmentRollQuashApplicationTimely]

example : assessmentRollQuashApplicationTimely false False True := by
  simp [assessmentRollQuashApplicationTimely]

example : newAssessmentRequiredForAlteration 6 False False := by
  simp [newAssessmentRequiredForAlteration]

example : ¬ assessmentAlterationReviewAvailable True True False True := by
  simp [assessmentAlterationReviewAvailable]

example : assessmentDelegationFiscalPeriods none = 1 := by decide

end QuebecLaw.MunicipalTaxation.Provisions241To280
