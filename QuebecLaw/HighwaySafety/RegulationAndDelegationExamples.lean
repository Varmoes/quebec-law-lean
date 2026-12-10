import QuebecLaw.HighwaySafety.RegulationAndDelegation

namespace QuebecLaw.HighwaySafety.RegulationAndDelegation

example : ¬ healthProfessionalMayReport 13 True True := by
  simp [healthProfessionalMayReport]

example : ¬ healthReportEvidenceExcluded True True True := by
  simp [healthReportEvidenceExcluded]

example : ¬ mayShareTrafficLicenceOrRegistrationData True True True := by
  simp [mayShareTrafficLicenceOrRegistrationData]

example : ¬ mayProvideLimitedLicenceOrRegistrationStatus True True True False False := by
  simp [mayProvideLimitedLicenceOrRegistrationStatus]

example : interlockDataReleaseWithinAllowedPurpose False True := by
  simp [interlockDataReleaseWithinAllowedPurpose]

example : ¬ meetsAdditionalDutyVehicleThreshold 7 40000 True := by
  simp [meetsAdditionalDutyVehicleThreshold]

end QuebecLaw.HighwaySafety.RegulationAndDelegation
