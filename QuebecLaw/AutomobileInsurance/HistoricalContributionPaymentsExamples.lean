import QuebecLaw.AutomobileInsurance.HistoricalContributionPayments

namespace QuebecLaw.AutomobileInsurance.HistoricalContributionPayments

example : ¬ historicalApplicability 20151001 True := by simp [historicalApplicability]
example : ¬ historicalApplicability 20140101 False := by simp [historicalApplicability]

example : probationaryRateCents 2012 true 6 = some 27522 := by decide
example : probationaryRateCents 2015 false 15 = some 84420 := by decide
example : cappedMotorcyclePoints true 10 = 3 := by decide

example : ordinaryRoundedCents ⟨12345, 10⟩ = 1235 := by decide
example : ordinaryRoundedCents ⟨12344, 10⟩ = 1234 := by decide
example : pre2013AdjustedCents ⟨12500, 1⟩ 0 = 12500 := by decide
example : pre2013AdjustedCents ⟨12567, 1⟩ 9 = 12568 := by decide

example : ¬ previousRegulationContinues True True := by simp [previousRegulationContinues]

end QuebecLaw.AutomobileInsurance.HistoricalContributionPayments
