import QuebecLaw.QuebecSalesTax.Provisions1941To2080

namespace QuebecLaw.QuebecSalesTax.Provisions1941To2080

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : prearrangedFuneralContractExclusion verified 19920430 True := by
  simp [prearrangedFuneralContractExclusion, Applicability.verified, verified]
example : ¬ prearrangedFuneralContractExclusion verified 19920501 True := by
  simp [prearrangedFuneralContractExclusion, Applicability.verified, verified]
example : budgetPaymentReconciliation verified 10 15 (-5) True := by
  simp [budgetPaymentReconciliation, Applicability.verified, verified]
example : saleRebateEligibility2006 verified 20060502 20060701 20060701 True True False True True := by
  simp [saleRebateEligibility2006, Applicability.verified, verified]
example : ¬ saleRebateEligibility2006 verified 20060503 20060701 20060701 True True False True True := by
  simp [saleRebateEligibility2006, Applicability.verified, verified]
example : saleRebateEligibility2008Later verified 20060503 20080101 20080101 True True False True True := by
  simp [saleRebateEligibility2008Later, Applicability.verified, verified]
example : ¬ saleRebateEligibility2008Later verified 20071031 20080101 20080101 True True False True True := by
  simp [saleRebateEligibility2008Later, Applicability.verified, verified]
example : saleRebateAmount2008Earlier verified 4000 300 := by
  simp [saleRebateAmount2008Earlier, Applicability.verified, verified]
example : rentalSaleRebateAmount2008Later verified 4000 20 100 240 := by
  simp [rentalSaleRebateAmount2008Later, Applicability.verified, verified]
example : ¬ rentalSaleRebateAmount2008Later verified 4000 20 0 240 := by
  simp [rentalSaleRebateAmount2008Later, Applicability.verified, verified]
example : ¬ rentalSaleRebateAmount2008Later unknownVersion 4000 20 100 240 := by
  simp [rentalSaleRebateAmount2008Later, Applicability.verified, unknownVersion]

end QuebecLaw.QuebecSalesTax.Provisions1941To2080
