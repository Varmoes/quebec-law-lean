import QuebecLaw.RealEstateBrokerage.OriginalLicenceMaintenanceRules

namespace QuebecLaw.RealEstateBrokerage.OriginalLicenceMaintenanceRules

open QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules (OriginalVersionApplies)

example : ¬ LicenceApplicationDeemedReceived True 20100501 True False True := by
  simp [LicenceApplicationDeemedReceived]

example : ¬ ProfessionalLiabilityClaimReportTimely True 20100501 True True 11 := by
  simp [ProfessionalLiabilityClaimReportTimely]

example : ¬ MayApplyToLiftSuspension True 20100501 True True := by
  simp [MayApplyToLiftSuspension]

example : AgencyDependentBrokerSuspended True 20100501 True False True := by
  simp [AgencyDependentBrokerSuspended, OriginalVersionApplies]

example : ¬ AgencyDependentBrokerSuspended False 20100501 True False True := by
  simp [AgencyDependentBrokerSuspended, OriginalVersionApplies]

end QuebecLaw.RealEstateBrokerage.OriginalLicenceMaintenanceRules
