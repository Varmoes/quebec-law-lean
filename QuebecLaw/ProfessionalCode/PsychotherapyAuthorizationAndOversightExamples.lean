import QuebecLaw.ProfessionalCode.PsychotherapyAuthorizationAndOversight

namespace QuebecLaw.ProfessionalCode.PsychotherapyAuthorizationAndOversight

example : psychotherapyAuthorizationGateMet .marriageAndFamilyTherapist False False := by
  simp [psychotherapyAuthorizationGateMet, Profession.exemptProfession]

example : ¬ psychotherapyAuthorizationGateMet .nurse False False := by
  simp [psychotherapyAuthorizationGateMet, Profession.exemptProfession]

example : psychotherapyAuthorizationGateMet .other False True := by
  simp [psychotherapyAuthorizationGateMet]

example : ¬ transitionalAuthorityAvailable 20180621 20120621 := by
  simp [transitionalAuthorityAvailable]

example : prosecutionAuthorityEstablished .unlawfulPractice
    .socialWorkersAndMarriageFamilyTherapists True True := by
  simp [prosecutionAuthorityEstablished]

example : ¬ prosecutionAuthorityEstablished .unauthorizedTitle
    .socialWorkersAndMarriageFamilyTherapists True True := by
  simp [prosecutionAuthorityEstablished]

end QuebecLaw.ProfessionalCode.PsychotherapyAuthorizationAndOversight
