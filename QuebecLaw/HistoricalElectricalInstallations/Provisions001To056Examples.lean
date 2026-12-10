import QuebecLaw.HistoricalElectricalInstallations.Provisions001To056

open QuebecLaw.HistoricalElectricalInstallations.Provisions001To056

example : historicalApplicability True False 20020930 := by simp [historicalApplicability]
example : ¬ historicalApplicability True False 20021001 := by simp [historicalApplicability]
example : historicalApplicability True True 20021001 := by simp [historicalApplicability]
example : ¬ historicalApplicability False True 20021001 := by simp [historicalApplicability]

example : networkConnectionConditionsMet True True False False True := by
  simp [networkConnectionConditionsMet]

example : ¬ alterationTimingComplies True True False True := by simp [alterationTimingComplies]

example : ¬ licensedWorkWithinScope True True True False False False .a3 := by
  simp [licensedWorkWithinScope]

example : defaultOffenceFineRangeDollars false 1 = (650, 1400) := rfl
example : defaultOffenceFineRangeDollars true 2 = (2100, 4200) := rfl
example : allowedContinuationMonths true = 6 := rfl

example : ¬ section34ContestationTimely 31 := by simp [section34ContestationTimely]
