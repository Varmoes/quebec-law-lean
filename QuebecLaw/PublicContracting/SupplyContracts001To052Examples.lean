import QuebecLaw.PublicContracting.SupplyContracts001To052

namespace QuebecLaw.PublicContracting.SupplyContracts001To052

example : ¬ supplyContractScope False True False := by simp [supplyContractScope]
example : ¬ supplyContractScope True True True := by simp [supplyContractScope]
example : electronicIntegrityCureTimely True True True 2 := by simp [electronicIntegrityCureTimely]
example : ¬ electronicIntegrityCureTimely True True True 3 := by simp [electronicIntegrityCureTimely]
example : ¬ priceAffectingAddendumLeadTime True True 6 := by simp [priceAffectingAddendumLeadTime]
example : postDecisionClosingFloor True 7 := by simp [postDecisionClosingFloor]
example : ¬ downwardPriceNegotiationGate True True True True 100 100 := by
  simp [downwardPriceNegotiationGate]
example : diversifiedDeliveryOrderPriceGate True True True 110 100 := by
  simp [diversifiedDeliveryOrderPriceGate]
example : ¬ diversifiedDeliveryOrderPriceGate True True True 111 100 := by
  simp [diversifiedDeliveryOrderPriceGate]
example : ¬ thresholdCommitteeGate True True True True 2 := by simp [thresholdCommitteeGate]

end QuebecLaw.PublicContracting.SupplyContracts001To052
