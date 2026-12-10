import QuebecLaw.MunicipalCode.Provisions001To045

namespace QuebecLaw.MunicipalCode.Provisions001To045

example : ¬ municipalCodeProvisionApplies True False True False False := by
  simp [municipalCodeProvisionApplies]

example : municipalCodeProvisionApplies True False True True False := by
  simp [municipalCodeProvisionApplies]

example : ¬ propertyRecipientWithinArticleSeven False False True False := by
  simp [propertyRecipientWithinArticleSeven]

example : ¬ propertyMustBeListed False True False 5000000 := by
  simp [propertyMustBeListed]

example : propertyMustBeListed False True False 5000001 := by
  simp [propertyMustBeListed]

example : ¬ propertyPublicationCompliant True True True 1 := by
  simp [propertyPublicationCompliant]

example : suretyAssistanceAuthorizationCompliant True False False True False 20 100 := by
  simp [suretyAssistanceAuthorizationCompliant]

example : ¬ suretyAssistanceAuthorizationCompliant True False False False False 21 100 := by
  simp [suretyAssistanceAuthorizationCompliant]

example : ¬ regionalDelegationAcceptanceCompliant True True True True 89 := by
  simp [regionalDelegationAcceptanceCompliant]

example : ¬ withdrawalFromDelegatedPowerEffective True True True := by
  simp [withdrawalFromDelegatedPowerEffective]

example : ¬ foodInspectionProsecutionAvailable True False True False := by
  simp [foodInspectionProsecutionAvailable]

example : infrastructureContractVoterApprovalCompliant True True False True False False := by
  simp [infrastructureContractVoterApprovalCompliant]

example : ¬ municipalReserveAgreementEffective True True True True False := by
  simp [municipalReserveAgreementEffective]

end QuebecLaw.MunicipalCode.Provisions001To045
