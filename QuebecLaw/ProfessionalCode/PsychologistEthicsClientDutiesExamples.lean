import QuebecLaw.ProfessionalCode.PsychologistEthicsClientDuties

namespace QuebecLaw.ProfessionalCode.PsychologistEthicsClientDuties

example : initialConsentComplies True False False False False False False := by
  simp [initialConsentComplies]

example : ¬ secrecyDisclosureAuthorized False False True False := by
  simp [secrecyDisclosureAuthorized]

example : ¬ preventiveDisclosureAuthorized True True True True False True := by
  simp [preventiveDisclosureAuthorized]

example : ¬ accessResponseTimely True True 31 := by
  simp [accessResponseTimely]

example : ¬ expertRoleChangeAllowed True True False := by
  simp [expertRoleChangeAllowed]

end QuebecLaw.ProfessionalCode.PsychologistEthicsClientDuties
