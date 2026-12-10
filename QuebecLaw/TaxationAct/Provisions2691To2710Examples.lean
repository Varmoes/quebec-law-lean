import QuebecLaw.TaxationAct.Provisions2691To2710

namespace QuebecLaw.TaxationAct.Provisions2691To2710

private def verified : Context := ⟨fun _ => True⟩

example : separateReturnDeductionCap verified True True True 1000 1000 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : interposedPartnershipAmount verified True False False False
    (1 / 2) 100 10 [1 / 5] :=
  ⟨trivial, trivial, id, id, id, by decide, by decide⟩

example : indexedDeductionBaseWithRounding verified True 2015
    (List.replicate 12 105) (List.replicate 12 100) 400000 420000 :=
  ⟨trivial, by decide, trivial, rfl, rfl, by decide, by decide, by decide, by decide⟩

example : indexedDeductionBaseWithRounding verified True 2015
    (List.replicate 12 100) (List.replicate 12 100) (5 / 2) 3 :=
  ⟨trivial, by decide, trivial, rfl, rfl, by decide, by decide, by decide, by decide⟩

example : childCareBenefitOrdinaryInclusion verified true 100 100 60 40 60 :=
  ⟨trivial, rfl⟩

example : childCareBenefitOrdinaryInclusion verified true 99 100 60 40 100 :=
  ⟨trivial, rfl⟩

example : priorYearDeductionInclusion verified True 30000 30000 :=
  ⟨trivial, trivial, by decide, rfl⟩

example : ¬ priorYearDeductionInclusion verified True 29999 29999 :=
  fun h => (by decide : ¬ 30000 ≤ 29999) h.2.2.1

end QuebecLaw.TaxationAct.Provisions2691To2710
