import QuebecLaw.ConsumerProtection.DistanceAndItinerantContracts

namespace QuebecLaw.ConsumerProtection.DistanceAndItinerantContracts

example : isDistanceContract True False True := by
  simp [isDistanceContract]

example : ¬ preperformanceCollectionProhibited True True False True := by
  simp [preperformanceCollectionProhibited]

example : ¬ copyDeliveryComplies 16 True True True := by
  simp [copyDeliveryComplies]

example : mayCancelForMissingOrDeficientCopy True True False False False False False := by
  simp [mayCancelForMissingOrDeficientCopy]

example : ¬ issuerChargebackTimingComplies 30 90 45 := by
  unfold issuerChargebackTimingComplies
  decide

example : ¬ itinerantPaymentProhibited True False := by
  simp [itinerantPaymentProhibited]

end QuebecLaw.ConsumerProtection.DistanceAndItinerantContracts
