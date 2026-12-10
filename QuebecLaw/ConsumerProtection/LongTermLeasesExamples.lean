import QuebecLaw.ConsumerProtection.LongTermLeases

namespace QuebecLaw.ConsumerProtection.LongTermLeases

example : residualGuaranteeCap 100000 100000 50000 := by unfold residualGuaranteeCap; decide

example : ¬ residualGuaranteeCap 100001 100000 50000 := by unfold residualGuaranteeCap; decide

example : ¬ residualGuaranteeCap 1 100000 110000 := by unfold residualGuaranteeCap; decide

example : guaranteedLeaseCancellation 2 True := by simp [guaranteedLeaseCancellation]

example : ¬ guaranteedLeaseCancellation 3 True := by simp [guaranteedLeaseCancellation]

example : abnormalWearChargeBar True False False False True := by simp [abnormalWearChargeBar]

example : inspectionOfferAndWindow 90 60 True True := by simp [inspectionOfferAndWindow]

example : ¬ inspectionOfferAndWindow 90 61 True True := by simp [inspectionOfferAndWindow]

end QuebecLaw.ConsumerProtection.LongTermLeases
