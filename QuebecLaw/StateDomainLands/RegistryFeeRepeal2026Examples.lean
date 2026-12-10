import QuebecLaw.StateDomainLands.RegistryFeeRepeal2026

open QuebecLaw.StateDomainLands.RegistryFeeRepeal2026

example : regulationRevokedBy "235-89" 20260416 := by
  simp [regulationRevokedBy, revokedOrder, commencedBy, commencementDate]

example : ¬ regulationRevokedBy "235-89" 20260415 := by
  simp [regulationRevokedBy, revokedOrder, commencedBy, commencementDate]

example : ¬ regulationRevokedBy "235-90" 20260416 := by
  simp [regulationRevokedBy, revokedOrder]
