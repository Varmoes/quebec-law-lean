import QuebecLaw.HistoricalGovernmentCommunications.Provisions001To047

namespace QuebecLaw.HistoricalGovernmentCommunications.Provisions001To047

example : historicalApplicability True 19940616 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 19940617 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 19940617 True :=
  ⟨trivial, Or.inr trivial⟩

example : differentRulesAuthorized True True False False False True True :=
  ⟨trivial, trivial, trivial, Or.inr ⟨fun h => h, trivial⟩⟩

example : ¬ differentRulesAuthorized True True True False True True True :=
  fun h => h.2.2.2.elim (fun g => g.2.1) (fun t => t.1 trivial)

example : ¬ procurementRulesPrevail True True True True False :=
  fun h => h.2.2.2.1 trivial

example : annualReportTimely True True False 8 30 :=
  ⟨trivial, trivial, Or.inr ⟨fun h => h, by decide⟩⟩

example : ¬ fundReceiptQualifies True True True False False :=
  fun h => h.2.1 trivial

example : fundFiscalYearEnds True 3 31 :=
  ⟨trivial, rfl, rfl⟩

end QuebecLaw.HistoricalGovernmentCommunications.Provisions001To047
