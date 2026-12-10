import QuebecLaw.FinancialDistribution.EnforcementRecoveryAndRegistration

namespace QuebecLaw.FinancialDistribution.EnforcementRecoveryAndRegistration

example : ¬ FirmRegistrationCancellationAvailable False True True := by
  simp [FirmRegistrationCancellationAvailable]

example : ¬ RecoveryCertificateMayIssue True False False False := by
  simp [RecoveryCertificateMayIssue]

example : DisgorgementTermsPublicationTimely True 30 := by
  simp [DisgorgementTermsPublicationTimely]

example : ¬ BrokerageReclassificationContestTimely True 31 := by
  simp [BrokerageReclassificationContestTimely]

end QuebecLaw.FinancialDistribution.EnforcementRecoveryAndRegistration
