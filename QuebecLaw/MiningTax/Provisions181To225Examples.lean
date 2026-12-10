import QuebecLaw.MiningTax.Provisions181To225

namespace QuebecLaw.MiningTax.Provisions181To225

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : firstProvisionalAccount verified 366 366 365 := by
  unfold firstProvisionalAccount verified
  decide

-- A 180-day current year does not change the denominator from the preceding 366-day year.
example : ¬ firstProvisionalAccount verified 366 366 (Std.Internal.mkRat (366 * 365) 180) := by
  unfold firstProvisionalAccount verified
  decide

example : ¬ firstProvisionalAccount verified 0 0 0 := by
  simp [firstProvisionalAccount]

example : shortPriorYearFirstAccount verified 182 10 20 20 := by
  unfold shortPriorYearFirstAccount verified
  decide

example : ¬ shortPriorYearFirstAccount verified 183 10 20 20 := by
  simp [shortPriorYearFirstAccount]

example : windingUpNextYearAccounts verified True 6 20 30 10 25 40 := by
  unfold windingUpNextYearAccounts verified
  decide

example : ¬ laterDistributionExcludedFromDeemedPayment verified True 10 10 := by
  simp [laterDistributionExcludedFromDeemedPayment]

example : laterDistributionExcludedFromDeemedPayment verified True 10 11 := by
  simp [laterDistributionExcludedFromDeemedPayment, verified]

example : lowestSection46Method verified 20 19 22 19 := by
  unfold lowestSection46Method verified
  decide

example : overpaymentInterestStart verified ⟨some 65, none, 20, some 31, some 35⟩ 81 := by
  unfold overpaymentInterestStart verified
  decide

example : ¬ overpaymentInterestStart unverified ⟨some 65, none, 20, some 31, some 35⟩ 81 := by
  simp [overpaymentInterestStart, unverified]

end QuebecLaw.MiningTax.Provisions181To225
