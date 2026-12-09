import QuebecLaw.ProfessionalCode.HistoricalAdministratorsRecordsFeesAndAdvertising

namespace QuebecLaw.ProfessionalCode.HistoricalAdministratorsRecordsFeesAndAdvertising

example : ¬historicalApplicability True 20140227 := by simp [historicalApplicability]
example : ¬protectiveDisclosurePermitted True True False True True := by
  simp [protectiveDisclosurePermitted]
example : ¬protectiveDisclosureFollowupCompliant True True False True True := by
  simp [protectiveDisclosureFollowupCompliant]
example : accessOrCorrectionResponseTimely 12 42 := by simp [accessOrCorrectionResponseTimely]
example : correctionConfirmationRequired .french True False := by
  simp [correctionConfirmationRequired]
example : ¬incompleteAdvertisingProhibited .french False True := by
  simp [incompleteAdvertisingProhibited]
example : incompleteAdvertisingProhibited .english False True := by
  simp [incompleteAdvertisingProhibited]
example : ¬priceAdvertisementDurationCompliant 10 99 := by simp [priceAdvertisementDurationCompliant]

end QuebecLaw.ProfessionalCode.HistoricalAdministratorsRecordsFeesAndAdvertising
