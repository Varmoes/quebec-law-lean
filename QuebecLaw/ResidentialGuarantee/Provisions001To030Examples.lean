import QuebecLaw.ResidentialGuarantee.Provisions001To030

open QuebecLaw.ResidentialGuarantee.Provisions001To030

example : ¬ qualifyingBuildingClass .condominiumMultifamily 5 := by
  simp [qualifyingBuildingClass]

example : ¬ earlyAcceptanceNoticeTimely True 3 := by simp [earlyAcceptanceNoticeTimely]

example : commonPortionCompletionNoticeTimely True True True True := by
  simp [commonPortionCompletionNoticeTimely]

example : ¬ commonPortionCompletionNoticeTimely True True True False := by
  simp [commonPortionCompletionNoticeTimely]

example : nonApparentTimingMatchesText .section10English True False := by
  simp [nonApparentTimingMatchesText]

example : ¬ nonApparentTimingMatchesText .section10French True False := by
  simp [nonApparentTimingMatchesText]

example : ¬ guaranteeExclusionApplies True True True 2 := by simp [guaranteeExclusionApplies]
example : guaranteeExclusionApplies True True True 3 := by simp [guaranteeExclusionApplies]

example : completionAndRepairMaximumDollars 500000 1 true = 300000 := rfl
example : completionAndRepairMaximumDollars 1250000 5 false = 1000000 := rfl

example : ¬ arbitrationTimely True True 31 := by simp [arbitrationTimely]

example : delayCannotBeSetUpAgainstBeneficiary True False True True True := by
  simp [delayCannotBeSetUpAgainstBeneficiary]

example : ¬ commonPortionsDeemedAccepted True True True True True 5 := by
  simp [commonPortionsDeemedAccepted]
