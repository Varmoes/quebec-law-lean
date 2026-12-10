import QuebecLaw.Insurers.SegregatedFundStatementsOriginal

open QuebecLaw.Insurers.SegregatedFundStatementsOriginal

example : regulationApplies True False True := by
  simp [regulationApplies]

example : ¬ annualStatementComplies True False True True True True := by
  simp [annualStatementComplies]

example : penaltyDollars true = 250 := rfl
example : penaltyDollars false = 1000 := rfl

example : ¬ qualifyingDataHistory True False False False False := by
  simp [qualifyingDataHistory]

example : qualifyingDataHistory False False False True True := by
  simp [qualifyingDataHistory]

example : ¬ transitionalPresentationComplies .lifetimeDollarWeightedReturn (fun _ => True) True True False := by
  simp [transitionalPresentationComplies]

example : ¬ scheduleContentComplies ⟨True, True, True, True, True, True, False, True⟩
    True True False := by
  simp [scheduleContentComplies]
