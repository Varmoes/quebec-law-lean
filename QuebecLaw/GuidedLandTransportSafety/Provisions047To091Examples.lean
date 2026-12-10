import QuebecLaw.GuidedLandTransportSafety.Provisions047To091

namespace QuebecLaw.GuidedLandTransportSafety.Provisions047To091

example : ¬ permanentGuidewayAbandonmentNoticeSatisfied True False 3 := by
  simp [permanentGuidewayAbandonmentNoticeSatisfied]
example : ¬ metroSafetyRuleTransmissionRequired False True := by
  simp [metroSafetyRuleTransmissionRequired]
example : metroSafetyRuleTransmissionRequired True True := by
  simp [metroSafetyRuleTransmissionRequired]
example : ¬ ministerSafetyRuleDecisionTransmissionTimely True True True 61 := by
  simp [ministerSafetyRuleDecisionTransmissionTimely]
example : guidedTransportHigherFineRange false = (5000, 10000) := by decide
example : guidedTransportLowerFineRange true = (200, 500) := by decide

end QuebecLaw.GuidedLandTransportSafety.Provisions047To091
