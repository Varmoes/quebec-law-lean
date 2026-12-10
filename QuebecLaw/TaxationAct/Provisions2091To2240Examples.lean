import QuebecLaw.TaxationAct.Provisions2091To2240

namespace QuebecLaw.TaxationAct.Provisions2091To2240

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : breedingBeeStockReductionGate verified 100 85 True := by
  simp [breedingBeeStockReductionGate, Applicability.verified, verified]
example : ¬ breedingBeeStockReductionGate verified 100 86 True := by
  simp [breedingBeeStockReductionGate, Applicability.verified, verified]
example : ¬ breedingBeeStockReductionGate unknownVersion 100 85 True := by
  simp [breedingBeeStockReductionGate, Applicability.verified, unknownVersion]
example : syntheticDispositionValues verified 1 5000 5000 5000 True := by
  simp [syntheticDispositionValues, Applicability.verified, verified]
example : capitalDividendElection verified 1000 600 600 True True True := by
  simp [capitalDividendElection, Applicability.verified, verified, Nat.min_def]
example : shareRedemptionDividend verified 1000 800 200 True True False := by
  simp [shareRedemptionDividend, Applicability.verified, verified]
example : ¬ shareRedemptionDividend verified 1000 800 200 True True True := by
  simp [shareRedemptionDividend, Applicability.verified, verified]
example : rolloverDeemedProceedsAndCost verified 5000 5000 5000 True False := by
  simp [rolloverDeemedProceedsAndCost, Applicability.verified, verified]
example : partnerPartnershipInterestProceeds verified 4000 500 4500 True := by
  simp [partnerPartnershipInterestProceeds, Applicability.verified, verified]
example : corporationCostOfExchangedShare verified 1200 1000 1000 := by
  simp [corporationCostOfExchangedShare, Applicability.verified, verified, Nat.min_def]

end QuebecLaw.TaxationAct.Provisions2091To2240
