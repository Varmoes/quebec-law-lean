import QuebecLaw.OffHighwayVehicles.Provisions103To152

namespace QuebecLaw.OffHighwayVehicles.Provisions103To152

example : offHighwayPenaltyReviewApplicationTimely 30 True := by
  simp [offHighwayPenaltyReviewApplicationTimely]

example : ¬ offHighwayConfirmedPenaltyContestationTimely 31 True True := by
  simp [offHighwayConfirmedPenaltyContestationTimely]

example : ¬ offHighwaySameFailurePenaltyBar True False True True True := by
  simp [offHighwaySameFailurePenaltyBar]

example : offHighwaySpeedingRatePerFive 21 = some 20 := by decide

example : offHighwayRepeatFine 125 true = 250 := by decide

example : ¬ historicalOffHighwayNuisanceActionBar True True True False False False := by
  simp [historicalOffHighwayNuisanceActionBar]

end QuebecLaw.OffHighwayVehicles.Provisions103To152
