import QuebecLaw.HistoricalMiningAct.Provisions001To060

open QuebecLaw.HistoricalMiningAct.Provisions001To060

example : historicalApplicability True False 19881023 := by simp [historicalApplicability]
example : ¬ historicalApplicability True False 19881024 := by simp [historicalApplicability]
example : historicalApplicability True True 19881024 := by simp [historicalApplicability]
example : ¬ historicalApplicability False True 19881024 := by simp [historicalApplicability]

example : ¬ historicalTownshipMineralsBelongToSurfaceOwner True True True True True := by
  simp [historicalTownshipMineralsBelongToSurfaceOwner]

example : ¬ restakingOpeningReached true 61 419 := by simp [restakingOpeningReached]
example : restakingOpeningReached true 61 420 := by simp [restakingOpeningReached]

example : claimNoticeFilingLimitDays 80000 = 15 := rfl
example : claimNoticeFilingLimitDays 80001 = 16 := rfl
example : claimNoticeFilingLimitDays 105001 = 17 := rfl
example : claimNoticeFilingLimitDays 900000 = 30 := rfl

example : ¬ claimAccessAllowed True True True True False False := by simp [claimAccessAllowed]
example : naturalPowerThresholdReached 110 := by simp [naturalPowerThresholdReached]
