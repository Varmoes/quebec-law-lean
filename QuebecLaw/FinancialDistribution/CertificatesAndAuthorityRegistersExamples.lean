import QuebecLaw.FinancialDistribution.CertificatesAndAuthorityRegisters

namespace QuebecLaw.FinancialDistribution.CertificatesAndAuthorityRegisters

example : ExistingCertificateInterventionAvailable False False True False False := by
  simp [ExistingCertificateInterventionAvailable]

example : ¬ CertificateContentsSatisfied True False := by
  simp [CertificateContentsSatisfied]

example : ¬ LifeCoverageVerificationSatisfied True True False := by
  simp [LifeCoverageVerificationSatisfied]

end QuebecLaw.FinancialDistribution.CertificatesAndAuthorityRegisters
