import QuebecLaw.RemuneratedPassengerTransport.Provisions163To216

namespace QuebecLaw.RemuneratedPassengerTransport.Provisions163To216

example : section169BaseFineRange true 250 := by simp [section169BaseFineRange]
example : ¬ section169BaseFineRange false 250 := by simp [section169BaseFineRange]

example : repeatOffenceFineMultiplier true true = 3 := rfl
example : repeatOffenceFineMultiplier true false = 2 := rfl

example : ¬ directorOffencePresumption True True true := by
  simp [directorOffencePresumption]

example : penalProceedingsPrescriptionDeadline 20280401 20290501 = 20290501 := rfl

example : ¬ administrativePenaltyBarredAfterSameStatementOfOffence True True False True := by
  simp [administrativePenaltyBarredAfterSameStatementOfOffence]

example : administrativePenaltyReviewApplicationTimely True 30 := by
  simp [administrativePenaltyReviewApplicationTimely]

example : ¬ administrativePenaltyReviewApplicationTimely True 31 := by
  simp [administrativePenaltyReviewApplicationTimely]

example : contestStaysExecution True False := by simp [contestStaysExecution]

example : ¬ governmentDelegationGate True True true := by simp [governmentDelegationGate]

end QuebecLaw.RemuneratedPassengerTransport.Provisions163To216
