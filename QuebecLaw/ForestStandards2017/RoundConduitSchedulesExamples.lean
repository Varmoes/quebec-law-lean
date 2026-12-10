import QuebecLaw.ForestStandards2017.RoundConduitSchedules

namespace QuebecLaw.ForestStandards2017.RoundConduitSchedules

example : slopeMatchesColumn 200 (.ordinary .tenPercent .projection) := by simp [slopeMatchesColumn]
example : ¬ slopeMatchesColumn 200 (.withOutlets .projection) := by simp [slopeMatchesColumn]
example : slopeMatchesColumn 600 (.withOutlets .projection) := by simp [slopeMatchesColumn]
example : ¬ slopeMatchesColumn 601 (.withOutlets .projection) := by simp [slopeMatchesColumn]

-- The 450 mm projection-intake row at 10% burial has the interval 0.00 to 0.13.
example :
    schedule8FlowClass True 200 (.ordinary .tenPercent .projection) 450 13 0 13
      (fun _ diameter lower upper => diameter = 450 ∧ lower = 0 ∧ upper = 13) := by
  simp [schedule8FlowClass, slopeMatchesColumn]

example : schedule8WithinCalibration True 85 100 := by simp [schedule8WithinCalibration]
example : lengthBand 9000 = some .upToNine := by decide
example : lengthBand 9001 = some .nineToTwelve := by decide
example : lengthBand 24001 = none := by decide
example : maximumNarrowingBps .nineToTwelve 100 = 5000 := by decide
example : maximumNarrowingBps .nineToTwelve 101 = 2000 := by decide
example : maximumNarrowingBps .twelveToEighteen 100 = 2000 := by decide

private def verifiedExample : VerifiedCrossing :=
  ⟨9000, 600, 200, 100, 200, 5000, 180, (· = 30), True⟩

example : schedule9Conditions True True verifiedExample .upToNine := by
  simp [schedule9Conditions, verifiedExample, lengthBand, maximumCrossingSlopeBps,
    minimumDiameterMm, maximumNarrowingBps, schedule9BurialDepthMatches, burialPercentage]

example : ¬ schedule9Conditions False True verifiedExample .upToNine := by
  simp [schedule9Conditions]

example : ¬ schedule9BurialDepthMatches 600 250 := by
  simp [schedule9BurialDepthMatches]

end QuebecLaw.ForestStandards2017.RoundConduitSchedules
