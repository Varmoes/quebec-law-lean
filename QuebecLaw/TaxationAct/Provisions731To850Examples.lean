import QuebecLaw.TaxationAct.Provisions731To850

namespace QuebecLaw.TaxationAct.Provisions731To850

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : discountIncludedInIncome verified 1000 850 150 True False True True := by
  simp [discountIncludedInIncome, Applicability.verified, verified]
example : ¬ discountIncludedInIncome unknownVersion 1000 850 150 True False True True := by
  simp [discountIncludedInIncome, Applicability.verified, unknownVersion]
example : allocateDebtToPartners verified 1000 25 100 250 True True := by
  simp [allocateDebtToPartners, Applicability.verified, verified]
example : ¬ allocateDebtToPartners verified 1000 25 100 250 True False := by
  simp [allocateDebtToPartners, Applicability.verified, verified]
example : automobileAllowanceCap verified 11000 8000 3000 False := by
  simp [automobileAllowanceCap, Applicability.verified, verified]
example : deemedCompletionDate verified 90 85 85 := by
  simp [deemedCompletionDate, Applicability.verified, verified, Nat.min_def]
example : specifiedReservePercentage verified 25 100 1 4 True := by
  simp [specifiedReservePercentage, Applicability.verified, verified]
example : deductibleExpenseAnnualCap verified 10000 365 0 2000 := by
  simp [deductibleExpenseAnnualCap, Applicability.verified, verified]
example : ¬ deductibleExpenseAnnualCap verified 10000 365 8100 2000 := by
  simp [deductibleExpenseAnnualCap, Applicability.verified, verified]

end QuebecLaw.TaxationAct.Provisions731To850
