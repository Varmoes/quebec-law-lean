import QuebecLaw.DepositProtection.ReportingAndEnforcement

open QuebecLaw.DepositProtection.ReportingAndEnforcement

example : ¬ detailedReturnRequired True True True := by
  simp [detailedReturnRequired]

example : ¬ instructionProcessComplies True True True True False := by
  simp [instructionProcessComplies]

example : provisionalOrderGroundsMet True := by
  simp [provisionalOrderGroundsMet]

example : renewalGroundsMet True False True := by
  simp [renewalGroundsMet]

example : ¬ renewalGroundsMet False False False := by
  simp [renewalGroundsMet]

example : ¬ assetOrderAppliesToDepositedFunds True False := by
  simp [assetOrderAppliesToDepositedFunds]

example : ¬ orderCoversBranch True False := by
  simp [orderCoversBranch]

example : ¬ contractReliefApplicationGrounds True True True False := by
  simp [contractReliefApplicationGrounds]
