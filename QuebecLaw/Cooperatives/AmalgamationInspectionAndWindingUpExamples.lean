import QuebecLaw.Cooperatives.AmalgamationInspectionAndWindingUp

open QuebecLaw.Cooperatives.AmalgamationInspectionAndWindingUp

example : ¬ inspectorCommissionerPowerExtends True True True := by
  simp [inspectorCommissionerPowerExtends]

example : windingUpApprovalSufficient 3 4 True := by
  simp [windingUpApprovalSufficient]

example : ¬ windingUpApprovalSufficient 2 4 True := by
  simp [windingUpApprovalSufficient]

example : ¬ liquidatorForfeitsAfterSecurityDefault True True True := by
  simp [liquidatorForfeitsAfterSecurityDefault]

example : ¬ cooperativeProceedingStayed True True True := by
  simp [cooperativeProceedingStayed]

example : retentionDutyStillApplies False True := by
  simp [retentionDutyStillApplies]
