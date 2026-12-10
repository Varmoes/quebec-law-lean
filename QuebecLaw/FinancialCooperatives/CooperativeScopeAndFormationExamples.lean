import QuebecLaw.FinancialCooperatives.CooperativeScopeAndFormation

open QuebecLaw.FinancialCooperatives.CooperativeScopeAndFormation

example : corporationEconomicTies .french 0 1000 := Or.inr (by decide)

example : ¬ corporationEconomicTies .english 0 1000 := by
  simp [corporationEconomicTies]

example : corporationEconomicTies .english 1000 0 := Or.inl (by decide)

example : ¬ holderOfControl True True False False False False False False False 7500 True :=
  fun h => h.1 trivial

example : ¬ controlledGroupProhibitionApplies True True True True True :=
  fun h => h.2.2 ⟨trivial, trivial, trivial⟩

example : ¬ thirdPartyPerformanceMayBeProhibited True True 14 := fun h => by
  have impossible := h.2.2
  omega

example : creditUnionFounderEligible True False False True True False False :=
  ⟨trivial, id, id, fun _ => trivial, False.elim⟩

example : creditUnionAuthorizedAsFederationFounder True True False True True 30 20 :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩, by decide, by decide, by decide⟩
