import QuebecLaw.ForestryCredit.Provisions001To064

namespace QuebecLaw.ForestryCredit.Provisions001To064

example : agencyApplicationCutoffMet 19840630 True :=
  ⟨True.intro, by decide⟩

example : ¬ lenderApplicationCutoffMet 19840701 True :=
  fun facts => (by decide : ¬ (19840701 ≤ 19840630)) facts.2

example : ¬ lenderApplicationCutoffMet 19840630 False :=
  fun facts => facts.1

example : agencyForestryLoanNetDebtWithinCap 45000 5000 true True :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ bankForestryLoanAggregateWithinCap 10000 15000 1 true True :=
  fun facts => (by decide : ¬ (10000 + 15000 + 1 ≤ 25000)) facts.2

example : ¬ quebecForestryGuaranteeDateGate 19780801 True True :=
  fun facts => Nat.lt_irrefl _ facts.2.2

example : forestryAgencyInvestmentSurplusPaymentTimely 90 True True :=
  ⟨True.intro, by decide, True.intro⟩

end QuebecLaw.ForestryCredit.Provisions001To064
