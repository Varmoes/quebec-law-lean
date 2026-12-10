import QuebecLaw.BuildingAct.Provisions408To488

namespace QuebecLaw.BuildingAct.Provisions408To488

example : ¬ transferredDutiesStaffMoveToBoard ⟨True⟩ True True True False := by
  simp [transferredDutiesStaffMoveToBoard]

example : interimLicenceTermIsOneYear ⟨True⟩ True False 1 := by
  simp [interimLicenceTermIsOneYear]

example : ¬ interimLicenceTermIsOneYear ⟨True⟩ True True 1 := by
  simp [interimLicenceTermIsOneYear]

example : ¬ section48ElectricalExceptionApplies ⟨False⟩ False True := by
  simp [section48ElectricalExceptionApplies]

end QuebecLaw.BuildingAct.Provisions408To488
