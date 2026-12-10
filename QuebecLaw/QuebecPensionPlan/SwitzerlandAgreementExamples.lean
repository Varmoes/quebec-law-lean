import QuebecLaw.QuebecPensionPlan.SwitzerlandAgreement

namespace QuebecLaw.QuebecPensionPlan.SwitzerlandAgreement

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨True, False⟩

example : detachmentCoverage verified 5 True True False False False := by
  simp [detachmentCoverage, Applicability.verified, verified]
example : ¬ detachmentCoverage verified 6 True True True False True := by
  simp [detachmentCoverage, Applicability.verified, verified]
example : quebecYearFromSwissPeriods verified 3 True True := by
  simp [quebecYearFromSwissPeriods, Applicability.verified, verified]
example : ¬ quebecYearFromSwissPeriods verified 2 True True := by
  simp [quebecYearFromSwissPeriods, Applicability.verified, verified]
example : quebecFlatRatePortion verified 600 10 30 200 True := by
  simp [quebecFlatRatePortion, Applicability.verified, verified]
example : extraordinarySwissPensionGate verified 5 True True True False True := by
  simp [extraordinarySwissPensionGate, Applicability.verified, verified]
example : ¬ extraordinarySwissPensionGate verified 5 True True True True False := by
  simp [extraordinarySwissPensionGate, Applicability.verified, verified]
example : commencementMonth verified 120 124 1 True := by
  simp [commencementMonth, Applicability.verified, verified]
example : ¬ commencementMonth unverified 120 124 1 True := by
  simp [commencementMonth, Applicability.verified, unverified]
example : denunciationEndYear verified 2020 2021 True := by
  simp [denunciationEndYear, Applicability.verified, verified]

end QuebecLaw.QuebecPensionPlan.SwitzerlandAgreement
