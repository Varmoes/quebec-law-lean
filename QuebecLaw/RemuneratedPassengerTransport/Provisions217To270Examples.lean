import QuebecLaw.RemuneratedPassengerTransport.Provisions217To270

namespace QuebecLaw.RemuneratedPassengerTransport.Provisions217To270

example : ¬ societeMustNotify True True True := by
  simp [societeMustNotify]

example : ¬ localPenalProceedingAvailable True True True True := by
  simp [localPenalProceedingAvailable]

example : mustRemitInsuranceContribution True True ∧ ¬ mayRetainCollectedAmount True True True := by
  simp [mustRemitInsuranceContribution, mayRetainCollectedAmount]

end QuebecLaw.RemuneratedPassengerTransport.Provisions217To270
