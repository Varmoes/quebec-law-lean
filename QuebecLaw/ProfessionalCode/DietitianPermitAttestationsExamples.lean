import QuebecLaw.ProfessionalCode.DietitianPermitAttestations

namespace QuebecLaw.ProfessionalCode.DietitianPermitAttestations

example : ProgramAttestation.standsInForDiploma ⟨True, True, True, True, True, True⟩ := by
  simp [ProgramAttestation.standsInForDiploma]

example : ¬ ProgramAttestation.standsInForDiploma ⟨True, True, False, True, True, True⟩ := by
  simp [ProgramAttestation.standsInForDiploma]

example : ¬ ProgramAttestation.standsInForDiploma ⟨True, True, True, True, False, True⟩ := by
  simp [ProgramAttestation.standsInForDiploma]

end QuebecLaw.ProfessionalCode.DietitianPermitAttestations
