import QuebecLaw.EnvironmentQuality.BiomedicalWasteAdministration

namespace QuebecLaw.EnvironmentQuality.BiomedicalWasteAdministration

example : ¬ BiomedicalDeliveryAcceptanceProhibited False True 3 := by
  simp [BiomedicalDeliveryAcceptanceProhibited]

example : BiomedicalDeliveryAcceptanceProhibited False True 4 := by
  simp [BiomedicalDeliveryAcceptanceProhibited]

example : ¬ BiomedicalRecordsRetentionAndProductionSatisfied True True True False := by
  simp [BiomedicalRecordsRetentionAndProductionSatisfied]

example : BiomedicalDeliveryMustBeRefused True False := by
  simp [BiomedicalDeliveryMustBeRefused]

end QuebecLaw.EnvironmentQuality.BiomedicalWasteAdministration
