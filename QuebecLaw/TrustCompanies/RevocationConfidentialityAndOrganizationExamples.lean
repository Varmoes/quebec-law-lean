import QuebecLaw.TrustCompanies.RevocationConfidentialityAndOrganization

namespace QuebecLaw.TrustCompanies.RevocationConfidentialityAndOrganization

example : ¬ RevocationGrantGateSatisfied False False True False := by
  simp [RevocationGrantGateSatisfied]

example : RegisterChangeDeclarationSatisfied True True False 45 := by
  simp [RegisterChangeDeclarationSatisfied]

example : ¬ OrganizationShareDepositSatisfied True False False := by
  simp [OrganizationShareDepositSatisfied]

example : CorporationOrganizationConcludes False True False False := by
  simp [CorporationOrganizationConcludes]

end QuebecLaw.TrustCompanies.RevocationConfidentialityAndOrganization
