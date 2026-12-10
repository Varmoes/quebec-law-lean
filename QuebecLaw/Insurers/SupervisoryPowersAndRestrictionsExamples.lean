import QuebecLaw.Insurers.SupervisoryPowersAndRestrictions

open QuebecLaw.Insurers.SupervisoryPowersAndRestrictions

example : ¬ instructionProcessComplies True True True True False := by
  simp [instructionProcessComplies]

example : ¬ renewalGroundsMet False False False := by
  simp [renewalGroundsMet]

example : ¬ orderCoversBranch True False := by
  simp [orderCoversBranch]

example : administrationContribution 15 60 = 75 := rfl

example : netDirectPremiumIncome 60 18 = 42 := rfl

example : ¬ regulationApprovalStageAvailable True False True False := by
  simp [regulationApprovalStageAvailable]

example : ¬ insuranceHoldingOutProhibited True True True := by
  simp [insuranceHoldingOutProhibited]
