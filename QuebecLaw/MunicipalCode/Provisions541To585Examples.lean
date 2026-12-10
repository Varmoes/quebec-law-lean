import QuebecLaw.MunicipalCode.Provisions541To585

namespace QuebecLaw.MunicipalCode.Provisions541To585

example : municipalBylawFineCeiling false false = 1000 := rfl
example : municipalBylawFineCeiling true true = 4000 := rfl

example : ¬ MunicipalBylawMayBeAmendedByResolutionBeforeApproval True True True True False := by
  simp [MunicipalBylawMayBeAmendedByResolutionBeforeApproval]

example : ¬ LocalOfficerPropertyInspectionBylawTimeGate True True 419 := by
  simp [LocalOfficerPropertyInspectionBylawTimeGate]

end QuebecLaw.MunicipalCode.Provisions541To585
