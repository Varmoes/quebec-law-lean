import QuebecLaw.CybersecurityAndDigitalMinistry.Provisions001To019

namespace QuebecLaw.CybersecurityAndDigitalMinistry.Provisions001To019

example : ¬ certificationAndSignatureServiceOrderCompliant True True True True False := by
  simp [certificationAndSignatureServiceOrderCompliant]

example : telecomNetworkProjectClassifiedAsInformationResourceProject True True True := by
  simp [telecomNetworkProjectClassifiedAsInformationResourceProject]

example : ¬ archivedPublicBodyTelecommunicationsServiceUseRequired True False True True := by
  simp [archivedPublicBodyTelecommunicationsServiceUseRequired]

example : ¬ designatedConnectivityPropertyAccessGate True True True True False := by
  simp [designatedConnectivityPropertyAccessGate]

example : governmentDigitalPilotDurationCompliant True True True 3 1 True := by
  simp [governmentDigitalPilotDurationCompliant]

example : ¬ governmentDigitalPilotDurationCompliant True True True 3 1 False := by
  simp [governmentDigitalPilotDurationCompliant]

example : governmentDigitalIdentityImpositionProhibited True True True True := by
  simp [governmentDigitalIdentityImpositionProhibited]

example : ¬ publicBodyDigitalIdentityServiceUseRequired True True True True := by
  simp [publicBodyDigitalIdentityServiceUseRequired]

example : ¬ officialDigitalDataSourceNecessityGate True True True True False := by
  simp [officialDigitalDataSourceNecessityGate]

end QuebecLaw.CybersecurityAndDigitalMinistry.Provisions001To019
