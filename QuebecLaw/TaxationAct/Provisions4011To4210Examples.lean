import QuebecLaw.TaxationAct.Provisions4011To4210

namespace QuebecLaw.TaxationAct.Provisions4011To4210

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : qualifyingExchangeTimeOrder applies 4 5 6 7 := by
  simp [qualifyingExchangeTimeOrder, applies]

example : ¬ patronageDividendTiming applies False False True := by
  simp [patronageDividendTiming, applies]

example : differentMemberRateDividendCap applies True 80 100 70 10 := by
  simp [differentMemberRateDividendCap, applies, Nat.min_def]

example : ¬ internationalInsurerRulesScope applies True True False := by
  simp [internationalInsurerRulesScope, applies]

example : buildingCompletionDate applies True 10 12 10 := by
  simp [buildingCompletionDate, applies, Nat.min_def]

example : negativeReserveTransitionDeduction applies True (-25) 25 := by
  simp [negativeReserveTransitionDeduction, applies]

example : specifiedDebtDispositionSignedResult applies True (-4) 12 14 2 := by
  simp [specifiedDebtDispositionSignedResult, applies]

example : ¬ canadianLifeInsurerDeemedPublic inapplicable True True := by
  simp [canadianLifeInsurerDeemedPublic, inapplicable]

end QuebecLaw.TaxationAct.Provisions4011To4210
