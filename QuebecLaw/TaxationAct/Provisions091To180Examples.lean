import QuebecLaw.TaxationAct.Provisions091To180

namespace QuebecLaw.TaxationAct.Provisions091To180

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : eligibleCorporateShippingInterest applicable 25 100 250 1000 :=
  ⟨trivial, by decide, by decide, by decide⟩

example : ¬ eligibleCorporateShippingInterest applicable 24 100 250 1000 :=
  fun h => (by decide : ¬ 4 * 24 ≥ 100) h.2.2.1

example : ¬ machineryEstablishmentDeemed applicable True True := fun h => h.2.2 trivial

example : majorityInterestBeneficiaryThreshold applicable 50 100 51 100 :=
  ⟨trivial, Or.inr (by decide)⟩

example : ¬ trustLossEventDeemedAtDayStart applicable True True := fun h => h.2.2 trivial

example : valueThresholdCrossingTriggersControlRules applicable 76 100 75 100 True True :=
  ⟨trivial, by decide, by decide, trivial, trivial⟩

example : ¬ valueThresholdCrossingTriggersControlRules applicable 75 100 74 100 True True :=
  fun h => (by decide : ¬ 3 * 100 < 4 * 75) h.2.1

example : federalElectionNoticeTimely applicable True False 100 140 140 :=
  ⟨trivial, trivial, not_false, by decide⟩

example : omissionPenaltyDollars applicable True 110 2500 :=
  ⟨trivial, trivial, by decide⟩

example : deemedDebtPaymentCurrencyResult applicable True 80 300 600 40 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ canadianCurrencyYear inapplicable 2010 2011 := fun h => h.1

end QuebecLaw.TaxationAct.Provisions091To180
