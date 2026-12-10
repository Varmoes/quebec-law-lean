import QuebecLaw.TaxationAct.Provisions611To730

namespace QuebecLaw.TaxationAct.Provisions611To730

private def verified : Context := ⟨fun _ => True⟩

example : depreciationRecaptureExcess verified 300 250 50 :=
  ⟨trivial, by decide, by decide⟩

example : optionGainDeemedRecapture verified True True 300 250 50 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : zeroEmissionVehicleProceedsFormula verified 400 100 200 200 :=
  ⟨trivial, by decide, by decide⟩

example : negativeRawAmountDeemedRepayment verified (-25) 25 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ negativeRawAmountDeemedRepayment verified 0 0 := by
  intro h
  exact (by decide : ¬ (0 : Std.Internal.Rat) < 0) h.2.1

example : ordinaryLoanBusinessException verified True True True 900 1000 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ incomeDebtPaymentDeemedDividend ⟨fun _ => False⟩ True False := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions611To730
