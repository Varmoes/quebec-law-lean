import QuebecLaw.TaxationAct.Provisions1941To2090

namespace QuebecLaw.TaxationAct.Provisions1941To2090

private def verified : Context := ⟨fun _ => True⟩

example : otherPropertyAttributionRatio verified 200 25 100 50 :=
  ⟨trivial, by decide, by decide⟩

example : commercialSettlementIncomeFormula verified True 300 50 35 15 (1 / 2) 150 :=
  ⟨trivial, trivial, by decide⟩

example : parkedDebtDeemedSettlement verified True False 19940222 79 100 :=
  ⟨trivial, trivial, id, by decide, by decide⟩

example : ¬ parkedDebtDeemedSettlement verified True False 19940222 80 100 := by
  intro h
  exact (by decide : ¬ (80 : Std.Internal.Rat) * 100 < 100 * 80) h.2.2.2.2

example : farmingBreedingHerdReductionGate verified True 100 70 2000 1000 900 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ farmingBreedingHerdReductionGate verified True 100 71 2000 1000 301 := by
  intro h
  exact (by decide : ¬ (301 : Std.Internal.Rat) ≤ (2000 - 1000) * 30 / 100) h.2.2.2

example : ¬ breedingAnimalDefinition ⟨fun _ => False⟩ True True 20 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions1941To2090
