import QuebecLaw.WaterGovernance.Provisions033To064

namespace QuebecLaw.WaterGovernance.Provisions033To064

example : ¬ programDelegationAvailable True True False := by simp [programDelegationAvailable]
example : ¬ wetlandsProjectPriorAuthorizationExemption True False True := by
  simp [wetlandsProjectPriorAuthorizationExemption]
example : waterReportPublicationTimely 30 := by simp [waterReportPublicationTimely]
example : ¬ waterReportPublicationTimely 31 := by simp [waterReportPublicationTimely]
example : ¬ legacyMunicipalWithdrawalCanContinue True True True True := by
  simp [legacyMunicipalWithdrawalCanContinue]
example : legacyMunicipalWithdrawalCanContinue True True True False := by
  simp [legacyMunicipalWithdrawalCanContinue]
example : waterWithdrawalEnforcementCrossReference False True := by
  simp [waterWithdrawalEnforcementCrossReference]
example : noStateCompensationForShortenedWithdrawal True True := by
  simp [noStateCompensationForShortenedWithdrawal]

end QuebecLaw.WaterGovernance.Provisions033To064
