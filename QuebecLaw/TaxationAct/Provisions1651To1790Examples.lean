import QuebecLaw.TaxationAct.Provisions1651To1790

namespace QuebecLaw.TaxationAct.Provisions1651To1790

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : extendedRenunciationExpenseWindow applicable 20180301 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ extendedRenunciationExpenseWindow applicable 20210101 :=
  fun h => (by decide : ¬ 20210101 < 20210101) h.2.2

example : lateFlowThroughDocumentFilingAllowed applicable True True False 90 :=
  ⟨trivial, trivial, trivial, Or.inl (by decide)⟩

example : ¬ lateFlowThroughDocumentFilingAllowed applicable True True False 91 :=
  fun h => h.2.2.2.elim (by decide : ¬ 91 ≤ 90) id

example : lateOrdinaryFlowThroughDocumentPenalty applicable True 6400000 15000 :=
  ⟨trivial, trivial, by decide⟩

example : foreignProfitOrTenPercentAllowance applicable 1000 100 130 130 :=
  ⟨trivial, by decide, by decide⟩

example : shortYearResourceDeductionWithinProratedCap applicable True 73 1000 200 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ shortYearResourceDeductionWithinProratedCap applicable True 357 1000 200 :=
  fun h => (by decide : ¬ 357 < 357) h.2.2.1

example : cumulativeCanadianDevelopmentExpenseFromAggregates applicable 500 800 (-300) :=
  ⟨trivial, by decide⟩

example : dispositionPriorOwnerAggregateComputation applicable True [10, 20, 30] 60 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ historicPropertyCostDeemedDevelopmentExpense inapplicable True True :=
  fun h => h.1

example : eligibleOilSandsExpenseWeight applicable True 20140101 60 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : ¬ acceleratedDevelopmentExpenseDateGate applicable True False True False
    20271231 0 := fun h => h.2.2.2.2.2.1 trivial

end QuebecLaw.TaxationAct.Provisions1651To1790
