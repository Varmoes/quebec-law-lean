import QuebecLaw.ForestryPermits2018.Schedules

namespace QuebecLaw.ForestryPermits2018.Schedules

example : ¬ originalSchedulesApply True 20180815 := by
  simp [originalSchedulesApply]

example : baseRateMatches True .zone4 84 := by
  simp [baseRateMatches, publishedBaseRate]

example : ¬ baseRateMatches False .zone7 56 := by
  simp [baseRateMatches]

example : annualNetIncomePerTaphole ⟨4, 5, -10, 100⟩ = 22 := by
  decide

example : fiveYearMeanMatches True
    ⟨4, 5, 0, 100⟩ ⟨4, 5, 0, 100⟩ ⟨4, 5, 0, 100⟩ ⟨4, 5, 0, 100⟩ ⟨4, 5, 0, 100⟩ 20 := by
  simp only [fiveYearMeanMatches, annualNetIncomePerTaphole]
  decide

example : ¬ adjustmentFactorMatches True 5 0 0 := by
  simp [adjustmentFactorMatches]

end QuebecLaw.ForestryPermits2018.Schedules
