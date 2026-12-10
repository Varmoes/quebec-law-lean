import QuebecLaw.WaterGovernance.Provisions001To032

open QuebecLaw.WaterGovernance.Provisions001To032

example : waterMonth = 6 := rfl

example : preventionOrLimitationDuty True True ∧ ¬ reparationDuty False True := by
  simp [preventionOrLimitationDuty, reparationDuty]

example : ¬ solidaryReparation True True 1 := by simp [solidaryReparation]

example : waterDamageActionPrescribed 10 := by simp [waterDamageActionPrescribed]

example : ¬ planReviewComplies True True True 11 none := by simp [planReviewComplies]

example : planReviewComplies True True True 11 (some 12) := by simp [planReviewComplies]

example : ¬ regionalPlanAreaComplies True True False := by simp [regionalPlanAreaComplies]

example : ¬ regionalPlanApprovalPrerequisites True True True True False := by
  simp [regionalPlanApprovalPrerequisites]

example : ¬ preReviewUpdateAllowed False True := by simp [preReviewUpdateAllowed]
