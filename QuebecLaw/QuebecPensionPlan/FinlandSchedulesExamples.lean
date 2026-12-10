import QuebecLaw.QuebecPensionPlan.FinlandSchedules

namespace QuebecLaw.QuebecPensionPlan.FinlandSchedules

example : temporaryAssignmentCoverage True True True 35 := by
  simp [temporaryAssignmentCoverage]

example : ¬ temporaryAssignmentCoverage True True True 36 := by
  simp [temporaryAssignmentCoverage]

example : futurePeriodFinnishBenefitProportion 50 200 120 := by
  simp [futurePeriodFinnishBenefitProportion]

example : pendingClaimBenefit true 60 100 = 60 := rfl
example : pendingClaimBenefit false 60 100 = 100 := rfl
example : pendingClaimBenefit false 100 60 = 100 := rfl

example : ¬ inApplicableEdition False (plannedCareException True True) := by
  simp [inApplicableEdition]

end QuebecLaw.QuebecPensionPlan.FinlandSchedules
