import QuebecLaw.HistoricalTaxiTransport.Provisions133To197

namespace QuebecLaw.HistoricalTaxiTransport.Provisions133To197

example : specializedPermitApplicationAvailable ⟨True⟩ True True 19850331 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ specializedPermitApplicationAvailable ⟨True⟩ True True 19850401 :=
  fun h => (by decide : ¬ 19850401 < 19850401) h.2.2.2

example : regionalLimousineTripWithinTerritorialRule ⟨True⟩ False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : ¬ regionalLimousineMaximumAndAreaValid ⟨True⟩ True 6 5 :=
  fun h => (by decide : ¬ 6 ≤ 5) h.2.2

example : antiqueAutomobilePermitAvailable ⟨True⟩ True True True 1 :=
  ⟨trivial, trivial, trivial, trivial, rfl⟩

example : ¬ oldTaxiPermitDeemedNew ⟨False⟩ True 19840101 := fun h => h.1

end QuebecLaw.HistoricalTaxiTransport.Provisions133To197
