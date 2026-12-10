import QuebecLaw.HighwaySafety.VehicleSafetyEquipment

namespace QuebecLaw.HighwaySafety.VehicleSafetyEquipment

example : motorcycleBrakeComplies True True True := by
  simp [motorcycleBrakeComplies]

example : ¬ qualifiesForEquipmentReinstallation True True False := by
  simp [qualifiesForEquipmentReinstallation]

example : ¬ dumpBodyWarningEquipmentRequired True True True := by
  simp [dumpBodyWarningEquipmentRequired]

example : windshieldEquipmentComplies True True False False := by
  simp [windshieldEquipmentComplies]

example : ¬ ordinaryExteriorMirrorRequirementApplies True True := by
  simp [ordinaryExteriorMirrorRequirementApplies]

example : coatingProhibited True True True := by
  simp [coatingProhibited]

end QuebecLaw.HighwaySafety.VehicleSafetyEquipment
