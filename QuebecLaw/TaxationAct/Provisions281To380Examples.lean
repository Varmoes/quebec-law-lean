import QuebecLaw.TaxationAct.Provisions281To380

namespace QuebecLaw.TaxationAct.Provisions281To380

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : generalQuebecIncomeTaxConnection verified True False := by
  simp [generalQuebecIncomeTaxConnection, Applicability.verified, verified]
example : ¬ generalQuebecIncomeTaxConnection unknownVersion True False := by
  simp [generalQuebecIncomeTaxConnection, Applicability.verified, unknownVersion]
example : individualTaxableIncome verified 1000 100 150 950 True := by
  simp [individualTaxableIncome, Applicability.verified, verified]
example : eligibleHousingLossTaxablePortion verified 1600000 10000 40000 := by
  simp [eligibleHousingLossTaxablePortion, Applicability.verified, verified]
example : eligibleHousingLossTaxablePortion verified 1500000 0 0 := by
  simp [eligibleHousingLossTaxablePortion, Applicability.verified, verified]
example : specialOccasionGiftBenefit verified 75000 75000 25000 := by
  simp [specialOccasionGiftBenefit, Applicability.verified, verified, Nat.min_def]
example : sharedTransitBenefitExcluded verified 20271231 True True := by
  simp [sharedTransitBenefitExcluded, Applicability.verified, verified]
example : ¬ sharedTransitBenefitExcluded verified 20280101 True True := by
  simp [sharedTransitBenefitExcluded, Applicability.verified, verified]
example : ordinaryTipAttribution verified 10000 500 300 True := by
  simp [ordinaryTipAttribution, Applicability.verified, verified]
example : ¬ tipIncomeInclusion verified True False True := by
  simp [tipIncomeInclusion, Applicability.verified, verified]

end QuebecLaw.TaxationAct.Provisions281To380
