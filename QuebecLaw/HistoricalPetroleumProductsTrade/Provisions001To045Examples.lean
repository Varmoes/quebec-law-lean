import QuebecLaw.HistoricalPetroleumProductsTrade.Provisions001To045

namespace QuebecLaw.HistoricalPetroleumProductsTrade.Provisions001To045

example : ¬ petroleumTradePermitRequired ⟨False⟩ True := by
  simp [petroleumTradePermitRequired]

example : ¬ appealStaysPermitDecision ⟨True⟩ True True True := by
  simp [appealStaysPermitDecision]

example : regulatedPriceExcludesFederalTaxComponent ⟨True⟩ 130 10 120 := by
  simp [regulatedPriceExcludesFederalTaxComponent]

example : unlicensedTradeFineWithinBounds ⟨True⟩ true true 5750 := by
  simp [unlicensedTradeFineWithinBounds]

end QuebecLaw.HistoricalPetroleumProductsTrade.Provisions001To045
