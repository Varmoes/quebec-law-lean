import QuebecLaw.PublicHealth.Provisions097To144

namespace QuebecLaw.PublicHealth.Provisions097To144

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : investigationPrivateResidenceConsentOrOrder applies True True False True := by
  simp [investigationPrivateResidenceConsentOrOrder, applies]

example : ¬ investigationPrivateResidenceConsentOrOrder applies True True False False := by
  simp [investigationPrivateResidenceConsentOrOrder, applies]

example : precautionaryIsolationOrderTimeLimit applies True True 72 := by
  simp [precautionaryIsolationOrderTimeLimit, applies]

example : ¬ precautionaryIsolationOrderTimeLimit applies True True 73 := by
  simp [precautionaryIsolationOrderTimeLimit, applies]

example : ¬ governmentEmergencyRenewalDuration applies True False 30 := by
  simp [governmentEmergencyRenewalDuration, applies]

example : governmentEmergencyRenewalDuration applies True True 30 := by
  simp [governmentEmergencyRenewalDuration, applies]

example : ¬ governmentEmergencyRenewalDuration applies True True 31 := by
  simp [governmentEmergencyRenewalDuration, applies]

example : ¬ necessaryInterregionalDisclosureGate applies True True False True True := by
  simp [necessaryInterregionalDisclosureGate, applies]

example : ¬ governmentMayEndUnnecessaryEmergency inapplicable True True := by
  simp [governmentMayEndUnnecessaryEmergency, inapplicable]

end QuebecLaw.PublicHealth.Provisions097To144
