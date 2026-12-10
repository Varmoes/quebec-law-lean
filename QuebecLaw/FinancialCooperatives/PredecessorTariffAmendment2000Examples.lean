import QuebecLaw.FinancialCooperatives.PredecessorTariffAmendment2000

open QuebecLaw.FinancialCooperatives.PredecessorTariffAmendment2000

example : ¬ amendmentApplicable 20000331 True :=
  fun h => by
    have impossible := h.1
    change 20000401 ≤ 20000331 at impossible
    omega

example : baseCharge 20000401 True True .creditUnion .organizationalAct 388 :=
  ⟨⟨by decide, trivial⟩, trivial, by decide, rfl⟩

example : indexingScheduled 2005 4 1 := ⟨by decide, by decide, rfl, rfl⟩

example : indexedAmountDollars 388 1 1000 = 388 := by decide

example : indexedAmountDollars 194 1 388 = 195 := by decide

example : ¬ historicalIndexation 2002 4 1 False True 388 1 100 392 :=
  fun h => h.2.1
