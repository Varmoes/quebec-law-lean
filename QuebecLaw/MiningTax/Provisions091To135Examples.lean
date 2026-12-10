import QuebecLaw.MiningTax.Provisions091To135

namespace QuebecLaw.MiningTax.Provisions091To135

example : sustainableCertificationExpenseBalance 100 5 70 50 0 True :=
  ⟨True.intro, by decide⟩

example : legacyExplorationExpenseBalance 10 3 7 2 0 True :=
  ⟨True.intro, by decide⟩

example : legacyExplorationAllowanceWithinCap 800 500 250 True True :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : ¬ legacyExplorationAllowanceWithinCap 800 500 251 True True :=
  fun facts => (by decide : ¬ ((2 : Int) * 251 ≤ min 800 500)) facts.2.2.2

example : legacyNorthernMineCumulativeExpenseBalance 7 2 29 True :=
  ⟨True.intro, by decide⟩

example : legacyNorthernMineCumulativeExpenseBalance 3 6 0 True :=
  ⟨True.intro, by decide⟩

example : northernQuebecEligibleEarningsProportion 90 365 1000 90000 True :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : miningAnnualProfitTaxRatio 20140101 600 60 100 70200000 600000 True :=
  ⟨True.intro, by decide, by decide, by decide, by decide, by decide⟩

example : miningAnnualProfitTaxRatio 20140101 350 35 100 19600000 350000 True :=
  ⟨True.intro, by decide, by decide, by decide, by decide, by decide⟩

end QuebecLaw.MiningTax.Provisions091To135
