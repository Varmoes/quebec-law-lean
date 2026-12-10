import QuebecLaw.HighwaySafety.RacingSanctionsAndVehicleOccupancy

namespace QuebecLaw.HighwaySafety.RacingSanctionsAndVehicleOccupancy

example : immediateSuspension true true false = some ⟨.section61Licence, 7⟩ := by decide
example : immediateSuspension true false true = some ⟨.rightToObtainLicence, 30⟩ := by decide
example : judicialLiftingAvailable true true false = false := by decide
example : (provisionsAppliedWithAdaptations true).length = 4 := by decide
example : immediateImpoundmentDays false true = none := by decide
example : immediateImpoundmentDays true true = some 30 := by decide
example : ownerQualifiedForRecovery true false false false = true := by decide
example : ownerMayRecover true false = false := by decide
example : societeMustLiftSuspension true true = true := by decide
example : rearWhiteBeamProhibited true true true = false := by decide
example : lightsRequired false true = true := by decide
example : mustDimFrontLights false false (some 150) none = false := by decide
example : mustDimFrontLights false false (some 149) none = true := by decide
example : mustDimFrontLights true true none (some 15) = false := by decide
example : mustDimFrontLights true false none (some 14) = true := by decide
example : passengerCountComplies .nonSchoolOutsideUrban false false 10 0 3 13 = true := by decide
example : passengerCountComplies .nonSchoolOutsideUrban false false 10 0 3 14 = false := by decide
example : frontOccupantsComply true 3 = false := by decide
example : movingTrailerOccupancyProhibited true true true true false = true := by decide
example : movingTrailerOccupancyProhibited true true true true true = false := by decide
example : boardingOrAlightingProhibited true true = true := by decide

end QuebecLaw.HighwaySafety.RacingSanctionsAndVehicleOccupancy
