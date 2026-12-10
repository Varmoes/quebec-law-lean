import QuebecLaw.QuebecPensionPlan.PhilippinesSchedules

namespace QuebecLaw.QuebecPensionPlan.PhilippinesSchedules

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨True, False⟩

example : detachmentCoverage verified 60 True True False := by
  simp [detachmentCoverage, Applicability.verified, verified]
example : ¬ detachmentCoverage verified 61 True True False := by
  simp [detachmentCoverage, Applicability.verified, verified]
example : detachmentCoverage verified 61 True True True := by
  simp [detachmentCoverage, Applicability.verified, verified]
example : ¬ totalizeNonOverlappingPeriods verified True True False True := by
  simp [totalizeNonOverlappingPeriods, Applicability.verified, verified]
example : quebecCreditsPhilippineYear verified 3 False True := by
  simp [quebecCreditsPhilippineYear, Applicability.verified, verified]
example : quebecFlatRatePortion verified 400 10 40 100 True := by
  simp [quebecFlatRatePortion, Applicability.verified, verified]
example : philippineCreditForQuebecYear verified 12 True True := by
  simp [philippineCreditForQuebecYear, Applicability.verified, verified]
example : philippinesProratedPension verified 600 80 120 400 True := by
  simp [philippinesProratedPension, Applicability.verified, verified]
example : ¬ timelyCrossBorderFiling verified 100 101 True True := by
  simp [timelyCrossBorderFiling, Applicability.verified, verified]
example : ¬ arrangementCommencement unverified 2000 2000 := by
  simp [arrangementCommencement, Applicability.verified, unverified]

end QuebecLaw.QuebecPensionPlan.PhilippinesSchedules
