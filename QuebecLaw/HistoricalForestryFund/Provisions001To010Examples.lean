import QuebecLaw.HistoricalForestryFund.Provisions001To010

open QuebecLaw.HistoricalForestryFund.Provisions001To010

example : historicalApplicability True 19931212 := by simp [historicalApplicability]
example : ¬ historicalApplicability True 19931213 := by simp [historicalApplicability]

example : ¬ basicLevyPayable True True True True := by simp [basicLevyPayable]
example : basicLevyRateWithinCap True 100 := by simp [basicLevyRateWithinCap]
example : ¬ basicLevyRateWithinCap True 101 := by simp [basicLevyRateWithinCap]

example : forestReportScheduled True 1989 := by simp [forestReportScheduled]
example : ¬ forestReportScheduled True 1988 := by simp [forestReportScheduled]

example : ¬ notwithstandingClauseApplies True False 7 := by simp [notwithstandingClauseApplies]
example : ¬ notwithstandingClauseApplies True True 6 := by simp [notwithstandingClauseApplies]
