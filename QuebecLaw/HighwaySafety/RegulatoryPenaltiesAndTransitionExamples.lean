import QuebecLaw.HighwaySafety.RegulatoryPenaltiesAndTransition

namespace QuebecLaw.HighwaySafety.RegulatoryPenaltiesAndTransition

example : dangerousGoodsFineBounds true .lower = (90, 270) := rfl

example : ¬ pilotProjectDurationComplies False True 4 2 := by
  simp [pilotProjectDurationComplies]

example : ¬ municipalRegulationAuthorized True True True False := by
  simp [municipalRegulationAuthorized]

example : ¬ unclaimedVehicleDisposalRequired True True 39 := by
  simp [unclaimedVehicleDisposalRequired]

end QuebecLaw.HighwaySafety.RegulatoryPenaltiesAndTransition
