import QuebecLaw.TransportAct.Provisions001To047

namespace QuebecLaw.TransportAct.Provisions001To047

example : ¬ transportActCoverageGate True True True False := by simp [transportActCoverageGate]
example : transportActCoverageGate True True True True := by simp [transportActCoverageGate]
example : ¬ deferredExpertiseOrderGate False True True True := by simp [deferredExpertiseOrderGate]
example : commissionQuorumGate 5 True := by simp [commissionQuorumGate]
example : ¬ commissionQuorumGate 5 False := by simp [commissionQuorumGate]
example : specializedDecisionPanelGate False True 3 := by simp [specializedDecisionPanelGate]
example : ¬ specializedDecisionPanelGate False True 1 := by simp [specializedDecisionPanelGate]
example : ¬ commissionReviewGround True False True True True := by simp [commissionReviewGround]
example : reviewApplicationTimely True True 30 := by simp [reviewApplicationTimely]
example : ¬ reviewApplicationTimely True True 31 := by simp [reviewApplicationTimely]
example : ¬ reviewLeaveSuspendsExecution True True := by simp [reviewLeaveSuspendsExecution]

end QuebecLaw.TransportAct.Provisions001To047
