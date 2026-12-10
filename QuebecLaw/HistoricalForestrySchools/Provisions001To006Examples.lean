import QuebecLaw.HistoricalForestrySchools.Provisions001To006

open QuebecLaw.HistoricalForestrySchools.Provisions001To006

example : ¬ historicalApplicability True 19870401 := by simp [historicalApplicability]

example : annualLavalGrantAuthorized (historicalApplicability True 19870331) True True True 15000 :=
  by simp [annualLavalGrantAuthorized, historicalApplicability]

example : ¬ annualLavalGrantAuthorized True True True True 16000 := by
  simp [annualLavalGrantAuthorized]

example : ¬ notwithstandingClauseApplies True True 6 := by simp [notwithstandingClauseApplies]
