import QuebecLaw.HighwaySafety.LearnerRestrictionsAndLicenceReplacement

namespace QuebecLaw.HighwaySafety.LearnerRestrictionsAndLicenceReplacement

private def companion : AccompanyingDriver := ⟨true, 2, true, true⟩

example : learnerAssistanceComplies true .statutory companion true false = false := by decide
example : learnerAssistanceComplies true .exempt companion false false = true := by decide
example : learnerNightDrivingProhibited true 299 = true := by decide
example : learnerNightDrivingProhibited true 300 = false := by decide
example : learnerMotorcyclePassengerProhibited true true = true := by decide
example : listedMotorcycleProhibited true (.addedToDriverLicence 23) = true := by decide
example : listedMotorcycleProhibited true (.addedToDriverLicence 24) = false := by decide
example : probationaryPassengerLimit true 19 5 0 false = some 1 := by decide
example : probationaryPassengerLimit true 19 6 0 false = some 3 := by decide
example : probationaryPassengerLimit true 19 6 0 true = none := by decide
example : countedYoungPassengers [⟨19, true⟩, ⟨20, false⟩, ⟨19, false⟩] = 1 := by decide
example : passengerIdentificationRequired false true = false := by decide
example : surrenderForInspectionRequired true true = true := by decide
example : returnAfterInspectionRequired true = true := rfl
example : requestReplacementRequired .lost = false := by decide
example : replacementRequired true false = false := by decide
example : drivingDespiteSanctionPermitted true true true false = false := by decide
example : controllerMayAllowDriving false true true true true = false := by decide
example : statutorySanction (some .rightToObtainClassSuspended) = true := rfl
example : surrenderOnSocieteRequestRequired true true false = false := by decide
example : immediateSurrenderToOfficerRequired true true false = false := by decide
example : replacementFeeDue true false = false := by decide
example : examinationMayBeRequired 69 9 3 false false = true := by decide

end QuebecLaw.HighwaySafety.LearnerRestrictionsAndLicenceReplacement
