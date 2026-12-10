import QuebecLaw.HistoricalOffHighwayVehicles.Provisions001To056

namespace QuebecLaw.HistoricalOffHighwayVehicles.Provisions001To056

example : sleighOrTrailerWidthWithinLimit True 20201229 1500 := by
  simp [sleighOrTrailerWidthWithinLimit, historicalScope]

example : ¬ sleighOrTrailerWidthWithinLimit True 20201230 1500 := by
  simp [sleighOrTrailerWidthWithinLimit, historicalScope]

example : requiredOffHighwayVehicleLights True False 20201229 True True True := by
  simp [requiredOffHighwayVehicleLights, retainedScope]

example : ¬ requiredOffHighwayVehicleLights True False 20201230 True True True := by
  simp [requiredOffHighwayVehicleLights, retainedScope]

example : requiredOffHighwayVehicleLights True True 20201230 True True True := by
  simp [requiredOffHighwayVehicleLights, retainedScope]

example : ¬ requiredOffHighwayVehicleLights False True 20201230 True True True := by
  simp [requiredOffHighwayVehicleLights, retainedScope]

example : ¬ privateTrailLandownerCivilActionBar True 20201229 True True true := by
  simp [privateTrailLandownerCivilActionBar, historicalScope]

example : ¬ operatorCannotCarryNoncompliantChild True False 20201229 false 16 := by
  simp [operatorCannotCarryNoncompliantChild, retainedScope]

end QuebecLaw.HistoricalOffHighwayVehicles.Provisions001To056
