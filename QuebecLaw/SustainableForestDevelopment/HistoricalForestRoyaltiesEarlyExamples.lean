import QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesEarly

open QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesEarly

example : historicalApplicability True 20180815 := by simp [historicalApplicability]

example : ¬ historicalApplicability True 20180816 := by simp [historicalApplicability]

example : ¬ canadianYewRateApplies (historicalApplicability False 20180815) True True := by
  simp [canadianYewRateApplies, historicalApplicability]

example : archivedSugarBushDollarsPerHectare .three = 93 := rfl

example : sugarBushTimberDuesClass true true = .exempt := rfl

example : roundedDomesticFirewoodCents 1329 = 130 := rfl
example : roundedDomesticFirewoodCents 1330 = 135 := rfl
example : roundedDomesticFirewoodCents 1379 = 135 := rfl
example : roundedDomesticFirewoodCents 1380 = 140 := rfl

example : smallHarvestPaymentRoute True True False False 499 := by
  simp [smallHarvestPaymentRoute]

example : ¬ smallHarvestPaymentRoute True True False False 500 := by
  simp [smallHarvestPaymentRoute]

example : ¬ smallHarvestPaymentRoute True True True False 200 := by
  simp [smallHarvestPaymentRoute]
