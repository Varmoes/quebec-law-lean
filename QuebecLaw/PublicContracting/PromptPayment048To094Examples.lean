import QuebecLaw.PublicContracting.PromptPayment048To094

namespace QuebecLaw.PublicContracting.PromptPayment048To094

example : recusationDecisionTimely False 2 := Or.inr (by decide)
example : claimsAndResponseTimingComplies 5 15 := ⟨by decide, by decide⟩
example : finalDecisionTimely True False 65 15 :=
  Or.inr ⟨by decide, Or.inl ⟨by decide, trivial⟩⟩
example : ¬ decisionPaymentTimely 21 := by
  unfold decisionPaymentTimely
  decide
example : feeCapCents (some 1000000) = some 300000 := rfl
example : feeCapCents (some 1000001) = some 500000 := rfl
example : feeCapCents none = some 3800000 := rfl
example : phaseStartDate .building 7500000 = some 20260908 := rfl
example : phaseStartDate .otherCivilEngineering 67499999 = some 20270908 := rfl

end QuebecLaw.PublicContracting.PromptPayment048To094
