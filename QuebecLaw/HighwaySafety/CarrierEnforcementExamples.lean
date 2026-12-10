import QuebecLaw.HighwaySafety.CarrierEnforcement

namespace QuebecLaw.HighwaySafety.CarrierEnforcement

example : mayDirectVehicleToInspectionLocation 15 True True := by
  simp [mayDirectVehicleToInspectionLocation]

example : ¬ mayDirectVehicleToInspectionLocation 16 True True := by
  simp [mayDirectVehicleToInspectionLocation]

example : ¬ detectionSystemAuthority True False := by
  simp [detectionSystemAuthority]

example : ¬ mustSubmitCoveredVehicleForInspection True True := by
  simp [mustSubmitCoveredVehicleForInspection]

example : ownerOrDriverInspectionCompliance True False False := by
  simp [ownerOrDriverInspectionCompliance]

example : ¬ operationAfterInspectionDeadlineProhibited True True := by
  simp [operationAfterInspectionDeadlineProhibited]

end QuebecLaw.HighwaySafety.CarrierEnforcement
