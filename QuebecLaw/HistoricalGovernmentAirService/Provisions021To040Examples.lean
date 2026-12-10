import QuebecLaw.HistoricalGovernmentAirService.Provisions021To040

namespace QuebecLaw.HistoricalGovernmentAirService.Provisions021To040

example : historicalApplicability True 20110630 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 20110701 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 20110701 True :=
  ⟨trivial, Or.inr trivial⟩

example : isFiscalYearEnd True 3 31 :=
  ⟨trivial, rfl, rfl⟩

example : ¬ judgmentPaymentOutOfFundRequired True False True True :=
  fun h => h.2.1

example : sinkingFundPurposeCovered True False False True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ sinkingFundPurposeCovered True True False False :=
  fun h => h.2.elim (fun loan => loan.2) (fun contract => contract)

example : surplusTransferRequired True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

end QuebecLaw.HistoricalGovernmentAirService.Provisions021To040
