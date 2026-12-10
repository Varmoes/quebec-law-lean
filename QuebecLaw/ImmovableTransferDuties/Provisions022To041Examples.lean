import QuebecLaw.ImmovableTransferDuties.Provisions022To041

namespace QuebecLaw.ImmovableTransferDuties.Provisions022To041

example : ¬ registrationRefusalRequired False True True := by simp [registrationRefusalRequired]
example : ¬ ordinaryTransferDutyExigible True True 30 := by simp [ordinaryTransferDutyExigible]
example : ordinaryTransferDutyExigible True True 31 := by simp [ordinaryTransferDutyExigible]
example : ordinaryPrescriptionStart (some 20) (some 10) = some 20 := by decide
example : ¬ instalmentPortionPrescribed True True 4 := by simp [instalmentPortionPrescribed]
example : naturalPersonToCorporationVotingExemption True True 90 100 := by
  simp [naturalPersonToCorporationVotingExemption]
example : ¬ naturalPersonToCorporationVotingExemption True True 0 0 := by
  simp [naturalPersonToCorporationVotingExemption]

end QuebecLaw.ImmovableTransferDuties.Provisions022To041
