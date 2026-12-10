import QuebecLaw.TransportAct.Provisions095To141

namespace QuebecLaw.TransportAct.Provisions095To141

example : brokerageBylawSubscriberApprovalComplies 2 3 12 15 True True := by
  simp [brokerageBylawSubscriberApprovalComplies]

example : ¬ brokerageBylawSubscriberApprovalComplies 2 3 13 15 True True := by
  simp [brokerageBylawSubscriberApprovalComplies]

example : ¬ relatedBrokerageSubscriberGroupTruckDesignationComplies 4 True True := by
  simp [relatedBrokerageSubscriberGroupTruckDesignationComplies]

example : brokerageArbitratorEligible False False True True := by
  simp [brokerageArbitratorEligible]

example : ¬ regionalTruckerAssociationRecognitionEligible 50 100 True True := by
  simp [regionalTruckerAssociationRecognitionEligible]

example : governmentAssociationSuspensionMayBeOrdered False True := by
  simp [governmentAssociationSuspensionMayBeOrdered]

end QuebecLaw.TransportAct.Provisions095To141
