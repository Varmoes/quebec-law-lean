import QuebecLaw.HighwaySafety.VehicleStandards

namespace QuebecLaw.HighwaySafety.VehicleStandards

example : vehicleInstrumentsComply True True False False := by
  simp [vehicleInstrumentsComply]

example : ¬ detachableMudguardClearanceComplies 351 := by
  simp [detachableMudguardClearanceComplies]

example : constructionTrailerException True True 1050 350 := by
  simp [constructionTrailerException]

example : ¬ accessibleTransportDutyApplies False True True := by
  simp [accessibleTransportDutyApplies]

example : fineBounds .greenLight175to525 = (175, 525) := rfl

end QuebecLaw.HighwaySafety.VehicleStandards
