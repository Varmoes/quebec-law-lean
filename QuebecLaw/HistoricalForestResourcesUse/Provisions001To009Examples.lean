import QuebecLaw.HistoricalForestResourcesUse.Provisions001To009

open QuebecLaw.HistoricalForestResourcesUse.Provisions001To009

example : ¬ quebecCompleteProcessingRequired (historicalApplicability True 19870401) True False :=
  by simp [quebecCompleteProcessingRequired, historicalApplicability]

example : ¬ quebecCompleteProcessingRequired True True True := by
  simp [quebecCompleteProcessingRequired]

example : ¬ exportOrderTablingComplies True True 16 := by simp [exportOrderTablingComplies]

example : fineRangeDollars false true = (6000, 15000) := rfl
example : fineRangeDollars true true = (30000, 150000) := rfl

example : ¬ notwithstandingClauseApplies True False 2 := by simp [notwithstandingClauseApplies]
