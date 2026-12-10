import QuebecLaw.QuebecSalesTax.Provisions1361To1500

namespace QuebecLaw.QuebecSalesTax.Provisions1361To1500

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : ¬ specifiedPersonRevenueThresholdMet applicable False False 6000000 7000000 :=
  fun h => h.2.elim id (fun h' => (by decide : ¬ 6000000 < 6000000) h'.2.1)

example : charityNetTaxFromComponents applicable True 50 80 (-30) :=
  ⟨trivial, trivial, by decide⟩

example : selectedListedNetTaxAdjustment applicable True 100 20 (1 / 2) 2 4 6 1 15 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : stratifiedNetTaxAdjustment applicable True 40 3 4 5 2 27 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : nonSpecifiedInvestorResponseTimely applicable True True True True 300 270 315 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide⟩

example : requestedInvestorDataPenaltyAmount applicable True 140000000 10000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ interimRefundClaimPermitted applicable True True (-20) 100 100 :=
  fun h => (by decide : ¬ 100 < 100) h.2.2.2.2

example : badDebtRecoveryAddition applicable True True 500 100 1000 50 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : patronageSpecifiedAmountFormula applicable 100 20 50 10 50 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ standardAdjustmentSectionsExcluded inapplicable True :=
  fun h => h.1

end QuebecLaw.QuebecSalesTax.Provisions1361To1500
