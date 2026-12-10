import QuebecLaw.ConsumerProtection.CreditContracts

namespace QuebecLaw.ConsumerProtection.CreditContracts

example : creditCancellationTimely False True True 10 := by simp [creditCancellationTimely]

example : ¬ creditCancellationTimely True False True 3 := by simp [creditCancellationTimely]

example : ¬ rateChargedWithinCeiling 11 12 10 := by simp [rateChargedWithinCeiling]

example : ¬ creditGoodsCancellationMethodComplies True True False True := by
  simp [creditGoodsCancellationMethodComplies]

end QuebecLaw.ConsumerProtection.CreditContracts
