import QuebecLaw.HighwaySafety.SeizureAndImpoundment

namespace QuebecLaw.HighwaySafety.SeizureAndImpoundment

example : ¬ uninsuredAccidentSanctionsRequired True True True False 50000 := by
  simp [uninsuredAccidentSanctionsRequired]

example : alcoholSuspensionHours .heavyVehicleAtLeast50 = 24 := rfl

example : ¬ prospectiveVehicleLimitationApplies False True False := by
  simp [prospectiveVehicleLimitationApplies]

example : ¬ drugSuspensionRequired True True False False True := by
  simp [drugSuspensionRequired]

end QuebecLaw.HighwaySafety.SeizureAndImpoundment
