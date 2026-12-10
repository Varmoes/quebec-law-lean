import QuebecLaw.Insurers.SegregatedFundFees

namespace QuebecLaw.Insurers.SegregatedFundFees

example : ¬ inForceOn 20230531 := by unfold inForceOn commencementDate; decide
example : chargeProhibited 20230601 True True .withdrawal .withdrawalOrTransfer
    ⟨True, False, False, False⟩ :=
  ⟨Nat.le_refl _, trivial, trivial, trivial, And.right⟩
example : ¬ chargeProhibited 20230601 True True .transferToAnotherSegregatedFund
    .withdrawalOrTransfer ⟨True, False, False, True⟩ :=
  fun h => h.2.2.2.2 ⟨trivial, trivial⟩
example : ¬ administrativePenaltyAvailable .firm True True := id
example : administrativePenaltyDollars true = 1000 := rfl
example : administrativePenaltyDollars false = 5000 := rfl

end QuebecLaw.Insurers.SegregatedFundFees
