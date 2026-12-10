import QuebecLaw.UniversiteDuQuebec.Provisions039To076

namespace QuebecLaw.UniversiteDuQuebec.Provisions039To076

example : executiveCommitteeCompositionComplies ⟨True⟩ True True 6 := by
  simp [executiveCommitteeCompositionComplies]

example : ¬ executiveCommitteeCompositionComplies ⟨True⟩ True True 7 := by
  simp [executiveCommitteeCompositionComplies]

example : ¬ charterRevocationEffective ⟨True⟩ True True True True True True 59 := by
  simp [charterRevocationEffective]

example : instituteOrSchoolContractWithoutAuthorizationIneffective ⟨True⟩ True True False := by
  simp [instituteOrSchoolContractWithoutAuthorizationIneffective]

example : ¬ directorGeneralAppointmentComplies ⟨False⟩ True True True 5 := by
  simp [directorGeneralAppointmentComplies]

end QuebecLaw.UniversiteDuQuebec.Provisions039To076
