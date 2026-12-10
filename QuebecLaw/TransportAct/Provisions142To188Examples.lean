import QuebecLaw.TransportAct.Provisions142To188

namespace QuebecLaw.TransportAct.Provisions142To188

example : ¬ temporaryAttestationIssuanceGate True True True False := by
  simp [temporaryAttestationIssuanceGate]

example : ¬ municipalTransitBylawGate True True True False := by
  simp [municipalTransitBylawGate]

example : municipalTransitBylawGate True True False False := by
  simp [municipalTransitBylawGate]

example : ¬ passengerBasedContractContents True True False := by
  simp [passengerBasedContractContents]

example : serviceChangeDraftNoticeLeadTime True 30 := by
  simp [serviceChangeDraftNoticeLeadTime]

example : ¬ serviceChangeDraftNoticeLeadTime True 29 := by
  simp [serviceChangeDraftNoticeLeadTime]

example : ¬ specialEventTemporaryServiceGate True True True true := by
  simp [specialEventTemporaryServiceGate]

example : municipalInspectorEligibility False True := by
  simp [municipalInspectorEligibility]

end QuebecLaw.TransportAct.Provisions142To188
