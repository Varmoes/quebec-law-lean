import QuebecLaw.HighwaySafety.VehicleInspection

namespace QuebecLaw.HighwaySafety.VehicleInspection

example : section283_0_1Fine true = some (100, 200) := rfl
example : section283_2Fine false false = none := rfl
example : section284Fine .heavyVehicleOwnerSection250 = (350, 1050) := rfl
example : section285_1Fine true = some (350, 1050) := rfl
example : section286Fine .bicycleListedContravention = (80, 100) := rfl
example : section286Fine .heavyVehicleOwnerSection211 = (700, 2100) := rfl
example : section287_1Fine false = (500, 1000) := rfl
example : section287_1Fine true = (600, 2000) := rfl
example : section287_2Fine .section250_3 = (300, 600) := rfl
example : deemedBicycleForTitle .adultTricycle = true := rfl

example : ¬ highwayRestrictionProcedureMet ⟨True, True, True, True, False, False⟩ :=
  fun h => h.2.2 trivial |>.2.elim id id

example : ¬ heavyVehicleDrivingProhibited True True True := by
  unfold heavyVehicleDrivingProhibited
  decide

example : ¬ massAndBrakeRestrictionApplies True True True True := by
  unfold massAndBrakeRestrictionApplies
  decide

example : ¬ lowSpeedRestrictionAuthorized True True True True False := by
  unfold lowSpeedRestrictionAuthorized
  decide

example : schoolZoneEstablishedBySigns True := trivial

end QuebecLaw.HighwaySafety.VehicleInspection
